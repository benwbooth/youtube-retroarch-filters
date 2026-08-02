#!/usr/bin/env node

import { spawn } from "node:child_process";
import { createHash } from "node:crypto";
import { mkdtemp, readFile, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";

const projectRoot = path.resolve(fileURLToPath(new URL("../", import.meta.url)));
const argumentsList = process.argv.slice(2);

function option(name, fallback) {
  const index = argumentsList.indexOf(name);
  return index >= 0 ? argumentsList[index + 1] : fallback;
}

const chromeBinary = process.env.CHROME || "brave";
const preset = option("--preset", "libretro-slang:crt/crt-royale.slangp");
const videoUrl = option("--url", "https://www.youtube.com/watch?v=jNQXAC9IVRw");
const timeoutMilliseconds = Number(option("--timeout-ms", "90000"));
const inputHeight = Number(option("--input-height", "240"));
const outputHeight = Number(option("--output-height", "720"));
const aspectRatio = option("--aspect-ratio", "4:3");
const apertureWarp = Number(option("--aperture-warp", "0"));
const realMedia = argumentsList.includes("--real-media");
const toggleEnable = argumentsList.includes("--toggle-enable");
const seekSeconds = Number(option("--seek", "-1"));
const fixtureImagePath = option("--fixture-image", "");
const fixtureImageBase64 = fixtureImagePath
  ? (await readFile(fixtureImagePath)).toString("base64")
  : "";
const legacyTvBezel = ["1", "true", "yes", "on"].includes(
  option("--tv-bezel", "false").toLowerCase(),
);
const bezelStyle = option(
  "--bezel-style",
  legacyTvBezel ? "1084s-curved" : "off",
);
const bezelAutoCrop = !["0", "false", "no", "off"].includes(
  option("--bezel-auto-crop", "true").toLowerCase(),
);
const audioTimingMs = Number(option("--audio-timing-ms", "0"));
const expectedTimingMode = audioTimingMs < 0
  ? "video-delay"
  : (audioTimingMs > 0 ? "audio-delay" : "bypass");
const extensionId = [...createHash("sha256").update(projectRoot).digest().subarray(0, 16)]
  .flatMap((byte) => [byte >> 4, byte & 15])
  .map((nibble) => String.fromCharCode(97 + nibble))
  .join("");
const popupUrl = `chrome-extension://${extensionId}/popup/popup.html`;
const profilePath = await mkdtemp(path.join(tmpdir(), "retrotube-youtube-audit-"));
const artifactPath = await mkdtemp(path.join(tmpdir(), "retrotube-youtube-images-"));
const browser = spawn(chromeBinary, [
  "--headless=new",
  "--no-sandbox",
  "--window-size=1920,1080",
  `--user-data-dir=${profilePath}`,
  `--disable-extensions-except=${projectRoot}`,
  `--load-extension=${projectRoot}`,
  "--autoplay-policy=no-user-gesture-required",
  "--remote-debugging-port=0",
  videoUrl,
], { stdio: ["ignore", "ignore", "pipe"] });
const browserExit = new Promise((resolve) => browser.once("exit", resolve));

let browserLog = "";
const debuggerUrl = await new Promise((resolve, reject) => {
  const timer = setTimeout(
    () => reject(new Error(`Brave did not expose DevTools.\n${browserLog}`)),
    15000,
  );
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
    reject(new Error(`Brave exited with ${code}.\n${browserLog}`));
  });
});

class DevToolsConnection {
  constructor(url) {
    this.socket = new WebSocket(url);
    this.nextId = 0;
    this.pending = new Map();
    this.events = [];
  }

