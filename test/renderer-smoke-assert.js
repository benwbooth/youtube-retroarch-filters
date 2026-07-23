setTimeout(() => {
  const result = document.querySelector("#result");
  const video = document.querySelector("video");
  const canvas = document.querySelector(".retrotube-canvas");
  const passed = Boolean(
    canvas
    && !canvas.hidden
    && canvas.width > 0
    && canvas.height > 0
    && video.classList.contains("retrotube-source-hidden")
  );

  document.body.dataset.result = passed ? "pass" : "fail";
  result.textContent = passed ? "PASS" : "FAIL: renderer did not replace the video";
}, 1200);
