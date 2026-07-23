#!/usr/bin/env node

import { execFile } from "node:child_process";
import { mkdir, mkdtemp, readFile, rename, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { promisify } from "node:util";
import { fileURLToPath } from "node:url";
import {
  desktopGLSLToWebGL,
  postprocessGeneratedWebGL,
  rewriteSlangForWebGL,
} from "./slang-webgl-source.mjs";

const execFileAsync = promisify(execFile);
const projectRoot = fileURLToPath(new URL("../", import.meta.url));
const sourceRoot = path.join(projectRoot, "presets/slang");
const outputRoot = path.join(projectRoot, "presets/slang-webgl");
const stagingRoot = path.join(projectRoot, `presets/.slang-webgl-${process.pid}`);
const previousRoot = path.join(projectRoot, `presets/.slang-webgl-previous-${process.pid}`);
const argumentsList = process.argv.slice(2);

function option(name, fallback = null) {
  const index = argumentsList.indexOf(name);
  return index >= 0 ? argumentsList[index + 1] : fallback;
}

const glslang = option("--glslang", process.env.GLSLANG || "glslangValidator");
const spirvCross = option("--spirv-cross", process.env.SPIRV_CROSS || "spirv-cross");
const concurrency = Math.max(1, Number(option("--concurrency", "4")));

function unquote(value) {
  const trimmed = value.trim();
  if (trimmed.startsWith('"') || trimmed.startsWith("'")) {
    const quote = trimmed[0];
    return trimmed.endsWith(quote) ? trimmed.slice(1, -1) : trimmed.slice(1);
  }
  return trimmed;
}

function stripComment(value) {
  let quote = null;
  for (let index = 0; index < value.length; index += 1) {
    const character = value[index];
    if (character === '"' || character === "'") {
      quote = quote === character ? null : (quote || character);
    } else if (character === "#" && !quote) {
      return value.slice(0, index).trim().replace(/;+\s*$/, "");
    }
  }
  return value.trim().replace(/;+\s*$/, "");
}

function portablePath(value) {
  return value.replaceAll("\\", "/");
}

function parsePreset(source) {
  const values = Object.create(null);
  const references = [];
  for (const rawLine of source.replace(/^\uFEFF/, "").split(/\r?\n/)) {
    const line = rawLine.trim();
    if (!line) continue;
    const reference = line.match(/^#reference\s+(.+)$/i);
    if (reference) {
      references.push(unquote(stripComment(reference[1])));
      continue;
    }
    if (line.startsWith("#")) continue;
    const equals = line.indexOf("=");
    if (equals > 0) values[line.slice(0, equals).trim()] = unquote(stripComment(line.slice(equals + 1)));
  }
  return { values, references };
}

async function loadPresetValues(filePath, seen = new Set()) {
  if (seen.has(filePath)) throw new Error(`Cyclic preset reference: ${filePath}`);
  const nextSeen = new Set(seen).add(filePath);
  const parsed = parsePreset(await readFile(filePath, "utf8"));
  let values = Object.create(null);
  let origins = Object.create(null);
  for (const reference of parsed.references) {
    const inherited = await loadPresetValues(path.resolve(path.dirname(filePath), portablePath(reference)), nextSeen);
    values = { ...values, ...inherited.values };
    origins = { ...origins, ...inherited.origins };
  }
  for (const [key, value] of Object.entries(parsed.values)) {
    values[key] = value;
    origins[key] = filePath;
  }
  return { values, origins };
}

async function expandIncludes(filePath, stack = []) {
  if (stack.includes(filePath)) throw new Error(`Cyclic include: ${[...stack, filePath].join(" -> ")}`);
  const output = [];
  for (const line of (await readFile(filePath, "utf8")).split(/(?<=\n)/)) {
    const include = line.match(/^\s*#include\s+"([^"]+)"/);
    if (!include) {
      output.push(line);
      continue;
    }
    const expanded = await expandIncludes(path.resolve(path.dirname(filePath), portablePath(include[1])), [...stack, filePath]);
    output.push(expanded.endsWith("\n") ? expanded : `${expanded}\n`);
  }
  return output.join("");
}

function sourceForStage(source, selectedStage) {
  let activeStage = "all";
  const output = [];
  for (const line of source.split(/(?<=\n)/)) {
    const stage = line.match(/^\s*#pragma\s+stage\s+(vertex|fragment)\b/);
    if (stage) {
      activeStage = stage[1];
    } else if ((activeStage === "all" || activeStage === selectedStage)
        && !/^\s*#pragma\b/.test(line)) {
      output.push(line);
    }
  }
  return output.join("");
}

async function compileStage(expandedSource, stage, temporaryDirectory, outputDirectory) {
  const shortStage = stage === "vertex" ? "vert" : "frag";
  const inputPath = path.join(temporaryDirectory, `shader.${shortStage}`);
  const spirvPath = path.join(temporaryDirectory, `shader.${shortStage}.spv`);
  const outputPath = path.join(outputDirectory, `${stage}.glsl`);
  await writeFile(inputPath, sourceForStage(expandedSource, stage));
  await execFileAsync(glslang, [
    "-V", "--target-env", "vulkan1.0", "-S", shortStage, inputPath, "-o", spirvPath,
  ], { maxBuffer: 20 * 1024 * 1024 });
  try {
    await execFileAsync(spirvCross, [
      spirvPath, "--es", "--version", "300", "--glsl-emit-ubo-as-plain-uniforms",
      "--flatten-multidimensional-arrays", "--output", outputPath,
    ], { maxBuffer: 20 * 1024 * 1024 });
  } catch (error) {
    if (!`${error.stderr || ""}${error.stdout || ""}`.includes("Cannot resolve expression type")) throw error;
    await execFileAsync(spirvCross, [
      spirvPath, "--version", "450", "--glsl-emit-ubo-as-plain-uniforms", "--output", outputPath,
    ], { maxBuffer: 20 * 1024 * 1024 });
    await writeFile(outputPath, desktopGLSLToWebGL(await readFile(outputPath, "utf8"), stage));
  }
  await writeFile(outputPath, postprocessGeneratedWebGL(await readFile(outputPath, "utf8"), stage));
}

function structFields(source, structName) {
  const escapedName = structName.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
  const match = source.match(new RegExp(`struct\\s+${escapedName}\\s*\\{([\\s\\S]*?)\\};`));
  if (!match) return null;
  const fields = match[1].split(";").map((declaration) => {
    const tokens = declaration.trim().split(/\s+/);
    return tokens.length >= 2 ? tokens.at(-1) : null;
  }).filter(Boolean);
  return { block: match[0], fields };
}

function renameStructFields(source, structName, instanceName, renames) {
  const current = structFields(source, structName);
  if (!current) return source;
  const opening = current.block.indexOf("{");
  const closing = current.block.lastIndexOf("}");
  const declarations = current.block.slice(opening + 1, closing).split(";");
  for (const [index, replacement] of renames) {
    const original = current.fields[index];
    declarations[index] = declarations[index].replace(new RegExp(`\\b${original}\\s*$`), replacement);
  }
  const block = `${current.block.slice(0, opening + 1)}${declarations.join(";")}${current.block.slice(closing)}`;
  let rewritten = source.replace(current.block, block);
  for (const [index, replacement] of renames) {
    const original = current.fields[index];
    rewritten = rewritten.replace(
      new RegExp(`\\b${instanceName}\\.${original}\\b`, "g"),
      `${instanceName}.${replacement}`,
    );
  }
  return rewritten;
}

function reconcileUniformStructs(vertex, fragment) {
  const structNames = [...vertex.matchAll(/uniform\s+([A-Za-z_]\w*)\s+([A-Za-z_]\w*)\s*;/g)]
    .map((match) => ({ structName: match[1], instanceName: match[2] }));
  let rewrittenVertex = vertex;
  let rewrittenFragment = fragment;
  for (const { structName, instanceName } of structNames) {
    if (!new RegExp(`\\buniform\\s+${structName}\\s+${instanceName}\\s*;`).test(rewrittenFragment)) continue;
    const vertexStruct = structFields(rewrittenVertex, structName);
    const fragmentStruct = structFields(rewrittenFragment, structName);
    if (!vertexStruct || !fragmentStruct || vertexStruct.fields.length !== fragmentStruct.fields.length) continue;
    const renames = vertexStruct.fields.map((name, index) => [
      index,
      `RETROTUBE_FIELD_${index}_${name}`,
    ]).filter(([index]) => vertexStruct.fields[index] !== fragmentStruct.fields[index]);
    if (!renames.length) continue;
    rewrittenVertex = renameStructFields(rewrittenVertex, structName, instanceName, renames);
    rewrittenFragment = renameStructFields(rewrittenFragment, structName, instanceName, renames);
  }
  return { vertex: rewrittenVertex, fragment: rewrittenFragment };
}

async function compileShader(relativePath) {
  const sourcePath = path.join(sourceRoot, relativePath);
  const outputDirectory = path.join(stagingRoot, `${relativePath}.webgl`);
  const temporaryDirectory = await mkdtemp(path.join(tmpdir(), "retrotube-slang-"));
  try {
    await mkdir(outputDirectory, { recursive: true });
    const expandedSource = rewriteSlangForWebGL(await expandIncludes(sourcePath));
    await compileStage(expandedSource, "vertex", temporaryDirectory, outputDirectory);
    await compileStage(expandedSource, "fragment", temporaryDirectory, outputDirectory);
    const vertexPath = path.join(outputDirectory, "vertex.glsl");
    const fragmentPath = path.join(outputDirectory, "fragment.glsl");
    let vertex = await readFile(vertexPath, "utf8");
    let fragment = await readFile(fragmentPath, "utf8");
    for (const match of fragment.matchAll(/\b([A-Za-z_]\w*)_in\b/g)) {
      const base = match[1];
      if (!new RegExp(`\\b${base}_out\\b`).test(vertex)) continue;
      vertex = vertex.replaceAll(new RegExp(`\\b${base}_out\\b`, "g"), base);
      fragment = fragment.replaceAll(new RegExp(`\\b${base}_in\\b`, "g"), base);
    }
    ({ vertex, fragment } = reconcileUniformStructs(vertex, fragment));
    await Promise.all([writeFile(vertexPath, vertex), writeFile(fragmentPath, fragment)]);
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

const inventory = JSON.parse(await readFile(path.join(projectRoot, "presets/slang-upstream.json"), "utf8"));
const presetFiles = [];
async function collectPresetFiles(directory = sourceRoot) {
  const { readdir } = await import("node:fs/promises");
  for (const entry of await readdir(directory, { withFileTypes: true })) {
    const filePath = path.join(directory, entry.name);
    if (entry.isDirectory()) await collectPresetFiles(filePath);
    else if (entry.name.endsWith(".slangp")) presetFiles.push(filePath);
  }
}
await collectPresetFiles();

const shaderFiles = new Set();
const presetErrors = [];
for (const presetPath of presetFiles.sort()) {
  try {
    const { values, origins } = await loadPresetValues(presetPath);
    const passes = Number.parseInt(values.shaders, 10);
    if (!Number.isInteger(passes) || passes < 1) throw new Error("invalid pass count");
    for (let index = 0; index < passes; index += 1) {
      if (!values[`shader${index}`]) throw new Error(`missing shader${index}`);
      const absolutePath = path.resolve(
        path.dirname(origins[`shader${index}`] || presetPath),
        portablePath(values[`shader${index}`]),
      );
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
    const index = nextIndex;
    nextIndex += 1;
    if (index % 50 === 0) process.stderr.write(`Converting Slang ${index + 1}-${Math.min(index + 50, queue.length)} of ${queue.length}\n`);
    results[index] = await compileShader(queue[index]);
  }
}
await Promise.all(Array.from({ length: Math.min(concurrency, queue.length) }, () => worker()));

const converted = results.filter(({ status }) => status === "converted").length;
function normalizedError(message) {
  return message
    .replaceAll(/\/tmp\/[^/\s]+\/retrotube-slang-[^/\s]+/g, "/tmp/retrotube-slang")
    .replaceAll(new RegExp(stagingRoot.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"), "g"), "<output>");
}
const report = {
  schemaVersion: 1,
  generatedAt: new Date().toISOString(),
  source: inventory.source,
  commit: inventory.commit,
  summary: { presets: presetFiles.length, presetErrors: presetErrors.length, referencedShaders: queue.length, converted, failed: queue.length - converted },
  presetErrors,
  errorGroups: Object.entries(results.filter(({ status }) => status === "error").reduce((groups, result) => {
    const message = normalizedError(result.message);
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
