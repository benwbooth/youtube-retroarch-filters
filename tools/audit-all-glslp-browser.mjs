#!/usr/bin/env node

import { execFile } from "node:child_process";
import { readFile, writeFile } from "node:fs/promises";
import path from "node:path";
import { promisify } from "node:util";
import { fileURLToPath } from "node:url";

const execFileAsync = promisify(execFile);
const projectRoot = path.resolve(fileURLToPath(new URL("../", import.meta.url)));
const argumentsList = process.argv.slice(2);

function option(name, fallback) {
  const index = argumentsList.indexOf(name);
  return index >= 0 ? argumentsList[index + 1] : fallback;
}

const inventory = JSON.parse(await readFile(path.join(projectRoot, "presets/glsl-upstream.json"), "utf8"));
const total = inventory.totals.presets;
const batchSize = Math.max(1, Number(option("--batch-size", "25")));
// SwiftShader can return empty compiler logs when several Chromium processes
// compile large shader packs concurrently. One browser at a time produces a
// deterministic conformance result and is therefore the authoritative mode.
const concurrency = Math.max(1, Number(option("--concurrency", "1")));
const timeoutMilliseconds = Math.max(60000, Number(option("--timeout-ms", "180000")));
const retryFailures = option("--retry-failures", "true") !== "false";
const outputPath = path.resolve(projectRoot, option("--output", "presets/glsl-browser-audit.json"));
const batches = [];

for (let offset = 0; offset < total; offset += batchSize) {
  batches.push({ offset, limit: Math.min(batchSize, total - offset) });
}

const reports = new Array(batches.length);
let nextBatch = 0;

async function worker() {
  while (nextBatch < batches.length) {
    const batchIndex = nextBatch;
    nextBatch += 1;
    const batch = batches[batchIndex];
    process.stderr.write(`Auditing GLSLP ${batch.offset + 1}-${batch.offset + batch.limit} of ${total}\n`);
    const { stdout } = await execFileAsync(process.execPath, [
      path.join(projectRoot, "tools/run-glslp-browser-audit.mjs"),
      "--offset", String(batch.offset),
      "--limit", String(batch.limit),
      "--timeout-ms", String(timeoutMilliseconds),
    ], {
      cwd: projectRoot,
      env: process.env,
      maxBuffer: 20 * 1024 * 1024,
      timeout: timeoutMilliseconds + 30000,
    });
    reports[batchIndex] = JSON.parse(stdout);
  }
}

await Promise.all(Array.from({ length: Math.min(concurrency, batches.length) }, () => worker()));

const results = reports.flatMap(({ results: batchResults }) => batchResults);
let retried = 0;
if (retryFailures) {
  for (let index = 0; index < results.length; index += 1) {
    if (results[index].status === "active") {
      continue;
    }
    retried += 1;
    process.stderr.write(`Retrying GLSLP ${results[index].id} in an isolated browser\n`);
    const { stdout } = await execFileAsync(process.execPath, [
      path.join(projectRoot, "tools/run-glslp-browser-audit.mjs"),
      "--preset", results[index].id,
      "--timeout-ms", String(timeoutMilliseconds),
    ], {
      cwd: projectRoot,
      env: process.env,
      maxBuffer: 20 * 1024 * 1024,
      timeout: timeoutMilliseconds + 30000,
    });
    const isolated = JSON.parse(stdout);
    results[index] = isolated.results[0];
  }
}
const active = results.filter(({ status }) => status === "active").length;
const errorGroups = Object.entries(results
  .filter(({ status }) => status !== "active")
  .reduce((groups, { message }) => {
    groups[message] = (groups[message] || 0) + 1;
    return groups;
  }, Object.create(null)))
  .map(([message, count]) => ({ count, message }))
  .sort((left, right) => right.count - left.count || left.message.localeCompare(right.message));

const report = {
  schemaVersion: 1,
  generatedAt: new Date().toISOString(),
  source: inventory.source,
  commit: inventory.commit,
  summary: {
    total: results.length,
    active,
    failed: results.length - active,
    retried,
  },
  errorGroups,
  results,
};

await writeFile(outputPath, `${JSON.stringify(report, null, 2)}\n`);
process.stdout.write(`${JSON.stringify({ outputPath, summary: report.summary, errorGroups }, null, 2)}\n`);
