# Module 4 Install — UniFoLM-World-Model-Action

Repository: https://github.com/unitreerobotics/unifolm-world-model-action

## Goal

Install the world-model-action stack for predictive decision-making and deployment.

## Step-by-Step Install

### Step 1: Activate environment

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `unifolm-wma`.
- Working directory: `/home/ubuntu/VLA/unifolm-world-model-action` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate unifolm-wma` — Activates the `unifolm-wma` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unifolm-world-model-action` — Changes into `/home/ubuntu/VLA/unifolm-world-model-action` so relative paths/scripts run from the correct project.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action
```

### Step 2: Verify package install

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python -c "import torch, unifolm_wma, dlimp; print('unifolm-wma stack OK', torch.__version__)"` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python -c "import torch, unifolm_wma, dlimp; print('unifolm-wma stack OK', torch.__version__)"
```

### Step 3: Verify submodule is present

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `git submodule status` — Executes this command as part of the lesson workflow.

```bash
git submodule status
```

Expected: external/dlimp is initialized.

### Step 4: Prepare checkpoints and prompts/data

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `mkdir -p /home/ubuntu/VLA/models/unifolm-wma` — Creates `/home/ubuntu/VLA/models/unifolm-wma` if needed (safe to run repeatedly) for logs/output.
- `mkdir -p /home/ubuntu/VLA/data/unifolm-wma` — Creates `/home/ubuntu/VLA/data/unifolm-wma` if needed (safe to run repeatedly) for logs/output.

```bash
mkdir -p /home/ubuntu/VLA/models/unifolm-wma
mkdir -p /home/ubuntu/VLA/data/unifolm-wma
```

### Step 5: Configure inference files

Update:

- scripts/run_real_eval_server.sh (ckpt, res_dir, datasets)
- configs/inference/world_model_decision_making.yaml (data_dir, dataset_and_weights)

## How to Run

Server mode:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `bash scripts/run_real_eval_server.sh` — Executes a shell script that wraps the full lesson workflow.

```bash
bash scripts/run_real_eval_server.sh
```

Interactive simulation mode:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `bash scripts/run_world_model_interaction.sh` — Executes a shell script that wraps the full lesson workflow.

```bash
bash scripts/run_world_model_interaction.sh
```

## What Each Main Component Does

- src/unifolm_wma/models: world model + action head.
- configs/inference: runtime behavior and dataset config.
- scripts: training and inference entrypoints.
- unitree_deploy: robot-side deployment clients and device interfaces.

## Next Lesson

- [02-demonstrations.md](02-demonstrations.md)
