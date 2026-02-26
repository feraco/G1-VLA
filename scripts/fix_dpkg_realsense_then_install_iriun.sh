#!/usr/bin/env bash
set -euo pipefail

echo "[fix] Cleaning stale crash reports"
sudo rm -f /var/crash/librealsense2-dkms*.crash || true

echo "[fix] Removing broken librealsense DKMS module registrations"
sudo dkms remove librealsense2-dkms/1.3.28 --all || true

echo "[fix] Purging librealsense2-dkms package (this is causing dpkg failure)"
sudo apt-get purge -y librealsense2-dkms || true

echo "[fix] Completing interrupted package configuration"
sudo dpkg --configure -a
sudo apt-get -f install -y

echo "[fix] Re-running configure to ensure clean state"
sudo dpkg --configure -a

echo "[fix] Installing Iriun Webcam client"
if [[ ! -f /tmp/iriunwebcam-2.9.1.deb ]]; then
  wget -O /tmp/iriunwebcam-2.9.1.deb https://iriun.gitlab.io/iriunwebcam-2.9.1.deb
fi
sudo apt-get install -y /tmp/iriunwebcam-2.9.1.deb

echo "[fix] Verify Iriun install"
command -v iriunwebcam || true
dpkg -l | grep -i iriun || true

echo "[fix] Done. If kernel packages were updated, reboot is recommended."
