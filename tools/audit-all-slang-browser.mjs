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

const format = option("--format", "slangp");
if (!["slangp", "cgp"].includes(format)) throw new Error(`Unsupported audit format: ${format}`);
const label = format === "slangp" ? "Slang" : "Cg";
const inventoryName = format === "slangp" ? "slang-upstream.json" : "cg-upstream.json";
const inventory = JSON.parse(await readFile(path.join(projectRoot, `presets/${inventoryName}`), "utf8"));
const total = format === "slangp" ? inventory.totals.runnablePresets : inventory.totals.presets;
const batchSize = Math.max(1, Number(option("--batch-size", "20")));
const concurrency = Math.max(1, Number(option("--concurrency", "1")));
const timeoutMilliseconds = Math.max(60000, Number(option("--timeout-ms", "300000")));
const retryFailures = option("--retry-failures", "true") !== "false";
const angleBackend = option("--angle", "default");
const defaultOutput = format === "slangp" ? "presets/slang-browser-audit.json" : "presets/cg-browser-audit.json";
const outputPath = path.resolve(projectRoot, option("--output", defaultOutput));
const batches = [];
for (let offset = 0; offset < total; offset += batchSize) {
  batches.push({ offset, limit: Math.min(batchSize, total - offset) });
}

const reports = new Array(batches.length);
let nextBatch = 0;
async function worker() {
  while (nextBatch < batches.length) {
    const batchIndex = nextBatch++;
    const batch = batches[batchIndex];
    const batchTimeout = Math.max(timeoutMilliseconds, batch.limit * 35000 + 60000);
    process.stderr.write(`Auditing ${label} ${batch.offset + 1}-${batch.offset + batch.limit} of ${total}\n`);
    const { stdout } = await execFileAsync(process.execPath, [
      path.join(projectRoot, "tools/run-glslp-browser-audit.mjs"),
      "--format", format,
      "--offset", String(batch.offset),
      "--limit", String(batch.limit),
      "--angle", angleBackend,
      "--timeout-ms", String(batchTimeout),
    ], {
      cwd: projectRoot,
      env: process.env,
      maxBuffer: 40 * 1024 * 1024,
      timeout: batchTimeout + 30000,
    });
    reports[batchIndex] = JSON.parse(stdout);
  }
}
await Promise.all(Array.from({ length: Math.min(concurrency, batches.length) }, () => worker()));

const results = reports.flatMap(({ results: batchResults }) => batchResults);
let retried = 0;
if (retryFailures) {
  for (let index = 0; index < results.length; index += 1) {
    if (results[index].status === "active") continue;
    retried += 1;
    process.stderr.write(`Retrying ${label} ${results[index].id} in an isolated browser\n`);
    const { stdout } = await execFileAsync(process.execPath, [
      path.join(projectRoot, "tools/run-glslp-browser-audit.mjs"),
      "--preset", results[index].id,
      "--angle", angleBackend,
      "--timeout-ms", String(timeoutMilliseconds),
    ], {
      cwd: projectRoot,
      env: process.env,
      maxBuffer: 40 * 1024 * 1024,
      timeout: timeoutMilliseconds + 30000,
    });
    results[index] = JSON.parse(stdout).results[0];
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
  summary: { total: results.length, active, failed: results.length - active, retried },
  errorGroups,
  results,
};
await writeFile(outputPath, `${JSON.stringify(report, null, 2)}\n`);
process.stdout.write(`${JSON.stringify({ outputPath, summary: report.summary, errorGroups }, null, 2)}\n`);
