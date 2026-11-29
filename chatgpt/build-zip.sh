#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CHATGPT_DIR="${ROOT_DIR}/chatgpt"
OUT_DIR="${ROOT_DIR}/dist"
OUT_ZIP="${OUT_DIR}/ecomdrive-chatgpt-plugin.zip"

mkdir -p "${OUT_DIR}"
rm -f "${OUT_ZIP}"

(
  cd "${CHATGPT_DIR}"
  zip -r "${OUT_ZIP}" \
    plugin.json \
    mcp.json \
    skills \
    assets \
    -x '*.DS_Store'
)

echo "Built ${OUT_ZIP}"
unzip -l "${OUT_ZIP}"