  async open() {
    await new Promise((resolve, reject) => {
      this.socket.addEventListener("open", resolve, { once: true });
      this.socket.addEventListener("error", reject, { once: true });
    });
    this.socket.addEventListener("message", (event) => {
      const message = JSON.parse(event.data);
      if (!message.id) {
        if (message.method === "Runtime.consoleAPICalled") {
          this.events.push({
            type: message.params.type,
            text: message.params.args.map((argument) => argument.value ?? argument.description).join(" "),
          });
        } else if (message.method === "Runtime.exceptionThrown") {
          this.events.push({
            type: "exception",
            text: message.params.exceptionDetails.text,
          });
        } else if (message.method === "Log.entryAdded") {
          this.events.push({
            type: message.params.entry.level,
            text: message.params.entry.text,
          });
        }
        return;
      }
      const waiter = this.pending.get(message.id);
      if (!waiter) return;
      this.pending.delete(message.id);
      if (message.error) waiter.reject(new Error(message.error.message));
      else waiter.resolve(message.result);
    });
  }

  call(method, params = {}) {
    this.nextId += 1;
    this.socket.send(JSON.stringify({ id: this.nextId, method, params }));
    return new Promise((resolve, reject) => {
      this.pending.set(this.nextId, { resolve, reject });
    });
  }

  async evaluate(expression) {
    const result = await this.call("Runtime.evaluate", {
      expression,
      awaitPromise: true,
      returnByValue: true,
    });
    if (result.exceptionDetails) {
      throw new Error(
        result.exceptionDetails.exception?.description
        || result.exceptionDetails.text
        || "DevTools evaluation failed",
      );
    }
    return result.result.value;
  }

  close() {
    this.socket.close();
  }
}

async function waitForExecutionContext(connection, name) {
  for (let attempt = 0; attempt < 150; attempt += 1) {
    try {
      return await connection.evaluate("location.href");
    } catch (error) {
      if (!/execution context/i.test(error.message)) throw error;
      await new Promise((resolve) => setTimeout(resolve, 100));
    }
  }
  throw new Error(`${name} did not create a JavaScript execution context`);
}

const debuggerPort = new URL(debuggerUrl).port;
let browserConnection;
let popup;
let youtube;

