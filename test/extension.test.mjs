import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import { readFile } from "node:fs/promises";
import { test } from "node:test";
import vm from "node:vm";

const root = new URL("../", import.meta.url);
const manifest = JSON.parse(await readFile(new URL("manifest.json", root), "utf8"));
const packageMetadata = JSON.parse(await readFile(new URL("package.json", root), "utf8"));
const upstream = JSON.parse(await readFile(new URL("presets/glsl-upstream.json", root), "utf8"));
const slangUpstream = JSON.parse(await readFile(new URL("presets/slang-upstream.json", root), "utf8"));
const cgUpstream = JSON.parse(await readFile(new URL("presets/cg-upstream.json", root), "utf8"));

async function text(path) {
  return readFile(new URL(path, root), "utf8");
}

test("manifest is a narrowly scoped Manifest V3 extension", () => {
  assert.equal(manifest.manifest_version, 3);
  assert.deepEqual(manifest.permissions, ["storage", "activeTab", "scripting"]);
  assert.deepEqual(Object.keys(manifest.icons), ["16", "32", "48", "128"]);
  assert.deepEqual(manifest.action.default_icon, manifest.icons);
  assert.deepEqual(manifest.content_scripts[0].matches, [
    "https://www.youtube.com/*",
    "https://m.youtube.com/*",
  ]);
});

test("every file referenced by the manifest exists", async () => {
  const referencedFiles = [
    manifest.action.default_popup,
    manifest.background.service_worker,
    ...Object.values(manifest.icons),
    ...Object.values(manifest.action.default_icon),
    ...manifest.content_scripts.flatMap((entry) => [...entry.css, ...entry.js]),
  ];

  for (const file of referencedFiles) {
    assert.ok((await text(file)).length > 0, `${file} should not be empty`);
  }
});

test("toolbar icon becomes gray when RetroTube is inactive", async () => {
  const script = await text(manifest.background.service_worker);
  const iconCalls = [];
  const titleCalls = [];
  const changedListeners = [];
  const messageListeners = [];
  const runtimeListeners = [];
  const context = vm.createContext({
    chrome: {
      action: {
        setIcon: async ({ path }) => iconCalls.push(JSON.parse(JSON.stringify(path))),
        setTitle: async ({ title }) => titleCalls.push(title),
      },
      runtime: {
        onInstalled: { addListener: (listener) => runtimeListeners.push(listener) },
        onStartup: { addListener: (listener) => runtimeListeners.push(listener) },
        onMessage: { addListener: (listener) => messageListeners.push(listener) },
      },
      storage: {
        onChanged: { addListener: (listener) => changedListeners.push(listener) },
        sync: { get: async () => ({ settings: { enabled: true } }) },
      },
    },
  });

  vm.runInContext(script, context);
  await new Promise((resolve) => setImmediate(resolve));
  assert.equal(runtimeListeners.length, 2);
  assert.equal(changedListeners.length, 1);
  assert.equal(messageListeners.length, 1);
  assert.equal(iconCalls.at(-1)["16"], "../assets/icons/icon-16.png");
  assert.equal(titleCalls.at(-1), "RetroTube Shaders");

  const response = await new Promise((resolve) => {
    assert.equal(messageListeners[0]({
      type: "RETROTUBE_SET_ACTION_STATE",
      enabled: false,
    }, {}, resolve), true);
  });
  assert.equal(response.ok, true);
  await new Promise((resolve) => setImmediate(resolve));
  assert.equal(iconCalls.at(-1)["16"], "../assets/icons/icon-disabled-16.png");
  assert.equal(iconCalls.at(-1)["128"], "../assets/icons/icon-disabled-128.png");
  assert.equal(titleCalls.at(-1), "RetroTube Shaders — inactive");

  changedListeners[0]({ settings: { newValue: { enabled: true } } }, "sync");
  await new Promise((resolve) => setImmediate(resolve));
  assert.equal(iconCalls.at(-1)["16"], "../assets/icons/icon-16.png");
  assert.equal(titleCalls.at(-1), "RetroTube Shaders");
});

