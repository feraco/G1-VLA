# Module 2 Install — Vision-Based Autonomous Navigation

Repository: https://github.com/GalacTechNyc/unitree-g1-autonomous

## Goal

Install and verify the camera + Gemini + control stack for vision-driven autonomous behavior.

## Step-by-Step Install

### Step 1: Activate environment

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: `/home/ubuntu/VLA/unitree-g1-autonomous` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unitree-g1-autonomous` — Changes into `/home/ubuntu/VLA/unitree-g1-autonomous` so relative paths/scripts run from the correct project.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
cd /home/ubuntu/VLA/unitree-g1-autonomous
```

### Step 2: Verify required Python packages

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python -c "import cv2, numpy, PIL, google.generativeai; print('core deps OK')"` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python -c "import cv2, numpy, PIL, google.generativeai; print('core deps OK')"
```

### Step 3: Verify Unitree hardware stack

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python -c "import unitree_sdk2py, cyclonedds; print('hardware deps OK')"` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python -c "import unitree_sdk2py, cyclonedds; print('hardware deps OK')"
```

### Step 4: Configure Gemini key

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `export GEMINI_API_KEY='YOUR_KEY_HERE'` — Executes this command as part of the lesson workflow.

```bash
export GEMINI_API_KEY='YOUR_KEY_HERE'
```

Optional persistent setup:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `echo "export GEMINI_API_KEY='YOUR_KEY_HERE'" >> ~/.bashrc` — Executes this command as part of the lesson workflow.
- `source ~/.bashrc` — Executes this command as part of the lesson workflow.

```bash
echo "export GEMINI_API_KEY='YOUR_KEY_HERE'" >> ~/.bashrc
source ~/.bashrc
```

### Step 5: Validate CLI entrypoint

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python autonomous_mode.py --help` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python autonomous_mode.py --help
```

### Step 6: Quick simulation sanity run

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python autonomous_mode.py --sim --log-level INFO` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python autonomous_mode.py --sim --log-level INFO
```

## How to Run

- Simulation mode:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python autonomous_mode.py --sim` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python autonomous_mode.py --sim
```

- Hardware mode:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python autonomous_mode.py` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python autonomous_mode.py
```

## What Each Main File Does

- autonomous_mode.py: orchestration loop for perception to action.
- ai_vision.py: Gemini scene understanding and action suggestion.
- camera_module.py: image capture interface.
- robot_control.py: Unitree command publishing and state handling.
- config.py: safety limits and runtime parameters.

## Next Lesson

- [02-demonstrations.md](02-demonstrations.md)
