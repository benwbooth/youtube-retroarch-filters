#!/usr/bin/env node

import { readFile, writeFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import vm from "node:vm";

const projectRoot = fileURLToPath(new URL("../", import.meta.url));
const outputPath = path.resolve(
  projectRoot,
  process.argv[2] || "presets/glsl-loader-audit.json",
);

async function source(relativePath) {
  return readFile(path.join(projectRoot, relativePath), "utf8");
}

const context = vm.createContext({
  URL,
  console,
  chrome: {
    runtime: {
      getURL(relativePath) {
        return pathToFileURL(path.join(projectRoot, relativePath)).href;
      },
    },
  },
  async fetch(url) {
    try {
      const body = await readFile(fileURLToPath(url), "utf8");
      return {
        ok: true,
        status: 200,
        async text() {
          return body;
        },
      };
    } catch (error) {
      return {
        ok: false,
        status: error.code === "ENOENT" ? 404 : 500,
        async text() {
          return "";
        },
      };
    }
  },
});

vm.runInContext(await source("shared/retroarch-presets.generated.js"), context);
vm.runInContext(await source("content/retroarch.js"), context);

const catalog = context.RetroTubeGeneratedGLSLPresets;
const runtime = context.RetroTubeRetroArch;
const results = [];

for (const preset of catalog) {
  try {
    const definition = await runtime.buildPreset(preset);
    results.push({
      id: preset.id,
      path: preset.path,
      status: "loader-ready",
      passes: definition.passes.length,
      parameters: definition.parameters.length,
    });
  } catch (error) {
    const message = error && typeof error.message === "string" ? error.message : String(error);
    const unsupported = /^(?:This preset uses|Unsupported RetroArch feature)/.test(message);
    results.push({
      id: preset.id,
      path: preset.path,
      status: unsupported ? "unsupported" : "invalid",
      message,
    });
  }
}

const summary = {
  total: results.length,
  loaderReady: results.filter(({ status }) => status === "loader-ready").length,
  unsupported: results.filter(({ status }) => status === "unsupported").length,
  invalid: results.filter(({ status }) => status === "invalid").length,
};

const errorGroups = Object.entries(results
  .filter(({ status }) => status !== "loader-ready")
  .reduce((groups, { message }) => {
    groups[message] = (groups[message] || 0) + 1;
    return groups;
  }, Object.create(null)))
  .map(([message, count]) => ({ count, message }))
  .sort((left, right) => right.count - left.count || left.message.localeCompare(right.message));

const report = {
  schemaVersion: 1,
  generatedAt: new Date().toISOString(),
  summary,
  errorGroups,
  results,
};

await writeFile(outputPath, `${JSON.stringify(report, null, 2)}\n`);
process.stdout.write(`${JSON.stringify({ outputPath, summary, errorGroups }, null, 2)}\n`);
