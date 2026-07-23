(() => {
  "use strict";

  const result = document.querySelector("#result");
  const canvas = document.querySelector("#canvas");

  try {
    const gl = canvas.getContext("webgl2") || canvas.getContext("webgl");
    if (!gl) {
      throw new Error("WebGL is unavailable");
    }

    const compile = (type, source) => {
      const shader = gl.createShader(type);
      gl.shaderSource(shader, source);
      gl.compileShader(shader);
      if (!gl.getShaderParameter(shader, gl.COMPILE_STATUS)) {
        throw new Error(gl.getShaderInfoLog(shader));
      }
      return shader;
    };

    const program = gl.createProgram();
    const webgl2 = /^WebGL 2\b/.test(gl.getParameter(gl.VERSION));
    gl.attachShader(program, compile(
      gl.VERTEX_SHADER,
      webgl2 ? RetroTubeShaders.VERTEX_SOURCE_WEBGL2 : RetroTubeShaders.VERTEX_SOURCE,
    ));
    gl.attachShader(program, compile(
      gl.FRAGMENT_SHADER,
      webgl2 ? RetroTubeShaders.FRAGMENT_SOURCE_WEBGL2 : RetroTubeShaders.FRAGMENT_SOURCE,
    ));
    gl.linkProgram(program);

    if (!gl.getProgramParameter(program, gl.LINK_STATUS)) {
      throw new Error(gl.getProgramInfoLog(program));
    }

    document.body.dataset.result = "pass";
    result.textContent = "PASS";
  } catch (error) {
    document.body.dataset.result = "fail";
    result.textContent = `FAIL: ${error.message}`;
  }
})();
