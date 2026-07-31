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
      float feather = 1.5 / max(min(u_output_size.x, u_output_size.y), 1.0);
      vec2 centered = v_uv * 2.0 - 1.0;
      vec2 warped = centered * (1.0 + dot(centered, centered) * u_aperture_warp);
      vec2 uv = warped * 0.5 + 0.5;
      vec2 edge = min(uv, 1.0 - uv);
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

  // These passes adapt Koko-AIO's upstream reflection_blur_pre,
  // reflection_blur, ambi_temporal_pass, and final_pass algorithms to the
  // already-filtered RetroTube frame. Koko's defaults use an eight-direction
  // reflection blur and eight virtual LEDs per screen edge.
  const KOKO_LOW_FREQUENCY_FRAGMENT_SOURCE = `
    precision highp float;

    uniform sampler2D u_frame;
    uniform vec2 u_input_size;
    uniform vec4 u_content_crop;

    varying vec2 v_uv;

    vec3 kokoSampleFrame(vec2 uv) {
      vec2 cropped = mix(
        u_content_crop.xy,
        u_content_crop.zw,
        clamp(uv, 0.0, 1.0)
      );
      return texture2D(u_frame, cropped).rgb;
    }

    void main() {
      // Koko obtains the reflection diffusion and LED colors from a high
      // texture LOD. Build an equivalent low-frequency source once so both
      // downstream passes get a smooth 64-pixel footprint without repeating
      // a large sampling kernel for every bezel pixel.
      vec3 color = vec3(0.0);
      for (int y = 0; y < 4; y += 1) {
        for (int x = 0; x < 4; x += 1) {
          vec2 offset = (
            vec2(float(x), float(y)) - vec2(1.5)
          ) * 16.0 / max(u_input_size, vec2(1.0));
          color += kokoSampleFrame(v_uv + offset);
        }
      }
      gl_FragColor = vec4(color * 0.0625, 1.0);
    }
  `;

  const KOKO_REFLECTION_PRE_FRAGMENT_SOURCE = `
    precision highp float;

    uniform sampler2D u_frame;
    uniform vec2 u_output_size;
    uniform vec4 u_content_crop;
    uniform float u_reflection_sharpness;

    varying vec2 v_uv;

    vec3 kokoSampleFrame(vec2 uv) {
      vec2 cropped = mix(
        u_content_crop.xy,
        u_content_crop.zw,
        clamp(uv, 0.0, 1.0)
      );
      return texture2D(u_frame, cropped).rgb;
    }

    vec3 kokoRadialBlur(vec2 uv, float radiusPixels) {
      vec2 radius = vec2(radiusPixels) / max(u_output_size, vec2(1.0));
      vec3 color = vec3(0.0);
      color += kokoSampleFrame(uv + vec2( radius.x, 0.0));
      color += kokoSampleFrame(uv + vec2(-radius.x, 0.0));
      color += kokoSampleFrame(uv + vec2(0.0,  radius.y));
      color += kokoSampleFrame(uv + vec2(0.0, -radius.y));
      color += kokoSampleFrame(uv + radius * 0.70710678);
      color += kokoSampleFrame(uv - radius * 0.70710678);
      color += kokoSampleFrame(
        uv + vec2(radius.x, -radius.y) * 0.70710678
      );
      color += kokoSampleFrame(
        uv + vec2(-radius.x, radius.y) * 0.70710678
      );
      return color * 0.125;
    }

    void main() {
      const float skipBorder = 0.08;
      if (
        v_uv.x > skipBorder
        && v_uv.x < 1.0 - skipBorder
        && v_uv.y > skipBorder
        && v_uv.y < 1.0 - skipBorder
      ) {
        gl_FragColor = vec4(0.0);
        return;
      }

      // Koko BEZEL_RFL_ZOOM defaults to 0.05 and is multiplied by 0.1
      // before this pass.
      vec2 coords = (v_uv - 0.5) * 1.005 + 0.5;
      vec2 shadeCoords = 0.5 + (v_uv - 0.5) / 1.05;
      vec2 gradients = 1.0 - smoothstep(
        vec2(0.35),
        vec2(0.5),
        abs(shadeCoords - 0.5)
      );
      float sharpToBlur = clamp(
        gradients.x * gradients.y * 2.5
          - 0.5
          - u_reflection_sharpness,
        0.0,
        1.0
      );
      gl_FragColor = vec4(
        kokoRadialBlur(coords, sharpToBlur * 2.0),
        sharpToBlur
      );
    }
  `;

  const KOKO_REFLECTION_BLUR_FRAGMENT_SOURCE = `
    precision highp float;

    uniform sampler2D u_preblur;
    uniform sampler2D u_low_frequency;
    uniform sampler2D u_sideshade;
    uniform vec2 u_output_size;
    uniform float u_reflection_strength;
    uniform float u_diffusion_strength;
    uniform float u_corner_dark;
    uniform float u_reflection_contrast;
    uniform float u_reflection_no_fadeout;

    varying vec2 v_uv;

    vec4 kokoPreblur(vec2 uv) {
      vec2 repeated = mod(uv, 2.0);
      vec2 mirrored = 1.0 - abs(repeated - 1.0);
      return texture2D(u_preblur, mirrored);
    }

    vec3 kokoRadialBlur(vec2 uv, float radiusPixels) {
      vec2 radius = vec2(radiusPixels) / max(u_output_size, vec2(1.0));
      vec3 color = vec3(0.0);
      // Koko offsets the second eight-direction bloom by pi/16.
      color += kokoPreblur(uv + radius * vec2( 0.98078528,  0.19509032)).rgb;
      color += kokoPreblur(uv + radius * vec2( 0.55557023,  0.83146961)).rgb;
      color += kokoPreblur(uv + radius * vec2(-0.19509032,  0.98078528)).rgb;
      color += kokoPreblur(uv + radius * vec2(-0.83146961,  0.55557023)).rgb;
      color += kokoPreblur(uv + radius * vec2(-0.98078528, -0.19509032)).rgb;
      color += kokoPreblur(uv + radius * vec2(-0.55557023, -0.83146961)).rgb;
      color += kokoPreblur(uv + radius * vec2( 0.19509032, -0.98078528)).rgb;
      color += kokoPreblur(uv + radius * vec2( 0.83146961, -0.55557023)).rgb;
      return color * 0.125;
    }

    vec3 kokoDiffuseFrame(vec2 uv) {
      return texture2D(u_low_frequency, clamp(uv, 0.0, 1.0)).rgb;
    }

    void main() {
      // Koko reserves 20% of this buffer for the mirrored reflection.
      vec2 coords = 0.5 + (v_uv - 0.5) / 0.8;
      const float skipBorder = 0.08;
      if (
        coords.x > skipBorder
        && coords.x < 1.0 - skipBorder
        && coords.y > skipBorder
        && coords.y < 1.0 - skipBorder
      ) {
        gl_FragColor = vec4(0.0, 0.0, 0.0, 0.5);
        return;
      }

      float sharpToBlur = kokoPreblur(coords).a;
      vec2 cornerGradient = smoothstep(
        vec2(0.329),
        vec2(0.4145),
        abs(v_uv - 0.5)
      );
      float cornerBlur = cornerGradient.x * cornerGradient.y * 0.54;
      float blurRadius = max(max(cornerBlur, sharpToBlur) * 3.5, 1.0);
      vec3 reflection = kokoRadialBlur(coords, blurRadius)
        * u_reflection_strength;

      // Koko adds a low-LOD copy of the current frame at strength 0.2.
      reflection += pow(
        max(kokoDiffuseFrame(coords), vec3(0.0)),
        vec3(2.0)
      ) * u_diffusion_strength;
      reflection = sqrt(max(reflection, vec3(0.0)));

      // BEZEL_RFL_FADEOUT_START=0.90 and
      // BEZEL_LIGHT_NO_FADEOUT=0.5.
      vec2 fade = clamp(
        (
          abs(v_uv - 0.5)
          - vec2(u_reflection_no_fadeout)
        ) / min(
          vec2(0.4 - u_reflection_no_fadeout),
          vec2(-0.0001)
        ),
        0.0,
        1.0
      );
      reflection *= fade.x * fade.y;

      // Preserve Koko's directional inner-shadow channel. RGBA8 cannot hold
      // its negative values, so encode zero as 0.5 for the final pass.
      vec2 sideUv = vec2(
        0.5 + (v_uv.x - 0.5) * 0.965,
        v_uv.y
      );
      vec3 sideLut = texture2D(u_sideshade, sideUv).rgb;
      vec3 sideShades = vec3(0.08, -0.16, -0.44)
        * max(u_reflection_contrast, 0.0);
      if (u_reflection_contrast < 0.0) {
        sideShades += vec3(abs(u_reflection_contrast) * 0.1);
      }
      float sideShade = dot(sideLut, sideShades);

      vec2 darkCornerGradient = smoothstep(
        vec2(0.28625),
        vec2(0.393125),
        abs(v_uv - 0.5)
      );
      float cornerDark = 1.0
        - darkCornerGradient.x
        * darkCornerGradient.y
        * u_corner_dark;
      gl_FragColor = vec4(
        reflection * cornerDark,
        clamp(sideShade + 0.5, 0.0, 1.0)
      );
    }
  `;

  const KOKO_AMBIENT_FRAGMENT_SOURCE = `
    precision highp float;

    uniform sampler2D u_low_frequency;
    uniform sampler2D u_previous_ambient;
    uniform vec2 u_output_size;
    uniform float u_frame_aspect;
    uniform float u_style_mode;
    uniform float u_background_zoom;
    uniform vec2 u_background_offset;
    uniform vec2 u_screen_min;
    uniform vec2 u_screen_max;
    uniform float u_content_aspect;
    uniform float u_content_zoom;
    uniform vec2 u_content_offset;
    uniform float u_ambient_enabled;
    uniform float u_ambient_steps;
    uniform float u_ambient_falloff;
    uniform float u_ambient_power;
    uniform float u_ambient_gamma;
    uniform float u_ambient_stretch;
    uniform float u_ambient_led_offset;

    varying vec2 v_uv;

    const float KOKO_BACKGROUND_ASPECT = 1.7777777778;
    vec3 kokoSampleFrame(vec2 uv) {
      return texture2D(
        u_low_frequency,
        clamp(uv, 0.0, 1.0)
      ).rgb;
    }

    vec2 kokoBackgroundUv(vec2 uv) {
      float outputAspect = u_output_size.x / max(u_output_size.y, 1.0);
      vec2 mapped = uv;
      if (u_style_mode < 0.5 && outputAspect < KOKO_BACKGROUND_ASPECT) {
        float visibleWidth = outputAspect / KOKO_BACKGROUND_ASPECT;
        mapped.x = 0.5 + (uv.x - 0.5) * visibleWidth;
      } else if (u_style_mode < 0.5) {
        float visibleHeight = KOKO_BACKGROUND_ASPECT / outputAspect;
        mapped.y = 0.5 + (uv.y - 0.5) * visibleHeight;
      }
      return 0.5 + (
        mapped + u_background_offset - 0.5
      ) / max(u_background_zoom, 0.001);
    }

    vec2 kokoContentUv(vec2 uv) {
      float outputAspect = u_output_size.x / max(u_output_size.y, 1.0);
      float contentAspect = u_content_aspect > 0.0
        ? u_content_aspect
        : u_frame_aspect;
      vec2 topOriginUv = vec2(uv.x, 1.0 - uv.y);
      vec2 scale = vec2(1.0);
      if (outputAspect > contentAspect) {
        scale.x = outputAspect / contentAspect;
      } else {
        scale.y = contentAspect / outputAspect;
      }
      vec2 mapped = topOriginUv * scale - (0.5 * scale - 0.5);
      vec2 contentUv = 0.5 + (
        mapped - u_content_offset - 0.5
      ) / max(u_content_zoom, 0.001);
      return vec2(contentUv.x, 1.0 - contentUv.y);
    }

    vec3 kokoLedColor(vec2 samplePoint) {
      vec3 sampled = kokoSampleFrame(samplePoint);
      vec3 color = pow(
        max(sampled, vec3(0.0)),
        vec3(u_ambient_gamma)
      );
      float whiteness = clamp(max(max(color.r, color.g), color.b), 0.0, 1.0);
      return color * (
        1.0 + (1.0 - whiteness) * (u_ambient_power - 1.0)
      );
    }

    float kokoLedShape(vec2 coords, vec2 ledPoint, float falloff) {
      return 1.0 - smoothstep(
        0.001 - falloff,
        0.001 + falloff,
        distance(coords, ledPoint)
      );
    }

    vec3 kokoPresentAmbient(vec2 coords) {
      if (
        coords.x > 0.08
        && coords.x < 0.92
        && coords.y > 0.08
        && coords.y < 0.92
      ) {
        return vec3(0.0);
      }

      float distanceFromCenter = distance(vec2(0.5), coords);
      vec2 widenedCoords = 0.5 + (
        coords - 0.5
      ) / (1.0 + distanceFromCenter);
      coords = mix(coords, widenedCoords, u_ambient_stretch * 0.5);
      float falloff = u_ambient_falloff
        + distanceFromCenter * u_ambient_stretch * 0.5;

      vec3 color = vec3(0.0);
      float ledMin = u_ambient_led_offset
        + u_ambient_stretch * 0.025
        - 0.07;
      float ledMax = 1.0 - ledMin;
      const float sampleMin = 0.07;
      const float sampleMax = 0.93;
      float ledStep = (ledMax - ledMin) / 7.0;
      const float sampleStep = 0.86 / 7.0;
      for (int index = 0; index < 8; index += 1) {
        float ledOffset = ledMin + float(index) * ledStep;
        float sampleOffset = sampleMin + float(index) * sampleStep;
        color += kokoLedShape(coords, vec2(ledMin, ledOffset), falloff)
          * kokoLedColor(vec2(sampleMin, sampleOffset));
        color += kokoLedShape(coords, vec2(ledMax, ledOffset), falloff)
          * kokoLedColor(vec2(sampleMax, sampleOffset));
      }
      for (int index = 1; index < 7; index += 1) {
        float ledOffset = ledMin + float(index) * ledStep;
        float sampleOffset = sampleMin + float(index) * sampleStep;
        color += kokoLedShape(coords, vec2(ledOffset, ledMin), falloff)
          * kokoLedColor(vec2(sampleOffset, sampleMin));
        color += kokoLedShape(coords, vec2(ledOffset, ledMax), falloff)
          * kokoLedColor(vec2(sampleOffset, sampleMax));
      }
      return pow(
        max(color, vec3(0.0)),
        vec3(1.0 / (1.0 + u_ambient_stretch))
      );
    }

    float kokoSceneLuminance() {
      vec3 average = vec3(0.0);
      average += kokoSampleFrame(vec2(0.25, 0.25));
      average += kokoSampleFrame(vec2(0.75, 0.25));
      average += kokoSampleFrame(vec2(0.50, 0.50));
      average += kokoSampleFrame(vec2(0.25, 0.75));
      average += kokoSampleFrame(vec2(0.75, 0.75));
      return dot(average * 0.2, vec3(0.299, 0.587, 0.114));
    }

    void main() {
      vec2 backgroundUv = kokoBackgroundUv(v_uv);
      vec2 screenCoords = u_style_mode > 1.5
        ? kokoContentUv(v_uv)
        : (
            backgroundUv - u_screen_min
          ) / (u_screen_max - u_screen_min);
      vec3 present = u_ambient_enabled > 0.5
        ? clamp(kokoPresentAmbient(screenCoords), 0.0, 10.0)
        : vec3(0.0);
      vec4 previous = texture2D(u_previous_ambient, v_uv);
      float sceneLuminance = kokoSceneLuminance();
      float rate = abs(sceneLuminance - previous.a) >= 0.3
        ? 0.25
        : (1.0 / max(u_ambient_steps, 1.0));
      vec3 difference = present - previous.rgb;
      vec3 maximumStep = abs(difference) / max(u_ambient_steps, 1.0);
      if (rate >= 0.25) {
        maximumStep = max(maximumStep, vec3(0.25));
      }
      vec3 temporal = previous.rgb + clamp(
        difference,
        -maximumStep,
        maximumStep
      );
      gl_FragColor = vec4(clamp(temporal, 0.0, 1.0), sceneLuminance);
    }
  `;

  // Koko-AIO's monitor LUT stores cabinet luminance in red, specular
  // highlights in green, reflection strength in blue, and the cabinet mask in
  // alpha.
  const KOKO_BEZEL_FRAGMENT_SOURCE = `
    precision highp float;

    uniform sampler2D u_frame;
    uniform sampler2D u_koko_background;
    uniform sampler2D u_koko_monitor;
    uniform sampler2D u_koko_reflection;
    uniform sampler2D u_koko_ambient;
    uniform vec2 u_output_size;
    uniform float u_frame_aspect;
    uniform float u_aperture_warp;
    uniform float u_style_mode;
    uniform float u_background_zoom;
    uniform float u_background_aspect;
    uniform vec2 u_background_offset;
    uniform float u_background_image_enabled;
    uniform float u_flip_y;
    uniform vec2 u_screen_min;
    uniform vec2 u_screen_max;
    uniform float u_content_aspect;
    uniform float u_content_zoom;
    uniform vec2 u_content_offset;
    uniform float u_night_strength;
    uniform float u_ambient_over_bezel;
    uniform float u_ambient_over_bezel_size;
    uniform float u_ambient_add_on_black;
    uniform float u_specular_strength;
    uniform float u_roughness;
    uniform vec3 u_bezel_color;
    uniform float u_bezel_contrast;
    uniform vec4 u_content_crop;

    varying vec2 v_uv;

    const float KOKO_BACKGROUND_ASPECT = 1.7777777778;
    vec3 kokoSampleFrame(vec2 uv) {
      vec2 cropped = mix(
        u_content_crop.xy,
        u_content_crop.zw,
        clamp(uv, 0.0, 1.0)
      );
      return texture2D(u_frame, cropped).rgb;
    }

    vec3 kokoLightOverImage(
      vec3 light,
      vec3 image,
      float blackIllumination
    ) {
      light *= 1.0 - max(max(image.r, image.g), image.b);
      return image
        + light * image
        + blackIllumination * light;
    }

    float kokoFuzzyRect(vec2 uv, vec2 size, float blur) {
      vec2 halfSize = size * 0.5;
      float distanceToBox = length(
        max(abs(uv - vec2(0.5)), halfSize) - halfSize
      );
      return smoothstep(-blur, blur, -distanceToBox);
    }

    float kokoAmbientBezelMask(vec2 uv) {
      float blur = max(u_ambient_over_bezel_size, 0.001);
      vec2 size = vec2(1.0, 1.02) - blur;
      return 1.0 - min(kokoFuzzyRect(uv, size, blur) * 2.0, 1.0);
    }

    const float KOKO_SCREEN_ASPECT = 4.0 / 3.0;
    vec2 kokoBackgroundUv(vec2 uv) {
      float outputAspect = u_output_size.x / max(u_output_size.y, 1.0);
      vec2 mapped = uv;
      if (u_style_mode > 1.5) {
        vec2 topOriginUv = vec2(uv.x, 1.0 - uv.y);
        vec2 shifted = 0.5 + (
          topOriginUv + u_background_offset - 0.5
        ) / max(u_background_zoom, 0.001);
        float contentAspect = u_content_aspect > 0.0
          ? u_content_aspect
          : u_frame_aspect;
        vec2 scale = vec2(1.0);
        vec2 offsetAdjustment = vec2(0.0);
        if (outputAspect > contentAspect) {
          scale.x = outputAspect / u_background_aspect;
          offsetAdjustment.x = -u_background_offset.x
            * (1.0 - outputAspect)
            / u_background_aspect
            / max(u_background_zoom, 0.001);
        } else {
          scale.x = contentAspect / u_background_aspect;
          scale.y = contentAspect / outputAspect;
          offsetAdjustment.x = -u_background_offset.x
            * (1.0 - contentAspect)
            / u_background_aspect
            / max(u_background_zoom, 0.001);
          offsetAdjustment.y = -u_background_offset.y
            * (1.0 - contentAspect / outputAspect)
            / max(u_background_zoom, 0.001);
        }
        vec2 imageUv = shifted * scale
          - (0.5 * scale + offsetAdjustment - 0.5);
        return vec2(imageUv.x, 1.0 - imageUv.y);
      }
      if (u_style_mode < 0.5 && outputAspect < KOKO_BACKGROUND_ASPECT) {
        float visibleWidth = outputAspect / KOKO_BACKGROUND_ASPECT;
        mapped.x = 0.5 + (uv.x - 0.5) * visibleWidth;
      } else if (u_style_mode < 0.5) {
        float visibleHeight = KOKO_BACKGROUND_ASPECT / outputAspect;
        mapped.y = 0.5 + (uv.y - 0.5) * visibleHeight;
      }
      return 0.5 + (
        mapped + u_background_offset - 0.5
      ) / max(u_background_zoom, 0.001);
    }

    vec2 kokoContentUv(vec2 uv) {
      float outputAspect = u_output_size.x / max(u_output_size.y, 1.0);
      float contentAspect = u_content_aspect > 0.0
        ? u_content_aspect
        : u_frame_aspect;
      vec2 topOriginUv = vec2(uv.x, 1.0 - uv.y);
      vec2 scale = vec2(1.0);
      if (outputAspect > contentAspect) {
        scale.x = outputAspect / contentAspect;
      } else {
        scale.y = contentAspect / outputAspect;
      }
      vec2 mapped = topOriginUv * scale - (0.5 * scale - 0.5);
      vec2 contentUv = 0.5 + (
        mapped - u_content_offset - 0.5
      ) / max(u_content_zoom, 0.001);
      return vec2(contentUv.x, 1.0 - contentUv.y);
    }

    vec2 kokoPresentedUv(vec2 screenUv) {
      vec2 centered = screenUv * 2.0 - 1.0;
      // Compensate the barrel transform at the horizontal/vertical edges so
      // the picture remains adjoined to the bezel. The corners can still
      // curve beyond the aperture and receive Koko's normal feathering.
      vec2 warpInput = centered / (1.0 + u_aperture_warp);
      vec2 warped = warpInput
        * (1.0 + dot(warpInput, warpInput) * u_aperture_warp);
      return warped * 0.5 + 0.5;
    }

    vec3 kokoVideo(vec2 screenUv) {
      vec2 contentUv = screenUv;
      if (u_style_mode < 1.5 && u_frame_aspect > KOKO_SCREEN_ASPECT) {
        float visibleHeight = KOKO_SCREEN_ASPECT / u_frame_aspect;
        contentUv.y = (contentUv.y - 0.5) / visibleHeight + 0.5;
      } else if (u_style_mode < 1.5) {
        float visibleWidth = u_frame_aspect / KOKO_SCREEN_ASPECT;
        contentUv.x = (contentUv.x - 0.5) / visibleWidth + 0.5;
      }
      vec2 contentEdge = min(contentUv, 1.0 - contentUv);
      float contentVisible = step(0.0, min(contentEdge.x, contentEdge.y));
      vec2 presentedUv = kokoPresentedUv(contentUv);
      vec2 apertureEdge = min(presentedUv, 1.0 - presentedUv);
      float feather = 1.5 / max(
        min(u_output_size.x, u_output_size.y),
        1.0
      );
      float apertureVisible = smoothstep(
        -feather,
        feather,
        min(apertureEdge.x, apertureEdge.y)
      );
      return kokoSampleFrame(presentedUv)
        * contentVisible
        * apertureVisible;
    }

    void main() {
      vec2 backgroundUv = kokoBackgroundUv(v_uv);
      vec2 artworkUv = vec2(
        backgroundUv.x,
        mix(1.0 - backgroundUv.y, backgroundUv.y, u_flip_y)
      );
      vec4 background = texture2D(
        u_koko_background,
        artworkUv
      );
      vec2 screenUv = u_style_mode > 1.5
        ? kokoContentUv(v_uv)
        : (
            backgroundUv - u_screen_min
          ) / (u_screen_max - u_screen_min);
      vec2 screenEdge = min(screenUv, 1.0 - screenUv);
      float insideScreen = step(0.0, min(screenEdge.x, screenEdge.y));

      vec2 reflectionUv = vec2(0.1) + screenUv * 0.8;
      vec4 screenReflection = texture2D(
        u_koko_reflection,
        clamp(reflectionUv, 0.0, 1.0)
      );
      vec3 screenColor = kokoVideo(screenUv);
      float glassEdge = 1.0 - smoothstep(
        0.0,
        0.045,
        max(min(screenEdge.x, screenEdge.y), 0.0)
      );
      screenColor *= 1.0 - glassEdge * 0.14;
      screenColor += screenReflection.rgb * glassEdge * 0.035;
      if (
        insideScreen > 0.5
        && (u_style_mode > 0.5 || background.a < 0.01)
      ) {
        gl_FragColor = vec4(screenColor, 1.0);
        return;
      }

      if (u_style_mode > 1.5) {
        vec3 ambient = texture2D(u_koko_ambient, v_uv).rgb;
        float nightScale = mix(1.0, 0.22, u_night_strength);
        vec3 artwork = background.rgb * nightScale;
        vec3 overlayLight = ambient * (
          0.08 + u_ambient_over_bezel * 0.08
        );
        artwork = kokoLightOverImage(
          overlayLight,
          artwork,
          u_ambient_add_on_black
        );
        gl_FragColor = vec4(max(artwork, 0.0), 1.0);
        return;
      }

      // The photographed 1084S needs alignment with its opening. Generated
      // frames use the monitor LUT's native full-frame coordinates.
      vec2 monitorUv = u_style_mode > 0.5
        ? v_uv
        : vec2(
            0.5 + (v_uv.x - 0.5) * 1.167,
            0.5 + (v_uv.y - 0.5) * 1.153
          );
      vec4 monitor = texture2D(
        u_koko_monitor,
        vec2(
          clamp(monitorUv.x, 0.0, 1.0),
          clamp(1.0 - monitorUv.y, 0.0, 1.0)
        )
      );

      float roughness = (
        fract(sin(dot(gl_FragCoord.xy, vec2(12.9898, 78.233))) * 43758.5453)
        - 0.5
      ) * (2.0 / 1080.0)
        * u_roughness;
      vec3 ambient = texture2D(u_koko_ambient, v_uv).rgb;

      vec3 underlay = vec3(0.008, 0.008, 0.010) + ambient * 0.20;
      underlay = mix(underlay, screenColor, insideScreen);

      float cabinetLuminance = monitor.r;
      float cabinetSpecular = monitor.g * u_specular_strength;
      // The generated bezel LUT is independent of the optional room image.
      // Sampling the under-image's patterned alpha here imprinted its
      // diamond plate across otherwise plain monitor frames.
      float artworkAlpha = u_style_mode > 0.5 ? 1.0 : background.a;
      float reflectionStrength = monitor.b * artworkAlpha;
      roughness *= 1.0 - clamp(cabinetSpecular * 10.0, 0.0, 1.0);
      vec4 reflected = texture2D(
        u_koko_reflection,
        clamp(reflectionUv + roughness, 0.0, 1.0)
      );
      vec3 reflection = reflected.rgb + vec3(reflected.a - 0.5);
      float nightScale = mix(1.0, 0.28, u_night_strength);
      vec3 generatedBezel = clamp(
        vec3(cabinetLuminance) + u_bezel_color,
        0.0,
        1.0
      );
      generatedBezel = clamp(
        (generatedBezel - 0.5) * u_bezel_contrast + 0.5,
        0.0,
        1.0
      );
      vec3 cabinet = u_style_mode > 0.5
        ? generatedBezel * nightScale
        : background.rgb * nightScale * (
            0.43 + cabinetLuminance * 0.26
          );
      cabinet += reflection * reflectionStrength * (
        1.0 + cabinetSpecular
      );
      float ambientMask = kokoAmbientBezelMask(monitorUv);
      vec3 ambientOverBezel = ambient
        * u_ambient_over_bezel
        * artworkAlpha
        * ambientMask
        * (1.0 - clamp(reflectionStrength, 0.0, 1.0));
      cabinet = kokoLightOverImage(
        ambientOverBezel,
        cabinet,
        u_ambient_add_on_black
      );
      cabinet += vec3(0.12, 0.13, 0.15)
        * cabinetSpecular
        * 0.20;

      // Preserve Koko's partially transparent artwork edges so ambient light
      // illuminates the wall and monitor instead of revealing the video there.
      vec3 generatedBackground = u_background_image_enabled > 0.5
        ? background.rgb * nightScale + ambient * 0.12
        : underlay;
      vec3 color = u_style_mode > 0.5
        ? mix(generatedBackground, cabinet, monitor.a)
        : mix(underlay, cabinet, background.a);
      float grain = fract(
        sin(dot(floor(gl_FragCoord.xy * 0.5), vec2(12.9898, 78.233)))
        * 43758.5453
      );
      color += (grain - 0.5) * 0.0018;
      gl_FragColor = vec4(max(color, 0.0), 1.0);
    }
  `;

  const KOKO_BEZEL_FRAGMENT_SOURCE_WEBGL2 = `#version 300 es\n${KOKO_BEZEL_FRAGMENT_SOURCE
    .replace(/\bvarying\b/g, "in")
    .replace(/\btexture2D\b/g, "texture")
    .replace(/\bgl_FragColor\b/g, "RetroTubeFragColor")
    .replace(/precision highp float;/, "precision highp float;\nout vec4 RetroTubeFragColor;")}`;

  function asWebGl2Fragment(source) {
    return `#version 300 es\n${source
      .replace(/\bvarying\b/g, "in")
      .replace(/\btexture2D\b/g, "texture")
      .replace(/\bgl_FragColor\b/g, "RetroTubeFragColor")
      .replace(/precision highp float;/, "precision highp float;\nout vec4 RetroTubeFragColor;")}`;
  }

  globalThis.RetroTubeShaders = Object.freeze({
    PRESET_IDS,
    VERTEX_SOURCE,
    FRAGMENT_SOURCE,
    VERTEX_SOURCE_WEBGL2,
    FRAGMENT_SOURCE_WEBGL2,
    PRESENT_FRAGMENT_SOURCE,
    PRESENT_FRAGMENT_SOURCE_WEBGL2,
    KOKO_REFLECTION_PRE_FRAGMENT_SOURCE,
    KOKO_REFLECTION_PRE_FRAGMENT_SOURCE_WEBGL2: asWebGl2Fragment(
      KOKO_REFLECTION_PRE_FRAGMENT_SOURCE,
    ),
    KOKO_REFLECTION_BLUR_FRAGMENT_SOURCE,
    KOKO_REFLECTION_BLUR_FRAGMENT_SOURCE_WEBGL2: asWebGl2Fragment(
      KOKO_REFLECTION_BLUR_FRAGMENT_SOURCE,
    ),
    KOKO_LOW_FREQUENCY_FRAGMENT_SOURCE,
    KOKO_LOW_FREQUENCY_FRAGMENT_SOURCE_WEBGL2: asWebGl2Fragment(
      KOKO_LOW_FREQUENCY_FRAGMENT_SOURCE,
    ),
    KOKO_AMBIENT_FRAGMENT_SOURCE,
    KOKO_AMBIENT_FRAGMENT_SOURCE_WEBGL2: asWebGl2Fragment(
      KOKO_AMBIENT_FRAGMENT_SOURCE,
    ),
    KOKO_BEZEL_FRAGMENT_SOURCE,
    KOKO_BEZEL_FRAGMENT_SOURCE_WEBGL2,
  });
})();
