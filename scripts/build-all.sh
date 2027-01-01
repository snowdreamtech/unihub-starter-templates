#!/usr/bin/env sh
# Copyright (c) 2026 SnowdreamTech. All rights reserved.
# Licensed under the MIT License. See LICENSE file in the project root for full license information.
#
# Build, validate, package, and verify all UniHub starter templates into dist/*.uni.

set -eu

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
DIST_DIR="${PROJECT_ROOT}/dist"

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

# 2. Build Go process template binary (linux/amd64)
echo "=== Building Go process binary: go-process ==="
(
  cd "${PROJECT_ROOT}/go-process"
  mkdir -p bin
  CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags="-s -w" -o bin/app .
)

# 3. Validate, pack, and verify all .uni starter templates
TEMPLATES="static-html static-bridge vue-tailwind vue-tailwind-bridge go-process container-compose plugin-vue"

for tpl in ${TEMPLATES}; do
  tpl_dir="${PROJECT_ROOT}/${tpl}"
  echo "=== Validating & packaging: ${tpl} ==="
  unipkg validate "${tpl_dir}"

  # Build into dist/; if UNIPKG_SIGN_KEY is set, unipkg build signs automatically.
  unipkg build "${tpl_dir}" -o "${DIST_DIR}/${tpl}.uni"

  if [ -n "${UNIPKG_SIGN_KEY:-}" ]; then
    unipkg verify "${DIST_DIR}/${tpl}.uni" --allow-untrusted
  else
    unipkg verify "${DIST_DIR}/${tpl}.uni" --allow-untrusted
  fi
done

# 4. Generate SHA-256 checksums for release assets
(
  cd "${DIST_DIR}"
  sha256sum ./*.uni | sed 's| \./| |' >checksums.txt
  cat checksums.txt
)

echo "✅ All starter templates built and verified in ${DIST_DIR}"
