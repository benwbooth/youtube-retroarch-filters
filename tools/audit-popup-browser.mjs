#!/usr/bin/env node

import { spawn } from "node:child_process";
import { createHash } from "node:crypto";
import { mkdtemp, readFile, rm } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";

const projectRoot = path.resolve(fileURLToPath(new URL("../", import.meta.url)));
const chromeBinary = process.env.CHROME || "brave";
const readJson = async (relativePath) => JSON.parse(await readFile(path.join(projectRoot, relativePath), "utf8"));
const [manifest, glslInventory, slangInventory, cgInventory] = await Promise.all([
  readJson("manifest.json"),
  readJson("presets/glsl-upstream.json"),
  readJson("presets/slang-upstream.json"),
  readJson("presets/cg-upstream.json"),
]);
const expectedCounts = {
  builtin: 6,
  glslp: glslInventory.totals.presets,
  slangp: slangInventory.totals.runnablePresets,
  cgp: cgInventory.totals.presets,
};
const expectedTotal = Object.values(expectedCounts).reduce((sum, count) => sum + count, 0);
const extensionId = [...createHash("sha256").update(projectRoot).digest().subarray(0, 16)]
  .flatMap((byte) => [byte >> 4, byte & 15])
  .map((nibble) => String.fromCharCode(97 + nibble))
  .join("");
const pageUrl = `chrome-extension://${extensionId}/popup/popup.html`;
const profilePath = await mkdtemp(path.join(tmpdir(), "retrotube-popup-audit-"));
const browser = spawn(chromeBinary, [
  "--headless=new",
  "--no-sandbox",
  `--user-data-dir=${profilePath}`,
  `--disable-extensions-except=${projectRoot}`,
  `--load-extension=${projectRoot}`,
  "--remote-debugging-port=0",
  pageUrl,
], { stdio: ["ignore", "ignore", "pipe"] });
const browserExit = new Promise((resolve) => browser.once("exit", resolve));

let browserLog = "";
const debuggerUrl = await new Promise((resolve, reject) => {
  const timer = setTimeout(() => reject(new Error(`Browser did not expose DevTools.\n${browserLog}`)), 15000);
  browser.stderr.on("data", (chunk) => {
    browserLog += chunk.toString();
    const match = browserLog.match(/DevTools listening on (ws:\/\/[^\s]+)/);
    if (match) {
      clearTimeout(timer);
      resolve(match[1]);
    }
  });
  browser.once("exit", (code) => {
    clearTimeout(timer);
    reject(new Error(`Browser exited with ${code}.\n${browserLog}`));
  });
});

