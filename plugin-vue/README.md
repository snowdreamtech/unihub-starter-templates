# Host-Bound Plugin `.uni` Template / 宿主绑定插件模板 (Vue 3 + `bridge.js`)

Plugin template bound to `host.app = "unihub.app.sites"` (`slots = ["settings_tab"]`).
绑定宿主应用的插件模板（`type = "plugin"`，声明 `host.app` 与扩展点 `slots`），内置 `bridge.js` 主题与交互桥接。

```bash
npm install
npm run build
unihub pkg build .
```