try {
  browserConnection = new DevToolsConnection(debuggerUrl);
  await browserConnection.open();
  await browserConnection.call("Target.createTarget", { url: popupUrl });

  let popupTarget;
  let youtubeTarget;
  const deadline = Date.now() + timeoutMilliseconds;
  while (Date.now() < deadline && (!popupTarget || !youtubeTarget)) {
    const targets = await (await fetch(`http://127.0.0.1:${debuggerPort}/json/list`)).json();
    popupTarget = targets.find((target) => target.type === "page" && target.url.startsWith(popupUrl));
    youtubeTarget = targets.find(
      (target) => target.type === "page" && target.url.startsWith("https://www.youtube.com/"),
    );
    if (!popupTarget || !youtubeTarget) {
      await new Promise((resolve) => setTimeout(resolve, 100));
    }
  }
  if (!popupTarget || !youtubeTarget) {
    throw new Error(`Could not find both audit tabs.\n${browserLog}`);
  }

  await new Promise((resolve) => setTimeout(resolve, 1000));
  popup = new DevToolsConnection(popupTarget.webSocketDebuggerUrl);
  youtube = new DevToolsConnection(youtubeTarget.webSocketDebuggerUrl);
  await Promise.all([popup.open(), youtube.open()]);
  await Promise.all([
    waitForExecutionContext(popup, "Extension popup"),
    waitForExecutionContext(youtube, "YouTube"),
  ]);
  await Promise.all([
    popup.call("Runtime.enable"),
    popup.call("Log.enable"),
    youtube.call("Runtime.enable"),
    youtube.call("Log.enable"),
  ]);

  const media = await youtube.evaluate(`(async () => {
    const deadline = Date.now() + 15000;
    let video;
    while (Date.now() < deadline) {
      video = [...document.querySelectorAll("video")]
        .sort((left, right) => right.clientWidth * right.clientHeight - left.clientWidth * left.clientHeight)[0];
      if (video) break;
      await new Promise((resolve) => setTimeout(resolve, 100));
    }
    if (!video) return { injected: false, message: "No YouTube video element" };

    if (${realMedia}) {
      video.muted = true;
      const seekSeconds = ${seekSeconds};
      if (seekSeconds >= 0) {
        video.currentTime = seekSeconds;
      }
      await video.play().catch(() => undefined);
      while (
        Date.now() < deadline
        && (
          video.readyState < 2
          || (
            seekSeconds >= 0
            && Math.abs(video.currentTime - seekSeconds) > 2
          )
        )
      ) {
        await new Promise((resolve) => setTimeout(resolve, 100));
      }
      await new Promise((resolve) => setTimeout(resolve, 750));
      video.pause();
      return {
        injected: false,
        readyState: video.readyState,
        currentTime: video.currentTime,
        duration: video.duration,
        videoWidth: video.videoWidth,
        videoHeight: video.videoHeight,
      };
    }

    // Headless YouTube often withholds CDN media, so use a deterministic
    // capture stream while retaining YouTube's real player DOM, content-script
    // boundary, extension resources, and CSS stacking.
    const fixtureImageBase64 = ${JSON.stringify(fixtureImageBase64)};
    let fixtureImage = null;
    if (fixtureImageBase64) {
      const binary = atob(fixtureImageBase64);
      const bytes = Uint8Array.from(binary, (character) => character.charCodeAt(0));
      fixtureImage = await createImageBitmap(new Blob([bytes], { type: "image/png" }));
    }
    const canvas = document.createElement("canvas");
    canvas.width = fixtureImage?.width || 320;
    canvas.height = fixtureImage?.height || 180;
    const context = canvas.getContext("2d");
    let frame = 0;
    const draw = () => {
      if (fixtureImage) {
        context.drawImage(fixtureImage, 0, 0);
        return;
      }
      context.fillStyle = \`hsl(\${frame % 360} 80% 42%)\`;
      context.fillRect(0, 0, canvas.width, canvas.height);
      context.fillStyle = "#fff";
      context.fillRect((frame * 3) % 280, 80, 40, 40);
      context.fillStyle = "#00ffff";
      context.fillRect(12, 8, 72, 20);
      context.fillStyle = "#ffff00";
      context.fillRect(12, 152, 72, 20);
      frame += 1;
    };
    draw();
    const timer = setInterval(draw, 33);
    globalThis.__retroTubeYouTubeAudit = { canvas, timer };
    video.muted = true;
    video.srcObject = canvas.captureStream(30);
    await video.play();
    while (Date.now() < deadline && video.readyState < 2) {
      await new Promise((resolve) => setTimeout(resolve, 100));
    }
    return {
      injected: true,
      readyState: video.readyState,
      videoWidth: video.videoWidth,
      videoHeight: video.videoHeight,
    };
  })()`);
  await youtube.call("Page.bringToFront");

  let response = await popup.evaluate(`(async () => {
    const settings = {
      enabled: ${!toggleEnable},
      preset: ${JSON.stringify(preset)},
      intensity: 70,
      pixelSize: 3,
      inputHeight: ${inputHeight},
      outputHeight: ${outputHeight},
      showFps: true,
      showPerformance: true,
      audioTimingMs: ${audioTimingMs},
      aspectRatio: ${JSON.stringify(aspectRatio)},
      apertureWarp: ${apertureWarp},
      bezelStyle: ${JSON.stringify(bezelStyle)},
      bezelAutoCrop: ${bezelAutoCrop},
      shaderParameters: {},
    };
    await chrome.storage.sync.set({ settings });
    const deadline = Date.now() + ${timeoutMilliseconds};
    let lastResponse = null;
    let lastError = "";
    let matchingTabs = [];
    let applied = false;
    while (Date.now() < deadline) {
      const tabs = await chrome.tabs.query({});
      const currentTab = await chrome.tabs.getCurrent();
      matchingTabs = tabs.map(({ id, active, status, title, url }) => ({
        id, active, status, title, url,
      }));
      // The extension intentionally omits the broad "tabs" permission, so
      // inactive tab URLs are redacted. This diagnostic opens only the popup
      // and YouTube; select the tab which is not the popup itself.
      const tab = tabs.find((candidate) => candidate.id !== currentTab?.id);
      if (tab?.id) {
        try {
          const status = await chrome.tabs.sendMessage(tab.id, {
            type: applied ? "RETROTUBE_STATUS" : "RETROTUBE_APPLY",
            ...(applied ? {} : { settings }),
          });
          applied = true;
          lastResponse = status;
          if (
            status?.status === "error"
            || (status?.status === "disabled" && !settings.enabled)
            || (
              status?.status === "active"
              && (settings.audioTimingMs >= 0 || status.timing?.primed)
            )
          ) {
            return status;
          }
        } catch (error) {
          lastError = error.message;
        }
      }
      await new Promise((resolve) => setTimeout(resolve, 250));
    }
    return {
      status: "timeout",
      message: "No terminal renderer status",
      lastResponse,
      lastError,
      matchingTabs,
    };
  })()`);

  if (toggleEnable) {
    response = await popup.evaluate(`(async () => {
      const toggle = document.querySelector("#enabled");
      toggle.checked = true;
      toggle.dispatchEvent(new Event("change", { bubbles: true }));
      const deadline = Date.now() + ${timeoutMilliseconds};
      while (Date.now() < deadline) {
        const tabs = await chrome.tabs.query({});
        const currentTab = await chrome.tabs.getCurrent();
        const tab = tabs.find((candidate) => candidate.id !== currentTab?.id);
        if (tab?.id) {
          try {
            const status = await chrome.tabs.sendMessage(tab.id, {
              type: "RETROTUBE_STATUS",
            });
            if (status?.status === "active" || status?.status === "error") {
              return status;
            }
          } catch {
            // The popup is still injecting or initializing the renderer.
          }
        }
        await new Promise((resolve) => setTimeout(resolve, 125));
      }
      return { status: "timeout", message: "Enable toggle did not activate RetroTube" };
    })()`);
  }

  if (audioTimingMs >= 0) {
    await youtube.evaluate(`(async () => {
      const video = [...document.querySelectorAll("video")]
        .sort((left, right) => right.clientWidth * right.clientHeight - left.clientWidth * left.clientHeight)[0];
      for (let frame = 0; frame < 4; frame += 1) {
        video?.dispatchEvent(new Event("seeked"));
        await new Promise((resolve) => setTimeout(resolve, 150));
      }
    })()`);
  }
  await new Promise((resolve) => setTimeout(resolve, 1200));
  response = await popup.evaluate(`(async () => {
    const tabs = await chrome.tabs.query({});
    const currentTab = await chrome.tabs.getCurrent();
    const tab = tabs.find((candidate) => candidate.id !== currentTab?.id);
    return chrome.tabs.sendMessage(tab.id, { type: "RETROTUBE_STATUS" });
  })()`);
  const dom = await youtube.evaluate(`(() => {
    const video = [...document.querySelectorAll("video")]
      .sort((left, right) => right.clientWidth * right.clientHeight - left.clientWidth * left.clientHeight)[0];
    const canvas = document.querySelector(".retrotube-canvas");
    const fps = document.querySelector(".retrotube-fps");
    const style = canvas ? getComputedStyle(canvas) : null;
    const fpsStyle = fps ? getComputedStyle(fps) : null;
    const videoStyle = video ? getComputedStyle(video) : null;
    return {
      href: location.href,
      title: document.title,
      readyState: document.readyState,
      bodyText: document.body?.innerText.slice(0, 300),
      video: video && {
        readyState: video.readyState,
        paused: video.paused,
        currentTime: video.currentTime,
        videoWidth: video.videoWidth,
        videoHeight: video.videoHeight,
        clientWidth: video.clientWidth,
        clientHeight: video.clientHeight,
        hiddenByRetroTube: video.classList.contains("retrotube-source-hidden"),
        opacity: videoStyle.opacity,
        visibility: videoStyle.visibility,
        rect: video.getBoundingClientRect().toJSON(),
      },
      canvas: canvas && {
        hidden: canvas.hidden,
        width: canvas.width,
        height: canvas.height,
        clientWidth: canvas.clientWidth,
        clientHeight: canvas.clientHeight,
        display: style.display,
        opacity: style.opacity,
        visibility: style.visibility,
      },
      fps: fps && {
        hidden: fps.hidden,
        text: fps.textContent,
        display: fpsStyle.display,
      },
    };
  })()`);

  await youtube.evaluate(`(() => {
    clearInterval(globalThis.__retroTubeYouTubeAudit?.timer);
  })()`);
  await new Promise((resolve) => setTimeout(resolve, 100));
  const clip = {
    x: Math.max(0, dom.video.rect.x),
    y: Math.max(0, dom.video.rect.y),
    width: dom.video.rect.width,
    height: dom.video.rect.height,
    scale: 1,
  };
  const filteredScreenshot = await youtube.call("Page.captureScreenshot", {
    format: "png",
    clip,
    captureBeyondViewport: false,
  });
  await writeFile(
    path.join(artifactPath, "filtered.png"),
    Buffer.from(filteredScreenshot.data, "base64"),
  );
  await youtube.evaluate(`(() => {
    const video = [...document.querySelectorAll("video")]
      .sort((left, right) => right.clientWidth * right.clientHeight - left.clientWidth * left.clientHeight)[0];
    const canvas = document.querySelector(".retrotube-canvas");
    video?.classList.remove("retrotube-source-hidden");
    if (canvas) canvas.hidden = true;
  })()`);
  await new Promise((resolve) => setTimeout(resolve, 100));
  const originalScreenshot = await youtube.call("Page.captureScreenshot", {
    format: "png",
    clip,
    captureBeyondViewport: false,
  });
  await writeFile(
    path.join(artifactPath, "original.png"),
    Buffer.from(originalScreenshot.data, "base64"),
  );

  const report = {
    extensionId,
    preset,
    realMedia,
    toggleEnable,
    seekSeconds,
    fixtureImagePath,
    media,
    response: {
      status: response.status,
      message: response.message || "",
      engine: response.engine || "",
      settings: response.settings || null,
      timing: response.timing || null,
      bezelCrop: response.bezelCrop || null,
      parameterCount: response.parameters?.length || 0,
    },
    dom,
    artifacts: {
      original: path.join(artifactPath, "original.png"),
      filtered: path.join(artifactPath, "filtered.png"),
    },
    events: [...popup.events, ...youtube.events],
  };
  process.stdout.write(`${JSON.stringify(report, null, 2)}\n`);
  if (
    response.status !== "active"
    || !dom.video?.hiddenByRetroTube
    || dom.canvas?.hidden
    || dom.canvas?.display === "none"
    || (outputHeight > 0 && dom.canvas?.height > outputHeight)
    || dom.fps?.hidden
    || response.timing?.milliseconds !== audioTimingMs
    || response.timing?.mode !== expectedTimingMode
    || (audioTimingMs < 0 && !response.timing?.primed)
    || response.timing?.error
    || !/^\d+(?:\.\d)? FPS\nCPU \d+%\nGPU (?:\d+%|—)$/.test(dom.fps?.text || "")
  ) {
    process.exitCode = 2;
  }
} finally {
  popup?.close();
  youtube?.close();
  await Promise.race([
    browserConnection?.call("Browser.close").catch(() => undefined),
    new Promise((resolve) => setTimeout(resolve, 3000)),
  ]);
  browserConnection?.close();
  browser.kill("SIGTERM");
  await Promise.race([browserExit, new Promise((resolve) => setTimeout(resolve, 5000))]);
  if (browser.exitCode === null) {
    browser.kill("SIGKILL");
    await browserExit;
  }
  await rm(profilePath, { recursive: true, force: true, maxRetries: 5, retryDelay: 100 });
}
