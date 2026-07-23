# RetroTube Shaders

RetroTube Shaders is a Chrome/Brave extension that applies real-time WebGL effects to YouTube videos. Version 0.3 bundles the complete official preset catalogs from Libretro's GLSL, Slang, and Cg shader repositories alongside six native effects. The popup displays the installed extension version next to the RetroTube title.

Everything used at runtime is packaged locally in this Manifest V3 extension. It has no runtime dependencies, remote scripts, or shader downloads.

## Included presets

- 619 runnable GLSLP presets from `libretro/glsl-shaders`
- 2,536 runnable Slang presets from `libretro/slang-shaders`
- 602 runnable Cg presets from `libretro/common-shaders`
- 6 built-in effects: CRT Geometry, CRT Aperture, Scanlines, Sharp Pixels, LCD Grid, and Game Boy

That is 3,757 official RetroArch presets in the menu. All 5,065 tracked Slang repository files are bundled; six additional `.slangp` files are shared parameter fragments rather than standalone presets, so they are intentionally not menu entries.

The snapshots and their exact upstream commits are recorded in `presets/*-upstream.json`. CRT Royale is available in both the Slang and Cg groups, together with Mega Bezel, handheld, NTSC/PAL, scaling, interpolation, VHS, border, and procedural collections.

The extension reads the original preset files, resolves inheritance and includes, builds their pass graphs, and exposes `#pragma parameter` controls. Slang is compiled offline through glslang and SPIRV-Cross. Cg is compiled offline with NVIDIA's original `cgc` compiler. Their generated WebGL stages are shipped with the source snapshots; no compilation occurs in the browser.

A virtual 224p, 240p, or 480p source can be selected so shaders receive dimensions resembling an emulator frame instead of an already-upscaled YouTube stream. Settings sync through Chrome, and the unfiltered video is restored immediately when the extension is disabled.

## Install it locally

1. Open `brave://extensions` in Brave or `chrome://extensions` in Chrome.
2. Turn on **Developer mode**.
3. Click **Load unpacked**.
4. Select this repository folder.
5. Open or reload a YouTube video, then choose a preset from the extension menu.

The extension only asks for storage access and only injects its renderer on `youtube.com` and `m.youtube.com`.

## Development

Enter the reproducible development shell and run the validation suite:

```sh
nix develop
npm test
```

Useful commands:

```sh
npm run audit:glslp
npm run audit:glslp-browser
npm run compile:slang
npm run audit:slang-browser
npm run compile:cg
npm run audit:cg-browser
```

The browser audits use `CHROME` to select a Chromium-family executable. For example:

```sh
CHROME=/etc/profiles/per-user/ben/bin/brave npm run audit:slang-browser -- --angle gl
```

Important files:

- `content/retroarch.js` parses presets, resolves shader resources, and prepares WebGL stages.
- `content/content.js` runs built-in and multi-pass RetroArch renderers and handles YouTube navigation, resizing, history, and feedback.
- `shared/*-presets.generated.js` contain the generated GLSLP, Slang, and Cg menu catalogs.
- `presets/{glsl,slang,cg}/` contain the attributed official source snapshots.
- `presets/{slang-webgl,cg-webgl}/` contain reproducibly generated WebGL stages.
- `tools/` contains the snapshot, conversion, and whole-catalog audit tools.
- `popup/` contains the extension menu and its dynamic version badge.

After changing a runtime file, click the reload button for RetroTube Shaders on the browser's extensions page, then reload the YouTube tab.

## RetroArch compatibility

The runtime supports up to 64 passes, source/viewport/absolute scaling, preset inheritance, nested includes, parameters, filtering, wrapping, mipmaps, external lookup textures, pass aliases, previous-pass resources, frame history, feedback, sRGB targets, and the floating-point/integer formats used by the bundled collections. Slang and Cg require WebGL 2; GLSLP can also use WebGL 1.

See [the compatibility notes](docs/glslp-compatibility.md) for details and platform caveats. Browser audit reports are stored under `presets/*-browser-audit.json`.

RetroArch normally receives an emulator's original framebuffer. YouTube supplies a compressed, often already-scaled video, so the same preset can look different here. The virtual-source setting cannot reconstruct detail removed before playback. Protected or cross-origin streams may also refuse WebGL texture access; when that happens, RetroTube reports the problem and restores the original video. Audio is never captured or modified.

RetroTube Shaders is not affiliated with RetroArch, Libretro, YouTube, or NVIDIA.
