# Module 5 Demonstrations — UniAct Continuous Motion Streaming

Repository: https://github.com/jnnan/uniact-code

## Dedicated Lesson Files

- [Module 5 Lesson 5.1](5.1.md)
- [Module 5 Lesson 5.2](5.2.md)
- [Module 5 Lesson 5.3](5.3.md)
- [Module 5 Lesson 5.4](5.4.md)
- [Module 5 Lesson 5.5](5.5.md)

## Runtime Pipeline

1. Start server.py for motion generation.
2. Start proxy/client pipeline.
3. Send text instructions.
4. Observe continuous motion transitions.

## How This Works (Operator View)

- `server.py` generates motion tokens conditioned on language and history.
- `robot_client.py` maintains a buffered stream and executes continuous motion chunks.
- Instruction timing in `text.jsonl` controls when behavior transitions happen.

## G1 Operational Setup (All Module 5 demos)

1. Put G1 in stable stand, then walking-capable mode.
2. Verify server is loaded with valid model and decoder paths before starting client.
3. Keep 3 m clear forward lane and side safety margin.
4. Use one operator for commands and one safety spotter near robot.

## Basic Launch

Terminal A:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `uniact`.
- Working directory: `/home/ubuntu/VLA/uniact-code` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate uniact` — Activates the `uniact` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/uniact-code` — Changes into `/home/ubuntu/VLA/uniact-code` so relative paths/scripts run from the correct project.
- `python server.py` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate uniact
cd /home/ubuntu/VLA/uniact-code
python server.py
```

Terminal B:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `uniact`.
- Working directory: `/home/ubuntu/VLA/uniact-code` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate uniact` — Activates the `uniact` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/uniact-code` — Changes into `/home/ubuntu/VLA/uniact-code` so relative paths/scripts run from the correct project.
- `python robot_client.py --use_commandline` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate uniact
cd /home/ubuntu/VLA/uniact-code
python robot_client.py --use_commandline
```

Create log directory first:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `mkdir -p /home/ubuntu/VLA/logs/module5` — Creates `/home/ubuntu/VLA/logs/module5` if needed (safe to run repeatedly) for logs/output.

```bash
mkdir -p /home/ubuntu/VLA/logs/module5
```

---

## 5.1 Continuous Object Approach

Instruction: Walk to the green object.

Metrics:

- Step smoothness.
- Motion continuity.

Environment setup:

- Place green object at known distance (2.5 m to 3 m).
- Keep path unobstructed and object clearly visible.
- Mark stop band around object for consistency.

Exact commands:

Terminal A:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `uniact`.
- Working directory: `/home/ubuntu/VLA/uniact-code` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate uniact` — Activates the `uniact` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/uniact-code` — Changes into `/home/ubuntu/VLA/uniact-code` so relative paths/scripts run from the correct project.
- `python server.py` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate uniact
cd /home/ubuntu/VLA/uniact-code
python server.py
```

Terminal B:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `uniact`.
- Working directory: `/home/ubuntu/VLA/uniact-code` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate uniact` — Activates the `uniact` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/uniact-code` — Changes into `/home/ubuntu/VLA/uniact-code` so relative paths/scripts run from the correct project.
- `cat > text.jsonl << 'EOF'` — Begins writing a file from inline text (heredoc), usually lesson instructions.
- `{"frame": 0, "text": "walk to the green object"}` — Executes this command as part of the lesson workflow.
- `EOF` — Ends the inline file-write block.
- `python robot_client.py --use_text_file` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate uniact
cd /home/ubuntu/VLA/uniact-code
cat > text.jsonl << 'EOF'
{"frame": 0, "text": "walk to the green object"}
EOF
python robot_client.py --use_text_file
```

---

## 5.2 Real-Time Speed Modulation

Instruction sequence: walk, then faster, then slower.

Metrics:

- Acceleration smoothness.
- Stability during transition.

Environment setup:

- Straight lane with no turns.
- Use same initial stance and heading every trial.
- Keep transitions long enough to observe acceleration profile.

