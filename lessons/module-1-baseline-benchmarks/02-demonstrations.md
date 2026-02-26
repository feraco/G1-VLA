# Module 1 Demonstrations — Baseline G1 Performance Benchmarks

## Dedicated Lesson Files

- [Module 1 Lesson 1.1](1.1.md)
- [Module 1 Lesson 1.2](1.2.md)
- [Module 1 Lesson 1.3](1.3.md)
- [Module 1 Lesson 1.4](1.4.md)
- [Module 1 Lesson 1.5](1.5.md)

## Purpose

Establish quantitative locomotion and perception baselines for comparison against later AI modules.

## Logging Template

Append each trial to:

- /home/ubuntu/VLA/logs/module1/module1_results.csv

Recommended fields:

- test_name
- trial
- target
- measured
- error
- notes
- timestamp

Create module log folder before running:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `mkdir -p /home/ubuntu/VLA/logs/module1` — Creates `/home/ubuntu/VLA/logs/module1` if needed (safe to run repeatedly) for logs/output.

```bash
mkdir -p /home/ubuntu/VLA/logs/module1
```

## G1 Operational Setup (Do this before every trial)

1. Put G1 in normal standing control state, then switch to walking-capable mode (the mode where velocity commands are accepted).
2. Confirm battery is above 40%, motors are normal temperature, and emergency stop is physically reachable.
3. Assign roles:
	- Operator: starts/stops robot motion.
	- Safety spotter: watches stability and can trigger emergency stop.
	- Recorder: logs measurements and notes.
4. Keep a clear safety boundary of at least 1.5 m around planned path.
5. Run one 3-second low-speed sanity move before recording metrics.

---

## 1.1 Linear Accuracy Test

### Objective

Walk forward exactly 3 meters at 0.2 m/s.

### Procedure

1. Mark a start line and 3 m end line.
2. Place G1 at start with aligned heading.
3. Execute forward command at 0.2 m/s.
4. Stop at target distance.
5. Record final position and yaw.

### Environment and G1 Mode

- Surface: flat, non-slippery floor.
- Markers: start line, 1 m, 2 m, and 3 m tape marks.
- G1 state: standing and balanced, then walking-capable mode.
- Initial pose: torso upright, feet parallel to start line.

### Exact Commands

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: `/home/ubuntu/VLA/unitree-g1-autonomous` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unitree-g1-autonomous` — Changes into `/home/ubuntu/VLA/unitree-g1-autonomous` so relative paths/scripts run from the correct project.
- `python - << 'PY'` — Starts an inline Python script (heredoc) directly in the current shell.
- `import time` — Imports Python modules needed by the inline script.
- `from robot_control import RobotController` — Imports a specific Python symbol used by the inline script.
- `controller = RobotController(simulation_mode=False)` — Executes this command as part of the lesson workflow.
- `assert controller.initialize(), 'Failed to initialize robot controller'` — Checks a required condition and stops if it is not met.
- `# 3.0 m at 0.2 m/s => 15 seconds` — Comment line for context; it is not executed.
- `controller.velocity_move(0.2, 0.0, 0.0)` — Calls a robot control API method for movement, state update, stop, or shutdown.
- `time.sleep(15.0)` — Pauses execution to maintain the intended timing profile.
- `controller.stop_move()` — Calls a robot control API method for movement, state update, stop, or shutdown.
- `controller.update_state()` — Calls a robot control API method for movement, state update, stop, or shutdown.
- `info = controller.get_robot_info()` — Executes this command as part of the lesson workflow.
- `print('FINAL_ORIENTATION', info['state'].orientation)` — Executes this command as part of the lesson workflow.
- `print('FINAL_VELOCITY', info['state'].velocity)` — Executes this command as part of the lesson workflow.
- `controller.shutdown()` — Calls a robot control API method for movement, state update, stop, or shutdown.
- `PY` — Ends the inline Python script block.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
cd /home/ubuntu/VLA/unitree-g1-autonomous
python - << 'PY'
import time
from robot_control import RobotController

