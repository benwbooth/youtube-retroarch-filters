function findClosingBrace(source, opening) {
  let depth = 0;
  let quote = null;
  let lineComment = false;
  let blockComment = false;
  for (let index = opening; index < source.length; index += 1) {
    const character = source[index];
    const next = source[index + 1];
    if (lineComment) {
      if (character === "\n") lineComment = false;
      continue;
    }
    if (blockComment) {
      if (character === "*" && next === "/") {
        blockComment = false;
        index += 1;
      }
      continue;
    }
    if (quote) {
      if (character === "\\") index += 1;
      else if (character === quote) quote = null;
      continue;
    }
    if (character === "/" && next === "/") {
      lineComment = true;
      index += 1;
    } else if (character === "/" && next === "*") {
      blockComment = true;
      index += 1;
    } else if (character === '"' || character === "'") {
      quote = character;
    } else if (character === "{") {
      depth += 1;
    } else if (character === "}" && --depth === 0) {
      return index;
    }
  }
  return -1;
}

function flattenArrayInitializers(source) {
  const declaration = /\b((?:(?:const|static)\s+)*)([A-Za-z_]\w*)\s+([A-Za-z_]\w*)\s*((?:\[\s*[^\]\n]+\s*\]){2,})\s*=\s*\{/g;
  const replacements = [];
  const arrays = new Map();
  let match;
  while ((match = declaration.exec(source)) !== null) {
    const opening = match.index + match[0].lastIndexOf("{");
    const closing = findClosingBrace(source, opening);
    if (closing < 0 || !/^\s*;/.test(source.slice(closing + 1))) continue;
    const dimensions = [...match[4].matchAll(/\[\s*([^\]]+)\s*\]/g)].map((part) => part[1].trim());
    const dimensionNames = dimensions.map((_value, index) => `RETROTUBE_${match[3]}_DIM_${index}`);
    const trailing = dimensionNames.slice(1);
    const previous = arrays.get(match[3]);
    if (!previous || previous.join("\0") === trailing.join("\0")) {
      arrays.set(match[3], trailing);
    }
    const dimensionConstants = dimensions.map(
      (value, index) => `const int ${dimensionNames[index]} = int(${value});`,
    ).join("\n");
    const total = dimensionNames.join(" * ");
    const values = source.slice(opening + 1, closing)
      .replace(/,\s*}/g, "}")
      .replace(/[{}]/g, " ")
      .replace(/,\s*$/, "");
    const semicolon = closing + 1 + source.slice(closing + 1).match(/^\s*;/)[0].length;
    replacements.push({
      start: match.index,
      end: semicolon,
      text: `${dimensionConstants}\n${match[1]}${match[2]} ${match[3]}[${total}] = ${match[2]}[${total}](${values});`,
    });
    declaration.lastIndex = semicolon;
  }

  let rewritten = source;
  for (const replacement of replacements.sort((left, right) => right.start - left.start)) {
    rewritten = `${rewritten.slice(0, replacement.start)}${replacement.text}${rewritten.slice(replacement.end)}`;
  }

  for (const [name, trailingDimensions] of arrays) {
    const indexes = trailingDimensions.length + 1;
    const escapedName = name.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    const usage = new RegExp(`\\b${escapedName}${"\\s*\\[\\s*([^\\[\\]]+?)\\s*\\]".repeat(indexes)}`, "g");
    rewritten = rewritten.replace(usage, (...argumentsList) => {
      const indexValues = argumentsList.slice(1, indexes + 1);
      const terms = indexValues.map((value, index) => {
        const stride = trailingDimensions.slice(index).map((dimension) => `(${dimension})`).join(" * ");
        return stride ? `((${value}) * ${stride})` : `(${value})`;
      });
      return `${name}[${terms.join(" + ")}]`;
    });
  }
  return rewritten;
}

