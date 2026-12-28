**English** | [简体中文](./README_zh-CN.md)

# Go Process `.uni` Template

Native Go HTTP service template binding to `127.0.0.1:$PORT` with `/healthz` readiness probe, `strip_prefix = true`, and `{{RANDOM_HEX_32}}` auto-generated secret.

```bash
go build -o bin/app .
unihub pkg build .
unihub pkg verify ./com.example.go-process-1.0.0-linux-amd64.uni
```
