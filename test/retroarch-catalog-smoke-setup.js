(() => {
  "use strict";

  const initialSettings = {
    enabled: true,
    preset: "crt-geom",
    intensity: 70,
    pixelSize: 3,
    inputHeight: 240,
    shaderParameters: {},
  };
  const runtimeListeners = [];

  globalThis.__retroTubeRuntimeListeners = runtimeListeners;
  globalThis.chrome = {
    runtime: {
      getURL(path) {
        return new URL(`../${path}`, location.href).href;
      },
      onMessage: {
        addListener(listener) {
          runtimeListeners.push(listener);
        },
      },
    },
    storage: {
      onChanged: { addListener() {} },
      sync: {
        get(_defaults, callback) {
          callback({ settings: initialSettings });
        },
      },
    },
  };

  const source = document.createElement("canvas");
  source.width = 320;
  source.height = 180;
  const context = source.getContext("2d");
  const video = document.querySelector("video");
  let frame = 0;

  function draw() {
    context.fillStyle = `hsl(${frame % 360} 80% 45%)`;
    context.fillRect(0, 0, source.width, source.height);
    context.fillStyle = "white";
    context.fillRect((frame * 3) % source.width, 40, 48, 48);
    frame += 1;
  }

  draw();
  setInterval(draw, 33);
  video.srcObject = source.captureStream(30);
  video.play();
})();