function replaceTextureGather(source) {
  if (!/\btextureGather\s*\(/.test(source.replace(/\/\/[^\n]*/g, ""))) return source;
  const helper = `
vec4 retrotubeTextureGather(sampler2D textureSampler, vec2 coordinate, int component) {
  ivec2 textureDimensions = textureSize(textureSampler, 0);
  ivec2 base = ivec2(floor(coordinate * vec2(textureDimensions) - vec2(0.5)));
  ivec2 maximum = textureDimensions - ivec2(1);
  return vec4(
    texelFetch(textureSampler, clamp(base + ivec2(0, 1), ivec2(0), maximum), 0)[component],
    texelFetch(textureSampler, clamp(base + ivec2(1, 1), ivec2(0), maximum), 0)[component],
    texelFetch(textureSampler, clamp(base + ivec2(1, 0), ivec2(0), maximum), 0)[component],
    texelFetch(textureSampler, clamp(base + ivec2(0, 0), ivec2(0), maximum), 0)[component]);
}
vec4 retrotubeTextureGather(sampler2D textureSampler, vec2 coordinate) {
  return retrotubeTextureGather(textureSampler, coordinate, 0);
}
`;
  const rewritten = source.replace(/\btextureGather\s*\(/g, "retrotubeTextureGather(");
  const version = rewritten.match(/^\s*#version[^\n]*(?:\n|$)/);
  return version
    ? `${rewritten.slice(0, version[0].length)}${helper}${rewritten.slice(version[0].length)}`
    : `${helper}${rewritten}`;
}

export function rewriteSlangForWebGL(source) {
  const portableArrayMacros = source.replace(
    /^(\s*#define\s+k[A-Za-z0-9_]+\s+)([^\n]*\{[^\n]*)$/gm,
    (_line, prefix, value) => `${prefix}${value.replace(/[{}]/g, " ")}`,
  );
  return replaceTextureGather(flattenArrayInitializers(portableArrayMacros));
}

export function desktopGLSLToWebGL(source, stage) {
  let rewritten = source.replace(
    /^#version\s+\d+\s*$/m,
    "#version 300 es\nprecision highp float;\nprecision highp int;",
  );
  if (stage === "vertex") {
    rewritten = rewritten.replace(
      /^layout\(location\s*=\s*\d+\)\s+((?:flat\s+)?out\b)/gm,
      "$1",
    );
  } else {
    rewritten = rewritten.replace(
      /^layout\(location\s*=\s*\d+\)\s+((?:flat\s+)?in\b)/gm,
      "$1",
    );
  }
  return rewritten;
}

export function postprocessGeneratedWebGL(source, stage) {
  let rewritten = source
    // A linked WebGL program requires uniform structs and varyings to use the
    // same precision in both stages. SPIRV-Cross can emit explicit mediump
    // qualifiers in only one stage, so normalize every generated scalar and
    // aggregate declaration to the WebGL2 highp baseline.
    .replace(/\b(?:lowp|mediump)\b/g, "highp")
    // noperspective is a desktop/NVIDIA interpolation extension and is not
    // available in WebGL2. Smooth interpolation is the portable fallback.
    .replace(/^\s*#extension\s+GL_NV_shader_noperspective_interpolation\s*:\s*\w+\s*\n/gm, "")
    .replace(/\bnoperspective\s+/g, "");
  const direction = stage === "vertex" ? "out" : "in";
  const integerInterface = new RegExp(
    `^(\\s*(?:layout\\([^\\n]+\\)\\s*)?)(?!flat\\s+)(${direction}\\s+(?:(?:lowp|mediump|highp)\\s+)?(?:int|uint|ivec[234]|uvec[234])\\b)`,
    "gm",
  );
  rewritten = rewritten.replace(integerInterface, "$1flat $2");

  const needsPack = /\bpackUnorm4x8\s*\(/.test(rewritten);
  const needsUnpack = /\bunpackUnorm4x8\s*\(/.test(rewritten);
  if (!needsPack && !needsUnpack) return rewritten;

  rewritten = rewritten
    .replace(/\bpackUnorm4x8\s*\(/g, "retrotubePackUnorm4x8(")
    .replace(/\bunpackUnorm4x8\s*\(/g, "retrotubeUnpackUnorm4x8(");
  const helpers = `${needsPack ? `
uint retrotubePackUnorm4x8(vec4 value) {
  uvec4 bytes = uvec4(round(clamp(value, 0.0, 1.0) * 255.0));
  return bytes.x | (bytes.y << 8u) | (bytes.z << 16u) | (bytes.w << 24u);
}
` : ""}${needsUnpack ? `
vec4 retrotubeUnpackUnorm4x8(uint value) {
  return vec4(
    float(value & 255u),
    float((value >> 8u) & 255u),
    float((value >> 16u) & 255u),
    float((value >> 24u) & 255u)) / 255.0;
}
` : ""}`;
  const precisionAnchor = /precision\s+highp\s+int\s*;\s*/m;
  return precisionAnchor.test(rewritten)
    ? rewritten.replace(precisionAnchor, (anchor) => `${anchor}\n${helpers}`)
    : rewritten.replace(/^\s*#version[^\n]*\n/, (version) => `${version}${helpers}`);
}
