# Module 1 Install + Setup

## Goal

Set up baseline locomotion and perception benchmarking on Unitree G1 before AI policy modules.

## What This Module Covers

- 1.1 Linear Accuracy Test
- 1.2 Rotational Precision Test
- 1.3 Motion Under Sensor Load

## Prerequisites

- Unitree G1 is operational and network reachable.
- A control machine with Python and conda installed.
- A camera stream available (robot camera or external RGB camera).
- Safe test area with marked floor distances.

## Step-by-Step Setup

### Step 1: Prepare workspace

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: `/home/ubuntu/VLA` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `cd /home/ubuntu/VLA` — Changes into `/home/ubuntu/VLA` so relative paths/scripts run from the correct project.
- `mkdir -p baseline_tools logs/module1` — Creates `baseline_tools logs/module1` if needed (safe to run repeatedly) for logs/output.

```bash
cd /home/ubuntu/VLA
mkdir -p baseline_tools logs/module1
```

Why: This creates an isolated place for benchmark scripts and captured metrics.

### Step 2: Activate hardware-ready environment

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
```

Why: This environment already contains Unitree SDK and CycloneDDS integration.

### Step 3: Validate hardware dependencies

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python -c "import unitree_sdk2py, cyclonedds; print('G1 control stack OK')"` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python -c "import unitree_sdk2py, cyclonedds; print('G1 control stack OK')"
```

Why: Confirms the system can publish robot commands and read state.

### Step 4: Validate camera stack

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python -c "import cv2; print('OpenCV OK', cv2.__version__)"` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python -c "import cv2; print('OpenCV OK', cv2.__version__)"
```

Why: Motion-under-sensor-load benchmarking depends on RGB capture.

### Step 5: Create test sheet template

Create a CSV file for all baseline metrics:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `cat > /home/ubuntu/VLA/logs/module1/module1_results.csv << 'EOF'` — Begins writing a file from inline text (heredoc), usually lesson instructions.
- `test_name,trial,target,measured,error,notes,timestamp` — Executes this command as part of the lesson workflow.
- `EOF` — Ends the inline file-write block.

```bash
cat > /home/ubuntu/VLA/logs/module1/module1_results.csv << 'EOF'
test_name,trial,target,measured,error,notes,timestamp
EOF
```

Why: Standardized logging enables repeatable comparison across later modules.

## Run Readiness Checklist

- Robot can stand and walk in manual control mode.
- Emergency stop workflow is verified.
- Camera stream runs at stable FPS.
- Test distances and angles are physically marked.

## Next Lesson

Proceed to Module 1 demonstrations:

- [02-demonstrations.md](02-demonstrations.md)