controller = RobotController(simulation_mode=False)
assert controller.initialize(), 'Failed to initialize robot controller'

# 3.0 m at 0.2 m/s => 15 seconds
controller.velocity_move(0.2, 0.0, 0.0)
time.sleep(15.0)
controller.stop_move()
controller.update_state()
info = controller.get_robot_info()
print('FINAL_ORIENTATION', info['state'].orientation)
print('FINAL_VELOCITY', info['state'].velocity)
controller.shutdown()
PY
```

### Metrics

- Final position error: absolute distance from 3.0 m target.
- Heading drift: final yaw offset from initial heading.

### Why it matters

Measures open-loop locomotion precision and drift accumulation.

---

## 1.2 Rotational Precision Test

### Objective

Rotate exactly 90 degrees.

### Procedure

1. Mark initial heading reference on floor.
2. Command in-place +90 degree turn.
3. Stop when turn command completes.
4. Record actual yaw and correction time.

### Environment and G1 Mode

- Surface: same floor as 1.1, no nearby obstacles within 2 m radius.
- Marker: floor arrow showing initial heading and 90-degree target heading.
- G1 state: standing and balanced, then walking-capable mode.
- Start from full stop before issuing turn command.

### Exact Commands

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: `/home/ubuntu/VLA/unitree-g1-autonomous` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unitree-g1-autonomous` — Changes into `/home/ubuntu/VLA/unitree-g1-autonomous` so relative paths/scripts run from the correct project.
- `python - << 'PY'` — Starts an inline Python script (heredoc) directly in the current shell.
- `import time` — Imports Python modules needed by the inline script.
- `from robot_control import RobotController` — Imports a specific Python symbol used by the inline script.
- `controller = RobotController(simulation_mode=False)` — Executes this command as part of the lesson workflow.
- `assert controller.initialize(), 'Failed to initialize robot controller'` — Checks a required condition and stops if it is not met.
- `# Approx 90 deg with yaw speed 0.3 rad/s => ~5.24s` — Comment line for context; it is not executed.
- `controller.velocity_move(0.0, 0.0, 0.3)` — Calls a robot control API method for movement, state update, stop, or shutdown.
- `time.sleep(5.24)` — Pauses execution to maintain the intended timing profile.
- `controller.stop_move()` — Calls a robot control API method for movement, state update, stop, or shutdown.
- `controller.update_state()` — Calls a robot control API method for movement, state update, stop, or shutdown.
- `info = controller.get_robot_info()` — Executes this command as part of the lesson workflow.
- `print('FINAL_ORIENTATION', info['state'].orientation)` — Executes this command as part of the lesson workflow.
- `controller.shutdown()` — Calls a robot control API method for movement, state update, stop, or shutdown.
- `PY` — Ends the inline Python script block.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
cd /home/ubuntu/VLA/unitree-g1-autonomous
python - << 'PY'
import time
from robot_control import RobotController

controller = RobotController(simulation_mode=False)
assert controller.initialize(), 'Failed to initialize robot controller'

