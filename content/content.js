(() => {
  "use strict";

  if (globalThis.__retroTubeLoaded) {
    return;
  }
  globalThis.__retroTubeLoaded = true;

  const SHADERS = globalThis.RetroTubeShaders;
  const CATALOG = globalThis.RetroTubePresetCatalog;
  const RETROARCH = globalThis.RetroTubeRetroArch;
  const KOKO = globalThis.RetroTubeKokoBezelStyles;
  const INPUT_HEIGHTS = new Set([0, 224, 240, 480]);
  const OUTPUT_HEIGHTS = new Set([0, 720, 1080]);
  const ASPECT_RATIOS = Object.freeze({
    source: 0,
    "4:3": 4 / 3,
    "16:9": 16 / 9,
    "8:7": 8 / 7,
    "1:1": 1,
  });
  const IDENTITY_MATRIX = new Float32Array([
    1, 0, 0, 0,
    0, 1, 0, 0,
    0, 0, 1, 0,
    0, 0, 0, 1,
  ]);
  const PROGRAM_CACHE_LIMIT = 128;
  const MAX_AUDIO_TIMING_MS = 2000;
  const VIDEO_DELAY_MEMORY_BYTES = 128 * 1024 * 1024;
  const VIDEO_DELAY_ASSUMED_FPS = 60;
  const BEZEL_CROP_SAMPLE_WIDTH = 160;
  const BEZEL_CROP_SAMPLE_INTERVAL_MS = 500;
  const BEZEL_CROP_COLOR_TOLERANCE = 20;
  const BEZEL_CROP_MAX_MARGIN = 0.24;
  const BEZEL_CROP_SAFETY_PIXELS = 4;
  const BEZEL_CROP_STABILITY_PIXELS = 2;
  const BEZEL_CROP_STABLE_SAMPLES = 3;
  const KOKO_BEZEL_ASSETS = KOKO.assets;
  const KOKO_BEZEL_STYLES = KOKO.byId;
  const KOKO_STYLE_MODES = Object.freeze({
    photo: 0,
    generated: 1,
    overlay: 2,
  });
  const programCaches = new WeakMap();
  const DEFAULT_SETTINGS = Object.freeze({
    enabled: true,
    preset: "crt-geom",
    intensity: 70,
    pixelSize: 3,
    inputHeight: 240,
    outputHeight: 720,
    showFps: false,
    showPerformance: false,
    audioTimingMs: 0,
    aspectRatio: "source",
    apertureWarp: 0,
    bezelStyle: "off",
    bezelAutoCrop: true,
    shaderParameters: {},
  });

  function clamp(value, min, max) {
    return Math.min(Math.max(value, min), max);
  }

  function normalizeSettings(input = {}) {
    const preset = CATALOG.isBuiltin(input.preset) || CATALOG.getRetroArch(input.preset)
      ? input.preset
      : DEFAULT_SETTINGS.preset;
    const intensity = Number(input.intensity);
    const pixelSize = Number(input.pixelSize);
    const inputHeight = Number(input.inputHeight);
    const outputHeight = Number(input.outputHeight);
    const audioTimingMs = Number(input.audioTimingMs);
    const apertureWarp = Number(input.apertureWarp);
    const shaderParameters = Object.create(null);

    if (input.shaderParameters && typeof input.shaderParameters === "object") {
      for (const [name, value] of Object.entries(input.shaderParameters)) {
        const numeric = Number(value);
        if (/^[A-Za-z_]\w*$/.test(name) && Number.isFinite(numeric)) {
          shaderParameters[name] = numeric;
        }
      }
    }

    return {
      enabled: typeof input.enabled === "boolean" ? input.enabled : DEFAULT_SETTINGS.enabled,
      preset,
      intensity: Number.isFinite(intensity)
        ? clamp(intensity, 0, 100)
        : DEFAULT_SETTINGS.intensity,
      pixelSize: Number.isFinite(pixelSize)
        ? clamp(Math.round(pixelSize), 1, 8)
        : DEFAULT_SETTINGS.pixelSize,
      inputHeight: INPUT_HEIGHTS.has(inputHeight) ? inputHeight : DEFAULT_SETTINGS.inputHeight,
      outputHeight: OUTPUT_HEIGHTS.has(outputHeight) ? outputHeight : DEFAULT_SETTINGS.outputHeight,
      showFps: typeof input.showFps === "boolean" ? input.showFps : DEFAULT_SETTINGS.showFps,
      showPerformance: typeof input.showPerformance === "boolean"
        ? input.showPerformance
        : DEFAULT_SETTINGS.showPerformance,
      audioTimingMs: Number.isFinite(audioTimingMs)
        ? clamp(Math.round(audioTimingMs / 10) * 10, -MAX_AUDIO_TIMING_MS, MAX_AUDIO_TIMING_MS)
        : DEFAULT_SETTINGS.audioTimingMs,
      aspectRatio: Object.hasOwn(ASPECT_RATIOS, input.aspectRatio)
        ? input.aspectRatio
        : DEFAULT_SETTINGS.aspectRatio,
      apertureWarp: Number.isFinite(apertureWarp)
        ? clamp(apertureWarp, 0, 100)
        : DEFAULT_SETTINGS.apertureWarp,
      bezelStyle: Object.hasOwn(KOKO_BEZEL_STYLES, input.bezelStyle)
        ? input.bezelStyle
        : (
            input.tvBezel === true || Number(input.tvBezel) > 0
              ? "1084s-curved"
              : DEFAULT_SETTINGS.bezelStyle
          ),
      bezelAutoCrop: typeof input.bezelAutoCrop === "boolean"
        ? input.bezelAutoCrop
        : DEFAULT_SETTINGS.bezelAutoCrop,
      shaderParameters,
    };
  }

  function compileShader(gl, type, source, label) {
    const shader = gl.createShader(type);
    gl.shaderSource(shader, source);
    gl.compileShader(shader);

    if (!gl.getShaderParameter(shader, gl.COMPILE_STATUS)) {
      const message = (gl.getShaderInfoLog(shader) || "Unknown shader compilation error").trim();
      gl.deleteShader(shader);
      throw new Error(`${label}: ${message}`);
    }

    return shader;
  }

  function createProgram(gl, vertexSource, fragmentSource, label) {
    let cache = programCaches.get(gl);
    if (!cache) {
      cache = { entries: new Map(), programs: new Map() };
      programCaches.set(gl, cache);
    }
    const key = `${vertexSource}\0${fragmentSource}`;
    const cached = cache.entries.get(key);
    if (cached) {
      cache.entries.delete(key);
      cache.entries.set(key, cached);
      cached.references += 1;
      return cached.program;
    }
    const vertexShader = compileShader(gl, gl.VERTEX_SHADER, vertexSource, `${label} vertex shader`);
    const fragmentShader = compileShader(gl, gl.FRAGMENT_SHADER, fragmentSource, `${label} fragment shader`);
    const program = gl.createProgram();

    gl.attachShader(program, vertexShader);
    gl.attachShader(program, fragmentShader);
    gl.linkProgram(program);
    gl.deleteShader(vertexShader);
    gl.deleteShader(fragmentShader);

    if (!gl.getProgramParameter(program, gl.LINK_STATUS)) {
      const message = (gl.getProgramInfoLog(program) || "Unknown shader link error").trim();
      gl.deleteProgram(program);
      throw new Error(`${label}: ${message}`);
    }

    const entry = { key, program, references: 1 };
    cache.entries.set(key, entry);
    cache.programs.set(program, entry);
    return program;
  }

  function releaseProgram(gl, program) {
    const cache = programCaches.get(gl);
    const entry = cache?.programs.get(program);
    if (!entry) {
      gl.deleteProgram(program);
      return;
    }
    entry.references = Math.max(0, entry.references - 1);
    if (cache.entries.size <= PROGRAM_CACHE_LIMIT) return;
    for (const [key, candidate] of cache.entries) {
      if (cache.entries.size <= PROGRAM_CACHE_LIMIT) break;
      if (candidate.references === 0) {
        cache.entries.delete(key);
        cache.programs.delete(candidate.program);
        gl.deleteProgram(candidate.program);
      }
    }
  }

  function activeUniforms(gl, program) {
    const uniforms = new Map();
    const count = gl.getProgramParameter(program, gl.ACTIVE_UNIFORMS);
    for (let index = 0; index < count; index += 1) {
      const info = gl.getActiveUniform(program, index);
      const name = info.name.replace(/\[0\]$/, "");
      uniforms.set(name, {
        type: info.type,
        size: info.size,
        location: gl.getUniformLocation(program, name),
      });
    }
    return uniforms;
  }

  function isPowerOfTwo(value) {
    return value > 0 && (value & (value - 1)) === 0;
  }

  class RetroArchPipeline {
    constructor(gl, definition, vertexBuffer) {
      this.gl = gl;
      this.isWebGL2 = /^WebGL 2\b/.test(gl.getParameter(gl.VERSION));
      this.definition = definition;
      this.vertexBuffer = vertexBuffer;
      this.targets = [];
      this.externalTextures = new Map();
      this.history = [];
      this.historyReadFramebuffer = null;
      this.feedback = new Map();
      this.maxTextureUnits = gl.getParameter(gl.MAX_TEXTURE_IMAGE_UNITS);
      this.maxTextureSize = gl.getParameter(gl.MAX_TEXTURE_SIZE);
      this.maxAttributes = gl.getParameter(gl.MAX_VERTEX_ATTRIBS);
      this.srgbExtension = this.isWebGL2 || gl.getExtension("EXT_sRGB");
      this.floatTextureExtension = this.isWebGL2 || gl.getExtension("OES_texture_float");
      this.floatColorExtension = this.isWebGL2
        ? gl.getExtension("EXT_color_buffer_float")
        : gl.getExtension("WEBGL_color_buffer_float");
      this.floatLinearExtension = this.isWebGL2 || gl.getExtension("OES_texture_float_linear");
      this.validated = false;
      if (["slangp", "cgp"].includes(definition.format) && !this.isWebGL2) {
        throw new Error(`${definition.format === "slangp" ? "Slang" : "Cg"} presets require WebGL 2`);
      }
      this.passes = [];
      try {
        for (const pass of definition.passes) this.passes.push(this.compilePass(pass));
      } catch (error) {
        for (const pass of this.passes) releaseProgram(gl, pass.program);
        this.passes = [];
        throw error;
      }
    }

    static async create(gl, definition, vertexBuffer) {
      const pipeline = new RetroArchPipeline(gl, definition, vertexBuffer);
      try {
        await pipeline.loadExternalTextures();
        return pipeline;
      } catch (error) {
        pipeline.destroy();
        throw error;
      }
    }

    async loadExternalTextures() {
      const gl = this.gl;
      for (const asset of this.definition.textures) {
        const response = await fetch(asset.url);
        if (!response.ok) {
          throw new Error(`Could not load lookup texture ${asset.path}: HTTP ${response.status}`);
        }
        const bitmap = await createImageBitmap(await response.blob(), {
          colorSpaceConversion: "none",
          imageOrientation: "none",
          premultiplyAlpha: "none",
        });
        if (bitmap.width > this.maxTextureSize || bitmap.height > this.maxTextureSize) {
          bitmap.close();
          throw new Error(`Lookup texture ${asset.path} exceeds this GPU's ${this.maxTextureSize}px texture limit`);
        }

        const texture = gl.createTexture();
        gl.bindTexture(gl.TEXTURE_2D, texture);
        gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL, true);
        gl.pixelStorei(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL, false);
        gl.pixelStorei(gl.UNPACK_COLORSPACE_CONVERSION_WEBGL, gl.NONE);
        gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, bitmap);
        const resource = {
          texture,
          width: bitmap.width,
          height: bitmap.height,
          format: "rgba8",
          sampling: asset,
        };
        bitmap.close();
        this.textureParameters(null, resource, asset);
        this.externalTextures.set(asset.name, resource);
      }
    }

    compilePass(pass) {
      const gl = this.gl;
      const label = `${this.definition.label} pass ${pass.index + 1} (${pass.shaderPath})`;
      const program = createProgram(
        gl,
        this.isWebGL2 ? pass.vertexSourceWebGL2 : pass.vertexSource,
        this.isWebGL2 ? pass.fragmentSourceWebGL2 : pass.fragmentSource,
        label,
      );
      return {
        ...pass,
        program,
        uniforms: activeUniforms(gl, program),
        attributes: {
          vertex: gl.getAttribLocation(program, "VertexCoord"),
          position: gl.getAttribLocation(program, "Position"),
          texCoord: gl.getAttribLocation(program, "TexCoord"),
          colorUpper: gl.getAttribLocation(program, "COLOR"),
          colorTitle: gl.getAttribLocation(program, "Color"),
        },
      };
    }

    destroy() {
      const gl = this.gl;
      for (const pass of this.passes) {
        releaseProgram(gl, pass.program);
      }
      for (const target of this.targets) {
        if (target) {
          gl.deleteFramebuffer(target.framebuffer);
          gl.deleteTexture(target.texture);
        }
      }
      for (const resource of this.externalTextures.values()) {
        gl.deleteTexture(resource.texture);
      }
      for (const resource of this.history) {
        gl.deleteTexture(resource.texture);
      }
      for (const resource of this.feedback.values()) {
        gl.deleteTexture(resource.texture);
      }
      if (this.historyReadFramebuffer) {
        gl.deleteFramebuffer(this.historyReadFramebuffer);
      }
      this.externalTextures.clear();
      this.history = [];
      this.feedback.clear();
      this.historyReadFramebuffer = null;
      this.targets = [];
    }

    ensureTarget(index, width, height, pass) {
      const format = RETROARCH.resolveTargetFormat(pass);
      const current = this.targets[index];
      if (current?.width === width && current?.height === height && current?.format === format) {
        return current;
      }

      const gl = this.gl;
      if (current) {
        gl.deleteFramebuffer(current.framebuffer);
        gl.deleteTexture(current.texture);
      }

      if (width > this.maxTextureSize || height > this.maxTextureSize) {
        throw new Error(`Pass ${index + 1} requests ${width}×${height}, above this GPU's ${this.maxTextureSize}px texture limit`);
      }

      const texture = gl.createTexture();
      // Allocate while no previous pass framebuffer is bound. This avoids an
      // ANGLE/SwiftShader completeness edge case when creating consecutive
      // non-power-of-two render targets.
      gl.bindFramebuffer(gl.FRAMEBUFFER, null);
      gl.bindTexture(gl.TEXTURE_2D, texture);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
      let internalFormat = this.isWebGL2 ? gl.RGBA8 : gl.RGBA;
      let uploadFormat = gl.RGBA;
      let uploadType = gl.UNSIGNED_BYTE;
      if (["r16f", "rg16f", "rgba16f", "rgba32f"].includes(format)) {
        if (!this.floatTextureExtension || !this.floatColorExtension) {
          throw new Error(`Pass ${index + 1} requires floating-point framebuffer support from this GPU`);
        }
        const configuration = {
          r16f: [gl.R16F, gl.RED, gl.HALF_FLOAT],
          rg16f: [gl.RG16F, gl.RG, gl.HALF_FLOAT],
          rgba16f: [gl.RGBA16F, gl.RGBA, gl.HALF_FLOAT],
          rgba32f: [gl.RGBA32F, gl.RGBA, gl.FLOAT],
        }[format];
        [internalFormat, uploadFormat, uploadType] = configuration;
      } else if (format === "srgb") {
        if (!this.srgbExtension) {
          throw new Error(`Pass ${index + 1} requires sRGB framebuffer support from this GPU`);
        }
        if (this.isWebGL2) {
          internalFormat = gl.SRGB8_ALPHA8;
        } else {
          internalFormat = this.srgbExtension.SRGB_ALPHA_EXT;
          uploadFormat = this.srgbExtension.SRGB_ALPHA_EXT;
        }
      } else if (format === "rgb10a2") {
        internalFormat = gl.RGB10_A2;
        uploadType = gl.UNSIGNED_INT_2_10_10_10_REV;
      } else if (format === "r32ui") {
        internalFormat = gl.R32UI;
        uploadFormat = gl.RED_INTEGER;
        uploadType = gl.UNSIGNED_INT;
      }
      if (this.isWebGL2) {
        const mipLevels = 1 + Math.floor(Math.log2(Math.max(width, height)));
        gl.texStorage2D(gl.TEXTURE_2D, mipLevels, internalFormat, width, height);
      } else {
        gl.texImage2D(gl.TEXTURE_2D, 0, internalFormat, width, height, 0, uploadFormat, uploadType, null);
      }

      const framebuffer = gl.createFramebuffer();
      gl.bindFramebuffer(gl.FRAMEBUFFER, framebuffer);
      gl.framebufferTexture2D(gl.FRAMEBUFFER, gl.COLOR_ATTACHMENT0, gl.TEXTURE_2D, texture, 0);
      // The attachment itself does not need to remain texture-bound. Clearing
      // that binding prevents conservative WebGL backends from treating the
      // render target as a sampling feedback loop.
      gl.bindTexture(gl.TEXTURE_2D, null);
      const framebufferStatus = gl.checkFramebufferStatus(gl.FRAMEBUFFER);
      if (framebufferStatus !== gl.FRAMEBUFFER_COMPLETE) {
        const allocationError = gl.getError();
        const priorStatuses = this.targets.map((target) => {
          if (!target) {
            return null;
          }
          gl.bindFramebuffer(gl.FRAMEBUFFER, target.framebuffer);
          return gl.checkFramebufferStatus(gl.FRAMEBUFFER);
        });
        gl.deleteFramebuffer(framebuffer);
        gl.deleteTexture(texture);
        throw new Error(
          `Could not create ${format} framebuffer for pass ${index + 1} (${width}×${height}, status ${framebufferStatus}, error ${allocationError}, prior ${priorStatuses.join(",")})`,
        );
      }

      const target = { framebuffer, texture, width, height, format };
      this.targets[index] = target;
      return target;
    }

    bindGeometry(pass) {
      const gl = this.gl;
      for (let index = 0; index < this.maxAttributes; index += 1) {
        gl.disableVertexAttribArray(index);
      }
      gl.bindBuffer(gl.ARRAY_BUFFER, this.vertexBuffer);

      const vertexLocation = pass.attributes.vertex >= 0
        ? pass.attributes.vertex
        : pass.attributes.position;
      if (vertexLocation < 0) {
        throw new Error(`Pass ${pass.index + 1} has no VertexCoord attribute`);
      }
      gl.enableVertexAttribArray(vertexLocation);
      gl.vertexAttribPointer(vertexLocation, 4, gl.FLOAT, false, 32, 0);

      if (pass.attributes.texCoord >= 0) {
        gl.enableVertexAttribArray(pass.attributes.texCoord);
        gl.vertexAttribPointer(pass.attributes.texCoord, 4, gl.FLOAT, false, 32, 16);
      }

      for (const colorLocation of [pass.attributes.colorUpper, pass.attributes.colorTitle]) {
        if (colorLocation >= 0) {
          gl.disableVertexAttribArray(colorLocation);
          gl.vertexAttrib4f(colorLocation, 1, 1, 1, 1);
        }
      }
    }

    setInteger(pass, name, value) {
      const uniform = this.findUniform(pass, name);
      if (uniform) {
        if (uniform.type === this.gl.FLOAT) {
          this.gl.uniform1f(uniform.location, value);
        } else if (uniform.type === this.gl.UNSIGNED_INT) {
          this.gl.uniform1ui(uniform.location, value >>> 0);
        } else {
          this.gl.uniform1i(uniform.location, value);
        }
      }
    }

    setFloat(pass, name, value) {
      const uniform = this.findUniform(pass, name);
      if (uniform) {
        if (uniform.type === this.gl.INT || uniform.type === this.gl.BOOL) {
          this.gl.uniform1i(uniform.location, Math.round(value));
        } else if (uniform.type === this.gl.UNSIGNED_INT) {
          this.gl.uniform1ui(uniform.location, Math.max(0, Math.round(value)));
        } else {
          this.gl.uniform1f(uniform.location, value);
        }
      }
    }

    findUniform(pass, name) {
      return this.findUniforms(pass, name)[0] || null;
    }

    findUniforms(pass, name) {
      pass.uniformLookup ||= new Map();
      if (pass.uniformLookup.has(name)) {
        return pass.uniformLookup.get(name);
      }
      const cache = (uniforms) => {
        const resolved = [...new Set(uniforms)];
        pass.uniformLookup.set(name, resolved);
        return resolved;
      };
      const exact = pass.uniforms.get(name)
        || pass.uniforms.get(`params.${name}`)
        || pass.uniforms.get(`global.${name}`);
      if (exact) return cache([exact]);
      const normalizeUniformName = (value) => value
        .replace(/^RETROTUBE_FIELD_\d+_/i, "")
        .replace(/^_+/, "")
        .replace(/[^A-Za-z0-9]/g, "")
        .toLowerCase();
      const expected = normalizeUniformName(name);
      pass.normalizedUniformFields ||= [...pass.uniforms].map(([uniformName, uniform]) => {
        const [instance, leafName] = uniformName.split(/\.(?=[^.]+$)/);
        return {
          instance: normalizeUniformName(instance),
          leaf: normalizeUniformName(leafName || instance),
          uniform,
        };
      });
      const fields = pass.normalizedUniformFields;
      const sizeOwner = name.endsWith("Size")
        ? normalizeUniformName(name.slice(0, -"Size".length))
        : "";
      if (sizeOwner && !["input", "output", "source", "texture", "original"].includes(sizeOwner)) {
        const ownedSizes = fields
          .filter(({ instance, leaf }) => (
            instance.includes(sizeOwner)
            && ["videosize", "texturesize", "outputsize"].includes(leaf.replace(/\d+$/, ""))
          ))
          .map(({ uniform }) => uniform);
        if (ownedSizes.length) return cache(ownedSizes);
      }
      const matches = [];
      for (const { instance, leaf, uniform } of fields) {
        if (leaf.replace(/\d+$/, "") === "texture" && instance.includes(expected)) {
          matches.push(uniform);
        }
      }
      if (matches.length) return cache(matches);
      const leafMatches = [];
      for (const { instance, leaf, uniform } of fields) {
        if (leaf === expected || leaf.replace(/\d+$/, "") === expected) {
          leafMatches.push({ instance, uniform });
        }
      }
      if (["videosize", "texturesize", "outputsize"].includes(expected)) {
        const primaryInputs = leafMatches.filter(({ instance }) => /(?:vertex|fragment)in\d*$/.test(instance));
        if (primaryInputs.length) {
          return cache(primaryInputs.map(({ uniform }) => uniform));
        }
      }
      return cache(leafMatches.map(({ uniform }) => uniform));
    }

    checkError(pass, phase) {
      if (this.validated) {
        return;
      }
      const error = this.gl.getError();
      if (error !== this.gl.NO_ERROR) {
        let details = "";
        if (phase === "drawing") {
          this.gl.validateProgram(pass.program);
          const validationLog = (this.gl.getProgramInfoLog(pass.program) || "").trim();
          const samplerTypes = new Set([
            this.gl.SAMPLER_2D,
            this.gl.SAMPLER_CUBE,
            this.gl.SAMPLER_3D,
            this.gl.SAMPLER_2D_ARRAY,
            this.gl.INT_SAMPLER_2D,
            this.gl.UNSIGNED_INT_SAMPLER_2D,
          ]);
          const samplers = [...pass.uniforms]
            .filter(([, uniform]) => samplerTypes.has(uniform.type))
            .map(([name, uniform]) => `${name}=${this.gl.getUniform(pass.program, uniform.location)}`)
            .join(", ");
          details = `; framebuffer ${this.gl.checkFramebufferStatus(this.gl.FRAMEBUFFER)}`;
          if (validationLog) {
            details += `; ${validationLog}`;
          }
          if (samplers) {
            details += `; samplers ${samplers}`;
          }
        }
        throw new Error(`Pass ${pass.index + 1} WebGL error ${error} during ${phase}${details}`);
      }
    }

    setSize(pass, name, resource) {
      const uniforms = this.findUniforms(pass, name);
      if (!uniforms.length) {
        return;
      }
      const { width, height } = resource;
      for (const uniform of uniforms) {
        if (uniform.type === this.gl.FLOAT_VEC4) {
          this.gl.uniform4f(uniform.location, width, height, 1 / width, 1 / height);
        } else {
          this.gl.uniform2f(uniform.location, width, height);
        }
      }
    }

    textureParameters(pass, resource, sampling) {
      const gl = this.gl;
      const linear = sampling?.linear ?? true;
      const mipmap = sampling?.mipmap ?? false;
      const wrapMode = sampling?.wrapMode || "clamp_to_edge";
      const wrap = {
        clamp_to_border: gl.CLAMP_TO_EDGE,
        clamp_to_edge: gl.CLAMP_TO_EDGE,
        repeat: gl.REPEAT,
        mirrored_repeat: gl.MIRRORED_REPEAT,
      }[wrapMode];

      if (!this.isWebGL2 && (wrap !== gl.CLAMP_TO_EDGE || mipmap)
          && (!isPowerOfTwo(resource.width) || !isPowerOfTwo(resource.height))) {
        throw new Error(`Pass ${pass?.index + 1 || "lookup texture"} requires power-of-two input for ${mipmap ? "mipmapping" : wrapMode}`);
      }
      if (["r16f", "rg16f", "rgba16f", "rgba32f"].includes(resource.format)
          && linear && !this.floatLinearExtension) {
        throw new Error(`Pass ${pass?.index + 1 || "lookup texture"} requires linear filtering for floating-point textures`);
      }
      if (resource.format === "r32ui" && linear) {
        throw new Error(`Pass ${pass?.index + 1 || "lookup texture"} cannot linearly filter an integer texture`);
      }

      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, wrap);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, wrap);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, linear ? gl.LINEAR : gl.NEAREST);
      gl.texParameteri(
        gl.TEXTURE_2D,
        gl.TEXTURE_MIN_FILTER,
        mipmap ? (linear ? gl.LINEAR_MIPMAP_LINEAR : gl.NEAREST_MIPMAP_NEAREST) : (linear ? gl.LINEAR : gl.NEAREST),
      );
      if (mipmap) {
        gl.generateMipmap(gl.TEXTURE_2D);
      }
    }

    bindSampler(pass, name, resource, textureUnit, sampling = null) {
      const uniforms = this.findUniforms(pass, name);
      if (!uniforms.length || !resource) {
        return textureUnit;
      }
      if (textureUnit >= this.maxTextureUnits) {
        throw new Error(`Pass ${pass.index + 1} needs more than ${this.maxTextureUnits} texture units`);
      }

      const gl = this.gl;
      gl.activeTexture(gl.TEXTURE0 + textureUnit);
      gl.bindTexture(gl.TEXTURE_2D, resource.texture);
      this.textureParameters(pass, resource, sampling);
      for (const uniform of uniforms) {
        gl.uniform1i(uniform.location, textureUnit);
      }
      this.setSize(pass, `${name}Size`, resource);
      // RetroArch's legacy GLSL convention gives numbered texture samplers a
      // matching logical input size. The textures are not padded in this
      // renderer, so InputSize and TextureSize describe the same allocation.
      // CRT Royale relies on PassPrevNInputSize; leaving it at WebGL's
      // zero-initialized default collapses its sampling coordinates.
      if (name.endsWith("Texture")) {
        const owner = name.slice(0, -"Texture".length);
        this.setSize(pass, `${owner}InputSize`, resource);
      }
      return textureUnit + 1;
    }

    bindPrimarySampler(pass, resource) {
      const gl = this.gl;
      const bindings = ["Texture", "Source", "s_p", "decal"]
        .map((name) => [name, this.findUniform(pass, name)])
        .filter(([, uniform]) => uniform);
      gl.activeTexture(gl.TEXTURE0);
      gl.bindTexture(gl.TEXTURE_2D, resource.texture);
      // An optimized stage can expose only a pass alias (for example
      // tMagicBloom_Small) and no generic Source sampler. Applying the
      // primary pass's mipmap policy in that case is both unnecessary and can
      // be invalid for a floating-point texture that is still an FBO output.
      if (bindings.length) {
        this.textureParameters(pass, resource, pass);
      }
      for (const [name, uniform] of bindings) {
        gl.uniform1i(uniform.location, 0);
        this.setSize(pass, `${name}Size`, resource);
      }
      return 1;
    }

    targetSize(pass, source, viewport, isLast) {
      if (isLast) {
        return { width: viewport.width, height: viewport.height };
      }
      return {
        width: RETROARCH.computeAxisSize(pass.scaleTypeX, pass.scaleX, source.width, viewport.width),
        height: RETROARCH.computeAxisSize(pass.scaleTypeY, pass.scaleY, source.height, viewport.height),
      };
    }

    captureHistory(source) {
      if (!this.definition.historyLength) {
        return;
      }

      const gl = this.gl;
      let resource = this.history.length >= this.definition.historyLength
        ? this.history.pop()
        : null;
      if (!resource) {
        resource = {
          texture: gl.createTexture(),
          width: 0,
          height: 0,
          format: "rgba8",
        };
      }

      gl.bindTexture(gl.TEXTURE_2D, resource.texture);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
      if (resource.width !== source.width || resource.height !== source.height) {
        gl.texImage2D(
          gl.TEXTURE_2D,
          0,
          gl.RGBA,
          source.width,
          source.height,
          0,
          gl.RGBA,
          gl.UNSIGNED_BYTE,
          null,
        );
        resource.width = source.width;
        resource.height = source.height;
      }

      this.historyReadFramebuffer ||= gl.createFramebuffer();
      gl.bindFramebuffer(gl.FRAMEBUFFER, this.historyReadFramebuffer);
      gl.framebufferTexture2D(gl.FRAMEBUFFER, gl.COLOR_ATTACHMENT0, gl.TEXTURE_2D, source.texture, 0);
      if (gl.checkFramebufferStatus(gl.FRAMEBUFFER) !== gl.FRAMEBUFFER_COMPLETE) {
        throw new Error("Could not capture the source frame for shader history");
      }
      gl.bindTexture(gl.TEXTURE_2D, resource.texture);
      gl.copyTexSubImage2D(gl.TEXTURE_2D, 0, 0, 0, 0, 0, source.width, source.height);
      this.history.unshift(resource);
    }

    captureFeedback(outputs, viewport) {
      if (!this.definition.feedbackPasses.length) return;
      const gl = this.gl;
      const lastPass = this.passes.length - 1;
      for (const passIndex of this.definition.feedbackPasses) {
        const current = outputs[passIndex] || (passIndex === lastPass
          ? { width: viewport.width, height: viewport.height, framebuffer: null, format: "rgba8" }
          : null);
        if (!current) continue;
        const format = current.format || "rgba8";
        let resource = this.feedback.get(passIndex);
        if (!resource || resource.width !== current.width || resource.height !== current.height
            || resource.format !== format) {
          if (resource) gl.deleteTexture(resource.texture);
          const texture = gl.createTexture();
          gl.bindTexture(gl.TEXTURE_2D, texture);
          gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
          gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
          gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
          gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
          const internalFormat = {
            rgba8: gl.RGBA8,
            srgb: gl.SRGB8_ALPHA8,
            rgb10a2: gl.RGB10_A2,
            r16f: gl.R16F,
            rg16f: gl.RG16F,
            rgba16f: gl.RGBA16F,
            rgba32f: gl.RGBA32F,
            r32ui: gl.R32UI,
          }[format] || gl.RGBA8;
          if (this.isWebGL2) {
            gl.texStorage2D(gl.TEXTURE_2D, 1, internalFormat, current.width, current.height);
          } else {
            gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, current.width, current.height, 0, gl.RGBA, gl.UNSIGNED_BYTE, null);
          }
          resource = {
            texture,
            width: current.width,
            height: current.height,
            format,
          };
          this.feedback.set(passIndex, resource);
        }
        gl.bindFramebuffer(gl.FRAMEBUFFER, current.framebuffer);
        gl.bindTexture(gl.TEXTURE_2D, resource.texture);
        const sourceX = current.framebuffer ? 0 : viewport.left;
        const sourceY = current.framebuffer ? 0 : viewport.bottom;
        gl.copyTexSubImage2D(
          gl.TEXTURE_2D, 0, 0, 0, sourceX, sourceY, current.width, current.height,
        );
        const copyError = gl.getError();
        if (copyError !== gl.NO_ERROR) {
          throw new Error(`Could not capture PassFeedback${passIndex}: WebGL error ${copyError}`);
        }
      }
    }

    render({
      source,
      viewport,
      frameCount,
      parameterValues,
      presentToTarget = false,
    }) {
      const gl = this.gl;
      const outputs = [];
      const aliases = new Map();
      const lastPass = this.passes.length - 1;
      const captureLastPass = this.definition.feedbackPasses.includes(lastPass);
      const targetLastPass = captureLastPass || presentToTarget;
      let sizingSource = source;
      const targetCount = this.passes.length - (targetLastPass ? 0 : 1);
      for (let index = 0; index < targetCount; index += 1) {
        const pass = this.passes[index];
        const size = this.targetSize(pass, sizingSource, viewport, index === lastPass);
        sizingSource = this.ensureTarget(index, size.width, size.height, pass);
      }

      for (let index = 0; index < this.passes.length; index += 1) {
        const pass = this.passes[index];
        const current = index === 0 ? source : outputs[index - 1];
        const isLast = index === this.passes.length - 1;
        const size = this.targetSize(pass, current, viewport, isLast);
        const drawToTarget = !isLast || targetLastPass;

        if (drawToTarget) {
          const target = this.ensureTarget(index, size.width, size.height, pass);
          gl.bindFramebuffer(gl.FRAMEBUFFER, target.framebuffer);
          gl.viewport(0, 0, size.width, size.height);
        } else {
          gl.bindFramebuffer(gl.FRAMEBUFFER, null);
          gl.viewport(viewport.left, viewport.bottom, viewport.width, viewport.height);
        }
        this.checkError(pass, "render-target setup");

        if (drawToTarget && pass.targetFormat === "r32ui") {
          gl.clearBufferuiv(gl.COLOR, 0, new Uint32Array([0, 0, 0, 0]));
        } else {
          gl.clear(gl.COLOR_BUFFER_BIT);
        }
        gl.useProgram(pass.program);
        this.bindGeometry(pass);
        this.checkError(pass, "program and geometry setup");

        const mvp = this.findUniform(pass, "MVPMatrix")
          || this.findUniform(pass, "MVP")
          || this.findUniform(pass, "modelViewProj");
        if (mvp) {
          if (mvp.type === gl.FLOAT_MAT4) {
            gl.uniformMatrix4fv(mvp.location, false, IDENTITY_MATRIX);
          } else if (mvp.type === gl.FLOAT_VEC4 && mvp.size >= 4) {
            gl.uniform4fv(mvp.location, IDENTITY_MATRIX);
          }
        }
        this.setInteger(pass, "FrameDirection", 1);
        this.setInteger(pass, "FrameCount", pass.frameCountMod ? frameCount % pass.frameCountMod : frameCount);
        this.setFloat(pass, "frame_direction", 1);
        this.setFloat(pass, "frame_count", pass.frameCountMod ? frameCount % pass.frameCountMod : frameCount);
        this.setSize(pass, "InputSize", current);
        this.setSize(pass, "TextureSize", current);
        this.setSize(pass, "OutputSize", size);
        this.setSize(pass, "OrigInputSize", source);
        this.setSize(pass, "OrigTextureSize", source);
        this.setSize(pass, "SourceSize", current);
        this.setSize(pass, "OriginalSize", source);
        this.setSize(pass, "FinalViewportSize", viewport);
        this.setSize(pass, "video_size", current);
        this.setSize(pass, "texture_size", current);
        this.setSize(pass, "output_size", size);
        this.setSize(pass, "orig_video_size", source);
        this.setSize(pass, "orig_texture_size", source);
        this.setSize(pass, "orig_output_size", source);

        for (const parameter of this.definition.parameters) {
          const requested = parameterValues[parameter.id];
          const value = Number.isFinite(requested)
            ? clamp(requested, parameter.min, parameter.max)
            : parameter.value;
          this.setFloat(pass, parameter.id, value);
        }
        this.checkError(pass, "parameter binding");

        // Reserve unit zero for the current pass input even when a legacy
        // shader calls it Source or s_p. Unknown sampler aliases also default
        // to zero, which is safer than leaving the output target bound there.
        let textureUnit = this.bindPrimarySampler(pass, current);
        this.checkError(pass, "primary sampler binding");
        textureUnit = this.bindSampler(pass, "OrigTexture", source, textureUnit);
        textureUnit = this.bindSampler(pass, "Original", source, textureUnit);
        textureUnit = this.bindSampler(pass, "ORIG", source, textureUnit);
        textureUnit = this.bindSampler(pass, "ORIGtex", source, textureUnit);

        if (this.definition.format === "slangp") {
          textureUnit = this.bindSampler(pass, "OriginalHistory0", source, textureUnit);
          for (let historyIndex = 1; historyIndex <= this.definition.historyLength; historyIndex += 1) {
            textureUnit = this.bindSampler(
              pass,
              `OriginalHistory${historyIndex}`,
              this.history[historyIndex - 1] || source,
              textureUnit,
            );
          }
        } else {
          for (let historyIndex = 0; historyIndex < this.definition.historyLength; historyIndex += 1) {
            const historyResource = this.history[historyIndex] || source;
            const previousName = historyIndex === 0 ? "PrevTexture" : `Prev${historyIndex}Texture`;
            textureUnit = this.bindSampler(pass, previousName, historyResource, textureUnit);
            textureUnit = this.bindSampler(
              pass,
              `OriginalHistory${historyIndex}Texture`,
              historyResource,
              textureUnit,
            );
            textureUnit = this.bindSampler(
              pass,
              historyIndex === 0 ? "PREV" : `PREV${historyIndex}`,
              historyResource,
              textureUnit,
            );
          }
        }

        for (const asset of this.definition.textures) {
          textureUnit = this.bindSampler(
            pass,
            asset.name,
            this.externalTextures.get(asset.name),
            textureUnit,
            asset,
          );
        }
        this.checkError(pass, "source, history, and lookup texture binding");

        for (let passIndex = 0; passIndex < index; passIndex += 1) {
          textureUnit = this.bindSampler(pass, `Pass${passIndex}Texture`, outputs[passIndex], textureUnit);
          textureUnit = this.bindSampler(pass, `PassOutput${passIndex}`, outputs[passIndex], textureUnit);
        }
        for (const passIndex of this.definition.feedbackPasses) {
          const resource = this.feedback.get(passIndex) || source;
          textureUnit = this.bindSampler(pass, `PassFeedback${passIndex}`, resource, textureUnit);
          if (this.definition.format === "cgp" && passIndex === index) {
            textureUnit = this.bindSampler(pass, "FEEDBACK", resource, textureUnit);
          }
          const feedbackAlias = this.passes[passIndex]?.alias;
          if (feedbackAlias) {
            textureUnit = this.bindSampler(pass, `${feedbackAlias}Feedback`, resource, textureUnit);
          }
        }
        for (let distance = 1; distance <= index; distance += 1) {
          textureUnit = this.bindSampler(pass, `PassPrev${distance}Texture`, outputs[index - distance], textureUnit);
          textureUnit = this.bindSampler(pass, `PASSPREV${distance}`, outputs[index - distance], textureUnit);
        }
        for (const [alias, resource] of aliases) {
          textureUnit = this.bindSampler(pass, alias, resource, textureUnit);
          textureUnit = this.bindSampler(pass, `${alias}Texture`, resource, textureUnit);
        }
        this.checkError(pass, "uniform and texture binding");

        gl.drawArrays(gl.TRIANGLES, 0, 6);
        this.checkError(pass, "drawing");

        if (drawToTarget) {
          outputs[index] = this.targets[index];
          if (pass.alias) {
            aliases.set(pass.alias, outputs[index]);
          }
        }
        if (isLast && captureLastPass && !presentToTarget) {
          gl.bindFramebuffer(gl.READ_FRAMEBUFFER, outputs[index].framebuffer);
          gl.bindFramebuffer(gl.DRAW_FRAMEBUFFER, null);
          gl.blitFramebuffer(
            0, 0, size.width, size.height,
            viewport.left, viewport.bottom, viewport.left + viewport.width, viewport.bottom + viewport.height,
            gl.COLOR_BUFFER_BIT, gl.NEAREST,
          );
          this.checkError(pass, "final feedback pass presentation");
        }
      }

      this.captureHistory(source);
      this.captureFeedback(outputs, viewport);
      this.validated = true;
      return presentToTarget ? outputs[lastPass] : null;
    }
  }

  class RetroTubeRenderer {
    constructor() {
      this.settings = { ...DEFAULT_SETTINGS };
      this.video = null;
      this.canvas = null;
      this.fpsOverlay = null;
      this.gl = null;
      this.vertexBuffer = null;
      this.sourceTexture = null;
      this.sourceCanvas = document.createElement("canvas");
      this.sourceContext = this.sourceCanvas.getContext("2d", { alpha: false });
      this.builtinProgram = null;
      this.builtinLocations = null;
      this.presentationProgram = null;
      this.presentationLocations = null;
      this.presentationTarget = null;
      this.kokoLowFrequencyProgram = null;
      this.kokoLowFrequencyLocations = null;
      this.kokoBezelProgram = null;
      this.kokoBezelLocations = null;
      this.kokoReflectionPreProgram = null;
      this.kokoReflectionPreLocations = null;
      this.kokoReflectionBlurProgram = null;
      this.kokoReflectionBlurLocations = null;
      this.kokoAmbientProgram = null;
      this.kokoAmbientLocations = null;
      this.kokoBezelTextures = null;
      this.kokoBezelLoadPromise = null;
      this.kokoLowFrequencyTarget = null;
      this.kokoReflectionPreTarget = null;
      this.kokoReflectionTarget = null;
      this.kokoAmbientTargets = [null, null];
      this.kokoAmbientIndex = 0;
      this.bezelCropCanvas = document.createElement("canvas");
      this.bezelCropContext = this.bezelCropCanvas.getContext("2d", {
        alpha: false,
        willReadFrequently: true,
      });
      this.bezelCrop = { left: 0, top: 0, right: 0, bottom: 0 };
      this.bezelCropInitialized = false;
      this.bezelCropPending = null;
      this.bezelCropPendingSamples = 0;
      this.bezelCropLastSample = -Infinity;
      this.bezelCropUnavailable = false;
      this.retroPipeline = null;
      this.retroDefinition = null;
      this.pipelineLoadToken = 0;
      this.resizeObserver = null;
      this.mutationObserver = null;
      this.frameRequest = null;
      this.frameRequestKind = null;
      this.lastDecodedFrame = -1;
      this.frameCount = 0;
      this.fpsTimer = null;
      this.fpsSampleTime = 0;
      this.fpsSampleFrameCount = 0;
      this.cpuSampleMilliseconds = 0;
      this.gpuTimer = null;
      this.gpuFrameMilliseconds = null;
      this.audioGraph = null;
      this.audioTimingError = "";
      this.videoDelayFrames = [];
      this.videoDelayCanvas = null;
      this.videoDelayContext = null;
      this.videoDelayPrimed = false;
      this.running = false;
      this.status = "waiting";
      this.errorMessage = "";
      this.discoveryTimer = null;
      this.boundVideoEvents = new Map();
    }

    start() {
      this.mutationObserver = new MutationObserver(() => this.scheduleDiscovery());
      this.mutationObserver.observe(document.documentElement, { childList: true, subtree: true });
      document.addEventListener("yt-navigate-finish", () => this.scheduleDiscovery());
      window.addEventListener("resize", () => this.resize());
      document.addEventListener("fullscreenchange", () => this.resize());
      this.discoverVideo();
    }

    scheduleDiscovery() {
      clearTimeout(this.discoveryTimer);
      this.discoveryTimer = setTimeout(() => this.discoverVideo(), 80);
    }

    discoverVideo() {
      if (this.video?.isConnected) {
        return;
      }

      const candidates = [...document.querySelectorAll("video")]
        .filter((video) => {
          const rect = video.getBoundingClientRect();
          return rect.width >= 160 && rect.height >= 90;
        })
        .sort((a, b) => {
          const aRect = a.getBoundingClientRect();
          const bRect = b.getBoundingClientRect();
          return bRect.width * bRect.height - aRect.width * aRect.height;
        });

      if (candidates[0]) {
        this.attach(candidates[0]);
      } else {
        this.status = this.settings.enabled ? "waiting" : "disabled";
      }
    }

    attach(video) {
      this.detach();
      this.video = video;
      this.canvas = document.createElement("canvas");
      this.canvas.className = "retrotube-canvas";
      this.canvas.hidden = true;
      this.canvas.setAttribute("aria-hidden", "true");
      video.parentElement?.append(this.canvas);
      this.fpsOverlay = document.createElement("div");
      this.fpsOverlay.className = "retrotube-fps";
      this.fpsOverlay.hidden = true;
      this.fpsOverlay.setAttribute("aria-hidden", "true");
      this.fpsOverlay.textContent = "0 FPS";
      video.parentElement?.append(this.fpsOverlay);

      if (!this.canvas.isConnected) {
        this.fail("Could not attach to the YouTube player");
        return;
      }

      this.resizeObserver = new ResizeObserver(() => this.resize());
      this.resizeObserver.observe(video);
      this.bindVideoEvent("loadeddata", () => {
        this.resetBezelCrop();
        if (this.videoDelayMilliseconds() === 0) {
          this.render(performance.now());
        } else {
          this.resetVideoDelay();
          this.render(performance.now());
        }
        this.startLoop();
      });
      this.bindVideoEvent("seeked", () => {
        if (this.videoDelayMilliseconds() === 0) {
          this.render(performance.now());
        } else {
          this.resetVideoDelay();
          this.render(performance.now());
        }
      });
      this.bindVideoEvent("resize", () => this.resize());
      this.bindVideoEvent("play", () => this.startLoop());
      this.bindVideoEvent("emptied", () => {
        this.resetBezelCrop();
        this.stopLoop();
        this.showOriginal("waiting");
      });

      try {
        this.initializeWebGL();
      } catch (error) {
        this.fail(`WebGL setup failed: ${error.message}`);
        return;
      }

      this.resize();
      this.apply(this.settings);
    }

    bindVideoEvent(name, handler) {
      this.video.addEventListener(name, handler);
      this.boundVideoEvents.set(name, handler);
    }

    initializeWebGL() {
      const contextOptions = {
        alpha: false,
        antialias: false,
        depth: false,
        desynchronized: true,
        preserveDrawingBuffer: false,
      };
      const gl = this.canvas.getContext("webgl2", contextOptions)
        || this.canvas.getContext("webgl", contextOptions);
      if (!gl) {
        throw new Error("WebGL is unavailable");
      }

      this.gl = gl;
      this.vertexBuffer = gl.createBuffer();
      gl.bindBuffer(gl.ARRAY_BUFFER, this.vertexBuffer);
      gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([
        -1, -1, 0, 1, 0, 0, 0, 1,
         1, -1, 0, 1, 1, 0, 0, 1,
        -1,  1, 0, 1, 0, 1, 0, 1,
        -1,  1, 0, 1, 0, 1, 0, 1,
         1, -1, 0, 1, 1, 0, 0, 1,
         1,  1, 0, 1, 1, 1, 0, 1,
      ]), gl.STATIC_DRAW);

      const isWebGL2 = /^WebGL 2\b/.test(gl.getParameter(gl.VERSION));
      const gpuTimerExtension = gl.getExtension(
        isWebGL2 ? "EXT_disjoint_timer_query_webgl2" : "EXT_disjoint_timer_query",
      );
      this.gpuTimer = gpuTimerExtension
        ? {
            extension: gpuTimerExtension,
            isWebGL2,
            active: null,
            pending: null,
          }
        : null;
      this.builtinProgram = createProgram(
        gl,
        isWebGL2 ? SHADERS.VERTEX_SOURCE_WEBGL2 : SHADERS.VERTEX_SOURCE,
        isWebGL2 ? SHADERS.FRAGMENT_SOURCE_WEBGL2 : SHADERS.FRAGMENT_SOURCE,
        "Built-in shader",
      );
      this.builtinLocations = {
        position: gl.getAttribLocation(this.builtinProgram, "a_position"),
        video: gl.getUniformLocation(this.builtinProgram, "u_video"),
        sourceSize: gl.getUniformLocation(this.builtinProgram, "u_source_size"),
        outputSize: gl.getUniformLocation(this.builtinProgram, "u_output_size"),
        intensity: gl.getUniformLocation(this.builtinProgram, "u_intensity"),
        pixelSize: gl.getUniformLocation(this.builtinProgram, "u_pixel_size"),
        time: gl.getUniformLocation(this.builtinProgram, "u_time"),
        preset: gl.getUniformLocation(this.builtinProgram, "u_preset"),
      };
      this.presentationProgram = createProgram(
        gl,
        isWebGL2 ? SHADERS.VERTEX_SOURCE_WEBGL2 : SHADERS.VERTEX_SOURCE,
        isWebGL2
          ? SHADERS.PRESENT_FRAGMENT_SOURCE_WEBGL2
          : SHADERS.PRESENT_FRAGMENT_SOURCE,
        "Aperture warp",
      );
      this.presentationLocations = {
        position: gl.getAttribLocation(this.presentationProgram, "a_position"),
        frame: gl.getUniformLocation(this.presentationProgram, "u_frame"),
        outputSize: gl.getUniformLocation(this.presentationProgram, "u_output_size"),
        warp: gl.getUniformLocation(this.presentationProgram, "u_aperture_warp"),
      };
      this.kokoLowFrequencyProgram = createProgram(
        gl,
        isWebGL2 ? SHADERS.VERTEX_SOURCE_WEBGL2 : SHADERS.VERTEX_SOURCE,
        isWebGL2
          ? SHADERS.KOKO_LOW_FREQUENCY_FRAGMENT_SOURCE_WEBGL2
          : SHADERS.KOKO_LOW_FREQUENCY_FRAGMENT_SOURCE,
        "Koko-AIO low-frequency light source",
      );
      this.kokoLowFrequencyLocations = {
        position: gl.getAttribLocation(this.kokoLowFrequencyProgram, "a_position"),
        frame: gl.getUniformLocation(this.kokoLowFrequencyProgram, "u_frame"),
        inputSize: gl.getUniformLocation(
          this.kokoLowFrequencyProgram,
          "u_input_size",
        ),
        contentCrop: gl.getUniformLocation(
          this.kokoLowFrequencyProgram,
          "u_content_crop",
        ),
      };
      this.kokoReflectionPreProgram = createProgram(
        gl,
        isWebGL2 ? SHADERS.VERTEX_SOURCE_WEBGL2 : SHADERS.VERTEX_SOURCE,
        isWebGL2
          ? SHADERS.KOKO_REFLECTION_PRE_FRAGMENT_SOURCE_WEBGL2
          : SHADERS.KOKO_REFLECTION_PRE_FRAGMENT_SOURCE,
        "Koko-AIO reflection pre-blur",
      );
      this.kokoReflectionPreLocations = {
        position: gl.getAttribLocation(this.kokoReflectionPreProgram, "a_position"),
        frame: gl.getUniformLocation(this.kokoReflectionPreProgram, "u_frame"),
        outputSize: gl.getUniformLocation(
          this.kokoReflectionPreProgram,
          "u_output_size",
        ),
        contentCrop: gl.getUniformLocation(
          this.kokoReflectionPreProgram,
          "u_content_crop",
        ),
        reflectionSharpness: gl.getUniformLocation(
          this.kokoReflectionPreProgram,
          "u_reflection_sharpness",
        ),
      };
      this.kokoReflectionBlurProgram = createProgram(
        gl,
        isWebGL2 ? SHADERS.VERTEX_SOURCE_WEBGL2 : SHADERS.VERTEX_SOURCE,
        isWebGL2
          ? SHADERS.KOKO_REFLECTION_BLUR_FRAGMENT_SOURCE_WEBGL2
          : SHADERS.KOKO_REFLECTION_BLUR_FRAGMENT_SOURCE,
        "Koko-AIO reflection blur",
      );
      this.kokoReflectionBlurLocations = {
        position: gl.getAttribLocation(this.kokoReflectionBlurProgram, "a_position"),
        preblur: gl.getUniformLocation(
          this.kokoReflectionBlurProgram,
          "u_preblur",
        ),
        lowFrequency: gl.getUniformLocation(
          this.kokoReflectionBlurProgram,
          "u_low_frequency",
        ),
        sideshade: gl.getUniformLocation(
          this.kokoReflectionBlurProgram,
          "u_sideshade",
        ),
        outputSize: gl.getUniformLocation(
          this.kokoReflectionBlurProgram,
          "u_output_size",
        ),
        reflectionStrength: gl.getUniformLocation(
          this.kokoReflectionBlurProgram,
          "u_reflection_strength",
        ),
        diffusionStrength: gl.getUniformLocation(
          this.kokoReflectionBlurProgram,
          "u_diffusion_strength",
        ),
        cornerDark: gl.getUniformLocation(
          this.kokoReflectionBlurProgram,
          "u_corner_dark",
        ),
        reflectionContrast: gl.getUniformLocation(
          this.kokoReflectionBlurProgram,
          "u_reflection_contrast",
        ),
        reflectionNoFadeout: gl.getUniformLocation(
          this.kokoReflectionBlurProgram,
          "u_reflection_no_fadeout",
        ),
      };
      this.kokoAmbientProgram = createProgram(
        gl,
        isWebGL2 ? SHADERS.VERTEX_SOURCE_WEBGL2 : SHADERS.VERTEX_SOURCE,
        isWebGL2
          ? SHADERS.KOKO_AMBIENT_FRAGMENT_SOURCE_WEBGL2
          : SHADERS.KOKO_AMBIENT_FRAGMENT_SOURCE,
        "Koko-AIO temporal ambient light",
      );
      this.kokoAmbientLocations = {
        position: gl.getAttribLocation(this.kokoAmbientProgram, "a_position"),
        lowFrequency: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_low_frequency",
        ),
        previous: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_previous_ambient",
        ),
        outputSize: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_output_size",
        ),
        frameAspect: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_frame_aspect",
        ),
        styleMode: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_style_mode",
        ),
        backgroundZoom: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_background_zoom",
        ),
        backgroundOffset: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_background_offset",
        ),
        screenMin: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_screen_min",
        ),
        screenMax: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_screen_max",
        ),
        contentAspect: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_content_aspect",
        ),
        contentZoom: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_content_zoom",
        ),
        contentOffset: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_content_offset",
        ),
        ambientEnabled: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_ambient_enabled",
        ),
        ambientSteps: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_ambient_steps",
        ),
        ambientFalloff: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_ambient_falloff",
        ),
        ambientPower: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_ambient_power",
        ),
        ambientGamma: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_ambient_gamma",
        ),
        ambientStretch: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_ambient_stretch",
        ),
        ambientLedOffset: gl.getUniformLocation(
          this.kokoAmbientProgram,
          "u_ambient_led_offset",
        ),
      };
      this.kokoBezelProgram = createProgram(
        gl,
        isWebGL2 ? SHADERS.VERTEX_SOURCE_WEBGL2 : SHADERS.VERTEX_SOURCE,
        isWebGL2
          ? SHADERS.KOKO_BEZEL_FRAGMENT_SOURCE_WEBGL2
          : SHADERS.KOKO_BEZEL_FRAGMENT_SOURCE,
        "Koko-AIO bezel compositor",
      );
      this.kokoBezelLocations = {
        position: gl.getAttribLocation(this.kokoBezelProgram, "a_position"),
        frame: gl.getUniformLocation(this.kokoBezelProgram, "u_frame"),
        background: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_koko_background",
        ),
        monitor: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_koko_monitor",
        ),
        reflection: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_koko_reflection",
        ),
        ambient: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_koko_ambient",
        ),
        outputSize: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_output_size",
        ),
        frameAspect: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_frame_aspect",
        ),
        apertureWarp: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_aperture_warp",
        ),
        styleMode: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_style_mode",
        ),
        backgroundZoom: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_background_zoom",
        ),
        backgroundAspect: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_background_aspect",
        ),
        backgroundOffset: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_background_offset",
        ),
        backgroundImageEnabled: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_background_image_enabled",
        ),
        flipY: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_flip_y",
        ),
        screenMin: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_screen_min",
        ),
        screenMax: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_screen_max",
        ),
        contentAspect: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_content_aspect",
        ),
        contentZoom: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_content_zoom",
        ),
        contentOffset: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_content_offset",
        ),
        nightStrength: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_night_strength",
        ),
        ambientOverBezel: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_ambient_over_bezel",
        ),
        ambientOverBezelSize: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_ambient_over_bezel_size",
        ),
        ambientAddOnBlack: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_ambient_add_on_black",
        ),
        specularStrength: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_specular_strength",
        ),
        roughness: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_roughness",
        ),
        bezelColor: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_bezel_color",
        ),
        bezelContrast: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_bezel_contrast",
        ),
        contentCrop: gl.getUniformLocation(
          this.kokoBezelProgram,
          "u_content_crop",
        ),
      };

      this.sourceTexture = gl.createTexture();
      gl.bindTexture(gl.TEXTURE_2D, this.sourceTexture);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
      gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL, true);
      gl.clearColor(0, 0, 0, 1);
      gl.disable(gl.BLEND);

      this.canvas.addEventListener("webglcontextlost", (event) => {
        event.preventDefault();
        this.fail("The WebGL context was lost; reload the tab");
      });
    }

    async loadKokoBezelTexture(path) {
      const gl = this.gl;
      const response = await fetch(chrome.runtime.getURL(path));
      if (!response.ok) {
        throw new Error(`${path}: HTTP ${response.status}`);
      }
      const bitmap = await createImageBitmap(await response.blob(), {
        colorSpaceConversion: "none",
        imageOrientation: "none",
        premultiplyAlpha: "none",
      });
      if (this.gl !== gl) {
        bitmap.close();
        throw new Error("WebGL context changed while loading Koko-AIO assets");
      }

      const texture = gl.createTexture();
      gl.bindTexture(gl.TEXTURE_2D, texture);
      gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL, false);
      gl.pixelStorei(gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL, false);
      gl.pixelStorei(gl.UNPACK_COLORSPACE_CONVERSION_WEBGL, gl.NONE);
      gl.texImage2D(
        gl.TEXTURE_2D,
        0,
        gl.RGBA,
        gl.RGBA,
        gl.UNSIGNED_BYTE,
        bitmap,
      );
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
      gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL, true);
      const resource = {
        texture,
        width: bitmap.width,
        height: bitmap.height,
      };
      bitmap.close();
      return resource;
    }

    async ensureKokoBezelTextures() {
      if (this.kokoBezelTextures) {
        return this.kokoBezelTextures;
      }
      if (!this.kokoBezelLoadPromise) {
        const assets = Object.entries(KOKO_BEZEL_ASSETS);
        this.kokoBezelLoadPromise = Promise.all(
          assets.map(([, path]) => this.loadKokoBezelTexture(path)),
        ).then((resources) => {
          this.kokoBezelTextures = Object.fromEntries(
            assets.map(([name], index) => [name, resources[index]]),
          );
          return this.kokoBezelTextures;
        }).catch((error) => {
          this.kokoBezelLoadPromise = null;
          throw error;
        });
      }
      return this.kokoBezelLoadPromise;
    }

    setAudioDelay(seconds) {
      const graph = this.audioGraph;
      if (!graph) return;
      const time = graph.context.currentTime;
      graph.delay.delayTime.cancelScheduledValues(time);
      graph.delay.delayTime.setValueAtTime(clamp(seconds, 0, 2), time);
    }

    configureAudioTiming() {
      const delaySeconds = this.settings.enabled
        ? Math.max(0, this.settings.audioTimingMs) / 1000
        : 0;
      if (delaySeconds === 0) {
        this.setAudioDelay(0);
        return;
      }
      if (!this.video) return;

      if (!this.audioGraph) {
        try {
          const AudioContextClass = globalThis.AudioContext || globalThis.webkitAudioContext;
          if (!AudioContextClass) {
            throw new Error("Web Audio is unavailable");
          }
          const context = new AudioContextClass({ latencyHint: "interactive" });
          const source = context.createMediaElementSource(this.video);
          const delay = context.createDelay(2);
          source.connect(delay);
          delay.connect(context.destination);
          this.audioGraph = { context, source, delay };
        } catch (error) {
          this.audioTimingError = `Audio delay unavailable: ${error.message}`;
          return;
        }
      }

      this.setAudioDelay(delaySeconds);
      if (this.audioGraph.context.state === "suspended") {
        this.audioGraph.context.resume().catch((error) => {
          this.audioTimingError = `Audio delay unavailable: ${error.message}`;
        });
      }
    }

    videoDelayMilliseconds() {
      return Math.max(0, -this.settings.audioTimingMs);
    }

    clearVideoDelay() {
      for (const frame of this.videoDelayFrames) {
        frame.element.close();
      }
      this.videoDelayFrames = [];
      this.videoDelayCanvas = null;
      this.videoDelayContext = null;
      this.videoDelayPrimed = false;
    }

    resetVideoDelay() {
      this.clearVideoDelay();
    }

    delayedSourceSize() {
      const nativeWidth = this.video.videoWidth;
      const nativeHeight = this.video.videoHeight;
      const retroEntry = CATALOG.getRetroArch(this.settings.preset);
      let height = retroEntry && this.settings.inputHeight > 0
        ? this.settings.inputHeight
        : nativeHeight;
      let width = Math.max(1, Math.round(height * nativeWidth / nativeHeight));

      const bufferedFrames = Math.ceil(
        this.videoDelayMilliseconds() * VIDEO_DELAY_ASSUMED_FPS / 1000,
      ) + 4;
      const maxPixels = Math.max(
        1,
        Math.floor(VIDEO_DELAY_MEMORY_BYTES / (bufferedFrames * 4)),
      );
      if (width * height > maxPixels) {
        const scale = Math.sqrt(maxPixels / (width * height));
        width = Math.max(1, Math.floor(width * scale));
        height = Math.max(1, Math.floor(height * scale));
      }
      return { width, height };
    }

    captureDelayedFrame(now) {
      const { width, height } = this.delayedSourceSize();
      if (
        !this.videoDelayCanvas
        || this.videoDelayCanvas.width !== width
        || this.videoDelayCanvas.height !== height
      ) {
        this.clearVideoDelay();
        this.videoDelayCanvas = new OffscreenCanvas(width, height);
        this.videoDelayContext = this.videoDelayCanvas.getContext("2d", {
          alpha: false,
          desynchronized: true,
        });
      }
      if (!this.videoDelayContext) {
        throw new Error("Could not create the video timing buffer");
      }

      this.videoDelayContext.setTransform(1, 0, 0, -1, 0, height);
      this.videoDelayContext.drawImage(this.video, 0, 0, width, height);
      this.videoDelayContext.resetTransform();
      const element = this.videoDelayCanvas.transferToImageBitmap();
      this.videoDelayFrames.push({
        element,
        width,
        height,
        readyAt: now + this.videoDelayMilliseconds(),
      });

      const maximumFrames = Math.ceil(
        this.videoDelayMilliseconds() * VIDEO_DELAY_ASSUMED_FPS / 1000,
      ) + 12;
      while (this.videoDelayFrames.length > maximumFrames) {
        this.videoDelayFrames.shift().element.close();
      }
    }

    renderDelayedFrame(now) {
      let frame = null;
      while (this.videoDelayFrames[0]?.readyAt <= now) {
        frame?.element.close();
        frame = this.videoDelayFrames.shift();
      }
      if (!frame) return false;
      try {
        this.render(now, frame);
        this.videoDelayPrimed = true;
      } finally {
        frame.element.close();
      }
      return true;
    }

    resize() {
      if (!this.video || !this.canvas || !this.gl) {
        return;
      }

      const cssWidth = Math.max(1, this.video.offsetWidth);
      const cssHeight = Math.max(1, this.video.offsetHeight);
      const isRetroArch = Boolean(CATALOG.getRetroArch(this.settings.preset));
      let renderScale;
      if (isRetroArch && this.settings.outputHeight > 0) {
        renderScale = Math.min(1, this.settings.outputHeight / cssHeight);
      } else {
        const baseScale = Math.min(window.devicePixelRatio || 1, 2);
        const sizeLimit = Math.min(
          1,
          3840 / (cssWidth * baseScale),
          2160 / (cssHeight * baseScale),
        );
        renderScale = baseScale * sizeLimit;
      }
      const width = Math.max(1, Math.round(cssWidth * renderScale));
      const height = Math.max(1, Math.round(cssHeight * renderScale));

      this.canvas.style.left = `${this.video.offsetLeft}px`;
      this.canvas.style.top = `${this.video.offsetTop}px`;
      this.canvas.style.width = `${cssWidth}px`;
      this.canvas.style.height = `${cssHeight}px`;
      if (this.fpsOverlay) {
        this.fpsOverlay.style.left = `${this.video.offsetLeft + cssWidth - 10}px`;
        this.fpsOverlay.style.top = `${this.video.offsetTop + 10}px`;
      }

      const canvasResized = this.canvas.width !== width || this.canvas.height !== height;
      if (canvasResized) {
        this.canvas.width = width;
        this.canvas.height = height;
      }

      if (this.videoDelayMilliseconds() === 0) {
        this.render(performance.now());
      }
    }

    async apply(settings) {
      const previousAudioTimingMs = this.settings.audioTimingMs;
      const previousBezelStyle = this.settings.bezelStyle;
      const previousBezelAutoCrop = this.settings.bezelAutoCrop;
      this.settings = normalizeSettings(settings);
      this.errorMessage = "";
      this.audioTimingError = "";
      this.configureAudioTiming();

      if (this.settings.audioTimingMs !== previousAudioTimingMs) {
        this.clearVideoDelay();
      }
      if (this.settings.bezelStyle !== previousBezelStyle) {
        this.kokoAmbientIndex = 0;
        for (const target of this.kokoAmbientTargets) {
          if (!target) continue;
          this.gl.bindFramebuffer(this.gl.FRAMEBUFFER, target.framebuffer);
          this.gl.viewport(0, 0, target.width, target.height);
          this.gl.clearColor(0, 0, 0, 0);
          this.gl.clear(this.gl.COLOR_BUFFER_BIT);
          this.gl.clearColor(0, 0, 0, 1);
        }
      }
      if (this.settings.bezelAutoCrop !== previousBezelAutoCrop) {
        this.resetBezelCrop();
      }

      if (!this.settings.enabled) {
        this.setAudioDelay(0);
        this.clearVideoDelay();
        this.showOriginal("disabled");
        this.stopLoop();
        return;
      }
      if (!this.video?.isConnected || !this.gl) {
        this.status = "waiting";
        this.discoverVideo();
        return;
      }

      if (this.settings.bezelStyle !== "off" && !this.kokoBezelTextures) {
        this.showOriginal("loading");
        this.stopLoop();
        try {
          await this.ensureKokoBezelTextures();
        } catch (error) {
          this.fail(`Koko-AIO bezel failed: ${error.message}`);
          return;
        }
      }

      const retroEntry = CATALOG.getRetroArch(this.settings.preset);
      if (retroEntry && this.retroDefinition?.id !== retroEntry.id) {
        const loadToken = ++this.pipelineLoadToken;
        this.showOriginal("loading");
        this.stopLoop();
        try {
          const definition = await RETROARCH.loadPreset(retroEntry);
          if (loadToken !== this.pipelineLoadToken) {
            return;
          }
          const pipeline = await RetroArchPipeline.create(this.gl, definition, this.vertexBuffer);
          if (loadToken !== this.pipelineLoadToken) {
            pipeline.destroy();
            return;
          }
          this.retroPipeline?.destroy();
          this.retroPipeline = pipeline;
          this.retroDefinition = definition;
        } catch (error) {
          if (loadToken === this.pipelineLoadToken) {
            this.retroPipeline?.destroy();
            this.retroPipeline = null;
            this.retroDefinition = null;
            this.fail(`RetroArch preset failed: ${error.message}`);
          }
          return;
        }
      } else if (!retroEntry) {
        this.pipelineLoadToken += 1;
      }

      this.resize();
      if (this.status !== "error") {
        this.startLoop();
      }
    }

    prepareSource() {
      const nativeWidth = this.video.videoWidth;
      const nativeHeight = this.video.videoHeight;
      const retroEntry = CATALOG.getRetroArch(this.settings.preset);
      if (!retroEntry || this.settings.inputHeight === 0) {
        return { element: this.video, width: nativeWidth, height: nativeHeight };
      }

      const height = this.settings.inputHeight;
      const width = Math.max(1, Math.round(height * nativeWidth / nativeHeight));
      if (this.sourceCanvas.width !== width || this.sourceCanvas.height !== height) {
        this.sourceCanvas.width = width;
        this.sourceCanvas.height = height;
      }
      this.sourceContext.drawImage(this.video, 0, 0, width, height);
      return { element: this.sourceCanvas, width, height };
    }

    resetBezelCrop() {
      this.bezelCrop = { left: 0, top: 0, right: 0, bottom: 0 };
      this.bezelCropInitialized = false;
      this.bezelCropPending = null;
      this.bezelCropPendingSamples = 0;
      this.bezelCropLastSample = -Infinity;
      this.bezelCropUnavailable = false;
    }

    rejectBezelCropCandidate() {
      this.bezelCropPending = null;
      this.bezelCropPendingSamples = 0;
    }

    updateBezelCrop(now) {
      if (
        !this.settings.bezelAutoCrop
        || this.settings.bezelStyle === "off"
        || this.bezelCropInitialized
        || this.bezelCropUnavailable
        || now - this.bezelCropLastSample < BEZEL_CROP_SAMPLE_INTERVAL_MS
      ) {
        return;
      }
      this.bezelCropLastSample = now;

      const nativeWidth = this.video.videoWidth;
      const nativeHeight = this.video.videoHeight;
      if (!nativeWidth || !nativeHeight || !this.bezelCropContext) {
        return;
      }

      const width = BEZEL_CROP_SAMPLE_WIDTH;
      const height = Math.max(2, Math.round(width * nativeHeight / nativeWidth));
      if (
        this.bezelCropCanvas.width !== width
        || this.bezelCropCanvas.height !== height
      ) {
        this.bezelCropCanvas.width = width;
        this.bezelCropCanvas.height = height;
      }

      let pixels;
      try {
        this.bezelCropContext.drawImage(this.video, 0, 0, width, height);
        pixels = this.bezelCropContext.getImageData(0, 0, width, height).data;
      } catch {
        // Some protected streams permit WebGL presentation but prohibit
        // JavaScript pixel reads. Keep the complete frame in that case.
        this.bezelCropUnavailable = true;
        this.bezelCrop = { left: 0, top: 0, right: 0, bottom: 0 };
        return;
      }

      const pixel = (x, y) => {
        const offset = (y * width + x) * 4;
        return [pixels[offset], pixels[offset + 1], pixels[offset + 2]];
      };
      const corners = [
        pixel(1, 1),
        pixel(width - 2, 1),
        pixel(1, height - 2),
        pixel(width - 2, height - 2),
      ];
      const reference = [0, 1, 2].map((channel) => (
        corners.reduce((sum, color) => sum + color[channel], 0) / corners.length
      ));
      const colorDistance = (color) => Math.max(
        Math.abs(color[0] - reference[0]),
        Math.abs(color[1] - reference[1]),
        Math.abs(color[2] - reference[2]),
      );
      if (corners.some((color) => colorDistance(color) > BEZEL_CROP_COLOR_TOLERANCE)) {
        this.rejectBezelCropCandidate();
        return;
      }

      const verticalSignal = (x) => {
        let changed = 0;
        for (let y = 0; y < height; y += 1) {
          if (colorDistance(pixel(x, y)) > BEZEL_CROP_COLOR_TOLERANCE) {
            changed += 1;
          }
        }
        return changed >= Math.max(2, Math.floor(height * 0.025));
      };
      const horizontalSignal = (y) => {
        let changed = 0;
        for (let x = 0; x < width; x += 1) {
          if (colorDistance(pixel(x, y)) > BEZEL_CROP_COLOR_TOLERANCE) {
            changed += 1;
          }
        }
        return changed >= Math.max(2, Math.floor(width * 0.025));
      };
      const maximumX = Math.floor(width * BEZEL_CROP_MAX_MARGIN);
      const maximumY = Math.floor(height * BEZEL_CROP_MAX_MARGIN);
      let left = 0;
      let right = 0;
      let top = 0;
      let bottom = 0;
      while (left < maximumX && !verticalSignal(left)) left += 1;
      while (right < maximumX && !verticalSignal(width - 1 - right)) right += 1;
      while (top < maximumY && !horizontalSignal(top)) top += 1;
      while (bottom < maximumY && !horizontalSignal(height - 1 - bottom)) bottom += 1;

      if (
        left === maximumX
        || right === maximumX
        || top === maximumY
        || bottom === maximumY
      ) {
        this.rejectBezelCropCandidate();
        return;
      }

      const symmetricMargin = (first, second, size) => {
        if (Math.abs(first - second) > Math.max(2, size * 0.035)) {
          return 0;
        }
        const margin = Math.max(
          0,
          Math.min(first, second) - BEZEL_CROP_SAFETY_PIXELS,
        ) / size;
        return margin >= 0.015 && margin <= BEZEL_CROP_MAX_MARGIN ? margin : 0;
      };
      const horizontal = symmetricMargin(left, right, width);
      const vertical = symmetricMargin(top, bottom, height);
      const candidate = {
        left: horizontal,
        right: horizontal,
        top: vertical,
        bottom: vertical,
      };
      const previous = this.bezelCropPending;
      const stable = previous && ["left", "top", "right", "bottom"].every((edge) => {
        const size = edge === "left" || edge === "right" ? width : height;
        return Math.abs(previous[edge] - candidate[edge])
          <= BEZEL_CROP_STABILITY_PIXELS / size;
      });
      if (stable) {
        this.bezelCropPendingSamples += 1;
      } else {
        this.bezelCropPending = candidate;
        this.bezelCropPendingSamples = 1;
      }
      if (this.bezelCropPendingSamples >= BEZEL_CROP_STABLE_SAMPLES) {
        // Apply one stable result atomically, then lock it for this video.
        // Continuous scene-driven crop changes look like periodic stretching.
        this.bezelCrop = candidate;
        this.bezelCropInitialized = true;
      }
    }

    bezelCropUniform() {
      return [
        this.bezelCrop.left,
        this.bezelCrop.bottom,
        1 - this.bezelCrop.right,
        1 - this.bezelCrop.top,
      ];
    }

    uploadSource(source) {
      const gl = this.gl;
      gl.activeTexture(gl.TEXTURE0);
      gl.bindTexture(gl.TEXTURE_2D, this.sourceTexture);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
      gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, source.element);
      return { texture: this.sourceTexture, width: source.width, height: source.height };
    }

    viewport(sourceWidth, sourceHeight) {
      const canvasWidth = this.canvas.width;
      const canvasHeight = this.canvas.height;
      const aspectRatio = ASPECT_RATIOS[this.settings.aspectRatio]
        || sourceWidth / sourceHeight;
      let width = canvasWidth;
      let height = Math.max(1, Math.round(width / aspectRatio));
      if (height > canvasHeight) {
        height = canvasHeight;
        width = Math.max(1, Math.round(height * aspectRatio));
      }
      return {
        left: Math.floor((canvasWidth - width) / 2),
        bottom: Math.floor((canvasHeight - height) / 2),
        width,
        height,
      };
    }

    bindFullscreenGeometry(position) {
      const gl = this.gl;
      const maxAttributes = gl.getParameter(gl.MAX_VERTEX_ATTRIBS);
      for (let index = 0; index < maxAttributes; index += 1) {
        gl.disableVertexAttribArray(index);
      }
      gl.bindBuffer(gl.ARRAY_BUFFER, this.vertexBuffer);
      gl.enableVertexAttribArray(position);
      gl.vertexAttribPointer(position, 2, gl.FLOAT, false, 32, 0);
    }

    ensurePresentationTarget(width, height) {
      const current = this.presentationTarget;
      if (current?.width === width && current?.height === height) {
        return current;
      }
      const gl = this.gl;
      if (current) {
        gl.deleteFramebuffer(current.framebuffer);
        gl.deleteTexture(current.texture);
      }
      const texture = gl.createTexture();
      gl.bindTexture(gl.TEXTURE_2D, texture);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
      gl.texImage2D(
        gl.TEXTURE_2D,
        0,
        gl.RGBA,
        width,
        height,
        0,
        gl.RGBA,
        gl.UNSIGNED_BYTE,
        null,
      );
      const framebuffer = gl.createFramebuffer();
      gl.bindFramebuffer(gl.FRAMEBUFFER, framebuffer);
      gl.framebufferTexture2D(
        gl.FRAMEBUFFER,
        gl.COLOR_ATTACHMENT0,
        gl.TEXTURE_2D,
        texture,
        0,
      );
      if (gl.checkFramebufferStatus(gl.FRAMEBUFFER) !== gl.FRAMEBUFFER_COMPLETE) {
        gl.deleteFramebuffer(framebuffer);
        gl.deleteTexture(texture);
        throw new Error("Could not create aperture-warp render target");
      }
      this.presentationTarget = {
        framebuffer,
        texture,
        width,
        height,
      };
      return this.presentationTarget;
    }

    ensureKokoRenderTarget(current, width, height, label) {
      if (current?.width === width && current?.height === height) {
        return current;
      }
      const gl = this.gl;
      if (current) {
        gl.deleteFramebuffer(current.framebuffer);
        gl.deleteTexture(current.texture);
      }
      const texture = gl.createTexture();
      gl.bindTexture(gl.TEXTURE_2D, texture);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
      gl.texImage2D(
        gl.TEXTURE_2D,
        0,
        gl.RGBA,
        width,
        height,
        0,
        gl.RGBA,
        gl.UNSIGNED_BYTE,
        null,
      );
      const framebuffer = gl.createFramebuffer();
      gl.bindFramebuffer(gl.FRAMEBUFFER, framebuffer);
      gl.framebufferTexture2D(
        gl.FRAMEBUFFER,
        gl.COLOR_ATTACHMENT0,
        gl.TEXTURE_2D,
        texture,
        0,
      );
      if (gl.checkFramebufferStatus(gl.FRAMEBUFFER) !== gl.FRAMEBUFFER_COMPLETE) {
        gl.deleteFramebuffer(framebuffer);
        gl.deleteTexture(texture);
        throw new Error(`Could not create ${label} render target`);
      }
      gl.viewport(0, 0, width, height);
      gl.clearColor(0, 0, 0, 0);
      gl.clear(gl.COLOR_BUFFER_BIT);
      gl.clearColor(0, 0, 0, 1);
      return { framebuffer, texture, width, height };
    }

    ensureKokoLightingTargets(frame) {
      const reflectionHeight = Math.min(frame.height, 480);
      const reflectionWidth = Math.max(
        1,
        Math.round(reflectionHeight * frame.width / frame.height),
      );
      this.kokoLowFrequencyTarget = this.ensureKokoRenderTarget(
        this.kokoLowFrequencyTarget,
        96,
        64,
        "Koko low-frequency light source",
      );
      this.kokoReflectionPreTarget = this.ensureKokoRenderTarget(
        this.kokoReflectionPreTarget,
        reflectionWidth,
        reflectionHeight,
        "Koko reflection pre-blur",
      );
      this.kokoReflectionTarget = this.ensureKokoRenderTarget(
        this.kokoReflectionTarget,
        reflectionWidth,
        reflectionHeight,
        "Koko reflection blur",
      );
      this.kokoAmbientTargets = this.kokoAmbientTargets.map((target, index) => (
        this.ensureKokoRenderTarget(
          target,
          96,
          64,
          `Koko ambient ${index + 1}`,
        )
      ));
    }

    bindKokoTexture(unit, resource, wrap = null) {
      const gl = this.gl;
      gl.activeTexture(gl.TEXTURE0 + unit);
      gl.bindTexture(gl.TEXTURE_2D, resource.texture);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, wrap || gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, wrap || gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
    }

    renderKokoLighting(frame, viewport, style) {
      const gl = this.gl;
      const textures = this.kokoBezelTextures;
      const styleMode = KOKO_STYLE_MODES[style.mode];
      const crop = this.bezelCropUniform();
      this.ensureKokoLightingTargets(frame);

      const lowFrequency = this.kokoLowFrequencyTarget;
      const pre = this.kokoReflectionPreTarget;
      const reflection = this.kokoReflectionTarget;
      gl.bindFramebuffer(gl.FRAMEBUFFER, lowFrequency.framebuffer);
      gl.viewport(0, 0, lowFrequency.width, lowFrequency.height);
      gl.clear(gl.COLOR_BUFFER_BIT);
      gl.useProgram(this.kokoLowFrequencyProgram);
      this.bindFullscreenGeometry(this.kokoLowFrequencyLocations.position);
      this.bindKokoTexture(0, frame);
      gl.uniform1i(this.kokoLowFrequencyLocations.frame, 0);
      gl.uniform2f(
        this.kokoLowFrequencyLocations.inputSize,
        frame.width,
        frame.height,
      );
      gl.uniform4f(this.kokoLowFrequencyLocations.contentCrop, ...crop);
      gl.drawArrays(gl.TRIANGLES, 0, 6);

      if (style.reflectionStrength > 0) {
        gl.bindFramebuffer(gl.FRAMEBUFFER, pre.framebuffer);
        gl.viewport(0, 0, pre.width, pre.height);
        gl.clearColor(0, 0, 0, 0);
        gl.clear(gl.COLOR_BUFFER_BIT);
        gl.clearColor(0, 0, 0, 1);
        gl.useProgram(this.kokoReflectionPreProgram);
        this.bindFullscreenGeometry(this.kokoReflectionPreLocations.position);
        this.bindKokoTexture(0, frame);
        gl.uniform1i(this.kokoReflectionPreLocations.frame, 0);
        gl.uniform2f(
          this.kokoReflectionPreLocations.outputSize,
          pre.width,
          pre.height,
        );
        gl.uniform4f(this.kokoReflectionPreLocations.contentCrop, ...crop);
        gl.uniform1f(
          this.kokoReflectionPreLocations.reflectionSharpness,
          style.reflectionSharpness,
        );
        gl.drawArrays(gl.TRIANGLES, 0, 6);

        gl.bindFramebuffer(gl.FRAMEBUFFER, reflection.framebuffer);
        gl.viewport(0, 0, reflection.width, reflection.height);
        gl.clearColor(0, 0, 0, 0.5);
        gl.clear(gl.COLOR_BUFFER_BIT);
        gl.clearColor(0, 0, 0, 1);
        gl.useProgram(this.kokoReflectionBlurProgram);
        this.bindFullscreenGeometry(this.kokoReflectionBlurLocations.position);
        this.bindKokoTexture(0, pre);
        gl.uniform1i(this.kokoReflectionBlurLocations.preblur, 0);
        this.bindKokoTexture(1, lowFrequency);
        gl.uniform1i(this.kokoReflectionBlurLocations.lowFrequency, 1);
        this.bindKokoTexture(2, textures.sideshade);
        gl.uniform1i(this.kokoReflectionBlurLocations.sideshade, 2);
        gl.uniform2f(
          this.kokoReflectionBlurLocations.outputSize,
          reflection.width,
          reflection.height,
        );
        gl.uniform1f(
          this.kokoReflectionBlurLocations.reflectionStrength,
          style.reflectionStrength,
        );
        gl.uniform1f(
          this.kokoReflectionBlurLocations.diffusionStrength,
          style.diffusionStrength,
        );
        gl.uniform1f(
          this.kokoReflectionBlurLocations.cornerDark,
          style.cornerDark,
        );
        gl.uniform1f(
          this.kokoReflectionBlurLocations.reflectionContrast,
          style.reflectionContrast,
        );
        gl.uniform1f(
          this.kokoReflectionBlurLocations.reflectionNoFadeout,
          style.reflectionNoFadeout,
        );
        gl.drawArrays(gl.TRIANGLES, 0, 6);
      } else {
        gl.bindFramebuffer(gl.FRAMEBUFFER, reflection.framebuffer);
        gl.viewport(0, 0, reflection.width, reflection.height);
        gl.clearColor(0, 0, 0, 0.5);
        gl.clear(gl.COLOR_BUFFER_BIT);
        gl.clearColor(0, 0, 0, 1);
      }

      const previousAmbient = this.kokoAmbientTargets[this.kokoAmbientIndex];
      const nextAmbientIndex = 1 - this.kokoAmbientIndex;
      const ambient = this.kokoAmbientTargets[nextAmbientIndex];
      gl.bindFramebuffer(gl.FRAMEBUFFER, ambient.framebuffer);
      gl.viewport(0, 0, ambient.width, ambient.height);
      gl.clearColor(0, 0, 0, 0);
      gl.clear(gl.COLOR_BUFFER_BIT);
      gl.clearColor(0, 0, 0, 1);
      gl.useProgram(this.kokoAmbientProgram);
      this.bindFullscreenGeometry(this.kokoAmbientLocations.position);
      this.bindKokoTexture(0, lowFrequency);
      gl.uniform1i(this.kokoAmbientLocations.lowFrequency, 0);
      this.bindKokoTexture(1, previousAmbient);
      gl.uniform1i(this.kokoAmbientLocations.previous, 1);
      gl.uniform2f(
        this.kokoAmbientLocations.outputSize,
        viewport.width,
        viewport.height,
      );
      gl.uniform1f(
        this.kokoAmbientLocations.frameAspect,
        frame.width / frame.height,
      );
      gl.uniform1f(this.kokoAmbientLocations.styleMode, styleMode);
      gl.uniform1f(
        this.kokoAmbientLocations.backgroundZoom,
        style.backgroundZoom,
      );
      gl.uniform2f(
        this.kokoAmbientLocations.backgroundOffset,
        style.backgroundOffset[0],
        style.backgroundOffset[1],
      );
      gl.uniform2f(
        this.kokoAmbientLocations.screenMin,
        style.screenMin[0],
        style.screenMin[1],
      );
      gl.uniform2f(
        this.kokoAmbientLocations.screenMax,
        style.screenMax[0],
        style.screenMax[1],
      );
      gl.uniform1f(
        this.kokoAmbientLocations.contentAspect,
        style.contentAspect,
      );
      gl.uniform1f(
        this.kokoAmbientLocations.contentZoom,
        style.contentZoom,
      );
      gl.uniform2f(
        this.kokoAmbientLocations.contentOffset,
        style.contentOffset[0],
        style.contentOffset[1],
      );
      gl.uniform1f(
        this.kokoAmbientLocations.ambientEnabled,
        style.ambientEnabled ? 1 : 0,
      );
      gl.uniform1f(this.kokoAmbientLocations.ambientSteps, style.ambientSteps);
      gl.uniform1f(this.kokoAmbientLocations.ambientFalloff, style.ambientFalloff);
      gl.uniform1f(this.kokoAmbientLocations.ambientPower, style.ambientPower);
      gl.uniform1f(this.kokoAmbientLocations.ambientGamma, style.ambientGamma);
      gl.uniform1f(
        this.kokoAmbientLocations.ambientStretch,
        style.ambientStretch,
      );
      gl.uniform1f(
        this.kokoAmbientLocations.ambientLedOffset,
        style.ambientLedOffset,
      );
      gl.drawArrays(gl.TRIANGLES, 0, 6);
      this.kokoAmbientIndex = nextAmbientIndex;

      return { reflection, ambient };
    }

    renderBuiltin(source, viewport, now, framebuffer = null) {
      const gl = this.gl;
      gl.disable(gl.DEPTH_TEST);
      gl.bindFramebuffer(gl.FRAMEBUFFER, framebuffer);
      gl.clear(gl.COLOR_BUFFER_BIT);
      gl.viewport(viewport.left, viewport.bottom, viewport.width, viewport.height);
      gl.useProgram(this.builtinProgram);
      this.bindFullscreenGeometry(this.builtinLocations.position);
      gl.activeTexture(gl.TEXTURE0);
      gl.bindTexture(gl.TEXTURE_2D, source.texture);
      gl.uniform1i(this.builtinLocations.video, 0);
      gl.uniform2f(this.builtinLocations.sourceSize, source.width, source.height);
      gl.uniform2f(this.builtinLocations.outputSize, viewport.width, viewport.height);
      gl.uniform1f(this.builtinLocations.intensity, this.settings.intensity / 100);
      gl.uniform1f(this.builtinLocations.pixelSize, this.settings.pixelSize);
      gl.uniform1f(this.builtinLocations.time, now / 1000);
      gl.uniform1i(this.builtinLocations.preset, SHADERS.PRESET_IDS[this.settings.preset]);
      gl.drawArrays(gl.TRIANGLES, 0, 6);
    }

    renderPresentation(frame, viewport) {
      const gl = this.gl;
      gl.disable(gl.DEPTH_TEST);
      gl.bindFramebuffer(gl.FRAMEBUFFER, null);
      gl.viewport(0, 0, this.canvas.width, this.canvas.height);
      gl.clear(gl.COLOR_BUFFER_BIT);
      gl.viewport(viewport.left, viewport.bottom, viewport.width, viewport.height);
      gl.useProgram(this.presentationProgram);
      this.bindFullscreenGeometry(this.presentationLocations.position);
      gl.activeTexture(gl.TEXTURE0);
      gl.bindTexture(gl.TEXTURE_2D, frame.texture);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
      gl.uniform1i(this.presentationLocations.frame, 0);
      gl.uniform2f(
        this.presentationLocations.outputSize,
        viewport.width,
        viewport.height,
      );
      gl.uniform1f(
        this.presentationLocations.warp,
        this.settings.apertureWarp * 0.0018,
      );
      gl.drawArrays(gl.TRIANGLES, 0, 6);
    }

    renderKokoBezelPresentation(frame, viewport) {
      const gl = this.gl;
      const textures = this.kokoBezelTextures;
      if (!textures) {
        throw new Error("Koko-AIO bezel assets are not loaded");
      }
      const style = KOKO_BEZEL_STYLES[this.settings.bezelStyle];
      if (!style) {
        throw new Error(`Unknown Koko-AIO bezel style ${this.settings.bezelStyle}`);
      }
      const styleMode = KOKO_STYLE_MODES[style.mode];
      const lighting = this.renderKokoLighting(frame, viewport, style);
      const crop = this.bezelCropUniform();

      gl.disable(gl.DEPTH_TEST);
      gl.bindFramebuffer(gl.FRAMEBUFFER, null);
      gl.viewport(0, 0, this.canvas.width, this.canvas.height);
      gl.clear(gl.COLOR_BUFFER_BIT);
      gl.viewport(viewport.left, viewport.bottom, viewport.width, viewport.height);
      gl.useProgram(this.kokoBezelProgram);
      this.bindFullscreenGeometry(this.kokoBezelLocations.position);

      gl.activeTexture(gl.TEXTURE0);
      gl.bindTexture(gl.TEXTURE_2D, frame.texture);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR);
      gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR);
      gl.uniform1i(this.kokoBezelLocations.frame, 0);

      this.bindKokoTexture(1, textures[style.asset]);
      gl.uniform1i(this.kokoBezelLocations.background, 1);

      this.bindKokoTexture(2, textures[style.monitor]);
      gl.uniform1i(this.kokoBezelLocations.monitor, 2);

      this.bindKokoTexture(3, lighting.reflection);
      gl.uniform1i(this.kokoBezelLocations.reflection, 3);

      this.bindKokoTexture(4, lighting.ambient);
      gl.uniform1i(this.kokoBezelLocations.ambient, 4);

      gl.uniform2f(
        this.kokoBezelLocations.outputSize,
        viewport.width,
        viewport.height,
      );
      gl.uniform1f(
        this.kokoBezelLocations.frameAspect,
        frame.width / frame.height,
      );
      gl.uniform1f(
        this.kokoBezelLocations.apertureWarp,
        this.settings.apertureWarp * 0.0018,
      );
      gl.uniform1f(this.kokoBezelLocations.styleMode, styleMode);
      gl.uniform1f(
        this.kokoBezelLocations.backgroundZoom,
        style.backgroundZoom,
      );
      gl.uniform1f(
        this.kokoBezelLocations.backgroundAspect,
        textures[style.asset].width / textures[style.asset].height,
      );
      gl.uniform2f(
        this.kokoBezelLocations.backgroundOffset,
        style.backgroundOffset[0],
        style.backgroundOffset[1],
      );
      gl.uniform1f(
        this.kokoBezelLocations.backgroundImageEnabled,
        style.backgroundImageEnabled ? 1 : 0,
      );
      gl.uniform1f(
        this.kokoBezelLocations.flipY,
        style.flipY ? 1 : 0,
      );
      gl.uniform2f(
        this.kokoBezelLocations.screenMin,
        style.screenMin[0],
        style.screenMin[1],
      );
      gl.uniform2f(
        this.kokoBezelLocations.screenMax,
        style.screenMax[0],
        style.screenMax[1],
      );
      gl.uniform1f(
        this.kokoBezelLocations.contentAspect,
        style.contentAspect,
      );
      gl.uniform1f(
        this.kokoBezelLocations.contentZoom,
        style.contentZoom,
      );
      gl.uniform2f(
        this.kokoBezelLocations.contentOffset,
        style.contentOffset[0],
        style.contentOffset[1],
      );
      gl.uniform1f(
        this.kokoBezelLocations.nightStrength,
        style.nightStrength,
      );
      gl.uniform1f(
        this.kokoBezelLocations.ambientOverBezel,
        style.ambientOverBezel,
      );
      gl.uniform1f(
        this.kokoBezelLocations.ambientOverBezelSize,
        style.ambientOverBezelSize,
      );
      gl.uniform1f(
        this.kokoBezelLocations.ambientAddOnBlack,
        style.ambientAddOnBlack,
      );
      gl.uniform1f(
        this.kokoBezelLocations.specularStrength,
        style.specularStrength,
      );
      gl.uniform1f(
        this.kokoBezelLocations.roughness,
        style.roughness,
      );
      gl.uniform3f(
        this.kokoBezelLocations.bezelColor,
        style.bezelColor[0],
        style.bezelColor[1],
        style.bezelColor[2],
      );
      gl.uniform1f(
        this.kokoBezelLocations.bezelContrast,
        style.bezelContrast,
      );
      gl.uniform4f(this.kokoBezelLocations.contentCrop, ...crop);
      gl.drawArrays(gl.TRIANGLES, 0, 6);
    }

    pollGpuTimer() {
      const timer = this.gpuTimer;
      if (!timer?.pending) {
        return;
      }
      try {
        const available = timer.isWebGL2
          ? this.gl.getQueryParameter(timer.pending, this.gl.QUERY_RESULT_AVAILABLE)
          : timer.extension.getQueryObjectEXT(
              timer.pending,
              timer.extension.QUERY_RESULT_AVAILABLE_EXT,
            );
        if (!available) {
          return;
        }
        const disjoint = this.gl.getParameter(timer.extension.GPU_DISJOINT_EXT);
        const nanoseconds = timer.isWebGL2
          ? this.gl.getQueryParameter(timer.pending, this.gl.QUERY_RESULT)
          : timer.extension.getQueryObjectEXT(
              timer.pending,
              timer.extension.QUERY_RESULT_EXT,
            );
        if (!disjoint && Number.isFinite(nanoseconds)) {
          this.gpuFrameMilliseconds = nanoseconds / 1_000_000;
        }
        if (timer.isWebGL2) {
          this.gl.deleteQuery(timer.pending);
        } else {
          timer.extension.deleteQueryEXT(timer.pending);
        }
        timer.pending = null;
      } catch {
        this.gpuTimer = null;
        this.gpuFrameMilliseconds = null;
      }
    }

    beginGpuTimer() {
      this.pollGpuTimer();
      const timer = this.gpuTimer;
      if (!this.settings.showPerformance || !timer || timer.pending || timer.active) {
        return null;
      }
      try {
        const query = timer.isWebGL2
          ? this.gl.createQuery()
          : timer.extension.createQueryEXT();
        if (timer.isWebGL2) {
          this.gl.beginQuery(timer.extension.TIME_ELAPSED_EXT, query);
        } else {
          timer.extension.beginQueryEXT(timer.extension.TIME_ELAPSED_EXT, query);
        }
        timer.active = query;
        return query;
      } catch {
        this.gpuTimer = null;
        return null;
      }
    }

    endGpuTimer(query) {
      const timer = this.gpuTimer;
      if (!query || !timer || timer.active !== query) {
        return;
      }
      try {
        if (timer.isWebGL2) {
          this.gl.endQuery(timer.extension.TIME_ELAPSED_EXT);
        } else {
          timer.extension.endQueryEXT(timer.extension.TIME_ELAPSED_EXT);
        }
        timer.active = null;
        timer.pending = query;
      } catch {
        this.gpuTimer = null;
        this.gpuFrameMilliseconds = null;
      }
    }

    render(now, preparedSource = null) {
      if (!this.settings.enabled || !this.video || !this.gl || this.video.readyState < 2) {
        return;
      }
      if (this.settings.bezelStyle !== "off" && !this.kokoBezelTextures) {
        return;
      }
      if (CATALOG.getRetroArch(this.settings.preset) && !this.retroPipeline) {
        return;
      }

      const nativeWidth = this.video.videoWidth;
      const nativeHeight = this.video.videoHeight;
      if (!nativeWidth || !nativeHeight) {
        return;
      }

      const cpuStarted = this.settings.showPerformance ? performance.now() : 0;
      let gpuQuery = null;
      try {
        gpuQuery = this.beginGpuTimer();
        this.updateBezelCrop(now);
        const prepared = preparedSource || this.prepareSource();
        const source = this.uploadSource(prepared);
        const viewport = this.viewport(nativeWidth, nativeHeight);
        const presentationEnabled = (
          this.settings.apertureWarp > 0
          || this.settings.bezelStyle !== "off"
        );
        let filteredFrame = null;

        if (CATALOG.isBuiltin(this.settings.preset)) {
          if (presentationEnabled) {
            filteredFrame = this.ensurePresentationTarget(viewport.width, viewport.height);
            this.renderBuiltin(
              source,
              {
                left: 0,
                bottom: 0,
                width: viewport.width,
                height: viewport.height,
              },
              now,
              filteredFrame.framebuffer,
            );
          } else {
            this.renderBuiltin(source, viewport, now);
          }
        } else {
          filteredFrame = this.retroPipeline.render({
            source,
            viewport,
            frameCount: this.frameCount,
            parameterValues: this.settings.shaderParameters,
            presentToTarget: presentationEnabled,
          });
        }
        if (this.settings.bezelStyle !== "off") {
          this.renderKokoBezelPresentation(filteredFrame, viewport);
        } else if (this.settings.apertureWarp > 0) {
          this.renderPresentation(filteredFrame, viewport);
        }
        this.endGpuTimer(gpuQuery);
        gpuQuery = null;

        const glError = this.gl.getError();
        if (glError !== this.gl.NO_ERROR) {
          throw new Error(`WebGL rendering error ${glError}`);
        }
      } catch (error) {
        this.endGpuTimer(gpuQuery);
        this.fail(error.name === "SecurityError"
          ? "This video blocks shader access"
          : error.message);
        return;
      }

      if (this.settings.showPerformance) {
        this.cpuSampleMilliseconds += performance.now() - cpuStarted;
      }
      this.frameCount = (this.frameCount + 1) & 0x7fffffff;
      this.canvas.hidden = false;
      this.video.classList.add("retrotube-source-hidden");
      this.updateFps(now);
      this.status = "active";
      this.errorMessage = "";
    }

    updateFps(now) {
      if (!this.fpsOverlay) {
        return;
      }
      if (!this.settings.showFps && !this.settings.showPerformance) {
        this.stopFpsCounter();
        return;
      }

      if (this.fpsTimer === null) {
        this.fpsSampleTime = now;
        this.fpsSampleFrameCount = this.frameCount;
        this.cpuSampleMilliseconds = 0;
        this.fpsOverlay.textContent = [
          this.settings.showFps ? "0 FPS" : "",
          this.settings.showPerformance ? "CPU 0%" : "",
          this.settings.showPerformance ? "GPU —" : "",
        ].filter(Boolean).join("\n");
        this.fpsTimer = setInterval(() => {
          const sampleTime = performance.now();
          const elapsed = sampleTime - this.fpsSampleTime;
          const renderedFrames = Math.max(0, this.frameCount - this.fpsSampleFrameCount);
          const fps = elapsed > 0 ? renderedFrames * 1000 / elapsed : 0;
          const cpuLoad = elapsed > 0
            ? clamp(this.cpuSampleMilliseconds * 100 / elapsed, 0, 999)
            : 0;
          const gpuLoad = this.gpuFrameMilliseconds === null
            ? null
            : clamp(this.gpuFrameMilliseconds * fps / 10, 0, 999);
          this.fpsOverlay.textContent = [
            this.settings.showFps ? `${fps.toFixed(fps < 10 ? 1 : 0)} FPS` : "",
            this.settings.showPerformance ? `CPU ${cpuLoad.toFixed(0)}%` : "",
            this.settings.showPerformance
              ? `GPU ${gpuLoad === null ? "—" : `${gpuLoad.toFixed(0)}%`}`
              : "",
          ].filter(Boolean).join("\n");
          this.fpsSampleTime = sampleTime;
          this.fpsSampleFrameCount = this.frameCount;
          this.cpuSampleMilliseconds = 0;
        }, 500);
      }
      this.fpsOverlay.hidden = false;
    }

    stopFpsCounter() {
      if (this.fpsTimer !== null) {
        clearInterval(this.fpsTimer);
        this.fpsTimer = null;
      }
      if (this.fpsOverlay) {
        this.fpsOverlay.hidden = true;
      }
      this.fpsSampleTime = 0;
      this.fpsSampleFrameCount = this.frameCount;
      this.cpuSampleMilliseconds = 0;
    }

    startLoop() {
      if (this.running || !this.settings.enabled || !this.video) {
        return;
      }

      this.running = true;
      this.frameRequestKind = "animation";
      this.lastDecodedFrame = -1;
      const onFrame = (now) => {
        if (!this.running || !this.video) {
          return;
        }
        const quality = this.video.getVideoPlaybackQuality?.();
        const decodedFrame = Number.isFinite(quality?.totalVideoFrames)
          ? quality.totalVideoFrames
          : null;
        const frameKey = decodedFrame > 0
          ? `decoded:${decodedFrame}`
          : `time:${Math.floor(this.video.currentTime * 60)}`;
        const videoDelayMilliseconds = this.videoDelayMilliseconds();
        const decodedFrameChanged = frameKey !== this.lastDecodedFrame;
        if (decodedFrameChanged) {
          this.lastDecodedFrame = frameKey;
          if (videoDelayMilliseconds > 0) {
            try {
              this.captureDelayedFrame(now);
            } catch (error) {
              this.fail(error.message);
              return;
            }
          } else {
            this.render(now);
          }
        }
        if (videoDelayMilliseconds > 0) {
          const renderedDelayedFrame = this.renderDelayedFrame(now);
          if (!renderedDelayedFrame && !this.videoDelayPrimed && decodedFrameChanged) {
            this.render(now);
          }
        }
        if (this.running) {
          this.frameRequest = requestAnimationFrame(onFrame);
        }
      };
      this.frameRequest = requestAnimationFrame(onFrame);
    }

    stopLoop() {
      this.running = false;
      if (this.frameRequest === null) {
        return;
      }

      if (this.frameRequestKind === "video" && this.video?.cancelVideoFrameCallback) {
        this.video.cancelVideoFrameCallback(this.frameRequest);
      } else if (this.frameRequestKind === "animation") {
        cancelAnimationFrame(this.frameRequest);
      }
      this.frameRequest = null;
      this.frameRequestKind = null;
      this.lastDecodedFrame = -1;
    }

    showOriginal(status = "waiting") {
      if (this.video) {
        this.video.classList.remove("retrotube-source-hidden");
      }
      if (this.canvas) {
        this.canvas.hidden = true;
      }
      this.stopFpsCounter();
      this.status = status;
    }

    fail(message) {
      this.errorMessage = message;
      this.setAudioDelay(0);
      this.clearVideoDelay();
      this.showOriginal("error");
      this.stopLoop();
      console.warn(`[RetroTube] ${message}`);
    }

    detach() {
      this.pipelineLoadToken += 1;
      this.stopLoop();
      this.clearVideoDelay();
      if (this.audioGraph) {
        this.setAudioDelay(0);
        this.audioGraph.context.close().catch(() => {});
        this.audioGraph = null;
      }
      this.audioTimingError = "";
      if (this.video) {
        this.video.classList.remove("retrotube-source-hidden");
        for (const [name, handler] of this.boundVideoEvents) {
          this.video.removeEventListener(name, handler);
        }
      }
      this.boundVideoEvents.clear();
      this.resizeObserver?.disconnect();
      this.resizeObserver = null;
      this.retroPipeline?.destroy();
      this.retroPipeline = null;
      this.retroDefinition = null;
      if (this.presentationTarget) {
        this.gl?.deleteFramebuffer(this.presentationTarget.framebuffer);
        this.gl?.deleteTexture(this.presentationTarget.texture);
      }
      this.presentationTarget = null;
      for (const target of [
        this.kokoLowFrequencyTarget,
        this.kokoReflectionPreTarget,
        this.kokoReflectionTarget,
        ...this.kokoAmbientTargets,
      ]) {
        if (!target) continue;
        this.gl?.deleteFramebuffer(target.framebuffer);
        this.gl?.deleteTexture(target.texture);
      }
      this.kokoLowFrequencyTarget = null;
      this.kokoReflectionPreTarget = null;
      this.kokoReflectionTarget = null;
      this.kokoAmbientTargets = [null, null];
      this.kokoAmbientIndex = 0;
      if (this.kokoBezelTextures) {
        for (const resource of Object.values(this.kokoBezelTextures)) {
          this.gl?.deleteTexture(resource.texture);
        }
      }
      this.kokoBezelTextures = null;
      this.kokoBezelLoadPromise = null;
      this.stopFpsCounter();
      this.canvas?.remove();
      this.fpsOverlay?.remove();
      this.canvas = null;
      this.fpsOverlay = null;
      this.video = null;
      this.gl = null;
      this.vertexBuffer = null;
      this.sourceTexture = null;
      this.builtinProgram = null;
      this.builtinLocations = null;
      this.presentationProgram = null;
      this.presentationLocations = null;
      this.kokoLowFrequencyProgram = null;
      this.kokoLowFrequencyLocations = null;
      this.kokoReflectionPreProgram = null;
      this.kokoReflectionPreLocations = null;
      this.kokoReflectionBlurProgram = null;
      this.kokoReflectionBlurLocations = null;
      this.kokoAmbientProgram = null;
      this.kokoAmbientLocations = null;
      this.kokoBezelProgram = null;
      this.kokoBezelLocations = null;
    }

    response() {
      const parameters = this.retroDefinition?.parameters.map((parameter) => ({
        ...parameter,
        value: Number.isFinite(this.settings.shaderParameters[parameter.id])
          ? clamp(this.settings.shaderParameters[parameter.id], parameter.min, parameter.max)
          : parameter.value,
      })) || [];
      return {
        status: this.settings.enabled ? this.status : "disabled",
        message: this.errorMessage,
        settings: this.settings,
        timing: {
          milliseconds: this.settings.audioTimingMs,
          mode: this.settings.audioTimingMs < 0
            ? "video-delay"
            : (this.settings.audioTimingMs > 0 ? "audio-delay" : "bypass"),
          primed: this.settings.audioTimingMs < 0 ? this.videoDelayPrimed : true,
          bufferedFrames: this.videoDelayFrames.length,
          error: this.audioTimingError,
        },
        bezelCrop: {
          enabled: this.settings.bezelAutoCrop,
          unavailable: this.bezelCropUnavailable,
          locked: this.bezelCropInitialized,
          pendingSamples: this.bezelCropPendingSamples,
          ...this.bezelCrop,
        },
        parameters,
        engine: CATALOG.isBuiltin(this.settings.preset)
          ? "builtin"
          : `retroarch-${this.retroDefinition?.format || "glslp"}`,
      };
    }

  }

  const renderer = new RetroTubeRenderer();

  chrome.runtime.onMessage.addListener((message, _sender, sendResponse) => {
    if (message?.type === "RETROTUBE_APPLY") {
      renderer.apply(message.settings).then(() => sendResponse(renderer.response()));
      return true;
    }
    if (message?.type === "RETROTUBE_STATUS") {
      sendResponse(renderer.response());
    }
    return false;
  });

  chrome.storage.onChanged.addListener((changes, areaName) => {
    if (areaName === "sync" && changes.settings?.newValue) {
      renderer.apply(changes.settings.newValue);
    }
  });

  chrome.storage.sync.get({ settings: DEFAULT_SETTINGS }, ({ settings }) => {
    renderer.settings = normalizeSettings(settings);
    renderer.start();
  });
})();
