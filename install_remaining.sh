#!/usr/bin/env bash
set -euo pipefail

MIN_FREE_GB=${MIN_FREE_GB:-45}
ROOT=${ROOT:-/home/ubuntu/VLA}
CONDA_SH=${CONDA_SH:-/home/ubuntu/miniconda3/etc/profile.d/conda.sh}

free_gb() {
  df -BG / | awk 'NR==2 {gsub("G","",$4); print $4}'
}

need_space_or_exit() {
  local free
  free=$(free_gb)
  echo "[space] Free on /: ${free}G (required: >= ${MIN_FREE_GB}G)"
  if (( free < MIN_FREE_GB )); then
    echo "[error] Not enough free space. Free at least ${MIN_FREE_GB}G, then rerun."
    exit 2
  fi
}

source "$CONDA_SH"
need_space_or_exit

echo "[1/4] Install remaining UniFoLM-VLA deps"
conda run -n unifolm-vla pip install --no-cache-dir "lerobot @ git+https://github.com/huggingface/lerobot.git@0878c68"
conda run -n unifolm-vla pip install --no-cache-dir -e "$ROOT/unifolm-vla"
# flash-attn is optional for many CPU/test flows but required by project docs.
conda run -n unifolm-vla pip install --no-cache-dir "flash-attn==2.5.6" --no-build-isolation


echo "[2/4] Install UniAct deps"
conda run -n uniact pip install --no-cache-dir -r "$ROOT/uniact-code/requirements_qwen.txt"


echo "[3/4] Post-check packages"
conda run -n unifolm-vla pip show lerobot unifolm_vla flash-attn torch >/dev/null
conda run -n uniact pip show torch transformers qwen-vl-utils >/dev/null
conda run -n unifolm-wma pip show unifolm_wma dlimp >/dev/null
conda run -n g1-auto pip show google-generativeai opencv-python >/dev/null


echo "[4/4] Smoke imports"
conda run -n unifolm-vla python -c "import torch,unifolm_vla; print('unifolm-vla ok', torch.__version__)"
conda run -n uniact python -c "import torch,transformers; print('uniact ok', torch.__version__)"
conda run -n unifolm-wma python -c "import torch,unifolm_wma; print('unifolm-wma ok', torch.__version__)"
conda run -n g1-auto python -c "import cv2,google.generativeai; print('g1-auto ok')"

echo "[done] All requested installs finished and validated."
