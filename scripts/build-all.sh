#!/usr/bin/env sh
# Copyright (c) 2026 SnowdreamTech. All rights reserved.
# Licensed under the MIT License. See LICENSE file in the project root for full license information.
#
# Build, validate, package, and verify all UniHub starter templates into artifacts/*.uni.
# Static and container templates produce a single universal .uni package;
# the Go process template is cross-compiled for multiple target platforms.

set -eu

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
DIST_DIR="${PROJECT_ROOT}/artifacts"

rm -rf "${DIST_DIR}"
mkdir -p "${DIST_DIR}"

# 1. Build Vue/Vite static templates
for web_tpl in vue-tailwind vue-tailwind-bridge plugin-vue; do
  echo "=== Building frontend assets: ${web_tpl} ==="
  (
    cd "${PROJECT_ROOT}/${web_tpl}"
    npm install --no-audit --no-fund
    npm run build
  )
done

# 2. Validate, pack, and verify universal (platform-independent) templates
UNIVERSAL_TEMPLATES="static-html static-bridge vue-tailwind vue-tailwind-bridge container-compose plugin-vue"

for tpl in ${UNIVERSAL_TEMPLATES}; do
  tpl_dir="${PROJECT_ROOT}/${tpl}"
  echo "=== Validating & packaging (universal): ${tpl} ==="
  unipkg validate "${tpl_dir}"
  unipkg build "${tpl_dir}" -o "${DIST_DIR}/${tpl}.uni"
  unipkg verify "${DIST_DIR}/${tpl}.uni" --allow-untrusted
done

# 3. Cross-compile, validate, pack, and verify Go process template for multiple platforms
GO_PLATFORMS="
linux/amd64/app
linux/arm64/app
darwin/amd64/app
darwin/arm64/app
windows/amd64/app.exe
windows/arm64/app.exe
"

STAGE_ROOT="$(mktemp -d)"
trap 'rm -rf "${STAGE_ROOT}"' EXIT

for target in ${GO_PLATFORMS}; do
  goos="${target%%/*}"
  rest="${target#*/}"
  goarch="${rest%%/*}"
  bin_name="${rest#*/}"

  echo "=== Cross-compiling & packaging: go-process (${goos}/${goarch}) ==="
  stage="${STAGE_ROOT}/go-process-${goos}-${goarch}"
  mkdir -p "${stage}/bin"
  cp "${PROJECT_ROOT}/go-process/manifest.toml" "${stage}/manifest.toml"
  cp "${PROJECT_ROOT}/go-process/.uniignore" "${stage}/.uniignore"
  cp "${PROJECT_ROOT}/go-process/README.md" "${stage}/README.md"
  cp "${PROJECT_ROOT}/go-process/README_zh-CN.md" "${stage}/README_zh-CN.md"

  sed -i.bak \
    -e "s|^platforms = .*|platforms = [\"${goos}/${goarch}\"]|" \
    -e "s|^main = .*|main = \"bin/${bin_name}\"|" \
    "${stage}/manifest.toml"
  rm -f "${stage}/manifest.toml.bak"

  (
    cd "${PROJECT_ROOT}/go-process"
    CGO_ENABLED=0 GOOS="${goos}" GOARCH="${goarch}" go build -trimpath -ldflags="-s -w" -o "${stage}/bin/${bin_name}" .
  )

  out_uni="${DIST_DIR}/go-process-${goos}-${goarch}.uni"
  unipkg validate "${stage}"
  unipkg build "${stage}" -o "${out_uni}"
  unipkg verify "${out_uni}" --allow-untrusted
done

# 4. Generate SHA-256 checksums for release assets
(
  cd "${DIST_DIR}"
  sha256sum ./*.uni | sed 's| \./| |' >checksums.txt
  cat checksums.txt
)

echo "✅ All starter templates built and verified in ${DIST_DIR}"
