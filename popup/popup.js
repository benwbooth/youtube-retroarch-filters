const CATALOG = globalThis.RetroTubePresetCatalog;
const KOKO = globalThis.RetroTubeKokoBezelStyles;
const SOURCE_VERSION = "0.3.19";
const CONTENT_SCRIPT_FILES = Object.freeze([
  "shared/retroarch-presets.generated.js",
  "shared/slang-presets.generated.js",
  "shared/cg-presets.generated.js",
  "shared/presets.js",
  "shared/koko-bezel-styles.js",
  "content/shaders.js",
  "content/retroarch.js",
  "content/content.js",
]);
const DEFAULT_SETTINGS = Object.freeze({
  enabled: true,
  preset: "crt-geom",
  intensity: 70,
  pixelSize: 3,
  inputHeight: 240,
  outputHeight: 720,
  showFps: false,
  showPerformance: false,
  audioTimingMs: 0,
  aspectRatio: "source",
  apertureWarp: 0,
  bezelStyle: "off",
  bezelAutoCrop: true,
  shaderParameters: {},
});
const ACTIVE_TOOLBAR_ICONS = Object.freeze({
  16: "../assets/icons/icon-16.png",
  32: "../assets/icons/icon-32.png",
  48: "../assets/icons/icon-48.png",
  128: "../assets/icons/icon-128.png",
});
const INACTIVE_TOOLBAR_ICONS = Object.freeze({
  16: "../assets/icons/icon-disabled-16.png",
  32: "../assets/icons/icon-disabled-32.png",
  48: "../assets/icons/icon-disabled-48.png",
  128: "../assets/icons/icon-disabled-128.png",
});

const controls = {
  enabled: document.querySelector("#enabled"),
  version: document.querySelector("#version"),
  presetCombo: document.querySelector("#preset-combo"),
  presetSearch: document.querySelector("#preset-search"),
  presetToggle: document.querySelector("#preset-toggle"),
  presetOptions: document.querySelector("#preset-options"),
  searchCount: document.querySelector("#search-count"),
  preset: document.querySelector("#preset"),
  intensity: document.querySelector("#intensity"),
  intensityValue: document.querySelector("#intensity-value"),
  pixelSize: document.querySelector("#pixel-size"),
  pixelSizeValue: document.querySelector("#pixel-size-value"),
  inputHeight: document.querySelector("#input-height"),
  outputHeight: document.querySelector("#output-height"),
  showFps: document.querySelector("#show-fps"),
  showPerformance: document.querySelector("#show-performance"),
  audioTiming: document.querySelector("#audio-timing"),
  audioTimingValue: document.querySelector("#audio-timing-value"),
  aspectRatio: document.querySelector("#aspect-ratio"),
  apertureWarp: document.querySelector("#aperture-warp"),
  apertureWarpValue: document.querySelector("#aperture-warp-value"),
  bezelStyle: document.querySelector("#bezel-style"),
  bezelAutoCrop: document.querySelector("#bezel-auto-crop"),
  builtinControls: document.querySelector("#builtin-controls"),
  retroArchControls: document.querySelector("#retroarch-controls"),
  shaderParameters: document.querySelector("#shader-parameters"),
  formatBadge: document.querySelector("#format-badge"),
  reset: document.querySelector("#reset"),
  status: document.querySelector("#status"),
};

function populateBezelStyles() {
  const groups = new Map();
  for (const style of KOKO.styles) {
    if (style.id === "off") {
      controls.bezelStyle.append(new Option(style.label, style.id));
      continue;
    }
    let group = groups.get(style.group);
    if (!group) {
      group = document.createElement("optgroup");
      group.label = style.group;
      groups.set(style.group, group);
      controls.bezelStyle.append(group);
    }
    group.append(new Option(style.label, style.id));
  }
}

populateBezelStyles();

let shaderParameterValues = {};
let saveTimer;
let applyRevision = 0;
let visiblePresetChoices = [];
let activePresetIndex = -1;
let recentPresetIds = [];
let favoritePresetIds = [];
let currentPresetQuery = "";

const loadedManifest = chrome.runtime.getManifest();
controls.version.textContent = `v${loadedManifest.version}`;

const FORMAT_LABELS = Object.freeze({ glslp: "GLSLP", slangp: "Slang", cgp: "Cg" });
const FORMAT_PRIORITY = Object.freeze({ slangp: 0, glslp: 1, cgp: 2 });