test("extension JavaScript parses", () => {
  for (const file of [
    "background/background.js",
    "content/shaders.js",
    "content/retroarch.js",
    "content/content.js",
    "shared/presets.js",
    "shared/koko-bezel-styles.js",
    "popup/popup.js",
    "test/shader-smoke.js",
    "test/renderer-smoke-setup.js",
    "test/retroarch-renderer-smoke-setup.js",
    "test/retroarch-catalog-smoke-setup.js",
    "test/retroarch-catalog-smoke-assert.js",
    "test/renderer-smoke-assert.js",
  ]) {
    const result = spawnSync(process.execPath, ["--check", file], {
      cwd: new URL(root).pathname,
      encoding: "utf8",
    });
    assert.equal(result.status, 0, result.stderr);
  }
});

test("popup derives its visible version from the loaded manifest", async () => {
  const markup = await text("popup/popup.html");
  const script = await text("popup/popup.js");

  assert.match(markup, /id="version"[^>]*aria-label="Extension version"/);
  assert.match(script, /controls\.version\.textContent = `v\$\{loadedManifest\.version\}`/);
  assert.match(script, new RegExp(`SOURCE_VERSION = "${manifest.version}"`));
  assert.match(script, /loadedManifest\.version !== SOURCE_VERSION/);
  assert.match(script, /chrome\.runtime\.reload\(\)/);
  assert.equal(manifest.version, packageMetadata.version);
});

test("project code uses RetroArch-compatible GPLv3-or-later terms", async () => {
  const license = await text("LICENSE");

  assert.equal(packageMetadata.license, "GPL-3.0-or-later");
  assert.match(license, /either version 3 of the License, or \(at your option\)\s+any later version/);
  assert.match(license, /third-party works bundled with the extension/);
});

test("popup loads and labels all three RetroArch catalogs", async () => {
  const markup = await text("popup/popup.html");
  const script = await text("popup/popup.js");

  assert.match(markup, /shared\/retroarch-presets\.generated\.js/);
  assert.match(markup, /shared\/slang-presets\.generated\.js/);
  assert.match(markup, /shared\/cg-presets\.generated\.js/);
  assert.match(markup, /id="format-badge"/);
  assert.match(script, /glslp:\s*"GLSLP"/);
  assert.match(script, /slangp:\s*"Slang"/);
  assert.match(script, /cgp:\s*"Cg"/);
});

