# Module 5 Install — UniAct (Continuous Motion Streaming)

Repository: https://github.com/jnnan/uniact-code

## Goal

Install and verify the UniAct server-proxy-client motion streaming pipeline.

## Step-by-Step Install

### Step 1: Activate environment

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `uniact`.
- Working directory: `/home/ubuntu/VLA/uniact-code` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate uniact` — Activates the `uniact` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/uniact-code` — Changes into `/home/ubuntu/VLA/uniact-code` so relative paths/scripts run from the correct project.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate uniact
cd /home/ubuntu/VLA/uniact-code
```

### Step 2: Install full UniAct dependencies

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `pip install -r requirements_qwen.txt` — Executes this command as part of the lesson workflow.

```bash
pip install -r requirements_qwen.txt
```

### Step 3: Validate core imports

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python -c "import torch, transformers, omegaconf; print('uniact stack OK', torch.__version__)"` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python -c "import torch, transformers, omegaconf; print('uniact stack OK', torch.__version__)"
```

### Step 4: Prepare model assets and motion files

Create a consistent local model folder:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `mkdir -p /home/ubuntu/VLA/models/uniact` — Creates `/home/ubuntu/VLA/models/uniact` if needed (safe to run repeatedly) for logs/output.

```bash
mkdir -p /home/ubuntu/VLA/models/uniact
```

Place required files:

- motion generator weights
- decoder.pt
- policy.pt

### Step 5: Configure paths

Update in server.py:

- MODEL_PATH in main()
- decoder .pt path in MotionServer __init__

Update in configs/g1_ref_real.yaml:

- xml_path
- policy_path
- motion_file

## How to Run

Server:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python server.py` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python server.py
```

Client:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python robot_client.py` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python robot_client.py
```

Command-line mode client:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python robot_client.py --use_commandline` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python robot_client.py --use_commandline
```

## What Each Main Component Does

- server.py: token generation and decoding backend.
- proxy.py: queueing and buffering between server and client.
- robot_client.py: robot control loop and instruction execution.
- infer_robot.py: robot inference pipeline integration.

## Next Lesson

- [02-demonstrations.md](02-demonstrations.md)
