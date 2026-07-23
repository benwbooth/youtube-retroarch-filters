# RetroArch shader compatibility

RetroTube 0.3.6 runs official RetroArch `.glslp`, `.slangp`, and `.cgp` presets through WebGL. Original preset and shader files remain in the bundled source snapshots; compatibility transformations happen in the loader or the reproducible offline conversion tools.

## Supported runtime features

| Feature | Status |
| --- | --- |
| GLSLP, Slang, and Cg presets | Supported |
| Single-pass and multi-pass chains | Supported, up to 64 passes |
| Shader includes and preset inheritance | Supported, including nested references |
| `#pragma parameter` and preset overrides | Supported and exposed in the popup |
| Source, viewport, and absolute pass scaling | Supported independently on each axis |
| Nearest/linear filtering, mipmaps, and wrap modes | Supported; `clamp_to_border` uses edge clamping because WebGL has no border sampler |
| External lookup images | Supported with per-texture filtering, mipmap, and wrap settings |
| Original, prior-pass, alias, and previous-frame textures | Supported |
| Slang pass feedback | Supported with persistent frame-to-frame textures |
| Frame count/direction and standard size uniforms | Supported |
| RGBA8, sRGB, RGB10_A2, R16F, RG16F, RGBA16F, RGBA32F, and R32UI targets | Supported when exposed by the GPU/browser |
| Virtual 224p, 240p, 480p, or native source frames | Supported |

Slang and Cg use WebGL 2. GLSLP also has a WebGL 1 path, although presets that require modern framebuffer formats rely on browser extensions or WebGL 2. Non-2D GLSL samplers are rejected with a concrete compatibility error rather than silently approximated.

## Source conversion

Slang shaders are compiled to SPIR-V with `glslangValidator`, converted to GLSL ES with SPIRV-Cross, and packaged under `presets/slang-webgl/`. Cg shaders are compiled with NVIDIA Cg Toolkit 3.1's `cgc` and packaged under `presets/cg-webgl/`. These tools are development dependencies in `flake.nix`; the browser never executes them.

The generated files are tied to the upstream commits recorded in:

- `presets/glsl-upstream.json`
- `presets/slang-upstream.json`
- `presets/cg-upstream.json`

The whole-catalog browser audits instantiate every preset, compile every pass, draw multiple frames, and check for WebGL errors. This verifies browser execution, not pixel-identical output against every RetroArch video driver and GPU.

## Video-source caveat

RetroArch normally receives an emulator's original framebuffer. YouTube usually provides a compressed, scaled video that may contain borders or overlays. The virtual-source setting downsamples that frame before the shader chain, but cannot reconstruct pixels removed by encoding or prior scaling. Browser GPU capabilities and maximum texture sizes can also limit especially large Mega Bezel configurations.
