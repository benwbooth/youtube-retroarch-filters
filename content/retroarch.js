(() => {
  "use strict";

  const MAX_PASSES = 64;
  const presetCache = new Map();

  function unquote(value) {
    const trimmed = value.trim();
    if (trimmed.length >= 2) {
      const first = trimmed[0];
      if (first === '"' || first === "'") {
        let end = trimmed.length;
        while (end > 1 && trimmed[end - 1] === first) {
          end -= 1;
        }
        if (end < trimmed.length) {
          return trimmed.slice(1, end);
        }
        // RetroArch's config parser tolerates a few upstream presets with an
        // unmatched opening quote. Preserve that compatibility here.
        return trimmed.slice(1);
      }
    }
    return trimmed;
  }

  function stripInlineComment(value) {
    let quote = null;
    let escaped = false;
    for (let index = 0; index < value.length; index += 1) {
      const character = value[index];
      if (escaped) {
        escaped = false;
        continue;
      }
      if (character === "\\" && quote) {
        escaped = true;
        continue;
      }
      if (character === '"' || character === "'") {
        quote = quote === character ? null : (quote || character);
        continue;
      }
      if (character === "#" && !quote) {
        return value.slice(0, index).trim().replace(/;+\s*$/, "").trim();
      }
      if (character === "/" && value[index + 1] === "/" && !quote) {
        return value.slice(0, index).trim().replace(/;+\s*$/, "").trim();
      }
    }
    return value.trim().replace(/;+\s*$/, "").trim();
  }

  function portablePath(value) {
    return value.replaceAll("\\", "/");
  }

  function parsePreset(text) {
    const values = Object.create(null);
    const references = [];

    const uncommented = text.replace(/^\uFEFF/, "").replace(/\/\*[\s\S]*?\*\//g, "");
    for (const rawLine of uncommented.split(/\r?\n/)) {
      const line = rawLine.trim();
      if (!line || line.startsWith("//")) {
        continue;
      }

      const reference = line.match(/^#reference\s+(.+)$/i);
      if (reference) {
        references.push(unquote(stripInlineComment(reference[1])));
        continue;
      }
      if (line.startsWith("#")) {
        continue;
      }

      const equals = line.indexOf("=");
      if (equals < 1) {
        const whitespaceAssignment = line.match(/^([A-Za-z_]\w*)\s+(.+)$/);
        if (whitespaceAssignment) {
          values[whitespaceAssignment[1]] = unquote(stripInlineComment(whitespaceAssignment[2]));
          continue;
        }
        throw new Error(`Invalid preset line: ${rawLine}`);
      }
      const key = line.slice(0, equals).trim();
      values[key] = unquote(stripInlineComment(line.slice(equals + 1)));
    }

    return { values, references };
  }

  function parseBoolean(value, fallback = false) {
    if (value === undefined) {
      return fallback;
    }
    if (value === "true" || value === "1") {
      return true;
    }
    if (value === "false" || value === "0") {
      return false;
    }
    throw new Error(`Invalid boolean value: ${value}`);
  }

  function parseFinite(value, fallback, label) {
    if (value === undefined) {
      return fallback;
    }
    const parsed = Number(value);
    if (!Number.isFinite(parsed)) {
      throw new Error(`Invalid numeric value for ${label}: ${value}`);
    }
    return parsed;
  }

  function parseParameters(source) {
    const parameters = [];
    const pattern = /^\s*#pragma\s+parameter\s+([A-Za-z_]\w*)\s+"((?:[^"\\]|\\.)*)"\s+([-+\d.eE]+)\s+([-+\d.eE]+)\s+([-+\d.eE]+)(?:\s+([-+\d.eE]+))?/gm;
    let match;

    // A shipped Mega Bezel header contains `0.0.001` where RetroArch's
    // scanf-style parser reads adjacent `0.0` and `.001` values. Preserve
    // that permissive behavior without modifying the official source file.
    const normalizedSource = source.replace(
      /^\s*#pragma\s+parameter\b.*$/gm,
      (line) => {
        const parts = line.match(/^(\s*#pragma\s+parameter\s+[A-Za-z_]\w*\s+"(?:[^"\\]|\\.)*"\s+)(.*)$/);
        return parts ? `${parts[1]}${parts[2].replace(/(\d+\.\d+)(\.\d+)/g, "$1 $2")}` : line;
      },
    );

    while ((match = pattern.exec(normalizedSource)) !== null) {
      const parameter = {
        id: match[1],
        label: match[2].replace(/\\"/g, '"'),
        default: Number(match[3]),
        min: Number(match[4]),
        max: Number(match[5]),
        step: match[6] === undefined ? 0.01 : Number(match[6]),
      };
      if (Object.values(parameter).some((value) => typeof value === "number" && !Number.isFinite(value))) {
        throw new Error(`Invalid #pragma parameter ${parameter.id}`);
      }
      parameters.push(parameter);
    }

    return parameters;
  }

  function braceDepths(source) {
    const depths = new Uint16Array(source.length + 1);
    let depth = 0;
    let state = "code";
    for (let index = 0; index < source.length; index += 1) {
      depths[index] = state === "code" ? depth : 0xffff;
      const current = source[index];
      const next = source[index + 1];
      if (state === "line-comment") {
        if (current === "\n") {
          state = "code";
        }
      } else if (state === "block-comment") {
        if (current === "*" && next === "/") {
          state = "code";
          depths[index + 1] = depth;
          index += 1;
        }
      } else if (state === "string") {
        if (current === "\\") {
          depths[index + 1] = depth;
          index += 1;
        } else if (current === '"') {
          state = "code";
        }
      } else if (current === "/" && next === "/") {
        state = "line-comment";
        depths[index + 1] = depth;
        index += 1;
      } else if (current === "/" && next === "*") {
        state = "block-comment";
        depths[index + 1] = depth;
        index += 1;
      } else if (current === '"') {
        state = "string";
      } else if (current === "{") {
        depth += 1;
      } else if (current === "}") {
        depth = Math.max(0, depth - 1);
      }
    }
    depths[source.length] = depth;
    return depths;
  }

  function hasNestedDeclaration(source, depths, name, afterOffset) {
    const declarationPattern = new RegExp(
      `(?:^|\\n)[ \\t]*(?:(?:static|const|COMPAT_PRECISION|PRECISION|lowp|mediump|highp)[ \\t]+)*[A-Za-z_]\\w*[ \\t]+${name}[ \\t]*(?:=|;)`,
      "g",
    );
    declarationPattern.lastIndex = afterOffset;
    let match;
    while ((match = declarationPattern.exec(source)) !== null) {
      if (depths[match.index] > 0) {
        return true;
      }
    }
    return false;
  }

  function continuedPreprocessorLines(source) {
    const offsets = new Set();
    let offset = 0;
    let continued = false;
    for (const line of source.split(/(?<=\n)/)) {
      const trimmed = line.trimStart();
      const directive = continued || trimmed.startsWith("#");
      if (continued) {
        offsets.add(offset);
      }
      continued = directive && /\\\s*(?:\n)?$/.test(line);
      offset += line.length;
    }
    return offsets;
  }

  function isContinuedPreprocessorLine(source, offsets, offset) {
    const lineStart = source.lastIndexOf("\n", offset - 1) + 1;
    return offsets.has(lineStart);
  }

  function rewriteTopLevelStaticConstants(source) {
    const depths = braceDepths(source);
    const preprocessorLines = continuedPreprocessorLines(source);
    return source.replace(
      /^[ \t]*static[ \t]+const[ \t]+([A-Za-z_]\w*)[ \t]+([A-Za-z_]\w*)[ \t]*=[ \t]*([^;]+);/gm,
      (declaration, type, name, expression, offset) => {
        if (depths[offset] !== 0
            || isContinuedPreprocessorLine(source, preprocessorLines, offset)
            || hasNestedDeclaration(source, depths, name, offset + declaration.length)) {
          return declaration;
        }
        const compactExpression = expression
          .replace(/\/\*[\s\S]*?\*\//g, " ")
          .replace(/\/\/[^\n]*/g, " ")
          .replace(/\s+/g, " ")
          .trim();
        return `\n#define ${name} (${type}(${compactExpression}))`;
      },
    );
  }

  function rewriteTopLevelReadOnlyInitializers(source) {
    const depths = braceDepths(source);
    const preprocessorLines = continuedPreprocessorLines(source);
    return source.replace(
      /^[ \t]*(?:(?:static|const|COMPAT_PRECISION|PRECISION|lowp|mediump|highp)[ \t]+)*([A-Za-z_]\w*)[ \t]+([A-Za-z_]\w*)[ \t]*=[ \t]*([^;]+);/gm,
      (declaration, type, name, expression, offset) => {
        if (depths[offset] !== 0
            || isContinuedPreprocessorLine(source, preprocessorLines, offset)
            || hasNestedDeclaration(source, depths, name, offset + declaration.length)
            // Genuine GLSL constants are legal as-is and may be referenced by
            // function arguments bearing the same name. Turning them into
            // macros would corrupt those local identifiers.
            || /\bconst\b/.test(declaration)) {
          return declaration;
        }
        const compactExpression = expression
          .replace(/\/\*[\s\S]*?\*\//g, " ")
          .replace(/\/\/[^\n]*/g, " ")
          .replace(/\s+/g, " ")
          .trim();
        // Do not wrap the constructor: `(vec4(...)).xy` is illegal in GLSL ES,
        // while `vec4(...).xy` preserves the intended swizzle.
        return `\n#define ${name} ${type}(${compactExpression})`;
      },
    );
  }

  function rewriteLegacyArrayInitializers(source) {
    let rewritten = source.replace(
      /\bint\s+dither\s*\[\s*8\s*\]\s*\[\s*8\s*\]\s*=\s*\{([\s\S]*?)\}\s*;/,
      (_declaration, values) => {
        const flattened = values
          .replace(/\/\*[\s\S]*?\*\//g, " ")
          .replace(/[{}]/g, " ")
          .replace(/\s+/g, " ")
          .trim();
        return `int dither[64] = int[64](${flattened});`;
      },
    );
    rewritten = rewritten.replace(/\bdither\s*\[\s*x\s*\]\s*\[\s*y\s*\]/g, "dither[x * 8 + y]");
    return rewritten.replace(
      /\b(float|int|vec[234]|ivec[234])\s+([A-Za-z_]\w*)\s*\[\s*([^\]]+)\s*\]\s*=\s*\{([^{};]+)\}\s*;/g,
      (_declaration, type, name, size, values) => `${type} ${name}[${size}] = ${type}[${size}](${values});`,
    );
  }

  function rewriteDynamicGlobalInitializers(source) {
    // crt-hyllian computes a matrix from a runtime parameter at global scope.
    // Desktop GLSL accepts this on some drivers, while WebGL correctly rejects
    // it. Macros retain the original runtime-parameter behavior.
    return source.replace(
      /\bfloat\s+B\s*=\s*1\.0\s*-\s*HFILTER_SHARPNESS\s*;\s*float\s+C\s*=\s*HFILTER_SHARPNESS\s*\*\s*0\.5\s*;([^\n]*)\n\s*mat4\s+invX\s*=\s*mat4\(([\s\S]*?)\);/,
      (_declaration, comment, matrixArguments) => `
#define B (1.0 - HFILTER_SHARPNESS)
#define C (HFILTER_SHARPNESS * 0.5) ${comment}
#define invX (mat4(${matrixArguments.replace(/\s+/g, " ").trim()}))`,
    );
  }

  function rewriteLegacyNumericCoercions(source) {
    return source
      // Cg accepted integer literals and loop indices in floating-point
      // expressions. GLSL ES deliberately does not perform those implicit
      // conversions, so retain the original arithmetic with explicit casts.
      .replace(
        /t\s*=\s*\(7\s*\*\s*\(df\[1\]\s*\+\s*df\[2\]\)\s*-\s*3\s*\*\s*\(df\[0\]\s*\+\s*df\[3\]\)\)\s*\/\s*16\s*;/g,
        "t = (7.0 * (df[1] + df[2]) - 3.0 * (df[0] + df[3])) / 16.0;",
      )
      .replace(/vec2\(\s*-i\s*,\s*0\s*\)/g, "vec2(-float(i), 0.0)")
      .replace(/vec2\(\s*i\s*,\s*0\s*\)/g, "vec2(float(i), 0.0)")
      .replace(/\(i1\.x\s*-\s*1\.0\)\s*\/\s*\(i1\.x\s*\+\s*i1\.y\s*-\s*2\.0\)/g,
        "(float(i1.x) - 1.0) / (float(i1.x + i1.y) - 2.0)")
      .replace(/\(scl\s*-\s*1\.0\)\s*\/\s*scl\b/g, "(float(scl) - 1.0) / float(scl)")
      .replace(/\bFrameCount\s*\*\s*4\.0001\b/g, "float(FrameCount) * 4.0001")
      .replace(/\bmod\(\s*FrameCount\s*,\s*([-+]?\d+\.\d+)\s*\)/g, "mod(float(FrameCount), $1)")
      .replace(/\bmod\(\s*FrameCount\s*,\s*(\d+)\s*\)/g, "mod(float(FrameCount), $1.0)")
      .replace(/\bmod\(\s*float\(([^()]+)\)\s*,\s*(\d+)\s*\)/g, "mod(float($1), $2.0)")
      .replace(/for\s*\(\s*int\s+(\w+)\s*=\s*0\s*;\s*\1\s*<\s*clamp\(/g,
        "for (int $1 = 0; float($1) < clamp(")
      .replace(/textureLod\(SamplerBloom1,\s*vec2\(bloomuv\),\s*0\)/g,
        "textureLod(SamplerBloom1, vec2(bloomuv), 0.0)")
      .replace(/\b1\s*-\s*f\(\s*1\s*-\s*SStepFra/g, "1.0 - f(1.0 - SStepFra")
      .replace(/\b1\.0\s*\/\s*i\b/g, "1.0 / float(i)")
      .replace(/\b0\.5\s*\*\s*i\s*\*\s*PIXEL_SIZE/g, "0.5 * float(i) * PIXEL_SIZE")
      .replace(/vec2\(\s*\(-width\s*\/\s*2\s*\)\s*\*\s*SourceSize\.z\s*,\s*0\s*\)/g,
        "vec2(float(-width / 2) * SourceSize.z, 0.0)")
      .replace(/vec2\(\s*\(-width\s*\/\s*2\s*\+\s*1\s*\)\s*\*\s*SourceSize\.z\s*,\s*0\s*\)/g,
        "vec2(float(-width / 2 + 1) * SourceSize.z, 0.0)")
      .replace(/2\.0\s*\*\s*PI\s*\/\s*\(4\s*\*\s*width\s*-\s*7\)/g,
        "2.0 * PI / float(4 * width - 7)")
      .replace(/vec2\(\s*\(i\s*\+\s*2\)\s*\*\s*SourceSize\.z\s*,\s*0\s*\)/g,
        "vec2(float(i + 2) * SourceSize.z, 0.0)")
      .replace(/\(1\s*-\s*XBR_ANTI_RINGING\)/g, "(1.0 - XBR_ANTI_RINGING)")
      .replace(/\(2\s*\*\s*(delta(?:L|U)?\s*)\)/g, "(2.0 * $1)")
      .replace(/\?\s*0\s*:\s*1\s*;/g, "? 0.0 : 1.0;")
      .replace(/^\s*#define\s+FIRTAPS\s+20\.\s*$/gm, "#define FIRTAPS 20")
      .replace(/\bclamp\((0\.5\s*-\s*sqrt\([^;]+?\)),\s*0\s*,\s*0\.5\)/g,
        "clamp($1, 0.0, 0.5)")
      .replace(/\bclamp\((xprev\s*\+\s*xnext),\s*0\s*,\s*0\.5\)/g,
        "clamp($1, 0.0, 0.5)")
      .replace(/\(dither\[x \* 8 \+ y\]\s*\+\s*1\)\s*\/\s*64\.0/g,
        "float(dither[x * 8 + y] + 1) / 64.0")
      .replace(/\b2\.0\s*\*\s*FrameCount\b/g, "2.0 * float(FrameCount)")
      .replace(/\bmod\(xy\.([xy]),\s*8\)/g, "mod(xy.$1, 8.0)")
      .replace(/\bz\s*\*\s*PixelSize\.y/g, "float(z) * PixelSize.y")
      .replace(/modem_uv\(xy,\s*i\s*-\s*FIRTAPS\s*\*\s*0\.5\)/g,
        "modem_uv(xy, float(i) - float(FIRTAPS) * 0.5)")
      .replace(/^vec4\s+delta\s*=\s*vec4\(1\.0\/XBR_SCALE,[^;]+;\s*$/gm, "")
      .replace(/^vec4\s+delta_l\s*=\s*vec4\(0\.5\/XBR_SCALE,[^;]+;\s*$/gm, "")
      .replace(/^vec4\s+delta_u\s*=\s*delta_l\.yxwz\s*;\s*$/gm, "")
      .replace(/2\.0\s*\*\s*PI\s*\/\s*\(width\s*-\s*1\)/g,
        "2.0 * PI / float(width - 1)")
      .replace(/\(width\s*\/\s*2\s*\+\s*i\)/g, "float(width / 2 + i)")
      .replace(/2\.0\s*\*\s*PI\s*\*\s*bw_c\s*\*\s*i\b/g,
        "2.0 * PI * bw_c * float(i)")
      .replace(/\b4\s*\*\s*float\(width\s*\/\s*2\s*\+\s*i\)/g,
        "4.0 * float(width / 2 + i)")
      .replace(/\bBloomBlendMode\s*<\s*0\.5/g, "float(BloomBlendMode) < 0.5")
      .replace(/\(k\s*-\s*abs\(n\)\s*\*\s*2\.0\s*\*\s*k\s*\+\s*1\)/g,
        "(k - abs(n) * 2.0 * k + 1.0)")
      .replace(/pow\(E,\s*-8\s*\*\s*n\.x\)/g, "pow(E, -8.0 * n.x)")
      .replace(/^\s*float\s+d\s*=\s*distance\s*;\s*$/gm, "#define d float(distance)")
      .replace(/tc\s*\+\s*M\s*\*\s*dx\s*\+\s*K\s*\*\s*dy/g,
        "tc + float(M) * dx + float(K) * dy")
      .replace(/ds\s*=\s*M\s*\*\s*M\s*\+\s*K\s*\*\s*K\s*;/g,
        "ds = float(M * M + K * K);")
      .replace(
        /\(uv_q\.x\s*\*\s*FrameCount\)\s*\*\s*0\.1\s*\+\s*\(uv_q\.y\s*\*\s*FrameCount\)\s*\*\s*50\.0\s*\+\s*FrameCount/g,
        "(uv_q.x * float(FrameCount)) * 0.1 + (uv_q.y * float(FrameCount)) * 50.0 + float(FrameCount)",
      );
  }

  function expandTokenPasteMacros(source) {
    const lines = source.split("\n");
    const macros = [];

    for (let index = 0; index < lines.length; index += 1) {
      const match = lines[index].match(/^\s*#define\s+([A-Za-z_]\w*)\(([A-Za-z_]\w*)\)\s*(.*)$/);
      if (!match) {
        continue;
      }
      const start = index;
      let body = match[3];
      while (/\\\s*$/.test(lines[index]) && index + 1 < lines.length) {
        body = `${body.replace(/\\\s*$/, "")}\n${lines[index + 1]}`;
        index += 1;
      }
      if (!body.includes("##")) {
        continue;
      }
      macros.push({ name: match[1], parameter: match[2], body });
      for (let lineIndex = start; lineIndex <= index; lineIndex += 1) {
        lines[lineIndex] = "";
      }
    }

    let expanded = lines.join("\n");
    for (const macro of macros) {
      const invocation = new RegExp(`\\b${macro.name}\\(\\s*([A-Za-z_]\\w*|\\d+)\\s*\\)`, "g");
      expanded = expanded.replace(invocation, (_call, argument) => {
        const escapedParameter = macro.parameter.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
        return macro.body
          .replace(new RegExp(`([A-Za-z_]\\w*)##${escapedParameter}\\b`, "g"), `$1${argument}`)
          .replace(new RegExp(`\\b${escapedParameter}##([A-Za-z_]\\w*)`, "g"), `${argument}$1`)
          .replace(new RegExp(`\\b${escapedParameter}\\b`, "g"), argument);
      });
    }
    return expanded;
  }

  function hoistMutableGlobalInitializers(source) {
    const depths = braceDepths(source);
    const preprocessorLines = continuedPreprocessorLines(source);
    const declarationPattern = /^[ \t]*(?:(?:static|COMPAT_PRECISION|PRECISION|lowp|mediump|highp)[ \t]+)*([A-Za-z_]\w*)[ \t]+([A-Za-z_]\w*)[ \t]*=[ \t]*([^;]+);/gm;
    const replacements = [];
    const injections = new Map();
    let declaration;

    while ((declaration = declarationPattern.exec(source)) !== null) {
      const [fullDeclaration, type, name, expression] = declaration;
      if (depths[declaration.index] !== 0
          || isContinuedPreprocessorLine(source, preprocessorLines, declaration.index)) {
        continue;
      }

      const nextDeclarationPattern = new RegExp(
        `(?:^|\\n)[ \\t]*(?:(?:static|const|COMPAT_PRECISION|PRECISION|lowp|mediump|highp)[ \\t]+)*[A-Za-z_]\\w*[ \\t]+${name}[ \\t]*(?:=|;)`,
        "g",
      );
      nextDeclarationPattern.lastIndex = declaration.index + fullDeclaration.length;
      const nextDeclaration = nextDeclarationPattern.exec(source);
      const segmentEnd = nextDeclaration?.index ?? source.length;
      const assignmentPattern = new RegExp(`\\b${name}\\s*(?:\\+\\+|--|[+\\-*/]=|=(?!=))`, "g");
      assignmentPattern.lastIndex = declaration.index + fullDeclaration.length;
      let isMutable = false;
      let assignment;
      while ((assignment = assignmentPattern.exec(source)) !== null && assignment.index < segmentEnd) {
        if (depths[assignment.index] !== 0xffff) {
          isMutable = true;
          break;
        }
      }
      if (!isMutable) {
        continue;
      }

      const mainPattern = /\bvoid\s+main\s*\(\s*(?:void\s*)?\)\s*\{/g;
      mainPattern.lastIndex = declaration.index + fullDeclaration.length;
      const main = mainPattern.exec(source);
      if (!main || main.index >= segmentEnd) {
        continue;
      }

      const compactExpression = expression
        .replace(/\/\*[\s\S]*?\*\//g, " ")
        .replace(/\/\/[^\n]*/g, " ")
        .replace(/\s+/g, " ")
        .trim();
      replacements.push({
        start: declaration.index,
        end: declaration.index + fullDeclaration.length,
        text: `\n${type} ${name};`,
      });
      const injectionOffset = main.index + main[0].length;
      const current = injections.get(injectionOffset) || [];
      current.push(`${name} = ${type}(${compactExpression});`);
      injections.set(injectionOffset, current);
    }

    const edits = [
      ...replacements,
      ...[...injections].map(([start, statements]) => ({
        start,
        end: start,
        text: `\n${statements.join("\n")}\n`,
      })),
    ].sort((left, right) => right.start - left.start || right.end - left.end);
    let rewritten = source;
    for (const edit of edits) {
      rewritten = `${rewritten.slice(0, edit.start)}${edit.text}${rewritten.slice(edit.end)}`;
    }
    return rewritten;
  }

  function preprocessShader(source, stage, webgl2 = false) {
    const isCgcOutput = source.includes("// cgc version");
    let cleaned = source
      .replace(/^\uFEFF/, "")
      .replace(/^\s*#version[^\n]*(?:\n|$)/gm, "")
      .replace(/^\s*#pragma[^\n]*(?:\n|$)/gm, "")
      // WebGL requires a uniform to have identical precision in both stages.
      // Some legacy Libretro GLSL selects mediump in the vertex stage and
      // highp in the fragment stage through COMPAT_PRECISION.
      .replace(/\buniform\s+(?:COMPAT_PRECISION|PRECISION)\s+/g, "uniform highp ");

    if (isCgcOutput) {
      const structTypes = new Set([...cleaned.matchAll(/\bstruct\s+([A-Za-z_]\w*)\s*\{/g)]
        .map((match) => match[1]));
      const structUniforms = [...cleaned.matchAll(/^\s*uniform\s+([A-Za-z_]\w*)\s+([A-Za-z_]\w*)\s*;/gm)]
        .filter((match) => structTypes.has(match[1]));
      for (const uniform of structUniforms) {
        const escaped = uniform[2].replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
        cleaned = cleaned.replace(
          new RegExp(`\\b${escaped}\\b`, "g"),
          `_RetroCg${stage === "VERTEX" ? "Vertex" : "Fragment"}${uniform[2]}`,
        );
      }
    }

    if (!webgl2) {
      return `#define ${stage}\n#define PARAMETER_UNIFORM\n#line 1\n${cleaned}`;
    }

    // Libretro's GLSL collection intentionally spans desktop GLSL, GLSL ES,
    // and old WebGL-era syntax. Compiling as GLSL ES 3.00 unlocks the array
    // constructors and dynamic indexing used by CRT Royale-class shaders.
    // Most sources already branch on __VERSION__; the replacements cover the
    // remaining shaders which use the legacy spellings unconditionally.
    cleaned = cleaned
      // A small family of Cg-derived blur shaders uses assignment where the
      // condition is plainly a boolean comparison. Once the globals become
      // read-only expressions, preserve that intended comparison explicitly.
      .replace(/(\bif\s*\(\s*[A-Za-z_]\w*)\s*=\s*(true|false)\s*\)/g, "$1 == $2)")
      .replace(/^\s*bool\s+USE_RAW\s*=\s*bool\(USE_RAW_param\)\s*;/gm, "\n#define USE_RAW (bool(USE_RAW_param))");
    cleaned = rewriteLegacyNumericCoercions(rewriteLegacyArrayInitializers(rewriteTopLevelReadOnlyInitializers(
      rewriteDynamicGlobalInitializers(
        rewriteTopLevelStaticConstants(hoistMutableGlobalInitializers(expandTokenPasteMacros(cleaned))),
      ),
    )))
      // Some Cg ports declare these aliases only in their vertex branch while
      // using them from the fragment branch. Supply one canonical definition
      // in the generated preamble and remove branch-local duplicates.
      .replace(/^\s*#define\s+(?:float[234](?:x[234])?|int[234]|bool[234])\s+(?:vec[234]|ivec[234]|bvec[234]|mat[234](?:x[234])?)\s*$/gm, "")
      .replace(/\bstatic\s+const\b/g, "const")
      .replace(/^\s*#extension[^\n]*(?:\n|$)/gm, "")
      .replace(/\blowfp\b/g, "lowp")
      .replace(/\binput\b/g, "RetroCgInput")
      .replace(/\boutput\b/g, "RetroCgOutput")
      .replace(/\bsample\b/g, "retroSample")
      .replace(/\btexture2DProj\b/g, "textureProj")
      .replace(/\btexture2D(?:LodEXT|Lod)\b/g, "textureLod")
      .replace(/\btexture2DGradEXT\b/g, "textureGrad")
      .replace(/\btexture2D\b/g, "texture")
      .replace(/(\bvec3\s+outColor\s*=\s*COMPAT_TEXTURE\([^;]+?\))(?!\s*\.)\s*;/g, "$1.rgb;")
      // Cg permits an integer to be passed where textureLod expects a float;
      // GLSL ES requires the conversion to be explicit.
      .replace(/textureLod\(([^,\n]+),\s*([^,\n]+),\s*texel_off\s*\)/g, "textureLod($1, $2, float(texel_off))")
      .replace(/\bframe_count\s*\+\s*interlace_bff\b/g, "float(frame_count) + interlace_bff")
      .replace(/\b([ij])\s*\*\s*(uv_offset_step_[xy])\b/g, "float($1) * $2")
      .replace(
        /get_first_texel_tile_uv_and_dist\(\s*tex_uv\s*,\s*tex_size\s*,\s*dr\s*,\s*input_tiles_per_texture_r\s*,\s*samples\s*,\s*(true|false)\s*\)/g,
        "get_first_texel_tile_uv_and_dist(tex_uv, tex_size, dr, input_tiles_per_texture_r, float(samples), $1)",
      );

    if (stage === "VERTEX") {
      cleaned = cleaned
        .replace(/\battribute\b/g, "in")
        .replace(/\bvarying\b/g, "out");
    } else {
      cleaned = cleaned.replace(/\bvarying\b/g, "in");
    }

    const cgTexCoords = new Set([...cleaned.matchAll(/\bgl_TexCoord\s*\[\s*(\d+)\s*\]/g)]
      .map((match) => Number(match[1])));
    cleaned = cleaned
      .replace(/\bgl_Vertex\b/g, "VertexCoord")
      // Chrome exposes one packed texture-coordinate attribute to the
      // extension. Legacy Cg profiles may name the same incoming coordinate
      // gl_MultiTexCoord1 (notably border shaders), so map every numbered
      // fixed-function input to that canonical attribute.
      .replace(/\bgl_MultiTexCoord\d+\b/g, "TexCoord")
      .replace(/\bgl_Color\b/g, stage === "VERTEX" ? "COLOR" : "RetroCgColor")
      .replace(/\bgl_FrontColor\b/g, "RetroCgColor")
      .replace(/\bgl_TexCoord\s*\[\s*(\d+)\s*\]/g, "RetroCgTexCoord$1");
    const cgInterface = [...cgTexCoords]
      .sort((left, right) => left - right)
      .map((index) => `${stage === "VERTEX" ? "out" : "in"} vec4 RetroCgTexCoord${index};`);
    if (/\bRetroCgColor\b/.test(cleaned)) {
      cgInterface.push(`${stage === "VERTEX" ? "out" : "in"} vec4 RetroCgColor;`);
    }
    const hasVertexInputDeclaration = (name) => new RegExp(
      `(?:^|\\n)\\s*(?:in|attribute|COMPAT_ATTRIBUTE)\\s+(?:(?:lowp|mediump|highp|COMPAT_PRECISION|PRECISION)\\s+)?[A-Za-z_]\\w*\\s+${name}\\s*;`,
      "m",
    ).test(cleaned);
    if (stage === "VERTEX" && /\bVertexCoord\b/.test(cleaned)
        && !hasVertexInputDeclaration("VertexCoord")) {
      cgInterface.push("in vec4 VertexCoord;");
    }
    if (stage === "VERTEX" && /\bTexCoord\b/.test(cleaned)
        && !hasVertexInputDeclaration("TexCoord")) {
      cgInterface.push("in vec4 TexCoord;");
    }
    if (stage === "VERTEX" && /\bCOLOR\b/.test(cleaned)
        && !hasVertexInputDeclaration("COLOR")) {
      cgInterface.push("in vec4 COLOR;");
    }

    // Compatibility shaders commonly put a modern fragment output in the
    // __VERSION__ >= 130 branch and only mention gl_FragColor in the inactive
    // fallback branch. Do not add a second output in that case.
    const fragmentMarker = cleaned.search(/^\s*#(?:el)?if\s+defined\s*\(\s*FRAGMENT\s*\)|^\s*#ifdef\s+FRAGMENT\b/m);
    const fragmentRegion = fragmentMarker >= 0 ? cleaned.slice(fragmentMarker) : cleaned;
    const modernFragmentOutput = /\bout\s+(?:[A-Za-z_]\w*\s+)*vec4\s+([A-Za-z_]\w*)\s*;/.exec(fragmentRegion);
    const usesLegacyFragmentOutput = stage === "FRAGMENT"
      && (/\bgl_FragColor\b/.test(cleaned) || /\bgl_FragData\s*\[\s*0\s*\]/.test(cleaned));
    const fragmentOutputName = modernFragmentOutput?.[1] || "RetroTubeFragColor";
    if (usesLegacyFragmentOutput) {
      cleaned = cleaned
        .replace(/\bgl_FragData\s*\[\s*0\s*\]/g, fragmentOutputName)
        .replace(/\bgl_FragColor\b/g, fragmentOutputName);
    }

    const fragmentOutput = usesLegacyFragmentOutput && !modernFragmentOutput
      ? `out vec4 ${fragmentOutputName};\n`
      : "";
    const cgTypeAliases = source.includes("#define float2 vec2")
      ? "#define float2 vec2\n#define float3 vec3\n#define float4 vec4\n#define int2 ivec2\n#define int3 ivec3\n#define int4 ivec4\n#define bool2 bvec2\n#define bool3 bvec3\n#define bool4 bvec4\n#define float2x2 mat2x2\n#define float2x3 mat2x3\n#define float2x4 mat2x4\n#define float3x2 mat3x2\n#define float3x3 mat3x3\n#define float3x4 mat3x4\n#define float4x2 mat4x2\n#define float4x3 mat4x3\n#define float4x4 mat4x4\n"
      : "";
    return `#version 300 es\n#define ${stage}\n#define PARAMETER_UNIFORM\nprecision highp float;\nprecision highp int;\n${cgTypeAliases}${cgInterface.join("\n")}\n${fragmentOutput}#line 1\n${cleaned}`;
  }

  async function fetchText(url) {
    let response = await fetch(url);
    if (!response.ok) {
      const parsed = new URL(url);
      const redirectedPath = parsed.pathname.replace(
        /\/presets\/glsl\/3dfx\/shaders\//,
        "/presets/glsl/gpu/shaders/3dfx/",
      );
      if (redirectedPath !== parsed.pathname) {
        parsed.pathname = redirectedPath;
        response = await fetch(parsed.href);
      }
    }
    if (!response.ok) {
      throw new Error(`Could not load ${new URL(url).pathname}: HTTP ${response.status}`);
    }
    return response.text();
  }

  async function expandIncludes(source, sourceUrl, seen = new Set()) {
    const includePattern = /^\s*#include\s+["<]([^">]+)[">]\s*$/gm;
    let expanded = "";
    let cursor = 0;
    let match;

    while ((match = includePattern.exec(source)) !== null) {
      expanded += source.slice(cursor, match.index);
      const includeUrl = new URL(portablePath(match[1]), sourceUrl).href;
      if (seen.has(includeUrl)) {
        throw new Error(`Cyclic shader include: ${new URL(includeUrl).pathname}`);
      }
      const nextSeen = new Set(seen);
      nextSeen.add(includeUrl);
      const included = await fetchText(includeUrl);
      const includedSource = await expandIncludes(included, includeUrl, nextSeen);
      expanded += includedSource.endsWith("\n") ? includedSource : `${includedSource}\n`;
      cursor = includePattern.lastIndex;
    }

    return expanded + source.slice(cursor);
  }

  async function loadPresetValues(url, seen = new Set()) {
    if (seen.has(url)) {
      throw new Error(`Cyclic preset reference: ${new URL(url).pathname}`);
    }
    const nextSeen = new Set(seen);
    nextSeen.add(url);
    const parsed = parsePreset(await fetchText(url));
    let values = Object.create(null);
    let origins = Object.create(null);

    for (const reference of parsed.references) {
      const referencedUrl = new URL(portablePath(reference), url).href;
      const referenced = await loadPresetValues(referencedUrl, nextSeen);
      values = { ...values, ...referenced.values };
      origins = { ...origins, ...referenced.origins };
    }
    for (const [key, value] of Object.entries(parsed.values)) {
      values[key] = value;
      origins[key] = url;
    }
    return { values, origins };
  }

  function normalizeScaleType(value, label) {
    const type = (value || "source").toLowerCase();
    if (!["source", "viewport", "absolute"].includes(type)) {
      throw new Error(`Unsupported ${label}: ${value}`);
    }
    return type;
  }

  function normalizeWrapMode(value) {
    const mode = (value || "clamp_to_border").toLowerCase();
    const aliases = {
      clamp: "clamp_to_edge",
      edge: "clamp_to_edge",
      border: "clamp_to_border",
      mirrored_repeat: "mirrored_repeat",
      repeat: "repeat",
      clamp_to_edge: "clamp_to_edge",
      clamp_to_border: "clamp_to_border",
    };
    if (!aliases[mode]) {
      throw new Error(`Unsupported texture wrap mode: ${value}`);
    }
    return aliases[mode];
  }

  function parseTextureAssets(values, origins, presetUrl) {
    if (!values.textures) {
      return [];
    }

    return values.textures.split(";").map((name) => name.trim()).filter(Boolean).map((name) => {
      if (!/^[A-Za-z_]\w*$/.test(name)) {
        throw new Error(`Invalid lookup texture identifier: ${name}`);
      }
      const texturePath = values[name];
      if (!texturePath) {
        throw new Error(`Lookup texture ${name} has no image path`);
      }
      let url = new URL(portablePath(texturePath), origins[name] || presetUrl).href;
      // Two upstream signal-chain presets retain an old phosphorlut path even
      // though the official asset moved below crt-effects. RetroArch resolves
      // it from its shared shader lookup roots; mirror that resolution here.
      url = url.replace(
        "/presets/slang/crt/shaders/phosphorlut/",
        "/presets/slang/crt/crt-effects/shaders/phosphorlut/",
      );
      return {
        name,
        path: texturePath,
        url,
        linear: values[`filter_${name}`]
          ? values[`filter_${name}`].toLowerCase() === "linear"
          : parseBoolean(values[`${name}_linear`], false),
        mipmap: parseBoolean(values[`${name}_mipmap`], false),
        wrapMode: normalizeWrapMode(values[`${name}_wrap_mode`]),
      };
    });
  }

  function mergeParameters(allParameters, nextParameters) {
    for (const next of nextParameters) {
      const current = allParameters.get(next.id);
      const numericDefinition = ({ min, max, step }) => [min, max, step];
      if (current
          && JSON.stringify(numericDefinition(current)) !== JSON.stringify(numericDefinition(next))) {
        throw new Error(`Conflicting #pragma parameter declarations for ${next.id}`);
      }
      if (!current) {
        allParameters.set(next.id, next);
      }
    }
  }

  function inspectUnsupportedFeatures(source) {
    const code = source
      .replace(/\/\*[\s\S]*?\*\//g, "")
      .replace(/\/\/[^\n]*/g, "");
    const unsupported = [];
    if (/\b\w+FeedbackTexture\b/.test(code)) {
      unsupported.push("feedback textures");
    }
    if (/\bsampler(?:1D|3D|Cube)\b/.test(code)) {
      unsupported.push("non-2D samplers");
    }
    return unsupported;
  }

  function inspectHistoryLength(source) {
    const code = source
      .replace(/\/\*[\s\S]*?\*\//g, "")
      .replace(/\/\/[^\n]*/g, "");
    let length = 0;
    const pattern = /\b(?:Prev(\d*)|OriginalHistory(\d+))Texture\b/g;
    let match;
    while ((match = pattern.exec(code)) !== null) {
      const index = match[1] !== undefined
        ? (match[1] === "" ? 0 : Number(match[1]))
        : Number(match[2]);
      length = Math.max(length, index + 1);
    }
    return length;
  }

  function inspectSlangResources(source) {
    const code = source
      .replace(/\/\*[\s\S]*?\*\//g, "")
      .replace(/\/\/[^\n]*/g, "");
    let historyLength = 0;
    for (const match of code.matchAll(/\bOriginalHistory(\d+)\b/g)) {
      historyLength = Math.max(historyLength, Number(match[1]));
    }
    const feedbackPasses = new Set();
    for (const match of code.matchAll(/\bPassFeedback(\d+)\b/g)) {
      feedbackPasses.add(Number(match[1]));
    }
    return { historyLength, feedbackPasses };
  }

  function inspectCgHistoryLength(source) {
    const code = source
      .replace(/\/\*[\s\S]*?\*\//g, "")
      .replace(/\/\/[^\n]*/g, "");
    let length = 0;
    for (const match of code.matchAll(/\bPREV(\d*)\b/g)) {
      const index = match[1] === "" ? 0 : Number(match[1]);
      length = Math.max(length, index + 1);
    }
    return length;
  }

  function parseSlangFormat(source) {
    const format = source.match(/^\s*#pragma\s+format\s+([A-Za-z0-9_]+)/m)?.[1];
    if (!format) {
      // A preset's legacy float_framebufferN/srgb_framebufferN setting still
      // controls Slang passes that do not declare their own target format.
      // Returning rgba8 here would hide that setting and clamp signed
      // intermediate values such as the I/Q channels in NTSC shaders.
      return null;
    }
    const formats = {
      R8G8B8A8_UNORM: "rgba8",
      R8G8B8A8_SRGB: "srgb",
      A2B10G10R10_UNORM_PACK32: "rgb10a2",
      R16_SFLOAT: "r16f",
      R16G16_SFLOAT: "rg16f",
      R16G16B16A16_SFLOAT: "rgba16f",
      R32G32B32A32_SFLOAT: "rgba32f",
      R32_UINT: "r32ui",
    };
    if (!formats[format]) {
      throw new Error(`Unsupported Slang framebuffer format: ${format}`);
    }
    return formats[format];
  }

  function resolveTargetFormat(pass) {
    if (pass.targetFormat) {
      return pass.targetFormat;
    }
    // RGBA16F preserves signed/high-range intermediates while remaining
    // filterable across Chromium's WebGL2/ANGLE backends. RGBA32F can report
    // framebuffer completeness yet sample as black on affected drivers.
    if (pass.floatFramebuffer) {
      return "rgba16f";
    }
    return pass.srgbFramebuffer ? "srgb" : "rgba8";
  }

  function convertedSlangStageUrls(shaderUrl) {
    const parsed = new URL(shaderUrl);
    const marker = "/presets/slang/";
    const markerIndex = parsed.pathname.indexOf(marker);
    if (markerIndex < 0) {
      throw new Error(`Slang shader is outside its snapshot: ${parsed.pathname}`);
    }
    const relativePath = decodeURIComponent(parsed.pathname.slice(markerIndex + marker.length));
    const base = chrome.runtime.getURL(`presets/slang-webgl/${relativePath}.webgl/`);
    return {
      vertex: new URL("vertex.glsl", base).href,
      fragment: new URL("fragment.glsl", base).href,
    };
  }

  function convertedCgStageUrls(shaderUrl) {
    const parsed = new URL(shaderUrl);
    const marker = "/presets/cg/";
    const markerIndex = parsed.pathname.indexOf(marker);
    if (markerIndex < 0) {
      throw new Error(`Cg shader is outside its snapshot: ${parsed.pathname}`);
    }
    const relativePath = decodeURIComponent(parsed.pathname.slice(markerIndex + marker.length));
    const base = chrome.runtime.getURL(`presets/cg-webgl/${relativePath}.webgl/`);
    return {
      vertex: new URL("vertex.glsl", base).href,
      fragment: new URL("fragment.glsl", base).href,
    };
  }

  async function buildPreset(entry) {
    const isSlang = entry.format === "slangp";
    const isCg = entry.format === "cgp";
    const presetUrl = chrome.runtime.getURL(entry.path);
    const { values, origins } = await loadPresetValues(presetUrl);
    const passCount = Number.parseInt(values.shaders, 10);
    if (!Number.isInteger(passCount) || passCount < 1 || passCount > MAX_PASSES) {
      throw new Error(`Preset pass count must be between 1 and ${MAX_PASSES}`);
    }

    const parameters = new Map();
    const passes = [];
    const unsupported = new Set();
    const textures = parseTextureAssets(values, origins, presetUrl);
    let historyLength = 0;
    const feedbackPasses = new Set();

    for (let index = 0; index < passCount; index += 1) {
      const shaderPath = values[`shader${index}`];
      if (!shaderPath) {
        throw new Error(`Preset is missing shader${index}`);
      }
      const shaderUrl = new URL(portablePath(shaderPath), origins[`shader${index}`] || presetUrl).href;
      const source = await expandIncludes(await fetchText(shaderUrl), shaderUrl, new Set([shaderUrl]));
      mergeParameters(parameters, parseParameters(source));
      if (isSlang) {
        const resources = inspectSlangResources(source);
        historyLength = Math.max(historyLength, resources.historyLength);
        for (const passIndex of resources.feedbackPasses) feedbackPasses.add(passIndex);
      } else if (isCg) {
        historyLength = Math.max(historyLength, inspectCgHistoryLength(source));
        if (/\bFEEDBACK\b/.test(source.replace(/\/\*[\s\S]*?\*\//g, "").replace(/\/\/[^\n]*/g, ""))) {
          feedbackPasses.add(index);
        }
      } else {
        historyLength = Math.max(historyLength, inspectHistoryLength(source));
        for (const feature of inspectUnsupportedFeatures(source)) {
          unsupported.add(feature);
        }
      }

      let vertexSource;
      let fragmentSource;
      let vertexSourceWebGL2;
      let fragmentSourceWebGL2;
      if (isSlang || isCg) {
        const stages = isSlang
          ? convertedSlangStageUrls(shaderUrl)
          : convertedCgStageUrls(shaderUrl);
        [vertexSourceWebGL2, fragmentSourceWebGL2] = await Promise.all([
          fetchText(stages.vertex),
          fetchText(stages.fragment),
        ]);
        if (isCg) {
          vertexSourceWebGL2 = preprocessShader(vertexSourceWebGL2, "VERTEX", true);
          fragmentSourceWebGL2 = preprocessShader(fragmentSourceWebGL2, "FRAGMENT", true);
        }
      } else {
        vertexSource = preprocessShader(source, "VERTEX");
        fragmentSource = preprocessShader(source, "FRAGMENT");
        vertexSourceWebGL2 = preprocessShader(source, "VERTEX", true);
        fragmentSourceWebGL2 = preprocessShader(source, "FRAGMENT", true);
      }

      const sharedScale = values[`scale${index}`];
      const sharedScaleType = values[`scale_type${index}`];
      passes.push({
        index,
        shaderPath,
        source,
        vertexSource,
        fragmentSource,
        vertexSourceWebGL2,
        fragmentSourceWebGL2,
        linear: parseBoolean(values[`filter_linear${index}`], false),
        mipmap: parseBoolean(values[`mipmap_input${index}`], false),
        wrapMode: normalizeWrapMode(values[`wrap_mode${index}`] || values[`texture_wrap_mode${index}`]),
        scaleTypeX: normalizeScaleType(values[`scale_type_x${index}`] || sharedScaleType, `scale type for pass ${index}`),
        scaleTypeY: normalizeScaleType(values[`scale_type_y${index}`] || sharedScaleType, `scale type for pass ${index}`),
        scaleX: parseFinite(values[`scale_x${index}`] ?? sharedScale, 1, `scale_x${index}`),
        scaleY: parseFinite(values[`scale_y${index}`] ?? sharedScale, 1, `scale_y${index}`),
        frameCountMod: Math.max(0, Math.round(parseFinite(values[`frame_count_mod${index}`], 0, `frame_count_mod${index}`))),
        alias: values[`alias${index}`] || null,
        floatFramebuffer: parseBoolean(values[`float_framebuffer${index}`], false),
        srgbFramebuffer: parseBoolean(values[`srgb_framebuffer${index}`], false),
        targetFormat: isSlang ? parseSlangFormat(source) : null,
      });
    }

    if (unsupported.size) {
      throw new Error(`Unsupported RetroArch feature${unsupported.size > 1 ? "s" : ""}: ${[...unsupported].join(", ")}`);
    }

    if (isSlang) {
      for (const pass of passes) {
        if (!pass.alias) continue;
        const feedbackName = `${pass.alias}Feedback`;
        if (passes.some(({ source }) => new RegExp(`\\b${feedbackName}\\b`).test(source))) {
          feedbackPasses.add(pass.index);
        }
      }
    }

    const parameterList = [...parameters.values()].map((parameter) => {
      const override = values[parameter.id];
      return {
        ...parameter,
        value: parseFinite(override, parameter.default, parameter.id),
      };
    });

    return {
      id: entry.id,
      label: entry.label,
      license: entry.license,
      path: entry.path,
      passes,
      parameters: parameterList,
      textures,
      historyLength,
      feedbackPasses: [...feedbackPasses].sort((left, right) => left - right),
      format: entry.format || "glslp",
    };
  }

  function loadPreset(entry) {
    if (!presetCache.has(entry.id)) {
      presetCache.set(entry.id, buildPreset(entry).catch((error) => {
        presetCache.delete(entry.id);
        throw error;
      }));
    }
    return presetCache.get(entry.id);
  }

  function computeAxisSize(type, scale, sourceSize, viewportSize) {
    if (type === "absolute") {
      return Math.max(1, Math.round(scale));
    }
    const base = type === "viewport" ? viewportSize : sourceSize;
    return Math.max(1, Math.round(base * scale));
  }

  globalThis.RetroTubeRetroArch = Object.freeze({
    MAX_PASSES,
    braceDepths,
    buildPreset,
    computeAxisSize,
    hoistMutableGlobalInitializers,
    loadPreset,
    parseParameters,
    parsePreset,
    parseSlangFormat,
    preprocessShader,
    resolveTargetFormat,
  });
})();
