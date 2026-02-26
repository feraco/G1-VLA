#!/usr/bin/env bash
set -euo pipefail

IRIUN_BIN="/usr/local/bin/iriunwebcam"
if [[ ! -x "$IRIUN_BIN" ]]; then
  echo "[iriun] binary not found at $IRIUN_BIN"
  echo "[iriun] try: bash /home/ubuntu/VLA/scripts/fix_dpkg_realsense_then_install_iriun.sh"
  exit 1
fi

export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/tmp/runtime-${USER}}"
mkdir -p "$XDG_RUNTIME_DIR"
chmod 700 "$XDG_RUNTIME_DIR" || true

exec env -i \
  HOME="$HOME" \
  USER="$USER" \
  PATH="/usr/local/bin:/usr/bin:/bin" \
  DISPLAY="${DISPLAY:-:0}" \
  XAUTHORITY="${XAUTHORITY:-$HOME/.Xauthority}" \
  XDG_RUNTIME_DIR="$XDG_RUNTIME_DIR" \
  "$IRIUN_BIN"
