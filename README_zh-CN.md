[English](./README.md) | **简体中文**

# UniHub 官方应用起步模板（`unihub-starter-templates`）

用于快速开发 UniHub `.uni` v1.0 软件包（WebOS 应用、后台服务、容器栈与宿主插件）的官方起步模板仓库。

## 模板一览

| 模板目录 | 运行模式 | 接入 `bridge.js` | 技术栈 | 适用场景 |
| :--- | :--- | :---: | :--- | :--- |
| [`static-html/`](./static-html) | `static` | 否 | 原生 HTML / CSS / JS | 零构建依赖的独立静态网页、小游戏 |
| [`static-bridge/`](./static-bridge) | `static` | 是 | 原生 HTML + `unihub-theme.css` | 不依赖 Node.js、无缝融入 UniHub 主题与弹窗的小工具 |
| [`vue-tailwind/`](./vue-tailwind) | `static` | 否 | Vue 3 + TS + Vite + Tailwind v3 | 外部独立 Vue 应用打包为 `.uni` |
| [`vue-tailwind-bridge/`](./vue-tailwind-bridge) | `static` | 是 | Vue 3 + TS + Vite + Tailwind v3 + `useTheme` | 与官方内置应用同款体验的 UniHub 原生应用 |
| [`go-process/`](./go-process) | `process` | 可选 | Go HTTP 服务（`127.0.0.1:{{PORT}}`） | 编译型原生后端服务 |
| [`container-compose/`](./container-compose) | `container` | 否 | Docker / Podman Compose | 现有容器化应用与多服务栈 |
| [`plugin-vue/`](./plugin-vue) | `static` (`plugin`) | 是 | Vue 3 + TS + Vite + Tailwind v3 | 绑定宿主应用的微内核插件（`host.app`） |

## 快速开始

```bash
# 1. 复制任意模板到本地工程
cp -r vue-tailwind-bridge my-unihub-app
cd my-unihub-app

# 2. 构建前端静态产物到 web/ 目录（Vue/Vite 模板需要）
npm install && npm run build

# 3. 打包为 .uni 软件包并离线自检
unihub pkg build .
unihub pkg verify ./com.example.*-1.0.0-*.uni
```

## `bridge.js` 特性与接入文档

标注 **接入 `bridge.js`：是** 的模板均在 `index.html` 中预置了 `<script src="/static/bridge.js"></script>`，无需把 SDK 打进包内即可在受限 `<iframe sandbox>` 中获得以下原生系统能力：

- **首屏零闪烁 & 动态主题同步**：自动同步宿主明暗模式（`light` / `dark`）、动态配色 Token（`--unihub-theme-*`）与多语言设置（`locale`）。
- **系统级弹窗与轻提示**：提供 `toast`、`alert`、`confirm`、`prompt`、`openDialog`，替代浏览器原生阻塞弹窗。
- **统一服务端文件选择器**：通过 `openFilePicker` 唤起 UniHub 服务端 VFS 文件/文件夹选择框（无需申请全盘 `vfs:read` 权限）。
- **导航、外链与浮层协作**：支持 `navigate`、`openExternal`、浮层状态上报与关闭（`isOverlay` / `reportSessionState` / `closeOverlay`）。
- **原生交互保护**：内置右键菜单守卫（屏蔽非输入区浏览器菜单，保留输入框复制粘贴）。

详细 API 与代码示例请阅读：**[docs/bridge-sdk.zh-CN.md](./docs/bridge-sdk.zh-CN.md)**。
