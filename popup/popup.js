const CATALOG = globalThis.RetroTubePresetCatalog;
const DEFAULT_SETTINGS = Object.freeze({
  enabled: true,
  preset: "crt-geom",
  intensity: 70,
  pixelSize: 3,
  inputHeight: 240,
  shaderParameters: {},
});

const controls = {
  enabled: document.querySelector("#enabled"),
  version: document.querySelector("#version"),
  preset: document.querySelector("#preset"),
  intensity: document.querySelector("#intensity"),
  intensityValue: document.querySelector("#intensity-value"),
  pixelSize: document.querySelector("#pixel-size"),
  pixelSizeValue: document.querySelector("#pixel-size-value"),
  inputHeight: document.querySelector("#input-height"),
  builtinControls: document.querySelector("#builtin-controls"),
  retroArchControls: document.querySelector("#retroarch-controls"),
  shaderParameters: document.querySelector("#shader-parameters"),
  formatBadge: document.querySelector("#format-badge"),
  reset: document.querySelector("#reset"),
  status: document.querySelector("#status"),
};

let shaderParameterValues = {};
let saveTimer;
let applyRevision = 0;

controls.version.textContent = `v${chrome.runtime.getManifest().version}`;

function addPresetOptions() {
  const builtinGroup = document.createElement("optgroup");
  builtinGroup.label = "Built-in effects";
  for (const preset of CATALOG.BUILTIN_PRESETS) {
    builtinGroup.append(new Option(preset.label, preset.id));
  }

  const categoryGroups = new Map();
  for (const preset of CATALOG.RETROARCH_PRESETS) {
    const format = { glslp: "GLSLP", slangp: "Slang", cgp: "Cg" }[preset.format] || preset.format;
    const category = preset.category.replace(/^(?:Slang|Cg) \/ /, "");
    const groupKey = `${format}:${category}`;
    if (!categoryGroups.has(groupKey)) {
      const group = document.createElement("optgroup");
      group.label = `RetroArch ${format} — ${category}`;
      categoryGroups.set(groupKey, group);
    }
    categoryGroups.get(groupKey).append(new Option(preset.label, preset.id));
  }
  controls.preset.append(builtinGroup, ...categoryGroups.values());
}

function readControls() {
  return {
    enabled: controls.enabled.checked,
    preset: controls.preset.value,
    intensity: Number(controls.intensity.value),
    pixelSize: Number(controls.pixelSize.value),
    inputHeight: Number(controls.inputHeight.value),
    shaderParameters: { ...shaderParameterValues },
  };
}

function writeControls(settings) {
  controls.enabled.checked = settings.enabled;
  controls.preset.value = settings.preset;
  controls.intensity.value = settings.intensity;
  controls.pixelSize.value = settings.pixelSize;
  controls.inputHeight.value = String(settings.inputHeight);
  shaderParameterValues = { ...(settings.shaderParameters || {}) };
  updateOutputs();
  updateMode();
}

function updateOutputs() {
  controls.intensityValue.value = `${controls.intensity.value}%`;
  controls.pixelSizeValue.value = `${controls.pixelSize.value}×`;
}

function updateMode() {
  const preset = CATALOG.getRetroArch(controls.preset.value);
  const isRetroArch = Boolean(preset);
  controls.builtinControls.hidden = isRetroArch;
  controls.retroArchControls.hidden = !isRetroArch;
  if (preset) {
    controls.formatBadge.textContent = { glslp: "GLSLP", slangp: "Slang", cgp: "Cg" }[preset.format]
      || preset.format.toUpperCase();
  }
  if (!isRetroArch) {
    controls.shaderParameters.replaceChildren();
  }
}

function setStatus(message, state = "idle") {
  controls.status.dataset.state = state;
  controls.status.lastChild.textContent = message;
}

function decimalsForStep(step) {
  const text = String(step);
  return text.includes(".") ? Math.min(4, text.length - text.indexOf(".") - 1) : 0;
}

