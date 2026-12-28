# Go Process `.uni` Template / Go 原生进程服务模板

Native Go HTTP service template binding to `127.0.0.1:$PORT` with `/healthz` readiness probe and `{{RANDOM_HEX_32}}` auto-generated secret.
编译型 Go HTTP 后端服务模板：强制监听 `127.0.0.1:{{PORT}}`，内置 `/healthz` 就绪探针、`strip_prefix = true` 与 `{{RANDOM_HEX_32}}` 首次安装高熵随机密钥。

```bash
go build -o bin/app .
unihub pkg build .
unihub pkg verify ./com.example.go-process-1.0.0-linux-amd64.uni
```
