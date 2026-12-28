**English** | [简体中文](./README_zh-CN.md)

# UniHub Starter Templates (`unihub-starter-templates`)

Official `.uni` v1.0 starter templates for building UniHub WebOS apps, backend services, container stacks, and host plugins.

## Templates

| Template | Runtime | Bridge (`bridge.js`) | Stack | Use Case |
| :--- | :--- | :---: | :--- | :--- |
| [`static-html/`](./static-html) | `static` | No | Vanilla HTML / CSS / JS | Zero-dependency standalone web apps & games |
| [`static-bridge/`](./static-bridge) | `static` | Yes | Vanilla HTML + `unihub-theme.css` | Lightweight UniHub-integrated tools without Node.js |
| [`vue-tailwind/`](./vue-tailwind) | `static` | No | Vue 3 + TS + Vite + Tailwind v3 | Standalone Vue apps packaged as `.uni` |
| [`vue-tailwind-bridge/`](./vue-tailwind-bridge) | `static` | Yes | Vue 3 + TS + Vite + Tailwind v3 + `useTheme` | Built-in-grade UniHub native apps |
| [`go-process/`](./go-process) | `process` | Optional | Go HTTP server (`127.0.0.1:{{PORT}}`) | Native compiled backend services |
| [`container-compose/`](./container-compose) | `container` | No | Docker / Podman Compose | Existing containerized apps & multi-service stacks |
| [`plugin-vue/`](./plugin-vue) | `static` (`plugin`) | Yes | Vue 3 + TS + Vite + Tailwind v3 | Host-bound plugins (`host.app`) |

## Quick Start

```bash
# 1. Copy a template (or use unihub pkg init --template once remote registry is configured)
cp -r vue-tailwind-bridge my-unihub-app
cd my-unihub-app

# 2. Build frontend assets into web/ (for Vue/Vite templates)
npm install && npm run build

# 3. Pack into a .uni archive and verify
unihub pkg build .
unihub pkg verify ./com.example.*-1.0.0-*.uni
```

## `bridge.js` Overview & Documentation

Templates marked with **Bridge: Yes** include `<script src="/static/bridge.js"></script>` in `index.html`, giving your app native UniHub WebOS integration inside the sandboxed `<iframe>`:

- Zero-flicker light/dark & dynamic color-theme synchronization (`--unihub-theme-*`)
- OS-styled `toast`, `alert`, `confirm`, `prompt`, and `openDialog`
- Unified server VFS `openFilePicker`
- Route navigation, external links, overlay collaboration, and visibility lifecycle events
- Native context-menu protection (preserves input/textarea copy-paste)

See **[docs/bridge-sdk.md](./docs/bridge-sdk.md)** for the full `UniHubBridge` API reference and CSS token contract.