const retroArchChoices = CATALOG.RETROARCH_PRESETS.map((preset) => {
  const format = FORMAT_LABELS[preset.format] || preset.format;
  const category = preset.category.replace(/^(?:Slang|Cg) \/ /, "");
  return {
    ...preset,
    formatLabel: format,
    group: `RetroArch ${format} — ${category}`,
    optionLabel: `${preset.label} · ${format}`,
    searchText: `${preset.label} ${preset.id} ${preset.path} ${format} ${category}`,
  };
}).sort((left, right) => (
  (FORMAT_PRIORITY[left.format] ?? 99) - (FORMAT_PRIORITY[right.format] ?? 99)
  || left.label.localeCompare(right.label)
  || left.id.localeCompare(right.id)
));

const PRESET_CHOICES = [
  ...CATALOG.BUILTIN_PRESETS.map((preset) => ({
    ...preset,
    group: "Built-in effects",
    optionLabel: preset.label,
    searchText: `${preset.label} ${preset.id} built-in`,
  })),
  ...retroArchChoices,
];
const MAX_FAVORITE_PRESETS = 64;

function normalizeSearch(value) {
  return value
    .normalize("NFKD")
    .replace(/\p{Diacritic}/gu, "")
    .toLowerCase()
    .trim();
}

function matchingPresets(query) {
  const normalizedQuery = normalizeSearch(query);
  const tokens = normalizedQuery.split(/\s+/).filter(Boolean);
  const favoriteChoices = favoritePresetIds
    .map((id) => PRESET_CHOICES.find((preset) => preset.id === id))
    .filter(Boolean);
  const recentChoices = recentPresetIds
    .map((id) => PRESET_CHOICES.find((preset) => preset.id === id))
    .filter(Boolean);
  if (!tokens.length) {
    const favoriteIds = new Set(favoriteChoices.map((preset) => preset.id));
    const recentIds = new Set(recentChoices.map((preset) => preset.id));
    return [
      ...favoriteChoices.map((preset) => ({ ...preset, favorite: true })),
      ...recentChoices
        .filter((preset) => !favoriteIds.has(preset.id))
        .map((preset) => ({ ...preset, recentlyUsed: true })),
      ...PRESET_CHOICES.filter(
        (preset) => !favoriteIds.has(preset.id) && !recentIds.has(preset.id),
      ),
    ];
  }
  const labelQuery = tokens
    .filter((token) => !["slang", "slangp", "glsl", "glslp", "cg", "cgp"].includes(token))
    .join(" ");
  return PRESET_CHOICES.filter((preset) => {
    const haystack = normalizeSearch(preset.searchText);
    return tokens.every((token) => haystack.includes(token));
  }).map((preset) => ({
    ...preset,
    favorite: favoritePresetIds.includes(preset.id),
    recentlyUsed: recentPresetIds.includes(preset.id),
  })).sort((left, right) => {
    const score = (preset) => {
      const label = normalizeSearch(preset.label);
      const format = normalizeSearch(preset.formatLabel || "");
      if (`${label} ${format}` === normalizedQuery) return 0;
      if (label === labelQuery) return 1;
      if (label.startsWith(labelQuery)) return 2;
      return 3;
    };
    return (favoritePresetIds.includes(right.id) ? 1 : 0)
        - (favoritePresetIds.includes(left.id) ? 1 : 0)
      || (
        (recentPresetIds.indexOf(left.id) < 0 ? Number.MAX_SAFE_INTEGER : recentPresetIds.indexOf(left.id))
        - (recentPresetIds.indexOf(right.id) < 0 ? Number.MAX_SAFE_INTEGER : recentPresetIds.indexOf(right.id))
      )
      || score(left) - score(right)
      || (FORMAT_PRIORITY[left.format] ?? 99) - (FORMAT_PRIORITY[right.format] ?? 99)
      || left.label.localeCompare(right.label);
  });
}

function groupPresetChoices(presets) {
  const favorites = [];
  const recent = [];
  const groups = new Map();

  for (const preset of presets) {
    if (preset.favorite) {
      favorites.push(preset);
    } else if (preset.recentlyUsed) {
      recent.push(preset);
    } else {
      if (!groups.has(preset.group)) {
        groups.set(preset.group, []);
      }
      groups.get(preset.group).push(preset);
    }
  }

  return [
    ...favorites,
    ...recent,
    ...[...groups.values()].flat(),
  ];
}

