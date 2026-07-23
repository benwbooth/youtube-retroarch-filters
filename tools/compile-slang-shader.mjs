#!/usr/bin/env node

import { execFile } from "node:child_process";
import { mkdtemp, mkdir, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { promisify } from "node:util";
import { desktopGLSLToWebGL, rewriteSlangForWebGL } from "./slang-webgl-source.mjs";

const execFileAsync = promisify(execFile);
const argumentsList = process.argv.slice(2);

function option(name, fallback = null) {
  const index = argumentsList.indexOf(name);
  return index >= 0 ? argumentsList[index + 1] : fallback;
}

const sourcePath = path.resolve(option("--source") || "");
const outputDirectory = path.resolve(option("--output-dir") || "");
const glslang = option("--glslang", process.env.GLSLANG || "glslangValidator");
const spirvCross = option("--spirv-cross", process.env.SPIRV_CROSS || "spirv-cross");
const keepTemporary = argumentsList.includes("--keep-temp");

if (!option("--source") || !option("--output-dir")) {
  throw new Error("Usage: compile-slang-shader.mjs --source file.slang --output-dir directory");
}

async function expandIncludes(filePath, stack = []) {
  if (stack.includes(filePath)) {
    throw new Error(`Cyclic Slang include: ${[...stack, filePath].join(" -> ")}`);
  }
  const source = await readFile(filePath, "utf8");
  const output = [];
  for (const line of source.split(/(?<=\n)/)) {
    const include = line.match(/^\s*#include\s+"([^"]+)"/);
    if (!include) {
      output.push(line);
      continue;
    }
    const includedPath = path.resolve(path.dirname(filePath), include[1].replaceAll("\\", "/"));
    const expanded = await expandIncludes(includedPath, [...stack, filePath]);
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
      continue;
    }
    if ((activeStage === "all" || activeStage === selectedStage)
        && !/^\s*#pragma\b/.test(line)) {
      output.push(line);
    }
  }
  return output.join("");
}

async function compileStage(expandedSource, stage, temporaryDirectory) {
  const shortStage = stage === "vertex" ? "vert" : "frag";
  const inputPath = path.join(temporaryDirectory, `shader.${shortStage}`);
  const spirvPath = path.join(temporaryDirectory, `shader.${shortStage}.spv`);
  const outputPath = path.join(outputDirectory, `${stage}.glsl`);
  await writeFile(inputPath, sourceForStage(expandedSource, stage));
  await execFileAsync(glslang, [
    "-V",
    "--target-env", "vulkan1.0",
    "-S", shortStage,
    inputPath,
    "-o", spirvPath,
  ], { maxBuffer: 20 * 1024 * 1024 });
  try {
    await execFileAsync(spirvCross, [
      spirvPath,
      "--es",
      "--version", "300",
      "--glsl-emit-ubo-as-plain-uniforms",
      "--flatten-multidimensional-arrays",
      "--output", outputPath,
    ], { maxBuffer: 20 * 1024 * 1024 });
  } catch (error) {
    if (!`${error.stderr || ""}${error.stdout || ""}`.includes("Cannot resolve expression type")) throw error;
    await execFileAsync(spirvCross, [
      spirvPath, "--version", "450", "--glsl-emit-ubo-as-plain-uniforms", "--output", outputPath,
    ], { maxBuffer: 20 * 1024 * 1024 });
    await writeFile(outputPath, desktopGLSLToWebGL(await readFile(outputPath, "utf8"), stage));
  }
  return outputPath;
}

const temporaryDirectory = await mkdtemp(path.join(tmpdir(), "retrotube-slang-"));
try {
  await mkdir(outputDirectory, { recursive: true });
  const expandedSource = rewriteSlangForWebGL(await expandIncludes(sourcePath));
  const vertex = await compileStage(expandedSource, "vertex", temporaryDirectory);
  const fragment = await compileStage(expandedSource, "fragment", temporaryDirectory);
  process.stdout.write(`${JSON.stringify({ sourcePath, vertex, fragment })}\n`);
} finally {
  if (keepTemporary) {
    process.stderr.write(`Kept intermediate files in ${temporaryDirectory}\n`);
  } else {
    await rm(temporaryDirectory, { recursive: true, force: true });
  }
}