function renderParameters(parameters) {
  controls.shaderParameters.replaceChildren();
  for (const parameter of parameters) {
    const field = document.createElement("label");
    field.className = "field";

    const heading = document.createElement("span");
    const label = document.createElement("span");
    label.textContent = parameter.label;
    const output = document.createElement("output");
    const decimals = decimalsForStep(parameter.step);
    output.value = Number(parameter.value).toFixed(decimals);
    heading.append(label, output);

    const slider = document.createElement("input");
    slider.type = "range";
    slider.min = parameter.min;
    slider.max = parameter.max;
    slider.step = parameter.step;
    slider.value = parameter.value;
    slider.dataset.parameter = parameter.id;
    slider.addEventListener("input", () => {
      const value = Number(slider.value);
      shaderParameterValues[parameter.id] = value;
      output.value = value.toFixed(decimals);
      scheduleSave();
    });

    field.append(heading, slider);
    controls.shaderParameters.append(field);
  }
}

async function getActiveTab() {
  const [tab] = await chrome.tabs.query({ active: true, currentWindow: true });
  return tab;
}

async function applySettings(settings) {
  const revision = ++applyRevision;
  await chrome.storage.sync.set({ settings });

  const tab = await getActiveTab();
  if (!tab?.id) {
    setStatus("Open or reload a YouTube video", "idle");
    return;
  }

  try {
    const response = await chrome.tabs.sendMessage(tab.id, {
      type: "RETROTUBE_APPLY",
      settings,
    });
    if (revision !== applyRevision) {
      return;
    }
    showRendererStatus(response);
    if (CATALOG.getRetroArch(settings.preset)) {
      renderParameters(response?.parameters || []);
    }
  } catch {
    setStatus("Open or reload a YouTube video", "error");
  }
}

function showRendererStatus(response) {
  if (!response) {
    setStatus("Reload this YouTube tab", "error");
    return;
  }

  if (response.status === "active") {
    setStatus(response.engine?.startsWith("retroarch-") ? "RetroArch shader active" : "Shader active", "active");
  } else if (response.status === "disabled") {
    setStatus("Shader bypassed", "idle");
  } else if (response.status === "loading") {
    setStatus("Loading RetroArch preset…", "idle");
  } else if (response.status === "error") {
    setStatus(response.message || "Video cannot be filtered", "error");
  } else {
    setStatus("Waiting for a video", "idle");
  }
}

function scheduleSave() {
  clearTimeout(saveTimer);
  saveTimer = setTimeout(() => applySettings(readControls()), 60);
}

async function load() {
  addPresetOptions();
  const stored = await chrome.storage.sync.get({ settings: DEFAULT_SETTINGS });
  const settings = { ...DEFAULT_SETTINGS, ...stored.settings };
  writeControls(settings);

  const tab = await getActiveTab();
  if (!tab?.id) {
    setStatus("Open or reload a YouTube video", "idle");
    return;
  }

  try {
    const response = await chrome.tabs.sendMessage(tab.id, { type: "RETROTUBE_STATUS" });
    showRendererStatus(response);
    if (CATALOG.getRetroArch(settings.preset)) {
      renderParameters(response?.parameters || []);
    }
  } catch {
    setStatus("Open or reload a YouTube video", "error");
  }
}

controls.enabled.addEventListener("change", scheduleSave);
controls.preset.addEventListener("change", () => {
  updateMode();
  if (CATALOG.getRetroArch(controls.preset.value)) {
    controls.shaderParameters.replaceChildren();
    setStatus("Loading RetroArch preset…", "idle");
  }
  scheduleSave();
});
controls.inputHeight.addEventListener("change", scheduleSave);
controls.intensity.addEventListener("input", () => {
  updateOutputs();
  scheduleSave();
});
controls.pixelSize.addEventListener("input", () => {
  updateOutputs();
  scheduleSave();
});
controls.reset.addEventListener("click", () => {
  writeControls(DEFAULT_SETTINGS);
  renderParameters([]);
  applySettings({ ...DEFAULT_SETTINGS, shaderParameters: {} });
});

load();
