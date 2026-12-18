#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
VER="$(grep -m1 '^version=' "$ROOT_DIR/module.prop" | cut -d= -f2-)"
OUT_DIR="$ROOT_DIR/dist"
OUT_ZIP="$OUT_DIR/ACC-Visual-Control-WebUI-${VER}.zip"

mkdir -p "$OUT_DIR"
rm -f "$OUT_ZIP"

(
  cd "$ROOT_DIR"
  zip -r9 "$OUT_ZIP" META-INF module.prop customize.sh banner.jpg webroot
)

unzip -t "$OUT_ZIP" >/dev/null
echo "Built and verified: $OUT_ZIP"