Exact commands (Terminal B while server is running):

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `uniact`.
- Working directory: `/home/ubuntu/VLA/uniact-code` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate uniact` — Activates the `uniact` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/uniact-code` — Changes into `/home/ubuntu/VLA/uniact-code` so relative paths/scripts run from the correct project.
- `cat > text.jsonl << 'EOF'` — Begins writing a file from inline text (heredoc), usually lesson instructions.
- `{"frame": 0, "text": "walk forward"}` — Executes this command as part of the lesson workflow.
- `{"frame": 150, "text": "walk faster"}` — Executes this command as part of the lesson workflow.
- `{"frame": 300, "text": "walk slower"}` — Executes this command as part of the lesson workflow.
- `EOF` — Ends the inline file-write block.
- `python robot_client.py --use_text_file` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate uniact
cd /home/ubuntu/VLA/uniact-code
cat > text.jsonl << 'EOF'
{"frame": 0, "text": "walk forward"}
{"frame": 150, "text": "walk faster"}
{"frame": 300, "text": "walk slower"}
EOF
python robot_client.py --use_text_file
```

---

## 5.3 Gesture Reproduction

Instruction: Wave right hand.

Metrics:

- Joint trajectory fluidity.
- Motion timing accuracy.

Environment setup:

- Keep robot stationary in place, clear arm workspace around torso.
- Ensure no nearby objects can be struck during arm motion.
- Record side-view video for joint smoothness review.

Exact commands (Terminal B while server is running):

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `uniact`.
- Working directory: `/home/ubuntu/VLA/uniact-code` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate uniact` — Activates the `uniact` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/uniact-code` — Changes into `/home/ubuntu/VLA/uniact-code` so relative paths/scripts run from the correct project.
- `cat > text.jsonl << 'EOF'` — Begins writing a file from inline text (heredoc), usually lesson instructions.
- `{"frame": 0, "text": "wave right hand"}` — Executes this command as part of the lesson workflow.
- `EOF` — Ends the inline file-write block.
- `python robot_client.py --use_text_file` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate uniact
cd /home/ubuntu/VLA/uniact-code
cat > text.jsonl << 'EOF'
{"frame": 0, "text": "wave right hand"}
EOF
python robot_client.py --use_text_file
```

---

## 5.4 Continuous Heading Correction

Task: walk toward off-center target without stop-and-rotate.

Metrics:

- Angular correction smoothness.

Environment setup:

- Place target off-center by known angle (e.g., 20 to 30 degrees).
- Use floor tape showing initial and target heading lines.
- Maintain constant target position across trials.

Exact commands (Terminal B while server is running):

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `uniact`.
- Working directory: `/home/ubuntu/VLA/uniact-code` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate uniact` — Activates the `uniact` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/uniact-code` — Changes into `/home/ubuntu/VLA/uniact-code` so relative paths/scripts run from the correct project.
- `cat > text.jsonl << 'EOF'` — Begins writing a file from inline text (heredoc), usually lesson instructions.
- `{"frame": 0, "text": "walk toward the off-center target without stopping"}` — Executes this command as part of the lesson workflow.
- `EOF` — Ends the inline file-write block.
- `python robot_client.py --use_text_file` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate uniact
cd /home/ubuntu/VLA/uniact-code
cat > text.jsonl << 'EOF'
{"frame": 0, "text": "walk toward the off-center target without stopping"}
EOF
python robot_client.py --use_text_file
```

---

## 5.5 Adaptive Gait Length

Instruction: Take larger steps.

Metrics:

- Step length scaling.
- Balance preservation.

Environment setup:

- Straight lane with step markers on floor for visual validation.
- Start from neutral walk command baseline, then increase step length.
- Keep speed constraints conservative on first trial.

Exact commands (Terminal B while server is running):

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `uniact`.
- Working directory: `/home/ubuntu/VLA/uniact-code` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate uniact` — Activates the `uniact` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/uniact-code` — Changes into `/home/ubuntu/VLA/uniact-code` so relative paths/scripts run from the correct project.
- `cat > text.jsonl << 'EOF'` — Begins writing a file from inline text (heredoc), usually lesson instructions.
- `{"frame": 0, "text": "take larger steps"}` — Executes this command as part of the lesson workflow.
- `EOF` — Ends the inline file-write block.
- `python robot_client.py --use_text_file` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate uniact
cd /home/ubuntu/VLA/uniact-code
cat > text.jsonl << 'EOF'
{"frame": 0, "text": "take larger steps"}
EOF
python robot_client.py --use_text_file
```

## What to Explain During Teaching

- Token buffering and continuity trade-offs.
- Why keep_tokens settings influence smooth transitions.
- Latency vs quality tuning in streaming motion generation.

## Immediate Stop Conditions

- Sudden jerk at instruction transition boundaries.
- Loss of balance during enlarged step commands.
- Queue starvation causing abrupt motion discontinuity.
