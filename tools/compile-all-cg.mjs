#!/usr/bin/env node

import { execFile } from "node:child_process";
import { mkdir, mkdtemp, readFile, rename, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { promisify } from "node:util";
import { fileURLToPath } from "node:url";

const execFileAsync = promisify(execFile);
const projectRoot = fileURLToPath(new URL("../", import.meta.url));
const sourceRoot = path.join(projectRoot, "presets/cg");
const outputRoot = path.join(projectRoot, "presets/cg-webgl");
const stagingRoot = path.join(projectRoot, `presets/.cg-webgl-${process.pid}`);
const previousRoot = path.join(projectRoot, `presets/.cg-webgl-previous-${process.pid}`);
const argumentsList = process.argv.slice(2);
function option(name, fallback = null) {
  const index = argumentsList.indexOf(name);
  return index >= 0 ? argumentsList[index + 1] : fallback;
}
const cgc = option("--cgc", process.env.CGC || "cgc");
const concurrency = Math.max(1, Number(option("--concurrency", "4")));

function unquote(value) {
  const trimmed = value.trim()
    .replace(/\s+(?:#|\/\/).*$/, "")
    .replace(/;+\s*$/, "");
  if (trimmed.startsWith('"') || trimmed.startsWith("'")) {
    const quote = trimmed[0];
    return trimmed.endsWith(quote) ? trimmed.slice(1, -1) : trimmed.slice(1);
  }
  return trimmed;
}
function parsePreset(source) {
  const values = Object.create(null);
  for (const rawLine of source.replace(/^\uFEFF/, "").split(/\r?\n/)) {
    const line = rawLine.trim();
    if (!line || line.startsWith("#")) continue;
    const equals = line.indexOf("=");
    if (equals > 0) values[line.slice(0, equals).trim()] = unquote(line.slice(equals + 1));
  }
  return values;
}

async function compileStage(sourcePath, stage, temporaryDirectory, outputDirectory) {
  const entryPoint = stage === "vertex" ? "main_vertex" : "main_fragment";
  const profile = stage === "vertex" ? "glslv" : "glslf";
  const outputPath = path.join(outputDirectory, `${stage}.glsl`);
  const portableSourcePath = path.join(temporaryDirectory, "shader.cg");
  const portableSource = (await readFile(sourcePath, "utf8"))
    .replaceAll(
      "texelFetchOffset(decal, (coord), 0, (offset))",
      "tex2D(decal, (float2((coord) + (offset)) + 0.5) * texelSize)",
    )
    .replace(
      /texelFetchOffset\(\s*decal\s*,\s*([^,()]+)\s*,\s*0\s*,\s*([^()]+)\)/g,
      "tex2D(decal, (float2($1 + $2) + 0.5) * texelSize)",
    );
  await writeFile(portableSourcePath, portableSource);
  await execFileAsync(cgc, [
    "-profile", profile, "-entry", entryPoint, "-DPARAMETER_UNIFORM=1",
    "-I", path.dirname(sourcePath), "-I", sourceRoot, "-o", outputPath, portableSourcePath,
  ], { maxBuffer: 20 * 1024 * 1024 });
  // cgc records its random temporary input path in a comment. Normalize it so
  // identical source and toolchain inputs produce identical packaged stages.
  const relativeSource = path.relative(sourceRoot, sourcePath).replaceAll("\\", "/");
  let generated = (await readFile(outputPath, "utf8"))
    .replace(/^\/\/ source file:.*$/m, `// source file: ${relativeSource}`);

  // Cg allows local sampler aliases, but GLSL ES requires every sampler to be
  // a uniform. Collapse aliases such as sampler2D(sampler(source)) back to the
  // original uniform sampler before the browser sees the generated stage.
  const samplerAliases = [...generated.matchAll(
    /^\s*([A-Za-z_]\w*)\s*=\s*sampler2D\s*\(\s*sampler\s*\(\s*([A-Za-z_]\w*)\s*\)\s*\)\s*;\s*$/gm,
  )].map((match) => [match[1], match[2], match[0]]);
  for (const [alias, source, assignment] of samplerAliases) {
    generated = generated
      .replace(new RegExp(`^\\s*sampler2D\\s+${alias}\\s*;\\s*$`, "gm"), "")
      .replace(assignment, "")
      .replace(new RegExp(`\\b${alias}\\b`, "g"), source);
  }

  // Older cgc output occasionally references a semantic struct sampler but
  // omits the corresponding uniform declaration. Flatten only the missing
  // sampler member to a direct uniform whose name retains the RetroArch
  // semantic (ORIG or PASSPREVn).
  const missingSamplers = new Map();
  for (const match of generated.matchAll(
    /^\/\/var sampler2D\s+(ORIG|PASSPREV\d+)\.texture\s*:[^\n]*?:\s*([A-Za-z_]\w*)\._texture(?:\s|:)/gm,
  )) {
    missingSamplers.set(match[2], `_${match[1]}`);
  }
  for (const [generatedName, semanticName] of missingSamplers) {
    if (!new RegExp(`\\b${generatedName}\\._texture\\b`).test(generated)) continue;
    generated = generated.replace(new RegExp(`\\b${generatedName}\\._texture\\b`, "g"), semanticName);
    if (!new RegExp(`^\\s*uniform\\s+sampler2D\\s+${semanticName}\\s*;`, "m").test(generated)) {
      generated = generated.replace(/\n\s*\/\/ main procedure/, `\nuniform sampler2D ${semanticName};\n\n // main procedure`);
    }
  }
  await writeFile(outputPath, generated);
}

function rewriteNestedCgInterface(source, direction) {
  const pattern = new RegExp(
    `^//var\\s+float([234])\\s+[^:]+\\s*:\\s*\\$v${direction}\\.([^\\s:]+)`,
    "gm",
  );
  const fields = [];
  for (const match of source.matchAll(pattern)) {
    if (!match[2].includes(".")) continue;
    if (!fields.some(([expression]) => expression === match[2])) {
      fields.push([match[2], Number(match[1])]);
    }
  }
  let rewritten = source;
  fields.forEach(([expression, width], index) => {
    const escaped = expression.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    const swizzle = { 2: ".xy", 3: ".xyz", 4: "" }[width];
    rewritten = rewritten.replace(new RegExp(`\\b${escaped}\\b`, "g"), `gl_TexCoord[${index}]${swizzle}`);
  });
  return rewritten;
}

function rewriteCgVertexInputs(source) {
  const mappings = [];
  for (const match of source.matchAll(
    /^\/\/var\s+float[24]\s+([A-Za-z_]\w*)\.(vertex_coord|tex_coord)\s*:\s*\$vin\.([^\s:]+)/gm,
  )) {
    mappings.push([match[3], match[2] === "vertex_coord" ? "gl_Vertex" : "gl_MultiTexCoord0"]);
  }
  let rewritten = source;
  for (const [expression, replacement] of mappings) {
    const escaped = expression.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    rewritten = rewritten.replace(new RegExp(`\\b${escaped}\\b`, "g"), replacement);
  }
  // cgc accepts assigning the packed fixed-function vec4 coordinate directly
  // to a smaller semantic. GLSL ES does not, so retain the destination's
  // component width explicitly.
  return rewritten.replace(
    /(gl_TexCoord\s*\[\s*\d+\s*\]\.([xyzw]{1,3})\s*=\s*gl_MultiTexCoord\d+)(?!\.)\s*;/g,
    "$1.$2;",
  );
}

async function compileShader(relativePath) {
  const sourcePath = path.join(sourceRoot, relativePath);
  const outputDirectory = path.join(stagingRoot, `${relativePath}.webgl`);
  const temporaryDirectory = await mkdtemp(path.join(tmpdir(), "retrotube-cg-"));
  try {
    await mkdir(outputDirectory, { recursive: true });
    await compileStage(sourcePath, "vertex", temporaryDirectory, outputDirectory);
    await compileStage(sourcePath, "fragment", temporaryDirectory, outputDirectory);
    const vertexPath = path.join(outputDirectory, "vertex.glsl");
    const fragmentPath = path.join(outputDirectory, "fragment.glsl");
    const [vertex, fragment] = await Promise.all([
      readFile(vertexPath, "utf8"),
      readFile(fragmentPath, "utf8"),
    ]);
    await Promise.all([
      writeFile(vertexPath, rewriteCgVertexInputs(rewriteNestedCgInterface(vertex, "out"))),
      writeFile(fragmentPath, rewriteNestedCgInterface(fragment, "in")),
    ]);
    return { path: relativePath, status: "converted" };
  } catch (error) {
    await rm(outputDirectory, { recursive: true, force: true });
    return {
      path: relativePath,
      status: "error",
      message: [error.message, error.stdout, error.stderr].filter(Boolean).join("\n").trim(),
    };
  } finally {
    await rm(temporaryDirectory, { recursive: true, force: true });
  }
}

const inventory = JSON.parse(await readFile(path.join(projectRoot, "presets/cg-upstream.json"), "utf8"));
const presetFiles = [];
async function collectPresets(directory = sourceRoot) {
  const { readdir } = await import("node:fs/promises");
  for (const entry of await readdir(directory, { withFileTypes: true })) {
    const filePath = path.join(directory, entry.name);
    if (entry.isDirectory()) await collectPresets(filePath);
    else if (entry.name.endsWith(".cgp")) presetFiles.push(filePath);
  }
}
await collectPresets();
const shaderFiles = new Set();
const presetErrors = [];
for (const presetPath of presetFiles.sort()) {
  try {
    const values = parsePreset(await readFile(presetPath, "utf8"));
    const passCount = Number.parseInt(values.shaders, 10);
    if (!Number.isInteger(passCount) || passCount < 1) throw new Error("invalid pass count");
    for (let index = 0; index < passCount; index += 1) {
      if (!values[`shader${index}`]) throw new Error(`missing shader${index}`);
      const absolutePath = path.resolve(path.dirname(presetPath), values[`shader${index}`].replaceAll("\\", "/"));
      const relativePath = path.relative(sourceRoot, absolutePath);
      if (relativePath.startsWith("..") || path.isAbsolute(relativePath)) throw new Error(`shader outside snapshot: ${absolutePath}`);
      shaderFiles.add(relativePath);
    }
  } catch (error) {
    presetErrors.push({ path: path.relative(sourceRoot, presetPath), message: error.message });
  }
}

await rm(stagingRoot, { recursive: true, force: true });
await mkdir(stagingRoot, { recursive: true });
const queue = [...shaderFiles].sort();
const results = new Array(queue.length);
let nextIndex = 0;
async function worker() {
  while (nextIndex < queue.length) {
    const index = nextIndex++;
    if (index % 50 === 0) process.stderr.write(`Converting Cg ${index + 1}-${Math.min(index + 50, queue.length)} of ${queue.length}\n`);
    results[index] = await compileShader(queue[index]);
  }
}
await Promise.all(Array.from({ length: Math.min(concurrency, queue.length) }, () => worker()));
const converted = results.filter(({ status }) => status === "converted").length;
const normalizeError = (message) => message
  .replaceAll(/\/tmp\/[^/\s]+\/retrotube-cg-[^/\s]+/g, "/tmp/retrotube-cg")
  .replaceAll(new RegExp(stagingRoot.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"), "g"), "<output>");
const report = {
  schemaVersion: 1,
  generatedAt: new Date().toISOString(),
  source: inventory.source,
  commit: inventory.commit,
  summary: {
    presets: presetFiles.length,
    presetErrors: presetErrors.length,
    referencedShaders: queue.length,
    converted,
    failed: queue.length - converted,
  },
  presetErrors,
  errorGroups: Object.entries(results.filter(({ status }) => status === "error").reduce((groups, result) => {
    const message = normalizeError(result.message);
    groups[message] = (groups[message] || 0) + 1;
    return groups;
  }, Object.create(null))).map(([message, count]) => ({ count, message })).sort((a, b) => b.count - a.count),
  results,
};
await writeFile(path.join(stagingRoot, "conversion-report.json"), `${JSON.stringify(report, null, 2)}\n`);
await rm(previousRoot, { recursive: true, force: true });
try { await rename(outputRoot, previousRoot); } catch (error) { if (error.code !== "ENOENT") throw error; }
await rename(stagingRoot, outputRoot);
await rm(previousRoot, { recursive: true, force: true });
process.stdout.write(`${JSON.stringify({ outputRoot, summary: report.summary, errorGroups: report.errorGroups.slice(0, 20) }, null, 2)}\n`);
