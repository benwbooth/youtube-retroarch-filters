(() => {
  "use strict";

  const PRESET_IDS = Object.freeze({
    "crt-geom": 0,
    "crt-aperture": 1,
    scanlines: 2,
    "sharp-pixels": 3,
    "lcd-grid": 4,
    "game-boy": 5,
  });

  const VERTEX_SOURCE = `
    attribute vec2 a_position;
    varying vec2 v_uv;

    void main() {
      v_uv = a_position * 0.5 + 0.5;
      gl_Position = vec4(a_position, 0.0, 1.0);
    }
  `;

  const FRAGMENT_SOURCE = `
    precision highp float;

    uniform sampler2D u_video;
    uniform vec2 u_source_size;
    uniform vec2 u_output_size;
    uniform float u_intensity;
    uniform float u_pixel_size;
    uniform float u_time;
    uniform int u_preset;

    varying vec2 v_uv;

    const float PI = 3.14159265359;

    vec3 source(vec2 uv) {
      return texture2D(u_video, clamp(uv, 0.0, 1.0)).rgb;
    }

    vec2 curve(vec2 uv, float amount) {
      vec2 centered = uv * 2.0 - 1.0;
      centered *= 1.0 + dot(centered, centered) * amount;
      return centered * 0.5 + 0.5;
    }

    float inside(vec2 uv) {
      vec2 lower = step(vec2(0.0), uv);
      vec2 upper = step(uv, vec2(1.0));
      return lower.x * lower.y * upper.x * upper.y;
    }

    float scanline(vec2 uv, float strength) {
      float wave = 0.5 + 0.5 * sin(uv.y * u_source_size.y * PI);
      return mix(1.0, 0.66 + 0.34 * wave, strength);
    }

    vec3 apertureMask(float strength) {
      float column = mod(floor(gl_FragCoord.x), 3.0);
      vec3 triad;
      if (column < 1.0) {
        triad = vec3(1.0, 0.72, 0.72);
      } else if (column < 2.0) {
        triad = vec3(0.72, 1.0, 0.72);
      } else {
        triad = vec3(0.72, 0.72, 1.0);
      }
      return mix(vec3(1.0), triad, strength);
    }

    vec3 crtGeometry(vec2 uv) {
      float strength = clamp(u_intensity, 0.0, 1.0);
      vec2 warped = curve(uv, 0.075 * strength);
      float visible = inside(warped);
      vec2 chroma = vec2(1.35 * strength / u_source_size.x, 0.0);

      vec3 color = vec3(
        source(warped + chroma).r,
        source(warped).g,
        source(warped - chroma).b
      );

      vec2 bloomStep = 1.5 / u_source_size;
      vec3 bloom = source(warped + vec2(bloomStep.x, 0.0));
      bloom += source(warped - vec2(bloomStep.x, 0.0));
      bloom += source(warped + vec2(0.0, bloomStep.y));
      bloom += source(warped - vec2(0.0, bloomStep.y));
      color = mix(color, bloom * 0.25, 0.08 * strength);

      color *= scanline(warped, 0.82 * strength);
      color *= apertureMask(0.38 * strength);

      vec2 edge = warped * (1.0 - warped);
      float vignette = pow(clamp(16.0 * edge.x * edge.y, 0.0, 1.0), 0.16 * strength);
      color *= vignette * visible;
      color = pow(max(color, 0.0), vec3(mix(1.0, 0.94, strength)));
      return color;
    }

    vec3 crtAperture(vec2 uv) {
      float strength = clamp(u_intensity, 0.0, 1.0);
      vec2 chroma = vec2(0.85 * strength / u_source_size.x, 0.0);
      vec3 color = vec3(
        source(uv + chroma).r,
        source(uv).g,
        source(uv - chroma).b
      );
      color *= scanline(uv, 0.68 * strength);
      color *= apertureMask(0.56 * strength);

      vec2 edge = uv * (1.0 - uv);
      float vignette = pow(clamp(16.0 * edge.x * edge.y, 0.0, 1.0), 0.1 * strength);
      color *= mix(1.0, mix(0.82, 1.0, vignette), strength);
      return pow(max(color, 0.0), vec3(mix(1.0, 0.95, strength)));
    }

    vec3 simpleScanlines(vec2 uv) {
      vec3 color = source(uv);
      color *= scanline(uv, 0.92 * clamp(u_intensity, 0.0, 1.0));
      return color;
    }

    vec2 pixelUv(vec2 uv) {
      float strength = clamp(u_intensity, 0.0, 1.0);
      vec2 cell = vec2(mix(1.0, max(u_pixel_size, 1.0), strength));
      return (floor(uv * u_source_size / cell) + 0.5) * cell / u_source_size;
    }

    vec3 sharpPixels(vec2 uv) {
      vec3 color = source(pixelUv(uv));
      vec2 cellPosition = fract(uv * u_source_size / max(u_pixel_size, 1.0));
      vec2 edge = smoothstep(vec2(0.0), vec2(0.12), cellPosition);
      edge *= 1.0 - smoothstep(vec2(0.88), vec2(1.0), cellPosition);
      float grid = mix(0.91, 1.0, edge.x * edge.y);
      return color * mix(1.0, grid, clamp(u_intensity, 0.0, 1.0));
    }

    vec3 lcdGrid(vec2 uv) {
      vec2 snapped = pixelUv(uv);
      vec3 color = source(snapped);
      vec2 gridPosition = fract(uv * u_source_size / max(u_pixel_size, 1.0));
      float column = mod(floor(gl_FragCoord.x), 3.0);
      vec3 subpixel;
      if (column < 1.0) {
        subpixel = vec3(1.0, 0.62, 0.62);
      } else if (column < 2.0) {
        subpixel = vec3(0.62, 1.0, 0.62);
      } else {
        subpixel = vec3(0.62, 0.62, 1.0);
      }
      float horizontalGrid = smoothstep(0.04, 0.18, gridPosition.y)
        * (1.0 - smoothstep(0.82, 0.96, gridPosition.y));
      float strength = clamp(u_intensity, 0.0, 1.0);
      vec3 activeSubpixel = mix(vec3(1.0), subpixel, strength);
      float activeGrid = mix(1.0, mix(0.70, 1.0, horizontalGrid), strength);
      return color * activeSubpixel * activeGrid;
    }

    vec3 gameBoy(vec2 uv) {
      vec3 color = source(pixelUv(uv));
      float luminance = dot(color, vec3(0.299, 0.587, 0.114));
      vec3 shade;
      if (luminance < 0.22) {
        shade = vec3(0.059, 0.220, 0.059);
      } else if (luminance < 0.48) {
        shade = vec3(0.188, 0.384, 0.188);
      } else if (luminance < 0.74) {
        shade = vec3(0.545, 0.675, 0.059);
      } else {
        shade = vec3(0.608, 0.737, 0.059);
      }

      vec2 gridPosition = fract(uv * u_source_size / max(u_pixel_size, 1.0));
      vec2 inner = smoothstep(vec2(0.04), vec2(0.18), gridPosition);
      inner *= 1.0 - smoothstep(vec2(0.82), vec2(0.96), gridPosition);
      float grid = mix(0.78, 1.0, inner.x * inner.y);
      return shade * mix(1.0, grid, clamp(u_intensity, 0.0, 1.0));
    }

    void main() {
      vec3 filtered = source(v_uv);

      if (u_preset == 0) {
        filtered = crtGeometry(v_uv);
      } else if (u_preset == 1) {
        filtered = crtAperture(v_uv);
      } else if (u_preset == 2) {
        filtered = simpleScanlines(v_uv);
      } else if (u_preset == 3) {
        filtered = sharpPixels(v_uv);
      } else if (u_preset == 4) {
        filtered = lcdGrid(v_uv);
      } else if (u_preset == 5) {
        filtered = gameBoy(v_uv);
      }

      gl_FragColor = vec4(clamp(filtered, 0.0, 1.0), 1.0);
    }
  `;

  const VERTEX_SOURCE_WEBGL2 = `#version 300 es\n${VERTEX_SOURCE
    .replace(/\battribute\b/g, "in")
    .replace(/\bvarying\b/g, "out")}`;

  const FRAGMENT_SOURCE_WEBGL2 = `#version 300 es\n${FRAGMENT_SOURCE
    .replace(/\bvarying\b/g, "in")
    .replace(/\btexture2D\b/g, "texture")
    .replace(/\bgl_FragColor\b/g, "RetroTubeFragColor")
    .replace(/precision highp float;/, "precision highp float;\nout vec4 RetroTubeFragColor;")}`;

  const PRESENT_FRAGMENT_SOURCE = `
    precision highp float;

    uniform sampler2D u_frame;
    uniform vec2 u_output_size;
    uniform float u_aperture_warp;

    varying vec2 v_uv;

    void main() {
      vec2 centered = v_uv * 2.0 - 1.0;
      vec2 warped = centered * (1.0 + dot(centered, centered) * u_aperture_warp);
      vec2 uv = warped * 0.5 + 0.5;
      vec2 edge = min(uv, 1.0 - uv);
      float feather = 1.5 / max(min(u_output_size.x, u_output_size.y), 1.0);
      float visible = smoothstep(-feather, feather, min(edge.x, edge.y));
      vec3 color = texture2D(u_frame, clamp(uv, 0.0, 1.0)).rgb;
      gl_FragColor = vec4(color * visible, 1.0);
    }
  `;

  const PRESENT_FRAGMENT_SOURCE_WEBGL2 = `#version 300 es\n${PRESENT_FRAGMENT_SOURCE
    .replace(/\bvarying\b/g, "in")
    .replace(/\btexture2D\b/g, "texture")
    .replace(/\bgl_FragColor\b/g, "RetroTubeFragColor")
    .replace(/precision highp float;/, "precision highp float;\nout vec4 RetroTubeFragColor;")}`;

  globalThis.RetroTubeShaders = Object.freeze({
    PRESET_IDS,
    VERTEX_SOURCE,
    FRAGMENT_SOURCE,
    VERTEX_SOURCE_WEBGL2,
    FRAGMENT_SOURCE_WEBGL2,
    PRESENT_FRAGMENT_SOURCE,
    PRESENT_FRAGMENT_SOURCE_WEBGL2,
  });
})();
