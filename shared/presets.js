(() => {
  "use strict";

  const BUILTIN_PRESETS = Object.freeze([
    { id: "crt-geom", label: "CRT Geometry" },
    { id: "crt-aperture", label: "CRT Aperture" },
    { id: "scanlines", label: "Scanlines" },
    { id: "sharp-pixels", label: "Sharp Pixels" },
    { id: "lcd-grid", label: "LCD Grid" },
    { id: "game-boy", label: "Game Boy" },
  ]);

  const RETROARCH_PRESETS = Object.freeze([
    ...(globalThis.RetroTubeGeneratedGLSLPresets || []),
    ...(globalThis.RetroTubeGeneratedSlangPresets || []),
    ...(globalThis.RetroTubeGeneratedCgPresets || []),
  ]);
  if (!RETROARCH_PRESETS.length) {
    throw new Error("The generated RetroArch preset catalogs are missing");
  }

  const builtinIds = new Set(BUILTIN_PRESETS.map(({ id }) => id));
  const retroArchById = Object.freeze(Object.fromEntries(
    RETROARCH_PRESETS.map((preset) => [preset.id, preset]),
  ));

  globalThis.RetroTubePresetCatalog = Object.freeze({
    BUILTIN_PRESETS,
    RETROARCH_PRESETS,
    isBuiltin(id) {
      return builtinIds.has(id);
    },
    getRetroArch(id) {
      return retroArchById[id] || null;
    },
  });
})();
