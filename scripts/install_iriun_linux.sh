#!/usr/bin/env bash
set -euo pipefail

DEB_URL="https://iriun.gitlab.io/iriunwebcam-2.9.1.deb"
DEB_PATH="/tmp/iriunwebcam-2.9.1.deb"

echo "[iriun] downloading ${DEB_URL}"
wget -O "$DEB_PATH" "$DEB_URL"

echo "[iriun] installing package (sudo required)"
sudo apt-get update -y
sudo apt-get install -y "$DEB_PATH"

echo "[iriun] verifying install"
if command -v iriunwebcam >/dev/null 2>&1; then
  echo "[iriun] binary: $(command -v iriunwebcam)"
else
  echo "[iriun] binary not found in PATH; checking package"
fi

dpkg -l | grep -i iriun || true

echo "[iriun] done"
echo "[iriun] next: launch app with 'iriunwebcam' and open Iriun app on iPhone on same Wi-Fi"
