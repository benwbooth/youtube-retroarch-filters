(() => {
  "use strict";

  const ACTIVE_ICONS = Object.freeze({
    16: "../assets/icons/icon-16.png",
    32: "../assets/icons/icon-32.png",
    48: "../assets/icons/icon-48.png",
    128: "../assets/icons/icon-128.png",
  });
  const INACTIVE_ICONS = Object.freeze({
    16: "../assets/icons/icon-disabled-16.png",
    32: "../assets/icons/icon-disabled-32.png",
    48: "../assets/icons/icon-disabled-48.png",
    128: "../assets/icons/icon-disabled-128.png",
  });

  async function updateAction(enabled) {
    await Promise.all([
      chrome.action.setIcon({ path: enabled ? ACTIVE_ICONS : INACTIVE_ICONS }),
      chrome.action.setTitle({
        title: enabled ? "RetroTube Shaders" : "RetroTube Shaders — inactive",
      }),
    ]);
  }

  async function refreshAction() {
    const { settings } = await chrome.storage.sync.get("settings");
    await updateAction(settings?.enabled !== false);
  }

  function reportActionError(error) {
    console.error("RetroTube could not update its toolbar icon", error);
  }

  chrome.runtime.onInstalled.addListener(() => {
    void refreshAction().catch(reportActionError);
  });
  chrome.runtime.onStartup.addListener(() => {
    void refreshAction().catch(reportActionError);
  });
  chrome.runtime.onMessage.addListener((message, _sender, sendResponse) => {
    if (message?.type !== "RETROTUBE_SET_ACTION_STATE") {
      return false;
    }

    updateAction(message.enabled !== false)
      .then(() => sendResponse({ ok: true }))
      .catch((error) => {
        reportActionError(error);
        sendResponse({ ok: false, message: error.message });
      });
    return true;
  });
  chrome.storage.onChanged.addListener((changes, areaName) => {
    if (areaName === "sync" && changes.settings) {
      void updateAction(changes.settings.newValue?.enabled !== false)
        .catch(reportActionError);
    }
  });

  void refreshAction().catch(reportActionError);
})();
