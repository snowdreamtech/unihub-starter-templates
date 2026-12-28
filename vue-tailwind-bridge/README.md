**English** | [简体中文](./README_zh-CN.md)

# Vue 3 + Tailwind CSS v3 + `bridge.js` `.uni` Template

UniHub-native starter template distilled from UniHub's built-in extensions (`extensions/unihub-app-*`):

- Zero-flicker `<head>` theme bootstrap script
- `<script src="/static/bridge.js"></script>` pre-wired
- `--unihub-theme-*` CSS token mapping & 6px slim scrollbar (`src/style.css`)
- Reactive `useTheme()` composable (`src/composables/useTheme.ts`) + TypeScript definitions (`src/types/bridge.d.ts`)

See [../docs/bridge-sdk.md](../docs/bridge-sdk.md) for full `UniHubBridge` API usage.

```bash
npm install
npm run build
unihub pkg build .
```