# Approx 90 deg with yaw speed 0.3 rad/s => ~5.24s
controller.velocity_move(0.0, 0.0, 0.3)
time.sleep(5.24)
controller.stop_move()
controller.update_state()
info = controller.get_robot_info()
print('FINAL_ORIENTATION', info['state'].orientation)
controller.shutdown()
PY
```

### Metrics

- Yaw deviation: |actual - 90 deg|.
- Overshoot correction time: time from peak overshoot to settled yaw.

### Why it matters

Quantifies turning fidelity for downstream navigation tasks.

---

## 1.3 Motion Under Sensor Load

### Objective

Walk while streaming RGB data.

### Procedure

1. Start RGB capture process.
2. Start forward walk command at fixed speed.
3. Log frame timestamps and motion stability indicators.
4. Repeat with at least 3 trials.

### Environment and G1 Mode

- Camera placement: fixed and forward-facing relative to travel path.
- Lighting: constant (avoid sudden shadows/flicker during trial).
- G1 state: standing and balanced, then walking-capable mode.
- Keep the same path as 1.1 to compare against baseline cleanly.

### Exact Commands

Terminal A (camera timestamp logger):

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.
- `python - << 'PY'` — Starts an inline Python script (heredoc) directly in the current shell.
- `import cv2, time` — Imports Python modules needed by the inline script.
- `cap = cv2.VideoCapture(0)` — Executes this command as part of the lesson workflow.
- `assert cap.isOpened(), 'Camera not available'` — Checks a required condition and stops if it is not met.
- `start = time.time()` — Executes this command as part of the lesson workflow.
- `for i in range(600):  # ~20s at ~30 FPS` — Starts a shell loop for repeated execution logic.
- `ok, frame = cap.read()` — Executes this command as part of the lesson workflow.
- `if not ok:` — Executes this command as part of the lesson workflow.
- `break` — Executes this command as part of the lesson workflow.
- `if i % 30 == 0:` — Executes this command as part of the lesson workflow.
- `print('frame_idx', i, 't', time.time() - start, 'shape', frame.shape)` — Executes this command as part of the lesson workflow.
- `cap.release()` — Executes this command as part of the lesson workflow.
- `PY` — Ends the inline Python script block.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
python - << 'PY'
import cv2, time
cap = cv2.VideoCapture(0)
assert cap.isOpened(), 'Camera not available'
start = time.time()
for i in range(600):  # ~20s at ~30 FPS
	ok, frame = cap.read()
	if not ok:
		break
	if i % 30 == 0:
		print('frame_idx', i, 't', time.time() - start, 'shape', frame.shape)
cap.release()
PY
```

Terminal B (walk during streaming):

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `g1-auto`.
- Working directory: `/home/ubuntu/VLA/unitree-g1-autonomous` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate g1-auto` — Activates the `g1-auto` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unitree-g1-autonomous` — Changes into `/home/ubuntu/VLA/unitree-g1-autonomous` so relative paths/scripts run from the correct project.
- `python - << 'PY'` — Starts an inline Python script (heredoc) directly in the current shell.
- `import time` — Imports Python modules needed by the inline script.
- `from robot_control import RobotController` — Imports a specific Python symbol used by the inline script.
- `controller = RobotController(simulation_mode=False)` — Executes this command as part of the lesson workflow.
- `assert controller.initialize(), 'Failed to initialize robot controller'` — Checks a required condition and stops if it is not met.
- `controller.velocity_move(0.2, 0.0, 0.0)` — Calls a robot control API method for movement, state update, stop, or shutdown.
- `time.sleep(20.0)` — Pauses execution to maintain the intended timing profile.
- `controller.stop_move()` — Calls a robot control API method for movement, state update, stop, or shutdown.
- `controller.shutdown()` — Calls a robot control API method for movement, state update, stop, or shutdown.
- `PY` — Ends the inline Python script block.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate g1-auto
cd /home/ubuntu/VLA/unitree-g1-autonomous
python - << 'PY'
import time
from robot_control import RobotController

controller = RobotController(simulation_mode=False)
assert controller.initialize(), 'Failed to initialize robot controller'
controller.velocity_move(0.2, 0.0, 0.0)
time.sleep(20.0)
controller.stop_move()
controller.shutdown()
PY
```

### Metrics

- Frame latency: average and p95 capture-to-process delay.
- Motion stability: speed variance, stop jitter, visible gait irregularities.

### Why it matters

Shows whether perception load degrades locomotion quality.

---

## Pass/Fail Guidance

- Pass if errors are consistent and below your team threshold.
- Repeat trials if variance is high.
- Use this module as baseline reference for Modules 2 to 5.

## Immediate Stop Conditions

- Unexpected foot slip, stumble, or rapid oscillation.
- Motor temperature warning or unstable IMU orientation.
- Loss of operator line-of-sight or people entering safety zone.
