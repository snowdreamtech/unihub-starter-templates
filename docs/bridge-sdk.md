**English** | [简体中文](./bridge-sdk.zh-CN.md)

# UniHub Bridge SDK (`/static/bridge.js`) Reference

`/static/bridge.js` is served directly by the UniHub host at `/static/bridge.js` (vanilla JS, zero dependencies). It communicates with the UniHub desktop shell via `window.parent.postMessage`, so it works cleanly inside restricted `<iframe sandbox="allow-scripts allow-forms">` without requiring `allow-same-origin`.

---

## 1. Quick Integration

### 1.1 Zero-Flicker `<head>` Setup (`index.html`)

Place this inline script in `<head>` before any stylesheet or `<script src="/static/bridge.js"></script>`:

```html
<script>
  (function () {
    var p = new URLSearchParams(window.location.search);
    var t = p.get("theme");
    if (!t) {
      try {
        t = window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
      } catch (e) {
        t = "light";
      }
    }
    document.documentElement.setAttribute("data-theme", t);
    document.documentElement.classList.toggle("dark", t === "dark");
  })();
</script>
<script src="/static/bridge.js"></script>
```

### 1.2 CSS Theme Token Contract

`bridge.js` automatically injects `--unihub-theme-*` CSS variables onto `document.documentElement` when `unihub:init` and `unihub:color_theme_change` arrive. Always map your app surface variables with `transparent` fallback so the host loading mask blends seamlessly:

```css
:root {
  color-scheme: light;
  --bg-primary: var(--unihub-theme-bg, transparent);
  --bg-surface: var(--unihub-theme-surface, var(--unihub-theme-card, transparent));
  --bg-card: var(--unihub-theme-card, var(--unihub-theme-surface, transparent));
  --border-color: var(--unihub-theme-border, #e2e8f0);
  --text-primary: var(--unihub-theme-text, #0f172a);
  --text-muted: var(--unihub-theme-muted, #64748b);
  --accent: var(--unihub-theme-accent, #0284c7);
  --accent-light: var(--unihub-theme-accent-light, #e0f2fe);
}
```

---

## 2. `window.UniHubBridge` API Reference

### 2.1 Lifecycle, Theme & Locale
- **`UniHubBridge.initPlugin(onInit)`**
  Registers your init callback `(initData) => void` (`{ theme, locale, colorTokens, isOverlay, callerAppId }`), sends `unihub:ready`, and emits `unihub:initialized` once theme tokens are applied so the host reveals the iframe.
- **`UniHubBridge.getTheme(): "light" | "dark"`**
  Returns the active light/dark mode.
- **`UniHubBridge.getLocale(): string`**
  Returns the active BCP-47 locale tag (e.g. `"zh-CN"`, `"en-US"`).
- **`UniHubBridge.on(eventType, callback)`**
  Subscribes to bridge events:
  - `"theme_change"` `(theme: "light" | "dark")`
  - `"locale_change"` `(locale: string)`
  - `"unihub:color_theme_change"` `(payload)`
  - `"visibility"` `(visible: boolean)` — also available via `UniHubBridge.onVisibilityChange(cb)`

### 2.2 OS Dialogs & Toast Notifications
- **`UniHubBridge.toast(level, text)`**
  Shows a host toast notification. `level`: `"success" | "info" | "warning" | "error"`.
- **`UniHubBridge.alert(optionsOrMessage): Promise<void>`**
  Non-blocking replacement for `window.alert`.
- **`UniHubBridge.confirm(optionsOrMessage): Promise<boolean>`**
  Non-blocking replacement for `window.confirm`. Supports `{ title, message, tone: "default" | "danger", confirmLabel, cancelLabel }`.
- **`UniHubBridge.prompt(optionsOrMessage, defaultValue?): Promise<string | null>`**
  Non-blocking replacement for `window.prompt`. Returns `null` if canceled.
- **`UniHubBridge.openDialog(options): Promise<{ canceled, confirmed, actionId, value?, checkboxChecked? }>`**
  Full custom multi-action OS dialog.

### 2.3 Unified Server File / Folder Picker
- **`UniHubBridge.openFilePicker(options?): Promise<{ canceled, entries, paths, directory?, fileName? }>`**
  Opens UniHub's server-side VFS picker without requiring persistent `vfs:read` permission.

### 2.4 Navigation, External Links & Overlay Collaboration
- **`UniHubBridge.navigate(path)`** — Requests host navigation to an internal console route.
- **`UniHubBridge.openExternal(url)`** — Opens an external URL in a new browser tab.
- **`UniHubBridge.isOverlay(): boolean`** — True when launched as an overlay viewer/editor from another app.
- **`UniHubBridge.getCallerAppId(): string`** — Returns the caller app ID when launched as an overlay.
- **`UniHubBridge.reportSessionState(state)`** — Reports dirty/active-file state to the host overlay header.
- **`UniHubBridge.closeOverlay()`** — Closes the overlay sheet and returns to the caller app.
- **`UniHubBridge.sendPromoteReady(target)`** — Sends target payload before promoting an overlay to a full window.