function presetSection(preset) {
  if (preset.favorite) return "Favorites";
  if (preset.recentlyUsed) return "Recently used";
  return preset.group;
}

function populatePresetState() {
  const groups = new Map();
  controls.preset.replaceChildren();
  for (const preset of PRESET_CHOICES) {
    if (!groups.has(preset.group)) {
      const group = document.createElement("optgroup");
      group.label = preset.group;
      groups.set(preset.group, group);
    }
    const option = new Option(preset.optionLabel, preset.id);
    groups.get(preset.group).append(option);
  }
  controls.preset.append(...groups.values());
}

function setActivePreset(index) {
  const options = [...controls.presetOptions.querySelectorAll(".preset-option")];
  if (!options.length) {
    activePresetIndex = -1;
    controls.presetSearch.removeAttribute("aria-activedescendant");
    return;
  }

  activePresetIndex = Math.max(0, Math.min(index, options.length - 1));
  options.forEach((option, optionIndex) => {
    option.dataset.active = String(optionIndex === activePresetIndex);
  });
  const activeOption = options[activePresetIndex];
  controls.presetSearch.setAttribute("aria-activedescendant", activeOption.id);
  activeOption.scrollIntoView({ block: "nearest" });
}

function renderPresetOptions(query = "", selectedId = controls.preset.value || DEFAULT_SETTINGS.preset) {
  currentPresetQuery = query;
  const matches = matchingPresets(query);
  visiblePresetChoices = groupPresetChoices(matches);

  controls.presetOptions.replaceChildren();
  let currentSection = "";
  for (const [index, preset] of visiblePresetChoices.entries()) {
    const section = presetSection(preset);
    if (section !== currentSection) {
      const heading = document.createElement("div");
      heading.className = "preset-group";
      heading.setAttribute("role", "presentation");
      heading.textContent = section;
      controls.presetOptions.append(heading);
      currentSection = section;
    }

    const option = document.createElement("div");
    option.id = `preset-option-${index}`;
    option.className = "preset-option";
    option.setAttribute("role", "option");
    option.setAttribute("aria-selected", String(preset.id === selectedId));
    option.dataset.preset = preset.id;

    const choice = document.createElement("button");
    choice.type = "button";
    choice.className = "preset-option-main";
    choice.title = preset.optionLabel;
    choice.setAttribute("aria-label", preset.optionLabel);
    const label = document.createElement("span");
    label.textContent = preset.optionLabel;
    label.title = preset.optionLabel;
    const detail = document.createElement("small");
    detail.textContent = preset.favorite
      ? `Favorite · ${preset.group}`
      : (preset.recentlyUsed ? `Recently used · ${preset.group}` : preset.group);
    detail.title = `${preset.group} · ${preset.path || preset.id}`;
    choice.append(label, detail);
    choice.addEventListener("mousedown", (event) => event.preventDefault());
    choice.addEventListener("click", () => selectPreset(preset.id));

    const star = document.createElement("button");
    star.type = "button";
    star.className = "preset-star";
    star.textContent = favoritePresetIds.includes(preset.id) ? "★" : "☆";
    star.setAttribute("aria-pressed", String(favoritePresetIds.includes(preset.id)));
    star.setAttribute(
      "aria-label",
      `${favoritePresetIds.includes(preset.id) ? "Remove" : "Add"} ${preset.optionLabel} ${favoritePresetIds.includes(preset.id) ? "from" : "to"} favorites`,
    );
    star.title = favoritePresetIds.includes(preset.id)
      ? "Remove from favorites"
      : "Add to favorites";
    star.addEventListener("mousedown", (event) => event.preventDefault());
    star.addEventListener("click", () => toggleFavorite(preset.id));
    option.append(choice, star);
    controls.presetOptions.append(option);
  }
  if (!matches.length) {
    const empty = document.createElement("div");
    empty.className = "preset-empty";
    empty.textContent = "No matching shaders";
    controls.presetOptions.append(empty);
  }

  controls.searchCount.value = query
    ? `${matches.length} match${matches.length === 1 ? "" : "es"}`
    : `${PRESET_CHOICES.length.toLocaleString()} presets`;
  const selectedIndex = visiblePresetChoices.findIndex((preset) => preset.id === selectedId);
  setActivePreset(selectedIndex >= 0 ? selectedIndex : 0);
}

