setTimeout(async () => {
  const result = document.querySelector("#result");
  const listener = globalThis.__retroTubeRuntimeListeners[0];

  try {
    if (!listener) {
      throw new Error("Content-script message listener was not registered");
    }

    const query = new URLSearchParams(location.search);
    const requestedPreset = query.get("preset");
    const requestedFormat = query.get("format");
    const offset = Math.max(0, Number(query.get("offset")) || 0);
    const limit = Math.max(1, Number(query.get("limit")) || RetroTubePresetCatalog.RETROARCH_PRESETS.length);
    const catalog = requestedFormat
      ? RetroTubePresetCatalog.RETROARCH_PRESETS.filter(({ format }) => format === requestedFormat)
      : RetroTubePresetCatalog.RETROARCH_PRESETS;
    const selected = requestedPreset
      ? RetroTubePresetCatalog.RETROARCH_PRESETS.filter(({ id }) => id === requestedPreset)
      : catalog.slice(offset, offset + limit);
    if (!selected.length) {
      throw new Error("No matching presets were selected");
    }

    const results = [];
    for (const preset of selected) {
      try {
        const send = (message) => new Promise((resolve, reject) => {
          const timeout = setTimeout(() => reject(new Error("timed out")), 30000);
          listener(message, {}, (value) => {
            clearTimeout(timeout);
            resolve(value);
          });
        });
        let response = await send({
            type: "RETROTUBE_APPLY",
            settings: {
              enabled: true,
              preset: preset.id,
              intensity: 70,
              pixelSize: 3,
              inputHeight: 240,
              shaderParameters: {},
            },
          });
        if (response.status === "active") {
          await new Promise((resolve) => setTimeout(resolve, 120));
          response = await send({ type: "RETROTUBE_STATUS" });
        }

        results.push({
          id: preset.id,
          path: preset.path,
          status: response.status,
          engine: response.engine,
          message: response.message || "",
          parameters: response.parameters?.length || 0,
        });
      } catch (error) {
        results.push({
          id: preset.id,
          path: preset.path,
          status: "harness-error",
          message: error.message,
          parameters: 0,
        });
      }
    }

    const active = results.filter(({ status }) => status === "active").length;
    const report = {
      selected: selected.length,
      active,
      failed: selected.length - active,
      offset,
      results,
    };
    document.body.dataset.result = "complete";
    result.textContent = JSON.stringify(report);
  } catch (error) {
    document.body.dataset.result = "fail";
    result.textContent = JSON.stringify({ harnessError: error.message });
  }
}, 1200);
