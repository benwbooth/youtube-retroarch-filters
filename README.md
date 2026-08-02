# RetroTube Shaders

RetroTube Shaders is a Chrome/Brave extension that applies real-time WebGL effects to YouTube videos. It bundles the complete official preset catalogs from Libretro's GLSL, Slang, and Cg shader repositories alongside six native effects. The popup displays the installed extension version next to the RetroTube title.

Everything used at runtime is packaged locally in this Manifest V3 extension. It has no runtime dependencies, remote scripts, or shader downloads.

Opening the toolbar popup grants temporary access to the active tab. If a YouTube tab was already open when RetroTube was installed, reloaded, or updated, enabling the extension injects the packaged renderer into that tab immediately; a page reload is not required.

## Included presets

- 619 runnable GLSLP presets from `libretro/glsl-shaders`
- 2,536 runnable Slang presets from `libretro/slang-shaders`
- 602 runnable Cg presets from `libretro/common-shaders`
- 6 built-in effects: CRT Geometry, CRT Aperture, Scanlines, Sharp Pixels, LCD Grid, and Game Boy

That is 3,757 official RetroArch presets in the menu. All 5,065 tracked Slang repository files are bundled; six additional `.slangp` files are shared parameter fragments rather than standalone presets, so they are intentionally not menu entries.

The popup's preset control is a single searchable combo box that filters incrementally by shader name, format, category, ID, or path. Every previously used shader is kept in newest-first order and matching recent shaders remain ahead of unused results while filtering. The star beside any result adds it to a persistent Favorites section above the recent history. Use the arrow keys and Enter, or click a result, to choose a shader. If an extension update left an already-open YouTube tab without the current renderer, choosing a shader refreshes that tab once and retries automatically.

The snapshots and their exact upstream commits are recorded in `presets/*-upstream.json`. CRT Royale is available in the Slang, GLSL, and Cg groups, together with Mega Bezel, handheld, NTSC/PAL, scaling, interpolation, VHS, border, and procedural collections. Each search result includes its shader format so similarly named variants are unambiguous.

The extension reads the original preset files, resolves inheritance and includes, builds their pass graphs, and exposes `#pragma parameter` controls. Slang is compiled offline through glslang and SPIRV-Cross. Cg is compiled offline with NVIDIA's original `cgc` compiler. Their generated WebGL stages are shipped with the source snapshots; no compilation occurs in the browser.

A virtual 224p, 240p, or 480p source can be selected so shaders receive dimensions resembling an emulator frame instead of an already-upscaled YouTube stream. Multi-pass RetroArch presets render at 720p by default to limit GPU load; the popup also offers 1080p and native-display output. Display-aspect correction supports the source ratio, 4:3, 16:9, 8:7, and 1:1 without cropping. Bezel mode detects centered solid-color capture borders by default. It waits for three stable samples, preserves a safety margin, and locks one crop for the video instead of resizing as scenes change; disable **Detect and crop video borders** to preserve the complete encoded frame. Audio timing can be shifted up to two seconds earlier or later in 10 ms steps: earlier settings buffer filtered video for Bluetooth compensation, while later settings delay audio through Web Audio. An optional aperture-warp control barrel-curves the final picture without changing or cropping the selected preset's own aperture.

The TV-bezel selector contains 33 Koko-AIO designs: 10 generated monitor-frame variants, all 5 photographed Commodore 1084S variants, and all 18 bundled handheld overlays for Game Gear, Game Boy Advance, Game Boy Color, Game Boy/DMG, Game Boy Pocket, Atari Lynx, and PSP E1000. The selector groups those families separately. Dark and Wide monitor frames use Koko's plain ambient background; its diamond-plate artwork is limited to the two explicitly named diamond-plate styles. Handheld artwork uses Koko's original image-aspect, background zoom/shift, content aspect, content zoom, and content-offset values so the filtered picture sits in the photographed screen opening.

The lightweight compositor ports Koko's two reflection-blur passes, low-frequency mip-style light sampling, 96×64 temporal ambient-light pass, eight virtual LEDs per screen edge, scene-change response, directional side shading, corner reflection falloff, and monitor LUT channel semantics. Reflection sharpness, diffusion, roughness, specularity, and ambient spill use the values from each corresponding Koko preset. The bezel lighting therefore follows the filtered colors along each screen edge rather than applying one average-colored glow. Optional upper-right statistics report FPS plus RetroTube's measured CPU and GPU render load. Settings sync through Chrome, and the unfiltered video is restored immediately when the extension is disabled.

## Install manually

RetroTube Shaders is installed as an unpacked extension. Chrome and Brave
cannot load the downloaded ZIP directly; extract it first and keep the
extracted folder somewhere permanent.

### Download and install

