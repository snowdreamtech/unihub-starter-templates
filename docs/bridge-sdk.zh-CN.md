[English](./bridge-sdk.md) | **简体中文**

# UniHub Bridge SDK（`/static/bridge.js`）使用指南

`/static/bridge.js` 由 UniHub 宿主直接在 `/static/bridge.js` 路径下托管（纯原生 JS、零外部依赖）。它通过 `window.parent.postMessage` 与 UniHub 桌面外壳通信，因此在无 `allow-same-origin` 的受限 `<iframe sandbox="allow-scripts allow-forms">` 中也能安全、丝滑地工作。

---

## 1. 快速接入

### 1.1 `<head>` 首屏零闪烁预设脚本（`index.html`）

在 `<head>` 头部、任意样式表之前放入如下内联脚本，确保暗色模式下冷启动不闪白：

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

### 1.2 CSS 主题 Token 契约

宿主下发 `unihub:init` 与 `unihub:color_theme_change` 时，`bridge.js` 会自动把 `--unihub-theme-*` 变量写入 `document.documentElement`。画布与表面变量建议保留 `transparent` 回退，让宿主加载遮罩无缝过渡：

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

## 2. `window.UniHubBridge` API 详解

### 2.1 生命周期、主题与多语言
- **`UniHubBridge.initPlugin(onInit)`**
  注册初始化回调 `(initData) => void`（包含 `theme`、`locale`、`colorTokens`、`isOverlay`、`callerAppId`）；会自动发送 `unihub:ready`，并在主题应用后回执 `unihub:initialized` 让宿主撤掉加载遮罩。
- **`UniHubBridge.getTheme(): "light" | "dark"`**
  获取当前明暗模式。
- **`UniHubBridge.getLocale(): string`**
  获取当前语言标签（如 `"zh-CN"`、`"en-US"`）。
- **`UniHubBridge.on(eventType, callback)`**
  监听宿主事件：
  - `"theme_change"` `(theme: "light" | "dark")`
  - `"locale_change"` `(locale: string)`
  - `"unihub:color_theme_change"` `(payload)`
  - `"visibility"` `(visible: boolean)` — 也可使用 `UniHubBridge.onVisibilityChange(cb)`

### 2.2 系统级弹窗与轻提示
- **`UniHubBridge.toast(level, text)`**
  弹出宿主右上角轻提示，`level` 可选 `"success" | "info" | "warning" | "error"`。
- **`UniHubBridge.alert(optionsOrMessage): Promise<void>`**
  异步非阻塞系统提示框（替代原生 `window.alert`）。
- **`UniHubBridge.confirm(optionsOrMessage): Promise<boolean>`**
  异步确认弹窗（替代原生 `window.confirm`），支持传入 `{ title, message, tone: "default" | "danger", confirmLabel, cancelLabel }`。
- **`UniHubBridge.prompt(optionsOrMessage, defaultValue?): Promise<string | null>`**
  异步输入弹窗（替代原生 `window.prompt`），用户取消时返回 `null`。
- **`UniHubBridge.openDialog(options): Promise<{ canceled, confirmed, actionId, value?, checkboxChecked? }>`**
  完整的多按钮/带复选框系统弹窗。

### 2.3 统一服务端文件/文件夹选择器
- **`UniHubBridge.openFilePicker(options?): Promise<{ canceled, entries, paths, directory?, fileName? }>`**
  唤起 UniHub 统一的服务端 VFS 文件/目录选择器，返回用户本次手动挑选的文件路径列表（无需申请常驻 `vfs:read` 权限）。

### 2.4 路由跳转、外链与浮层（Overlay）协作
- **`UniHubBridge.navigate(path)`** — 请求宿主跳转到指定控制台路由。
- **`UniHubBridge.openExternal(url)`** — 请求宿主在新标签页打开外部链接。
- **`UniHubBridge.isOverlay(): boolean`** — 判断当前是否以浮层预览/编辑模式打开。
- **`UniHubBridge.getCallerAppId(): string`** — 以浮层打开时，获取发起调用的宿主应用 ID。
- **`UniHubBridge.reportSessionState(state)`** — 向宿主浮层顶栏同步未保存状态或当前文件名。
- **`UniHubBridge.closeOverlay()`** — 请求关闭当前浮层并返回调用方应用。
- **`UniHubBridge.sendPromoteReady(target)`** — 将浮层升级为主窗口前向宿主同步当前目标对象。

---

## 3. 安全与内置交互说明

- **右键菜单守卫**：`bridge.js` 会自动拦截非输入区的浏览器原生右键菜单，同时保留 `<input>`、`<textarea>` 与 `[contenteditable]` 的原生复制粘贴菜单，以及应用自定义的右键菜单。
- **权限边界**：第三方扩展通过 `bridge.js` 发出的敏感能力请求，由宿主按 `manifest.toml` 中已授予的 `[permissions]` 进行校验。
