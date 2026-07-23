#!/usr/bin/env node

import { spawn } from "node:child_process";
import { createReadStream } from "node:fs";
import { mkdtemp, rm, stat } from "node:fs/promises";
import { createServer } from "node:http";
import { tmpdir } from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";

const projectRoot = path.resolve(fileURLToPath(new URL("../", import.meta.url)));
const argumentsList = process.argv.slice(2);

function option(name, fallback = null) {
  const index = argumentsList.indexOf(name);
  return index >= 0 ? argumentsList[index + 1] : fallback;
}

const preset = option("--preset");
const format = option("--format");
const offset = Number(option("--offset", "0"));
const limit = Number(option("--limit", preset ? "1" : "25"));
const chromeBinary = process.env.CHROME || "google-chrome";
const angleBackend = option("--angle", "swiftshader");
const timeoutMilliseconds = Number(option("--timeout-ms", String(Math.max(60000, limit * 30000))));

const mimeTypes = new Map([
  [".css", "text/css"],
  [".glsl", "text/plain"],
  [".glslp", "text/plain"],
  [".slang", "text/plain"],
  [".slangp", "text/plain"],
  [".html", "text/html"],
  [".jpg", "image/jpeg"],
  [".js", "text/javascript"],
  [".json", "application/json"],
  [".png", "image/png"],
]);

const server = createServer(async (request, response) => {
  try {
    const requestUrl = new URL(request.url, "http://127.0.0.1");
    const relativePath = decodeURIComponent(requestUrl.pathname).replace(/^\/+/, "");
    const requestedPath = path.resolve(projectRoot, relativePath);
    if (requestedPath !== projectRoot && !requestedPath.startsWith(`${projectRoot}${path.sep}`)) {
      response.writeHead(403).end("Forbidden");
      return;
    }
    const fileStats = await stat(requestedPath);
    if (!fileStats.isFile()) {
      response.writeHead(404).end("Not found");
      return;
    }
    const extension = path.extname(requestedPath).toLowerCase();
    response.writeHead(200, { "Content-Type": mimeTypes.get(extension) || "application/octet-stream" });
    createReadStream(requestedPath).on("error", () => response.destroy()).pipe(response);
  } catch {
    response.writeHead(404).end("Not found");
  }
});

await new Promise((resolve) => server.listen(0, "127.0.0.1", resolve));
const serverPort = server.address().port;
const query = new URLSearchParams();
if (preset) {
  query.set("preset", preset);
} else {
  if (format) query.set("format", format);
  query.set("offset", String(offset));
  query.set("limit", String(limit));
}
const pageUrl = `http://127.0.0.1:${serverPort}/test/retroarch-catalog-smoke.html?${query}`;
const pageProbe = await fetch(pageUrl);
const pageMarkup = await pageProbe.text();
if (!pageProbe.ok || !pageMarkup.includes('id="result"')) {
  throw new Error(`Static audit server failed its self-check: HTTP ${pageProbe.status}`);
}
const profilePath = await mkdtemp(path.join(tmpdir(), "retrotube-browser-audit-"));
const browserArguments = [
  "--headless=new",
  "--no-sandbox",
  `--user-data-dir=${profilePath}`,
  "--remote-debugging-port=0",
  pageUrl,
];
if (angleBackend !== "default") {
  browserArguments.splice(3, 0, `--use-angle=${angleBackend}`);
  if (angleBackend === "swiftshader") {
    browserArguments.splice(4, 0, "--enable-unsafe-swiftshader");
  }
}
const browser = spawn(chromeBinary, browserArguments, { stdio: ["ignore", "ignore", "pipe"] });
const browserExit = new Promise((resolve) => browser.once("exit", resolve));

let browserLog = "";
const debuggerUrl = await new Promise((resolve, reject) => {
  const timer = setTimeout(() => reject(new Error(`Chrome did not expose DevTools.\n${browserLog}`)), 15000);
  browser.stderr.on("data", (chunk) => {
    browserLog += chunk.toString();
    const match = browserLog.match(/DevTools listening on (ws:\/\/[^\s]+)/);
    if (match) {
      clearTimeout(timer);
      resolve(match[1]);
    }
  });
  browser.once("exit", (code) => {
    clearTimeout(timer);
    reject(new Error(`Chrome exited with ${code}.\n${browserLog}`));
  });
});

const debuggerPort = new URL(debuggerUrl).port;
let socket;

try {
  let target;
  for (let attempt = 0; attempt < 100 && !target; attempt += 1) {
    const targets = await (await fetch(`http://127.0.0.1:${debuggerPort}/json/list`)).json();
    target = targets.find((candidate) => candidate.type === "page" && candidate.url.startsWith(pageUrl));
    if (!target) {
      await new Promise((resolve) => setTimeout(resolve, 100));
    }
  }
  if (!target) {
    throw new Error("The shader audit page did not open");
  }

  socket = new WebSocket(target.webSocketDebuggerUrl);
  await new Promise((resolve, reject) => {
    socket.addEventListener("open", resolve, { once: true });
    socket.addEventListener("error", reject, { once: true });
  });

  let requestId = 0;
  const pending = new Map();
  socket.addEventListener("message", (event) => {
    const message = JSON.parse(event.data);
    const waiter = pending.get(message.id);
    if (!waiter) {
      return;
    }
    pending.delete(message.id);
    if (message.error) {
      waiter.reject(new Error(message.error.message));
    } else {
      waiter.resolve(message.result);
    }
  });

  function call(method, params = {}) {
    requestId += 1;
    socket.send(JSON.stringify({ id: requestId, method, params }));
    return new Promise((resolve, reject) => pending.set(requestId, { resolve, reject }));
  }

  const deadline = Date.now() + timeoutMilliseconds;
  let state;
  while (Date.now() < deadline) {
    const evaluation = await call("Runtime.evaluate", {
      expression: `({
        href: location.href,
        readyState: document.readyState,
        title: document.title,
        hasBody: Boolean(document.body),
        bodyText: document.body?.innerText,
        state: document.body?.dataset.result,
        text: document.querySelector("#result")?.textContent
      })`,
      returnByValue: true,
    });
    state = evaluation.result.value;
    if (state?.state === "complete" || state?.state === "fail") {
      break;
    }
    await new Promise((resolve) => setTimeout(resolve, 250));
  }
  if (!state || (state.state !== "complete" && state.state !== "fail")) {
    throw new Error(
      `Shader browser audit timed out after ${timeoutMilliseconds}ms; last page state: ${JSON.stringify(state)}`,
    );
  }

  const report = JSON.parse(state.text);
  process.stdout.write(`${JSON.stringify(report, null, 2)}\n`);
  if (report.harnessError) {
    process.exitCode = 2;
  }
  // Brave may hand a headless launch off to a browser process that is no
  // longer a direct child of this runner. Closing through DevTools reliably
  // terminates that actual browser and releases the temporary HTTP profile.
  await Promise.race([
    call("Browser.close").catch(() => undefined),
    new Promise((resolve) => setTimeout(resolve, 3000)),
  ]);
} finally {
  socket?.close();
  browser.kill("SIGTERM");
  await Promise.race([
    browserExit,
    new Promise((resolve) => setTimeout(resolve, 5000)),
  ]);
  if (browser.exitCode === null) {
    browser.kill("SIGKILL");
    await browserExit;
  }
  server.closeAllConnections?.();
  await new Promise((resolve) => server.close(resolve));
  await rm(profilePath, { recursive: true, force: true, maxRetries: 5, retryDelay: 100 });
}
