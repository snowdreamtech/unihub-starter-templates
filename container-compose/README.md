# Container Compose `.uni` Template / 容器编排应用模板

Containerized `.uni` template using pinned image tags (no `:latest`), named volumes, and resource limits.
Docker/Podman Compose 容器应用模板：固定镜像版本标签（禁用 `:latest`）、仅使用命名卷或自身 `appdata` 挂载，并配置内存与 CPU 配额。

```bash
unihub pkg build .
unihub pkg verify ./com.example.container-app-1.0.0-any.uni
```
