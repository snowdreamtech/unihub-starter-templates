# Vue 3 + Tailwind CSS v3 + `bridge.js` `.uni` Template

UniHub-native starter template distilled from UniHub's built-in extensions (`extensions/unihub-app-*`):

- Zero-flicker `<head>` theme bootstrap script
- `<script src="/static/bridge.js"></script>` pre-wired
- `--unihub-theme-*` CSS token mapping & 6px slim scrollbar (`src/style.css`)
- Reactive `useTheme()` composable (`src/composables/useTheme.ts`) + TypeScript definitions (`src/types/bridge.d.ts`)

```bash
npm install
npm run build
unihub pkg build .
```