function openPresetCombo() {
  controls.presetOptions.hidden = false;
  controls.presetSearch.setAttribute("aria-expanded", "true");
}

function closePresetCombo(restoreSelection = false) {
  controls.presetOptions.hidden = true;
  controls.presetSearch.setAttribute("aria-expanded", "false");
  controls.presetSearch.removeAttribute("aria-activedescendant");
  if (restoreSelection) {
    const selected = PRESET_CHOICES.find((preset) => preset.id === controls.preset.value);
    controls.presetSearch.value = selected?.optionLabel || "";
    renderPresetOptions("", controls.preset.value);
  }
}

function selectPreset(presetId) {
  const selected = PRESET_CHOICES.find((preset) => preset.id === presetId);
  if (!selected) return;
  recentPresetIds = [
    selected.id,
    ...recentPresetIds.filter((id) => id !== selected.id),
  ];
  chrome.storage.local.set({ recentPresets: recentPresetIds });
  controls.preset.value = selected.id;
  controls.presetSearch.value = selected.optionLabel;
  renderPresetOptions("", selected.id);
  closePresetCombo();
  controls.preset.dispatchEvent(new Event("change"));
}

function toggleFavorite(presetId) {
  const wasOpen = !controls.presetOptions.hidden;
  if (favoritePresetIds.includes(presetId)) {
    favoritePresetIds = favoritePresetIds.filter((id) => id !== presetId);
  } else {
    favoritePresetIds = [
      presetId,
      ...favoritePresetIds.filter((id) => id !== presetId),
    ].slice(0, MAX_FAVORITE_PRESETS);
  }
  chrome.storage.sync.set({ favoritePresets: favoritePresetIds });
  renderPresetOptions(currentPresetQuery, controls.preset.value);
  if (wasOpen) openPresetCombo();
}

function readControls() {
  return {
    enabled: controls.enabled.checked,
    preset: controls.preset.value,
    intensity: Number(controls.intensity.value),
    pixelSize: Number(controls.pixelSize.value),
    inputHeight: Number(controls.inputHeight.value),
    outputHeight: Number(controls.outputHeight.value),
    showFps: controls.showFps.checked,
    showPerformance: controls.showPerformance.checked,
    audioTimingMs: Number(controls.audioTiming.value),
    aspectRatio: controls.aspectRatio.value,
    apertureWarp: Number(controls.apertureWarp.value),
    bezelStyle: controls.bezelStyle.value,
    bezelAutoCrop: controls.bezelAutoCrop.checked,
    shaderParameters: { ...shaderParameterValues },
  };
}

function writeControls(settings) {
  controls.enabled.checked = settings.enabled;
  controls.preset.value = settings.preset;
  const selected = PRESET_CHOICES.find((preset) => preset.id === settings.preset);
  controls.presetSearch.value = selected?.optionLabel || "";
  renderPresetOptions("", settings.preset);
  closePresetCombo();
  controls.intensity.value = settings.intensity;
  controls.pixelSize.value = settings.pixelSize;
  controls.inputHeight.value = String(settings.inputHeight);
  controls.outputHeight.value = String(settings.outputHeight);
  controls.showFps.checked = settings.showFps;
  controls.showPerformance.checked = settings.showPerformance;
  controls.audioTiming.value = String(settings.audioTimingMs);
  controls.aspectRatio.value = settings.aspectRatio;
  controls.apertureWarp.value = String(settings.apertureWarp);
  controls.bezelStyle.value = settings.bezelStyle
    || (settings.tvBezel ? "1084s-curved" : "off");
  controls.bezelAutoCrop.checked = settings.bezelAutoCrop;
  shaderParameterValues = { ...(settings.shaderParameters || {}) };
  updateOutputs();
  updateMode();
}

