# Third-party shaders

The files under `presets/glsl/`, `presets/slang/`, and `presets/cg/` are
tracked-file snapshots from Libretro's official
[GLSL](https://github.com/libretro/glsl-shaders),
[Slang](https://github.com/libretro/slang-shaders), and
[Cg/common](https://github.com/libretro/common-shaders) shader repositories.
Their exact upstream revisions and generated inventories are recorded in
`presets/*-upstream.json`. Line endings may be normalized, and generated
WebGL stages are included under `presets/slang-webgl/` and
`presets/cg-webgl/`.

These collections contain separately authored works under multiple licenses,
including GPL, MIT, BSD, Creative Commons, and public-domain terms. Their
license files, source headers, copyright notices, attribution requirements,
and other upstream terms are preserved and remain in effect. RetroTube
Shaders' GPL-3.0-or-later license does not replace those terms.

Before redistributing a package containing every preset, review the preserved
per-file and per-directory terms. In particular, some shader sources carry
Creative Commons NonCommercial terms that require separate consideration for
commercial distribution channels.
