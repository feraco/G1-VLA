# Module 3 Install — UniFoLM-VLA

Repository: https://github.com/unitreerobotics/unifolm-vla

## Goal

Install and validate the Vision–Language–Action training/inference environment.

## Step-by-Step Install

### Step 1: Activate environment

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `unifolm-vla`.
- Working directory: `/home/ubuntu/VLA/unifolm-vla` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate unifolm-vla` — Activates the `unifolm-vla` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unifolm-vla` — Changes into `/home/ubuntu/VLA/unifolm-vla` so relative paths/scripts run from the correct project.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-vla
cd /home/ubuntu/VLA/unifolm-vla
```

### Step 2: Verify package installation

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python -c "import torch, torchvision, unifolm_vla, lerobot; print('unifolm-vla stack OK', torch.__version__)"` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python -c "import torch, torchvision, unifolm_vla, lerobot; print('unifolm-vla stack OK', torch.__version__)"
```

### Step 3: Verify flash-attn

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python -c "import flash_attn; print('flash-attn OK')"` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python -c "import flash_attn; print('flash-attn OK')"
```

### Step 4: Verify CUDA visibility (if using GPU inference)

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python -c "import torch; print('cuda', torch.cuda.is_available(), 'count', torch.cuda.device_count())"` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python -c "import torch; print('cuda', torch.cuda.is_available(), 'count', torch.cuda.device_count())"
```

### Step 5: Prepare checkpoints

Download checkpoints from the repository links and place them under:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `mkdir -p /home/ubuntu/VLA/models/unifolm-vla` — Creates `/home/ubuntu/VLA/models/unifolm-vla` if needed (safe to run repeatedly) for logs/output.

```bash
mkdir -p /home/ubuntu/VLA/models/unifolm-vla
```

Suggested structure:

- /home/ubuntu/VLA/models/unifolm-vla/Unifolm-VLM-Base
- /home/ubuntu/VLA/models/unifolm-vla/Unifolm-VLA-Base

## How to Run (Real-world server side)

Use the project script after editing paths:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `bash scripts/eval_scripts/run_real_eval_server.sh` — Executes a shell script that wraps the full lesson workflow.

```bash
bash scripts/eval_scripts/run_real_eval_server.sh
```

Edit these first in the script/config:

- ckpt_path
- vlm_pretrained_path
- port
- unnorm_key

## What Each Main Component Does

- src/unifolm_vla/model: multimodal backbone and policy heads.
- src/unifolm_vla/rlds_dataloader: dataset loading and transforms.
- scripts/eval_scripts: inference launch scripts.
- deployment: runtime server-side logic.

## Next Lesson

- [02-demonstrations.md](02-demonstrations.md)
