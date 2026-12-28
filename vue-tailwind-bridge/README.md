# Vue 3 + Tailwind CSS v3 + `bridge.js` `.uni` Template / 系统原生集成版

UniHub-native starter template distilled from UniHub's built-in extensions (`extensions/unihub-app-*`):
从 UniHub 内置系统应用提炼的 Vue 3 + TS + Vite + Tailwind CSS v3 起步模板，开箱即享原生体验：

- 首屏零闪烁 `<head>` 主题预设脚本
- 预置 `<script src="/static/bridge.js"></script>`
- `--unihub-theme-*` 主题变量映射与 6px 细滚动条（`src/style.css`）
- 响应式 `useTheme()` 组合式函数（`src/composables/useTheme.ts`）与 TS 类型定义（`src/types/bridge.d.ts`）

详细文档：[docs/bridge-sdk.zh-CN.md](../docs/bridge-sdk.zh-CN.md)

```bash
npm install
npm run build
unihub pkg build .
```