let socket;
try {
  const debuggerPort = new URL(debuggerUrl).port;
  let target;
  for (let attempt = 0; attempt < 100 && !target; attempt += 1) {
    const targets = await (await fetch(`http://127.0.0.1:${debuggerPort}/json/list`)).json();
    target = targets.find((candidate) => candidate.type === "page" && candidate.url === pageUrl);
    if (!target) await new Promise((resolve) => setTimeout(resolve, 100));
  }
  if (!target) throw new Error(`Extension popup did not open.\n${browserLog}`);

  socket = new WebSocket(target.webSocketDebuggerUrl);
  await new Promise((resolve, reject) => {
    socket.addEventListener("open", resolve, { once: true });
    socket.addEventListener("error", reject, { once: true });
  });
  let requestId = 0;
  const pending = new Map();
  socket.addEventListener("message", (event) => {
    const message = JSON.parse(event.data);
    const waiter = pending.get(message.id);
    if (!waiter) return;
    pending.delete(message.id);
    if (message.error) waiter.reject(new Error(message.error.message));
    else waiter.resolve(message.result);
  });
  function call(method, params = {}) {
    requestId += 1;
    socket.send(JSON.stringify({ id: requestId, method, params }));
    return new Promise((resolve, reject) => pending.set(requestId, { resolve, reject }));
  }

  let report;
  for (let attempt = 0; attempt < 100; attempt += 1) {
    const evaluation = await call("Runtime.evaluate", {
      expression: `(() => {
        const preset = document.querySelector("#preset");
        if (!preset || preset.options.length !== ${expectedTotal}) return null;
        const options = [...preset.options].map((option) => option.value);
        const retroArch = RetroTubePresetCatalog.RETROARCH_PRESETS;
        const badge = document.querySelector("#format-badge");
        const badges = {};
        for (const [format, id] of Object.entries({
          slangp: "libretro-slang:crt/crt-royale.slangp",
          cgp: "libretro-cg:crt/crt-royale.cgp",
          glslp: "libretro-glsl:crt/crt-geom.glslp",
        })) {
          preset.value = id;
          preset.dispatchEvent(new Event("change"));
          badges[format] = badge.textContent;
        }
        const search = document.querySelector("#preset-search");
        search.value = "";
        search.dispatchEvent(new Event("input"));
        const clearedRenderedOptions = document.querySelectorAll(
          "#preset-options .preset-option",
        ).length;
        const clearedGroupLabels = [
          ...document.querySelectorAll("#preset-options .preset-group"),
        ].map((group) => group.textContent);
        search.value = "crt";
        search.dispatchEvent(new Event("input"));
        const initialMatches = Number.parseInt(
          document.querySelector("#search-count").textContent,
          10,
        );
        search.value = "crt royale slang";
        search.dispatchEvent(new Event("input"));
        const refinedMatches = Number.parseInt(
          document.querySelector("#search-count").textContent,
          10,
        );
        const filteredOptions = [
          ...document.querySelectorAll("#preset-options .preset-option"),
        ].map((option) => option.dataset.preset);
        const combined = (
          search.getAttribute("role") === "combobox"
          && search.getAttribute("aria-controls") === "preset-options"
          && document.querySelector("#preset-options").getAttribute("role") === "listbox"
          && preset.hidden
        );
        search.dispatchEvent(new KeyboardEvent("keydown", { key: "Enter", bubbles: true }));
        const firstKeyboardSelection = preset.value;
        const chosenPreset = "libretro-slang:crt/crt-royale.slangp";
        search.value = "crt royale cg";
        search.dispatchEvent(new Event("input"));
        search.dispatchEvent(new KeyboardEvent("keydown", { key: "Enter", bubbles: true }));
        search.value = "crt royale";
        search.dispatchEvent(new Event("input"));
        const matchingMruOrder = [
          ...document.querySelectorAll("#preset-options .preset-option"),
        ].slice(0, 2).map((option) => option.dataset.preset);
        document
          .querySelector(\`.preset-option[data-preset="\${chosenPreset}"] .preset-star\`)
          ?.click();
        const firstRememberedPreset = document.querySelector(".preset-option")?.dataset.preset;
        const firstRememberedGroup = document.querySelector(".preset-group")?.textContent;
        const chosenStar = document.querySelector(
          \`.preset-option[data-preset="\${chosenPreset}"] .preset-star\`,
        );
        const audioTiming = document.querySelector("#audio-timing");
        audioTiming.value = "-510";
        audioTiming.dispatchEvent(new Event("input"));
        return {
          version: document.querySelector("#version").textContent,
          totalOptions: options.length,
          builtin: options.filter((id) => !id.startsWith("libretro-")).length,
          glslp: retroArch.filter(({ format }) => format === "glslp").length,
          slangp: retroArch.filter(({ format }) => format === "slangp").length,
          cgp: retroArch.filter(({ format }) => format === "cgp").length,
          badges,
          search: {
            initialMatches,
            refinedMatches,
            clearedRenderedOptions,
            clearedGroupLabels,
            exactPresetVisible: filteredOptions.includes("libretro-slang:crt/crt-royale.slangp"),
            combined,
            firstKeyboardSelection,
            keyboardSelection: preset.value,
            matchingMruOrder,
            favoriteFirst: firstRememberedPreset,
            favoriteGroup: firstRememberedGroup,
            favoritePressed: chosenStar?.getAttribute("aria-pressed"),
          },
          audioTiming: {
            minimum: audioTiming.min,
            maximum: audioTiming.max,
            output: document.querySelector("#audio-timing-value").textContent,
          },
        };
      })()`,
      returnByValue: true,
    });
    if (evaluation.exceptionDetails) {
      throw new Error(
        `Popup browser evaluation failed: ${evaluation.exceptionDetails.exception?.description
          || evaluation.exceptionDetails.text}`,
      );
    }
    report = evaluation.result.value;
    if (report) break;
    await new Promise((resolve) => setTimeout(resolve, 100));
  }

  if (!report) {
    const diagnostic = await call("Runtime.evaluate", {
      expression: `({
        readyState: document.readyState,
        optionCount: document.querySelector("#preset")?.options.length,
        catalogCount: globalThis.RetroTubePresetCatalog?.RETROARCH_PRESETS.length,
        popupScriptLoaded: typeof updateToolbarState === "function",
        page: location.href,
      })`,
      returnByValue: true,
    });
    throw new Error(
      `Popup did not finish loading: ${JSON.stringify(diagnostic.result.value)}\n${browserLog}`,
    );
  }

  const expected = {
    version: `v${manifest.version}`,
    totalOptions: expectedTotal,
    ...expectedCounts,
    badges: { slangp: "Slang", cgp: "Cg", glslp: "GLSLP" },
  };
  const { search, audioTiming, ...coreReport } = report || {};
  if (
    !search?.exactPresetVisible
    || !search.combined
    || search.firstKeyboardSelection !== "libretro-slang:crt/crt-royale.slangp"
    || search.keyboardSelection !== "libretro-cg:crt/crt-royale.cgp"
    || JSON.stringify(search.matchingMruOrder) !== JSON.stringify([
      "libretro-cg:crt/crt-royale.cgp",
      "libretro-slang:crt/crt-royale.slangp",
    ])
    || search.favoriteFirst !== "libretro-slang:crt/crt-royale.slangp"
    || search.favoriteGroup !== "Favorites"
    || search.favoritePressed !== "true"
    || search.clearedRenderedOptions !== expectedTotal
    || !search.clearedGroupLabels.includes("Built-in effects")
    || !search.clearedGroupLabels.some((label) => label.startsWith("RetroArch Slang — "))
    || !search.clearedGroupLabels.some((label) => label.startsWith("RetroArch GLSLP — "))
    || !search.clearedGroupLabels.some((label) => label.startsWith("RetroArch Cg — "))
    || !(search.refinedMatches > 0)
    || !(search.refinedMatches < search.initialMatches)
  ) {
    throw new Error(`Popup search audit mismatch: ${JSON.stringify(search, null, 2)}`);
  }
  if (
    audioTiming?.minimum !== "-2000"
    || audioTiming.maximum !== "2000"
    || audioTiming.output !== "Audio 510 ms earlier"
  ) {
    throw new Error(`Popup audio timing audit mismatch: ${JSON.stringify(audioTiming, null, 2)}`);
  }
  if (JSON.stringify(coreReport) !== JSON.stringify(expected)) {
    throw new Error(`Popup audit mismatch: ${JSON.stringify({ expected, actual: report }, null, 2)}`);
  }

  const actionEvaluation = await call("Runtime.evaluate", {
    expression: `(async () => {
      await new Promise((resolve) => setTimeout(resolve, 250));
      clearTimeout(saveTimer);
      await updateToolbarState(false);
      const popupInactiveTitle = await chrome.action.getTitle({});
      await updateToolbarState(true);
      const popupActiveTitle = await chrome.action.getTitle({});
      const workerInactive = await chrome.runtime.sendMessage({
        type: "RETROTUBE_SET_ACTION_STATE",
        enabled: false,
      });
      const workerInactiveTitle = await chrome.action.getTitle({});
      const workerActive = await chrome.runtime.sendMessage({
        type: "RETROTUBE_SET_ACTION_STATE",
        enabled: true,
      });
      const workerActiveTitle = await chrome.action.getTitle({});
      return {
        popupInactiveTitle,
        popupActiveTitle,
        workerInactive,
        workerInactiveTitle,
        workerActive,
        workerActiveTitle,
      };
    })()`,
    awaitPromise: true,
    returnByValue: true,
  });
  if (actionEvaluation.exceptionDetails) {
    throw new Error(
      `Toolbar action audit failed: ${actionEvaluation.exceptionDetails.exception?.description
        || actionEvaluation.exceptionDetails.text}`,
    );
  }
  const action = actionEvaluation.result.value;
  if (
    action?.popupInactiveTitle !== "RetroTube Shaders — inactive"
    || action.popupActiveTitle !== "RetroTube Shaders"
    || action?.workerInactive?.ok !== true
    || action.workerInactiveTitle !== "RetroTube Shaders — inactive"
    || action?.workerActive?.ok !== true
    || action.workerActiveTitle !== "RetroTube Shaders"
  ) {
    throw new Error(`Toolbar action audit mismatch: ${JSON.stringify(action, null, 2)}`);
  }

  process.stdout.write(`${JSON.stringify({ extensionId, ...report, action }, null, 2)}\n`);
  await Promise.race([
    call("Browser.close").catch(() => undefined),
    new Promise((resolve) => setTimeout(resolve, 3000)),
  ]);
} finally {
  socket?.close();
  browser.kill("SIGTERM");
  await Promise.race([browserExit, new Promise((resolve) => setTimeout(resolve, 5000))]);
  if (browser.exitCode === null) {
    browser.kill("SIGKILL");
    await browserExit;
  }
  await rm(profilePath, { recursive: true, force: true, maxRetries: 5, retryDelay: 100 });
}