1. Open the
   [RetroTube Shaders GitHub repository](https://github.com/benwbooth/retrotube-shaders).
2. Click the green **Code** button, then click **Download ZIP**.
3. Extract `retrotube-shaders-main.zip`. Do not move or delete the
   extracted folder after installation.
4. Open `brave://extensions` in Brave or `chrome://extensions` in Chrome.
5. Enable **Developer mode** in the upper-right corner.
6. Click **Load unpacked**.
7. Select the extracted `retrotube-shaders-main` folder—the folder
   that directly contains `manifest.json`.
8. Pin **RetroTube Shaders** from the browser's Extensions menu if you want
   its CRT icon to remain visible on the toolbar.
9. Open a YouTube video, click the RetroTube icon, enable the
   extension, and choose a shader.

If the browser reports that it cannot find or parse the manifest, the wrong
folder was selected. Choose the inner folder containing `manifest.json`, not
the ZIP file or its parent directory.

### Update an existing installation

The easiest update method for Git users is to keep the repository in the same
location:

```sh
git clone https://github.com/benwbooth/retrotube-shaders.git
cd retrotube-shaders
git pull
```

After downloading an update:

1. Keep the extension at the same filesystem path so its unpacked-extension
   identity and saved settings remain stable.
2. Open `brave://extensions` or `chrome://extensions`.
3. Click the reload button on the **RetroTube Shaders** card.
4. Open the RetroTube popup on any already-open YouTube tab so the updated
   renderer can start there.

When updating without Git, extract the new download and replace the contents
of the existing extension folder while keeping that folder's path unchanged.

### Troubleshooting

- **RetroTube was updated while YouTube was open:** open the toolbar popup and
  enable RetroTube or change a setting. The packaged renderer is injected into
  the active tab without reloading the video.
- **A shader is active but the picture is black:** reload RetroTube on the
  extensions page, then reload YouTube. If it persists, select a different
  preset and report the exact preset name.
- **Playback is slow or the computer gets loud:** select 720p output or a
  preset containing `fast`; CRT Royale and Mega Bezel presets can use many GPU
  passes.
- **Chrome warns about Developer mode:** this is expected for manually loaded
  unpacked extensions.

The extension asks for storage access plus temporary access to the active tab
when its toolbar button is clicked. It only injects its renderer on
`youtube.com` and `m.youtube.com`. Everything used at runtime is included in
the downloaded folder.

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
npm run audit:popup-browser
npm run audit:youtube-browser
npm run compile:slang
npm run audit:slang-browser
npm run compile:cg
npm run audit:cg-browser
```

The browser audits use `CHROME` to select a Chromium-family executable. The YouTube audit runs the unpacked extension on a real watch page and captures original and filtered frames. For example:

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
- `assets/icons/` contains the transparent CRT/play extension icon master and browser sizes.
- `popup/` contains the extension menu and its dynamic version badge.

After changing a runtime file, click the reload button for RetroTube Shaders on the browser's extensions page, then open its popup on the YouTube tab.

## RetroArch compatibility

The runtime supports up to 64 passes, source/viewport/absolute scaling, preset inheritance, nested includes, parameters, filtering, wrapping, mipmaps, external lookup textures, pass aliases, previous-pass resources, frame history, feedback, sRGB targets, and the floating-point/integer formats used by the bundled collections. Slang and Cg require WebGL 2; GLSLP can also use WebGL 1.

See [the compatibility notes](docs/glslp-compatibility.md) for details and platform caveats. Browser audit reports are stored under `presets/*-browser-audit.json`.

RetroArch normally receives an emulator's original framebuffer. YouTube supplies a compressed, often already-scaled video, so the same preset can look different here. The virtual-source setting cannot reconstruct detail removed before playback. Protected or cross-origin streams may also refuse WebGL texture access; when that happens, RetroTube reports the problem and restores the original video. Audio is never captured or modified.

Complex presets can be expensive: the Cg CRT Royale NTSC 256px Composite preset runs fourteen passes, while Mega Bezel presets can be heavier still. Start with the 720p output setting or choose a preset whose name includes `fast` if playback drops frames or the GPU fans become noticeable. Native output renders up to the display's pixel density and is intentionally the most demanding option.

The CPU/GPU overlay measures RetroTube's own rendering workload, not whole-system utilization. CPU load is the fraction of one browser main thread spent rendering; GPU load is estimated from WebGL timer queries and displays `—` when the browser or graphics driver does not expose them.

Large “audio earlier” offsets require a rolling video buffer. RetroTube caps that buffer at 128 MiB and automatically reduces its internal source resolution when necessary; the selected shader still renders at the configured output quality.

RetroTube Shaders is not affiliated with RetroArch, Libretro, YouTube, or NVIDIA.

## License

The original RetroTube Shaders extension code is licensed under the
[GNU General Public License version 3 or later](LICENSE), matching
RetroArch's GPLv3-or-later terms.

The bundled Libretro shader snapshots are separately authored works under
multiple licenses. Their preserved license files, source headers, copyright
notices, and attribution requirements remain in effect; see
[the third-party notice](third_party/README.md).
