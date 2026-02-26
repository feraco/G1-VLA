#!/usr/bin/env bash
set -euo pipefail

ROOT=/home/ubuntu/VLA

declare -a REQUIRED=(
  "$ROOT/models/uniact/decoder.pt"
  "$ROOT/models/uniact/policy.pt"
  "$ROOT/models/uniact/motion-generator"
  "$ROOT/models/unifolm-vla/Unifolm-VLM-Base"
  "$ROOT/models/unifolm-vla/Unifolm-VLA-Base/checkpoints/pytorch_model.pt"
  "$ROOT/models/unifolm-wma/checkpoint.ckpt"
)

echo "Policy / checkpoint audit"
missing=0
for p in "${REQUIRED[@]}"; do
  if [[ -e "$p" ]]; then
    echo "[OK]    $p"
  else
    echo "[MISS]  $p"
    missing=$((missing + 1))
  fi
done

echo
if [[ $missing -eq 0 ]]; then
  echo "All required policy/checkpoint paths are present."
  exit 0
else
  echo "$missing required paths are missing."
  exit 1
fi