test("popup uses one searchable preset combobox and recovers stale YouTube tabs", async () => {
  const markup = await text("popup/popup.html");
  const script = await text("popup/popup.js");
  const styles = await text("popup/popup.css");

  assert.match(markup, /id="preset-search"[\s\S]*?type="search"[\s\S]*?role="combobox"/);
  assert.match(markup, /id="preset-options"[^>]*role="listbox"/);
  assert.match(markup, /id="preset"[^>]*hidden[^>]*aria-hidden="true"/);
  assert.match(markup, /id="search-count"/);
  assert.match(script, /function matchingPresets\(query\)/);
  assert.match(script, /function groupPresetChoices\(presets\)/);
  assert.match(script, /function presetSection\(preset\)/);
  assert.match(script, /function selectPreset\(presetId\)/);
  assert.match(script, /function toggleFavorite\(presetId\)/);
  assert.match(script, /choice\.title = preset\.optionLabel/);
  assert.match(script, /recentPresets:\s*\[\]/);
  assert.match(script, /favoritePresets:\s*\[\]/);
  assert.doesNotMatch(script, /MAX_COMBO_RESULTS|matches\.slice\(/);
  assert.match(script, /presetSearch\.addEventListener\("input"/);
  assert.match(script, /event\.key === "ArrowDown"/);
  assert.match(script, /aria-activedescendant/);
  assert.match(script, /tokens\.every\(\(token\) => haystack\.includes\(token\)\)/);
  assert.match(styles, /\.preset-group\s*\{/);
  assert.match(script, /function injectRuntime\(tabId\)/);
  assert.match(script, /chrome\.scripting\.insertCSS/);
  assert.match(script, /chrome\.scripting\.executeScript/);
  assert.match(script, /files:\s*CONTENT_SCRIPT_FILES/);
  assert.match(script, /Starting RetroTube on this tab/);
  assert.match(script, /const response = await sendSettings\(tab, settings, true\)/);
  assert.doesNotMatch(script, /chrome\.tabs\.reload\(tab\.id\)/);
  for (const file of manifest.content_scripts[0].js) {
    assert.ok(script.includes(`"${file}"`), `popup injection should include ${file}`);
  }
  for (const file of manifest.content_scripts[0].css) {
    assert.ok(script.includes(`"${file}"`), `popup injection should include ${file}`);
  }
  assert.match(script, /chrome\.action\.setIcon/);
  assert.match(script, /updateToolbarState\(controls\.enabled\.checked\)/);
});

test("RetroArch performance, timing, aspect-ratio, and player-stat controls are wired end to end", async () => {
  const markup = await text("popup/popup.html");
  const popupScript = await text("popup/popup.js");
  const contentScript = await text("content/content.js");
  const styles = await text("content/content.css");

  assert.match(markup, /id="output-height"/);
  assert.match(markup, /value="720">720p — Performance/);
  assert.match(markup, /id="show-fps"[^>]*type="checkbox"/);
  assert.match(markup, /id="show-performance"[^>]*type="checkbox"/);
  assert.match(markup, /id="audio-timing"[\s\S]*?min="-2000"[\s\S]*?max="2000"[\s\S]*?step="10"/);
  assert.match(markup, /id="aspect-ratio"/);
  assert.match(markup, /value="4:3">4:3 — Retro TV/);
  assert.match(markup, /id="aperture-warp"[^>]*type="range"/);
  assert.match(markup, /id="bezel-style"/);
  assert.match(markup, /id="bezel-auto-crop"[^>]*type="checkbox"/);
  assert.match(markup, /Koko's generated monitor frames/);
  assert.match(markup, /every 1084S variant/);
  assert.match(markup, /all bundled handheld overlays/);
  assert.match(popupScript, /outputHeight:\s*Number\(controls\.outputHeight\.value\)/);
  assert.match(popupScript, /showFps:\s*controls\.showFps\.checked/);
  assert.match(popupScript, /showPerformance:\s*controls\.showPerformance\.checked/);
  assert.match(popupScript, /audioTimingMs:\s*Number\(controls\.audioTiming\.value\)/);
  assert.match(popupScript, /aspectRatio:\s*controls\.aspectRatio\.value/);
  assert.match(popupScript, /apertureWarp:\s*Number\(controls\.apertureWarp\.value\)/);
  assert.match(popupScript, /bezelStyle:\s*controls\.bezelStyle\.value/);
  assert.match(popupScript, /bezelAutoCrop:\s*controls\.bezelAutoCrop\.checked/);
  assert.match(popupScript, /function populateBezelStyles\(\)/);
  assert.match(popupScript, /for \(const style of KOKO\.styles\)/);
  assert.match(popupScript, /document\.createElement\("optgroup"\)/);
  assert.match(contentScript, /outputHeight:\s*720/);
  assert.match(contentScript, /this\.settings\.outputHeight\s*\/\s*cssHeight/);
  assert.match(contentScript, /EXT_disjoint_timer_query_webgl2/);
  assert.match(contentScript, /`CPU \$\{cpuLoad\.toFixed\(0\)\}%`/);
  assert.match(contentScript, /`GPU \$\{gpuLoad === null \? "—"/);
  assert.match(contentScript, /context\.createMediaElementSource\(this\.video\)/);
  assert.match(contentScript, /context\.createDelay\(2\)/);
  assert.match(contentScript, /this\.videoDelayCanvas\.transferToImageBitmap\(\)/);
  assert.match(contentScript, /VIDEO_DELAY_MEMORY_BYTES/);
  assert.match(contentScript, /ASPECT_RATIOS\[this\.settings\.aspectRatio\]/);
  assert.match(contentScript, /apertureWarp:\s*0/);
  assert.match(contentScript, /bezelStyle:\s*"off"/);
  assert.match(contentScript, /bezelAutoCrop:\s*true/);
  assert.match(contentScript, /presentToTarget:\s*presentationEnabled/);
  assert.match(contentScript, /renderPresentation\(frame, viewport\)/);
  assert.match(contentScript, /renderKokoBezelPresentation\(frame, viewport\)/);
  assert.match(contentScript, /this\.settings\.apertureWarp \* 0\.0018/);
  assert.match(contentScript, /updateBezelCrop\(now\)/);
  assert.match(contentScript, /BEZEL_CROP_SAFETY_PIXELS = 4/);
  assert.match(contentScript, /BEZEL_CROP_STABLE_SAMPLES = 3/);
  assert.match(contentScript, /this\.bezelCropPendingSamples >= BEZEL_CROP_STABLE_SAMPLES/);
  assert.match(contentScript, /this\.bezelCrop = candidate;/);
  assert.match(contentScript, /bindVideoEvent\("loadeddata", \(\) => \{\s*this\.resetBezelCrop\(\)/);
  assert.doesNotMatch(contentScript, /current \+ \(next - current\) \* 0\.2/);
  assert.match(contentScript, /className\s*=\s*"retrotube-fps"/);
  assert.match(contentScript, /this\.updateFps\(now\)/);
  assert.match(styles, /\.retrotube-fps\s*\{/);
  assert.match(styles, /\.retrotube-fps\[hidden\]/);
});

test("reflective TV bezel uses Koko-AIO artwork and monitor-channel semantics", async () => {
  const shader = await text("content/shaders.js");
  const contentScript = await text("content/content.js");
  const bezelCatalog = await text("shared/koko-bezel-styles.js");

  assert.match(shader, /uniform float u_aperture_warp;/);
  assert.match(shader, /uniform vec4 u_content_crop;/);
  assert.match(shader, /dot\(centered, centered\) \* u_aperture_warp/);
  assert.match(shader, /uniform sampler2D u_koko_background;/);
  assert.match(shader, /uniform sampler2D u_koko_monitor;/);
  assert.match(shader, /KOKO_REFLECTION_PRE_FRAGMENT_SOURCE/);
  assert.match(shader, /KOKO_REFLECTION_BLUR_FRAGMENT_SOURCE/);
  assert.match(shader, /KOKO_LOW_FREQUENCY_FRAGMENT_SOURCE/);
  assert.match(shader, /KOKO_AMBIENT_FRAGMENT_SOURCE/);
  assert.match(shader, /uniform sampler2D u_low_frequency;/);
  assert.match(shader, /for \(int y = 0; y < 4; y \+= 1\)/);
  assert.match(shader, /vec2\( 0\.98078528,\s+0\.19509032\)/);
  assert.match(shader, /const float skipBorder = 0\.08;/);
  assert.match(shader, /for \(int index = 0; index < 8; index \+= 1\)/);
  assert.match(shader, /u_previous_ambient/);
  assert.match(shader, /u_ambient_steps/);
  assert.match(shader, /float cabinetLuminance = monitor\.r;/);
  assert.match(shader, /float cabinetSpecular = monitor\.g \* u_specular_strength;/);
  assert.match(shader, /u_roughness/);
  assert.match(shader, /kokoAmbientBezelMask/);
  assert.match(shader, /kokoLightOverImage/);
  assert.match(shader, /float artworkAlpha = u_style_mode > 0\.5 \? 1\.0 : background\.a;/);
  assert.match(shader, /float reflectionStrength = monitor\.b \* artworkAlpha;/);
  assert.match(shader, /u_background_image_enabled > 0\.5/);
  assert.match(shader, /float apertureVisible = smoothstep\(/);
  assert.match(shader, /\* contentVisible\s*\n\s*\* apertureVisible/);
  assert.match(shader, /vec2 warpInput = centered \/ \(1\.0 \+ u_aperture_warp\)/);
  assert.doesNotMatch(shader, /warped \*= 0\.90/);
  assert.match(bezelCatalog, /background_over\.png/);
  assert.match(bezelCatalog, /background_under\.png/);
  assert.match(bezelCatalog, /monitor_body_curved\.png/);
  assert.match(bezelCatalog, /monitor_body_straight\.png/);
  assert.match(bezelCatalog, /side_shade-helper\.png/);
  assert.match(bezelCatalog, /overlays\/gamegear\.jpg/);
  assert.match(bezelCatalog, /overlays\/psp-e1000\.jpg/);
  assert.match(contentScript, /async ensureKokoBezelTextures\(\)/);
  assert.match(contentScript, /Koko-AIO low-frequency light source/);
  assert.match(contentScript, /renderKokoLighting\(frame, viewport, style\)/);
  assert.match(contentScript, /textures\[style\.asset\]/);
  assert.match(contentScript, /KOKO_STYLE_MODES\[style\.mode\]/);
  assert.match(contentScript, /96,\s*\n\s*64,/);
  assert.match(contentScript, /renderKokoBezelPresentation\(frame, viewport\)/);
  assert.doesNotMatch(contentScript, /function buildTvMeshes\(/);
  assert.match(contentScript, /\|\| this\.settings\.bezelStyle !== "off"/);
  assert.match(contentScript, /const targetLastPass = captureLastPass \|\| presentToTarget;/);
  assert.match(contentScript, /return presentToTarget \? outputs\[lastPass\] : null;/);
});

test("Koko bezel catalog exposes every distinct bundled bezel and overlay style", async () => {
  const script = await text("shared/koko-bezel-styles.js");
  const context = vm.createContext({});
  vm.runInContext(script, context);
  const catalog = context.RetroTubeKokoBezelStyles;
  const styles = Array.from(catalog.styles);
  const ids = styles.map((style) => style.id);

  assert.equal(styles.length, 34);
  assert.equal(new Set(ids).size, styles.length);
  assert.deepEqual(
    [...new Set(styles.map((style) => style.group))],
    [
      "General",
      "Koko monitor frames",
      "Commodore 1084S",
      "Koko handheld overlays",
    ],
  );
  for (const id of [
    "monitor-dark-curved",
    "monitor-wide-straight",
    "monitor-shiny-curved",
    "monitor-backimage-straight",
    "monitor-ambilight-curved",
    "1084s-curved",
    "1084s-straight",
    "1084s-night",
    "1084s-wide",
    "1084s-night-wide",
    "gamegear",
    "gamegear-night",
    "gba",
    "gba-night",
    "gbc",
    "gbc-tall",
    "gbc-ips",
    "gbc-tall-ips",
    "gbm",
    "gbm-tall",
    "gbp",
    "gbp-tall",
    "lynx",
    "lynx-night",
    "psp-small",
    "psp-small-yflip",
    "psp-big",
    "psp-big-yflip",
  ]) {
    assert.ok(catalog.byId[id], `missing Koko bezel style ${id}`);
  }
  assert.equal(catalog.byId["monitor-dark-curved"].backgroundImageEnabled, false);
  assert.equal(catalog.byId["monitor-dark-curved"].reflectionStrength, 0.33);
  assert.equal(catalog.byId["monitor-dark-curved"].reflectionSharpness, -0.5);
  assert.equal(catalog.byId["monitor-dark-curved"].reflectionContrast, 0.85);
  assert.equal(catalog.byId["monitor-dark-curved"].diffusionStrength, 0.17);
  assert.equal(catalog.byId["monitor-dark-curved"].specularStrength, 0.35);
  assert.equal(catalog.byId["monitor-dark-curved"].roughness, 2);
  assert.equal(catalog.byId["monitor-wide-straight"].backgroundImageEnabled, false);
  assert.equal(catalog.byId["monitor-shiny-curved"].backgroundImageEnabled, true);
  assert.equal(catalog.byId["monitor-backimage-straight"].backgroundImageEnabled, true);
  assert.equal(catalog.byId["monitor-ambilight-curved"].asset, "background1084");
  assert.equal(catalog.byId["monitor-ambilight-curved"].mode, "photo");
  for (const asset of Object.values(catalog.assets)) {
    assert.ok((await text(asset)).length > 0, `${asset} should not be empty`);
  }
});

test("Cg pipelines bind split-stage uniforms and numbered alias samplers", async () => {
  const contentScript = await text("content/content.js");

  assert.ok(contentScript.includes("findUniforms(pass, name)"));
  assert.ok(contentScript.includes('const sizeOwner = name.endsWith("Size")'));
  assert.ok(contentScript.includes('leaf.replace(/\\d+$/, "") === "texture"'));
  assert.match(
    contentScript,
    /const uniforms = this\.findUniforms\(pass, name\);[\s\S]+for \(const uniform of uniforms\) \{[\s\S]+gl\.uniform1i\(uniform\.location, textureUnit\);/,
  );
  assert.match(
    contentScript,
    /setSize\(pass, name, resource\) \{[\s\S]+for \(const uniform of uniforms\) \{[\s\S]+this\.gl\.uniform4f\(uniform\.location/,
  );
  assert.match(contentScript, /checkError\(pass, phase\) \{\s*if \(this\.validated\) \{/);
  assert.match(contentScript, /this\.captureFeedback\(outputs, viewport\);\s*this\.validated = true;/);
  assert.match(contentScript, /pass\.uniformLookup \|\|= new Map\(\);/);
  assert.match(contentScript, /if \(pass\.uniformLookup\.has\(name\)\)/);
  assert.match(contentScript, /pass\.normalizedUniformFields \|\|=/);
  assert.match(
    contentScript,
    /if \(name\.endsWith\("Texture"\)\) \{[\s\S]*?this\.setSize\(pass, `\$\{owner\}InputSize`, resource\);/,
  );
  assert.doesNotMatch(
    contentScript,
    /setFloat\(pass, name, value\) \{[\s\S]*?could not bind parameter/,
  );
});

test("shared catalog exposes every built-in and bundled RetroArch preset", async () => {
  const context = vm.createContext({});
  vm.runInContext(await text("shared/retroarch-presets.generated.js"), context);
  vm.runInContext(await text("shared/slang-presets.generated.js"), context);
  vm.runInContext(await text("shared/cg-presets.generated.js"), context);
  vm.runInContext(await text("shared/presets.js"), context);
  const catalog = context.RetroTubePresetCatalog;
  const shaders = await text("content/shaders.js");

  for (const preset of catalog.BUILTIN_PRESETS) {
    assert.match(shaders, new RegExp(`(?:"${preset.id}"|${preset.id}):\\s*\\d`));
  }
  assert.equal(catalog.BUILTIN_PRESETS.length, 6);
  const expected = upstream.totals.presets + slangUpstream.totals.runnablePresets + cgUpstream.totals.presets;
  assert.equal(catalog.RETROARCH_PRESETS.length, expected);
  assert.equal(catalog.RETROARCH_PRESETS.length, 3757);
  assert.equal(new Set(catalog.RETROARCH_PRESETS.map(({ id }) => id)).size, expected);
  assert.equal(new Set(catalog.RETROARCH_PRESETS.map(({ path }) => path)).size, expected);
  assert.deepEqual(
    JSON.parse(JSON.stringify(Object.fromEntries(
      ["glslp", "slangp", "cgp"].map((format) => [
        format,
        catalog.RETROARCH_PRESETS.filter((preset) => preset.format === format).length,
      ]),
    ))),
    { glslp: 619, slangp: 2536, cgp: 602 },
  );
  for (const preset of catalog.RETROARCH_PRESETS) {
    assert.ok((await text(preset.path)).length > 0, `${preset.path} should exist`);
  }
});

test("checked-in conversion and browser audits cover every runnable preset", async () => {
  const glslAudit = JSON.parse(await text("presets/glsl-browser-audit.json"));
  const slangAudit = JSON.parse(await text("presets/slang-browser-audit.json"));
  const cgAudit = JSON.parse(await text("presets/cg-browser-audit.json"));
  const slangConversion = JSON.parse(await text("presets/slang-webgl/conversion-report.json"));
  const cgConversion = JSON.parse(await text("presets/cg-webgl/conversion-report.json"));

  for (const [inventory, audit, total] of [
    [upstream, glslAudit, upstream.totals.presets],
    [slangUpstream, slangAudit, slangUpstream.totals.runnablePresets],
    [cgUpstream, cgAudit, cgUpstream.totals.presets],
  ]) {
    assert.equal(audit.source, inventory.source);
    assert.equal(audit.commit, inventory.commit);
    assert.deepEqual(
      { total: audit.summary.total, active: audit.summary.active, failed: audit.summary.failed },
      { total, active: total, failed: 0 },
    );
    assert.deepEqual(
      inventory.verification,
      inventory === slangUpstream
        ? { convertedShaders: 1334, parsed: total, compiled: total, rendered: total }
        : { parsed: total, compiled: total, rendered: total },
    );
  }

  assert.deepEqual(
    slangConversion.summary,
    { presets: 2542, presetErrors: 6, referencedShaders: 1334, converted: 1334, failed: 0 },
  );
  assert.equal(slangConversion.summary.presetErrors, slangUpstream.totals.nonPresetFragments);
  assert.deepEqual(
    cgConversion.summary,
    { presets: 602, presetErrors: 0, referencedShaders: 470, converted: 470, failed: 0 },
  );
});

test("extension package contains no remotely hosted executable code", async () => {
  for (const file of [
    "popup/popup.html",
    "popup/popup.js",
    "content/content.js",
    "content/shaders.js",
    "content/retroarch.js",
    "shared/presets.js",
  ]) {
    const source = await text(file);
    assert.doesNotMatch(source, /<script[^>]+src=["']https?:/i);
    assert.doesNotMatch(source, /\beval\s*\(/);
    assert.doesNotMatch(source, /\bnew\s+Function\s*\(/);
  }
});

test("renderer output is opaque and does not crossfade the source frame", async () => {
  const shader = await text("content/shaders.js");
  const styles = await text("content/content.css");

  assert.doesNotMatch(shader, /mix\(original,\s*filtered/);
  assert.match(shader, /gl_FragColor\s*=\s*vec4\([^;]+,\s*1\.0\)/);
  assert.match(styles, /video\.retrotube-source-hidden\s*\{[^}]*opacity:\s*0\s*!important/s);
  assert.match(styles, /\.retrotube-canvas\s*\{[^}]*opacity:\s*1\s*!important/s);
});

test("GLSLP parser handles pass settings, quoted values, and parameters", async () => {
  const context = vm.createContext({});
  vm.runInContext(await text("content/retroarch.js"), context);
  const runtime = context.RetroTubeRetroArch;
  const parsed = runtime.parsePreset(`
    # comment
    // C++-style comment
    /* block
       comment */
    shaders = "2"
    shader0 = "first.glsl"
    scale_type0 = source
    scale0 = 2.0
    filter_linear0 = true # inline comments are legal
    shader1 = "second.glsl""
    cg_shader = "legacy.cg" // Cg presets also use C++ comments
    tolerated_without_equals "2.7"
  `);
  assert.equal(parsed.values.shaders, "2");
  assert.equal(parsed.values.shader0, "first.glsl");
  assert.equal(parsed.values.filter_linear0, "true");
  assert.equal(parsed.values.shader1, "second.glsl");
  assert.equal(parsed.values.cg_shader, "legacy.cg");
  assert.equal(parsed.values.tolerated_without_equals, "2.7");

  const parameters = runtime.parseParameters(`
    #pragma parameter GAIN "Image gain" 1.0 0.0 2.0 0.05
    #pragma parameter TITLE "Decorative title" 0 0 0.0.001 0.001
    #pragma parameter VERSIONED "Algorithm 1.2.3" 1 0 2 1
  `);
  assert.deepEqual(
    JSON.parse(JSON.stringify(parameters[0])),
    { id: "GAIN", label: "Image gain", default: 1, min: 0, max: 2, step: 0.05 },
  );
  assert.deepEqual(
    JSON.parse(JSON.stringify(parameters[1])),
    { id: "TITLE", label: "Decorative title", default: 0, min: 0, max: 0, step: 0.001 },
  );
  assert.equal(parameters[2].label, "Algorithm 1.2.3");
});

test("Slang presets preserve legacy floating-point framebuffer requests", async () => {
  const context = vm.createContext({});
  vm.runInContext(await text("content/retroarch.js"), context);
  const runtime = context.RetroTubeRetroArch;
  const preset = runtime.parsePreset(
    await text("presets/slang/presets/crt-royale-fast/crt-royale-fast-ntsc-rf-slotmask-nes.slangp"),
  );
  const ntscPass = await text("presets/slang/crt/shaders/guest/advanced/ntsc/ntsc-pass1.slang");

  assert.equal(preset.values.float_framebuffer1, "true");
  assert.equal(runtime.parseSlangFormat(ntscPass), null);
  assert.equal(
    runtime.resolveTargetFormat({
      targetFormat: runtime.parseSlangFormat(ntscPass),
      floatFramebuffer: preset.values.float_framebuffer1 === "true",
      srgbFramebuffer: false,
    }),
    "rgba16f",
  );
  assert.equal(
    runtime.resolveTargetFormat({
      targetFormat: "rgba8",
      floatFramebuffer: true,
      srgbFramebuffer: false,
    }),
    "rgba8",
  );
  assert.equal(
    runtime.parseSlangFormat("#pragma format R8G8B8A8_UNORM"),
    "rgba8",
  );
  assert.equal(
    runtime.parseSlangFormat("#pragma format R16G16B16A16_SFLOAT"),
    "rgba16f",
  );
});

test("RetroArch preprocessor produces separate WebGL shader stages", async () => {
  const context = vm.createContext({});
  vm.runInContext(await text("content/retroarch.js"), context);
  const source = `#version 110\n#pragma parameter GAIN "Gain" 1.0 0.0 2.0 0.1\nvoid main() {}`;
  const vertex = context.RetroTubeRetroArch.preprocessShader(source, "VERTEX");
  const fragment = context.RetroTubeRetroArch.preprocessShader(source, "FRAGMENT");
  assert.match(vertex, /^#define VERTEX\n#define PARAMETER_UNIFORM/);
  assert.match(fragment, /^#define FRAGMENT\n#define PARAMETER_UNIFORM/);
  assert.doesNotMatch(vertex, /#version 110|#pragma parameter/);

  const legacySource = `
    attribute vec4 VertexCoord;
    varying vec2 texCoord;
    uniform sampler2D Texture;
    void main() { gl_FragColor = texture2D(Texture, texCoord); }
  `;
  const vertexWebGL2 = context.RetroTubeRetroArch.preprocessShader(legacySource, "VERTEX", true);
  const fragmentWebGL2 = context.RetroTubeRetroArch.preprocessShader(legacySource, "FRAGMENT", true);
  assert.match(vertexWebGL2, /^#version 300 es\n#define VERTEX/);
  assert.match(vertexWebGL2, /\bin vec4 VertexCoord;/);
  assert.match(vertexWebGL2, /\bout vec2 texCoord;/);
  assert.match(fragmentWebGL2, /^#version 300 es\n#define FRAGMENT/);
  assert.match(fragmentWebGL2, /\bin vec2 texCoord;/);
  assert.match(fragmentWebGL2, /out vec4 RetroTubeFragColor;/);
  assert.match(fragmentWebGL2, /RetroTubeFragColor = texture\(Texture, texCoord\)/);
  assert.doesNotMatch(fragmentWebGL2, /\b(?:gl_FragColor|texture2D|varying)\b/);

  const declaredInputs = context.RetroTubeRetroArch.preprocessShader(`
    #if defined(VERTEX)
    #define COMPAT_ATTRIBUTE in
    COMPAT_ATTRIBUTE vec4 VertexCoord;
    COMPAT_ATTRIBUTE vec4 COLOR;
    COMPAT_ATTRIBUTE vec4 TexCoord;
    void main() {
      gl_Position = VertexCoord;
      vec4 inputs = COLOR + TexCoord;
    }
    #endif
  `, "VERTEX", true);
  assert.equal((declaredInputs.match(/(?:in|COMPAT_ATTRIBUTE) vec4 VertexCoord;/g) || []).length, 1);
  assert.equal((declaredInputs.match(/(?:in|COMPAT_ATTRIBUTE) vec4 COLOR;/g) || []).length, 1);
  assert.equal((declaredInputs.match(/(?:in|COMPAT_ATTRIBUTE) vec4 TexCoord;/g) || []).length, 1);

  const cgSource = `
    #define float2 vec2
    uniform int FrameCount;
    void main() {
      const int scl = 3;
      int i = 1;
      vec3 df[4];
      vec3 t = (7 * (df[1] + df[2]) - 3 * (df[0] + df[3])) / 16;
      vec2 offset = vec2(-i, 0);
      float phase = FrameCount * 4.0001;
      float field = mod(FrameCount, 2.0);
      vec2 legacy = float2(phase, field);
    }
  `;
  const cgWebGL2 = context.RetroTubeRetroArch.preprocessShader(cgSource, "FRAGMENT", true);
  assert.match(cgWebGL2, /#define float2 vec2/);
  assert.match(cgWebGL2, /7\.0 \* \(df\[1\] \+ df\[2\]\)/);
  assert.match(cgWebGL2, /vec2\(-float\(i\), 0\.0\)/);
  assert.match(cgWebGL2, /float\(FrameCount\) \* 4\.0001/);
  assert.match(cgWebGL2, /mod\(float\(FrameCount\), 2\.0\)/);
});

test("bundled two-pass preset retains its official pass graph", async () => {
  const preset = await text("presets/glsl/crt/crt-blurPi.glslp");
  assert.match(preset, /shaders\s*=\s*2/);
  assert.match(preset, /shader0\s*=\s*shaders\/crt-blurPi\.glsl/);
  assert.match(preset, /shader1\s*=\s*shaders\/crt-blurPiScanlines\.glsl/);
});
