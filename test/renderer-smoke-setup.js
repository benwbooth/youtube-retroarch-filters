(() => {
  "use strict";

  const settings = {
    enabled: true,
    preset: "crt-geom",
    intensity: 70,
    pixelSize: 3,
  };
  const noOpEvent = { addListener() {} };

  globalThis.chrome = {
    runtime: { onMessage: noOpEvent },
    storage: {
      onChanged: noOpEvent,
      sync: {
        get(_defaults, callback) {
          callback({ settings });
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
    const hue = frame % 360;
    context.fillStyle = `hsl(${hue} 80% 45%)`;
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