function updateOutputs() {
  controls.intensityValue.value = `${controls.intensity.value}%`;
  controls.pixelSizeValue.value = `${controls.pixelSize.value}×`;
  controls.apertureWarpValue.value = Number(controls.apertureWarp.value) === 0
    ? "Off"
    : `${controls.apertureWarp.value}%`;
  const audioTimingMs = Number(controls.audioTiming.value);
  controls.audioTimingValue.value = audioTimingMs === 0
    ? "In sync"
    : `Audio ${Math.abs(audioTimingMs)} ms ${audioTimingMs < 0 ? "earlier" : "later"}`;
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

function delay(milliseconds) {
  return new Promise((resolve) => setTimeout(resolve, milliseconds));
}

function isYouTubeTab(tab) {
  return /^https:\/\/(?:www|m)\.youtube\.com\//.test(tab?.url || "");
}

async function injectRuntime(tabId) {
  await chrome.scripting.insertCSS({
    target: { tabId },
    files: ["content/content.css"],
  });
  await chrome.scripting.executeScript({
    target: { tabId },
    files: CONTENT_SCRIPT_FILES,
  });
}

async function sendSettings(tab, settings, recoverMissingRuntime = false) {
  try {
    return await chrome.tabs.sendMessage(tab.id, {
      type: "RETROTUBE_APPLY",
      settings,
    });
  } catch (initialError) {
    if (!recoverMissingRuntime || !isYouTubeTab(tab)) {
      throw initialError;
    }

    setStatus("Starting RetroTube on this tab…", "idle");
    try {
      await injectRuntime(tab.id);
    } catch (injectionError) {
      throw new Error(`Could not start RetroTube on this tab: ${injectionError.message}`);
    }
    for (let attempt = 0; attempt < 80; attempt += 1) {
      await delay(125);
      try {
        return await chrome.tabs.sendMessage(tab.id, {
          type: "RETROTUBE_APPLY",
          settings,
        });
      } catch {
        // The injected renderer is still initializing.
      }
    }
    throw new Error("The YouTube shader runtime did not start");
  }
}

async function applySettings(settings) {
  const revision = ++applyRevision;
  await chrome.storage.sync.set({ settings });

  const tab = await getActiveTab();
  if (!tab?.id) {
    setStatus("Open a YouTube video", "idle");
    return;
  }

  try {
    const response = await sendSettings(tab, settings, true);
    if (revision !== applyRevision) {
      return;
    }
    showRendererStatus(response);
    if (CATALOG.getRetroArch(settings.preset)) {
      renderParameters(response?.parameters || []);
    }
  } catch (error) {
    setStatus(isYouTubeTab(tab)
      ? (error.message || "Could not start RetroTube on this tab")
      : "Open a YouTube video", "error");
  }
}

function showRendererStatus(response) {
  if (!response) {
    setStatus("Could not reach RetroTube on this tab", "error");
    return;
  }

  if (response.timing?.error) {
    setStatus(response.timing.error, "error");
  } else if (response.status === "active") {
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

async function updateToolbarState(enabled) {
  await Promise.all([
    chrome.action.setIcon({
      path: enabled ? ACTIVE_TOOLBAR_ICONS : INACTIVE_TOOLBAR_ICONS,
    }),
    chrome.action.setTitle({
      title: enabled ? "RetroTube Shaders" : "RetroTube Shaders — inactive",
    }),
  ]);
}

async function load() {
  if (loadedManifest.version !== SOURCE_VERSION) {
    chrome.runtime.reload();
    return;
  }
  populatePresetState();
  renderPresetOptions();
  const [stored, storedLocal] = await Promise.all([
    chrome.storage.sync.get({
      settings: DEFAULT_SETTINGS,
      favoritePresets: [],
    }),
    chrome.storage.local.get({ recentPresets: [] }),
  ]);
  recentPresetIds = Array.isArray(storedLocal.recentPresets)
    ? storedLocal.recentPresets
      .filter((id) => PRESET_CHOICES.some((preset) => preset.id === id))
    : [];
  favoritePresetIds = Array.isArray(stored.favoritePresets)
    ? stored.favoritePresets
      .filter((id) => PRESET_CHOICES.some((preset) => preset.id === id))
      .slice(0, MAX_FAVORITE_PRESETS)
    : [];
  const settings = { ...DEFAULT_SETTINGS, ...stored.settings };
  if (
    !Object.hasOwn(stored.settings || {}, "bezelStyle")
    && stored.settings?.tvBezel
  ) {
    settings.bezelStyle = "1084s-curved";
  }
  writeControls(settings);

  const tab = await getActiveTab();
  if (!tab?.id) {
    setStatus("Open a YouTube video", "idle");
    return;
  }

  try {
    const response = await chrome.tabs.sendMessage(tab.id, { type: "RETROTUBE_STATUS" });
    showRendererStatus(response);
    if (CATALOG.getRetroArch(settings.preset)) {
      renderParameters(response?.parameters || []);
    }
  } catch {
    if (!isYouTubeTab(tab) || !settings.enabled) {
      setStatus(isYouTubeTab(tab) ? "RetroTube is off" : "Open a YouTube video", "idle");
      return;
    }
    try {
      const response = await sendSettings(tab, settings, true);
      showRendererStatus(response);
      if (CATALOG.getRetroArch(settings.preset)) {
        renderParameters(response?.parameters || []);
      }
    } catch (error) {
      setStatus(error.message || "Could not start RetroTube on this tab", "error");
    }
  }
}

controls.enabled.addEventListener("change", () => {
  void updateToolbarState(controls.enabled.checked).catch((error) => {
    console.error("RetroTube could not update its toolbar icon", error);
  });
  scheduleSave();
});
controls.presetSearch.addEventListener("focus", () => {
  controls.presetSearch.select();
  renderPresetOptions("", controls.preset.value);
  openPresetCombo();
});
controls.presetSearch.addEventListener("input", () => {
  renderPresetOptions(controls.presetSearch.value, controls.preset.value);
  openPresetCombo();
});
controls.presetSearch.addEventListener("keydown", (event) => {
  if (event.key === "ArrowDown" || event.key === "ArrowUp") {
    event.preventDefault();
    if (controls.presetOptions.hidden) {
      renderPresetOptions("", controls.preset.value);
      openPresetCombo();
    }
    setActivePreset(activePresetIndex + (event.key === "ArrowDown" ? 1 : -1));
  } else if (event.key === "Home" && !controls.presetOptions.hidden) {
    event.preventDefault();
    setActivePreset(0);
  } else if (event.key === "End" && !controls.presetOptions.hidden) {
    event.preventDefault();
    setActivePreset(visiblePresetChoices.length - 1);
  } else if (event.key === "Enter" && !controls.presetOptions.hidden && activePresetIndex >= 0) {
    event.preventDefault();
    selectPreset(visiblePresetChoices[activePresetIndex]?.id);
  } else if (event.key === "Escape" && !controls.presetOptions.hidden) {
    event.preventDefault();
    closePresetCombo(true);
  }
});
controls.presetToggle.addEventListener("mousedown", (event) => event.preventDefault());
controls.presetToggle.addEventListener("click", () => {
  if (controls.presetOptions.hidden) {
    controls.presetSearch.focus();
    controls.presetSearch.select();
    renderPresetOptions("", controls.preset.value);
    openPresetCombo();
  } else {
    closePresetCombo(true);
  }
});
document.addEventListener("mousedown", (event) => {
  if (!controls.presetCombo.contains(event.target)) {
    closePresetCombo(true);
  }
});
controls.preset.addEventListener("change", () => {
  updateMode();
  if (CATALOG.getRetroArch(controls.preset.value)) {
    controls.shaderParameters.replaceChildren();
    setStatus("Loading RetroArch preset…", "idle");
  }
  scheduleSave();
});
controls.inputHeight.addEventListener("change", scheduleSave);
controls.outputHeight.addEventListener("change", scheduleSave);
controls.showFps.addEventListener("change", scheduleSave);
controls.showPerformance.addEventListener("change", scheduleSave);
controls.audioTiming.addEventListener("input", () => {
  updateOutputs();
  scheduleSave();
});
controls.audioTiming.addEventListener("pointerup", () => {
  if (Math.abs(Number(controls.audioTiming.value)) <= 40) {
    controls.audioTiming.value = "0";
    updateOutputs();
    scheduleSave();
  }
});
controls.aspectRatio.addEventListener("change", scheduleSave);
controls.apertureWarp.addEventListener("input", () => {
  updateOutputs();
  scheduleSave();
});
controls.bezelStyle.addEventListener("change", scheduleSave);
controls.bezelAutoCrop.addEventListener("change", scheduleSave);
controls.intensity.addEventListener("input", () => {
  updateOutputs();
  scheduleSave();
});
controls.pixelSize.addEventListener("input", () => {
  updateOutputs();
  scheduleSave();
});
controls.reset.addEventListener("click", () => {
  controls.presetSearch.value = "";
  writeControls(DEFAULT_SETTINGS);
  renderParameters([]);
  applySettings({ ...DEFAULT_SETTINGS, shaderParameters: {} });
});

load();
