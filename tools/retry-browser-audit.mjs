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

const reportPath = path.resolve(projectRoot, option("--report", "presets/slang-browser-audit.json"));
const concurrency = Math.max(1, Number(option("--concurrency", "3")));
const timeoutMilliseconds = Math.max(60000, Number(option("--timeout-ms", "300000")));
const angleBackend = option("--angle", "gl");
const report = JSON.parse(await readFile(reportPath, "utf8"));
const failedIndexes = report.results
  .map((result, index) => ({ result, index }))
  .filter(({ result }) => result.status !== "active");
let next = 0;
let completed = 0;

async function worker() {
  while (next < failedIndexes.length) {
    const queueIndex = next++;
    const { result, index } = failedIndexes[queueIndex];
    process.stderr.write(`Retrying ${queueIndex + 1}-${Math.min(queueIndex + concurrency, failedIndexes.length)} of ${failedIndexes.length}: ${result.id}\n`);
    try {
      const { stdout } = await execFileAsync(process.execPath, [
        path.join(projectRoot, "tools/run-glslp-browser-audit.mjs"),
        "--preset", result.id,
        "--angle", angleBackend,
        "--timeout-ms", String(timeoutMilliseconds),
      ], {
        cwd: projectRoot,
        env: process.env,
        maxBuffer: 40 * 1024 * 1024,
        timeout: timeoutMilliseconds + 30000,
      });
      report.results[index] = JSON.parse(stdout).results[0];
    } catch (error) {
      report.results[index] = {
        ...result,
        status: "error",
        message: [error.message, error.stdout, error.stderr].filter(Boolean).join("\n").trim(),
      };
    }
    completed += 1;
  }
}

await Promise.all(Array.from(
  { length: Math.min(concurrency, failedIndexes.length) },
  () => worker(),
));

const active = report.results.filter(({ status }) => status === "active").length;
report.generatedAt = new Date().toISOString();
report.summary = {
  ...report.summary,
  total: report.results.length,
  active,
  failed: report.results.length - active,
  retried: (report.summary.retried || 0) + completed,
};
report.errorGroups = Object.entries(report.results
  .filter(({ status }) => status !== "active")
  .reduce((groups, { message }) => {
    groups[message] = (groups[message] || 0) + 1;
    return groups;
  }, Object.create(null)))
  .map(([message, count]) => ({ count, message }))
  .sort((left, right) => right.count - left.count || left.message.localeCompare(right.message));
await writeFile(reportPath, `${JSON.stringify(report, null, 2)}\n`);
process.stdout.write(`${JSON.stringify({
  reportPath,
  attempted: completed,
  summary: report.summary,
  errorGroups: report.errorGroups,
}, null, 2)}\n`);
