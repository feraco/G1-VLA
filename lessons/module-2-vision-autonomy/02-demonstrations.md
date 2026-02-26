# Module 2 Demonstrations — Vision-Based Autonomous Navigation

Repository: https://github.com/GalacTechNyc/unitree-g1-autonomous

## Dedicated Lesson Files

- [Module 2 Lesson 2.1](2.1.md)
- [Module 2 Lesson 2.2](2.2.md)
- [Module 2 Lesson 2.3](2.3.md)
- [Module 2 Lesson 2.4](2.4.md)
- [Module 2 Lesson 2.5](2.5.md)

## Run Command

Simulation:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: `/home/ubuntu/VLA/unitree-g1-autonomous` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unitree-g1-autonomous` — Changes into `/home/ubuntu/VLA/unitree-g1-autonomous` so relative paths/scripts run from the correct project.
- `python autonomous_mode.py --sim --log-level INFO` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
cd /home/ubuntu/VLA/unitree-g1-autonomous
python autonomous_mode.py --sim --log-level INFO
```

Hardware:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `python autonomous_mode.py --log-level INFO` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
python autonomous_mode.py --log-level INFO
```

Create log directory first:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `mkdir -p /home/ubuntu/VLA/logs/module2` — Creates `/home/ubuntu/VLA/logs/module2` if needed (safe to run repeatedly) for logs/output.

```bash
mkdir -p /home/ubuntu/VLA/logs/module2
```

## What Happens in the Loop

1. camera_module.py captures frame.
2. ai_vision.py sends prompt and receives action decision.
3. autonomous_mode.py applies safety logic and action gating.
4. robot_control.py publishes motion command.

## G1 Operational Setup (All Module 2 demos)

1. Set G1 to standing, then walking-capable control mode.
2. Verify camera feed is stable and correctly aimed at chest/head level forward view.
3. Set conservative speed limits in config.py before first hardware run.
4. Assign roles:
	- Operator at control terminal.
	- Safety spotter beside robot with emergency stop access.
	- Environment marshal to keep test area clear.
5. Start with one simulation pass, then hardware pass.

---

## 2.1 Obstacle Gap Navigation

### Setup

- Two chairs 1.5 m apart.
- Start centered 3 to 4 m away.

Additional setup:

- Ensure chair legs are fully inside camera view.
- Add floor tape centerline through the gap for post-run analysis.
- Start with G1 torso facing directly toward the gap.

### Task

Navigate through gap without contact.

### Metrics

- Minimum clearance distance.
- Path smoothness (lateral oscillation and heading jitter).

### Exact Command

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: `/home/ubuntu/VLA/unitree-g1-autonomous` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unitree-g1-autonomous` — Changes into `/home/ubuntu/VLA/unitree-g1-autonomous` so relative paths/scripts run from the correct project.
- `python autonomous_mode.py --log-level INFO | tee /home/ubuntu/VLA/logs/module2/2_1_obstacle_gap.log` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
cd /home/ubuntu/VLA/unitree-g1-autonomous
python autonomous_mode.py --log-level INFO | tee /home/ubuntu/VLA/logs/module2/2_1_obstacle_gap.log
```

---

## 2.2 Corridor Centering

### Setup

- 1 m hallway segment, 5 m length.

Additional setup:

- Mark centerline at 0 m, 2.5 m, and 5 m.
- Remove reflective objects that may confuse vision model.
- Keep side clearances equal at start.

### Task

Maintain centerline for full corridor length.

### Metrics

- Lateral deviation over time.

### Exact Command

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: `/home/ubuntu/VLA/unitree-g1-autonomous` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unitree-g1-autonomous` — Changes into `/home/ubuntu/VLA/unitree-g1-autonomous` so relative paths/scripts run from the correct project.
- `python autonomous_mode.py --log-level INFO | tee /home/ubuntu/VLA/logs/module2/2_2_corridor_centering.log` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
cd /home/ubuntu/VLA/unitree-g1-autonomous
python autonomous_mode.py --log-level INFO | tee /home/ubuntu/VLA/logs/module2/2_2_corridor_centering.log
```

---

## 2.3 Human Detection and Approach

### Setup

- Person stands 4 m ahead.

Additional setup:

- Person should remain mostly stationary until stop point is reached.
- Use a floor marker at 1 m in front of person as stop target.
- Avoid backlighting behind person for first trial set.

### Task

Approach and stop at 1 m.

### Metrics

- Stopping precision.
- Reaction timing.

### Exact Command

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: `/home/ubuntu/VLA/unitree-g1-autonomous` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unitree-g1-autonomous` — Changes into `/home/ubuntu/VLA/unitree-g1-autonomous` so relative paths/scripts run from the correct project.
- `python autonomous_mode.py --log-level INFO | tee /home/ubuntu/VLA/logs/module2/2_3_human_approach.log` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
cd /home/ubuntu/VLA/unitree-g1-autonomous
python autonomous_mode.py --log-level INFO | tee /home/ubuntu/VLA/logs/module2/2_3_human_approach.log
```

---

## 2.4 Dynamic Obstacle Halt

### Setup

- Person crosses path during movement.

Additional setup:

- Crosser starts from outside robot path and enters at consistent timing.
- Define crossing line with tape to keep repeatable motion.
- Safety spotter stands off-path, ready to stop run.

### Task

Detect motion and stop immediately.

### Metrics

- Reaction latency.
- Safety margin distance.

### Exact Command

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: `/home/ubuntu/VLA/unitree-g1-autonomous` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unitree-g1-autonomous` — Changes into `/home/ubuntu/VLA/unitree-g1-autonomous` so relative paths/scripts run from the correct project.
- `python autonomous_mode.py --log-level INFO | tee /home/ubuntu/VLA/logs/module2/2_4_dynamic_halt.log` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
cd /home/ubuntu/VLA/unitree-g1-autonomous
python autonomous_mode.py --log-level INFO | tee /home/ubuntu/VLA/logs/module2/2_4_dynamic_halt.log
```

---

## 2.5 Doorway Identification

### Setup

- Open doorway in field of view.

Additional setup:

- Keep doorway unobstructed and clearly visible.
- Place reference tape lines to evaluate alignment while approaching.
- Start from same distance each trial to compare detection consistency.

### Task

Identify doorway and move toward it.

### Metrics

- Detection accuracy.
- Alignment quality.

### Exact Command

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: `/home/ubuntu/VLA/unitree-g1-autonomous` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unitree-g1-autonomous` — Changes into `/home/ubuntu/VLA/unitree-g1-autonomous` so relative paths/scripts run from the correct project.
- `python autonomous_mode.py --log-level INFO | tee /home/ubuntu/VLA/logs/module2/2_5_doorway.log` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
cd /home/ubuntu/VLA/unitree-g1-autonomous
python autonomous_mode.py --log-level INFO | tee /home/ubuntu/VLA/logs/module2/2_5_doorway.log
```

## Logging Notes

Log each trial with:

- environment conditions
- decision output text
- commanded action
- observed robot behavior
- metric values

## Immediate Stop Conditions

- Robot drifts toward wall/human with insufficient clearance.
- AI action output oscillates rapidly without progress.
- Camera stream stalls or becomes unreliable during movement.
