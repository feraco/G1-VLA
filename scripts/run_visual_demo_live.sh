#!/usr/bin/env bash
set -euo pipefail

PYTHON_BIN="/home/ubuntu/miniconda3/envs/g1-auto/bin/python"
DEMO_SCRIPT="/home/ubuntu/VLA/unitree-g1-autonomous/demo_visual_test.py"

if [[ ! -x "$PYTHON_BIN" ]]; then
  echo "[run] missing python binary: $PYTHON_BIN"
  exit 1
fi

if [[ ! -f "$DEMO_SCRIPT" ]]; then
  echo "[run] missing demo script: $DEMO_SCRIPT"
  exit 1
fi

if [[ -z "${GEMINI_API_KEY:-}" ]]; then
  echo "[run] GEMINI_API_KEY is not set"
  echo "[run] export GEMINI_API_KEY='your_key' and retry"
  exit 2
fi

export GEMINI_MODEL="${GEMINI_MODEL:-gemini-2.5-flash}"

echo "[run] python=$PYTHON_BIN"
echo "[run] model=$GEMINI_MODEL"

exec "$PYTHON_BIN" "$DEMO_SCRIPT" --camera-index 0 --query-interval 6.0 --no-record "$@"
