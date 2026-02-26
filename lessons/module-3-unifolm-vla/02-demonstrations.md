# Module 3 Demonstrations — UniFoLM-VLA

Repository: https://github.com/unitreerobotics/unifolm-vla

## Dedicated Lesson Files

- [Module 3 Lesson 3.1](3.1.md)
- [Module 3 Lesson 3.2](3.2.md)
- [Module 3 Lesson 3.3](3.3.md)
- [Module 3 Lesson 3.4](3.4.md)
- [Module 3 Lesson 3.5](3.5.md)

## Typical Runtime Path

1. Start UniFoLM-VLA inference server.
2. Feed robot observations and language instruction.
3. Receive generated action policy output.
4. Execute and evaluate metrics.

## How This Works (Operator View)

- UniFoLM-VLA server converts language + camera/state observations into action chunks.
- The robot client sends observations every cycle and receives predicted future actions.
- The client executes a subset of those actions each cycle for smooth closed-loop behavior.

## G1 Operational Setup (All Module 3 demos)

1. Put G1 in standing then walking-capable mode.
2. Verify camera stream and proprioception are both available to client.
3. Ensure model server terminal and client terminal clocks are roughly synchronized for latency analysis.
4. Keep one safety spotter in robot vicinity and one operator at terminal.

## Server Launch (example)

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `unifolm-vla`.
- Working directory: `/home/ubuntu/VLA/unifolm-vla` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate unifolm-vla` — Activates the `unifolm-vla` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unifolm-vla` — Changes into `/home/ubuntu/VLA/unifolm-vla` so relative paths/scripts run from the correct project.
- `python deployment/model_server/run_real_eval_server.py \` — Runs the Python entrypoint/script for this lesson in the active environment.
- `--ckpt_path /home/ubuntu/VLA/models/unifolm-vla/Unifolm-VLA-Base/checkpoints/pytorch_model.pt \` — Executes this command as part of the lesson workflow.
- `--port 8000 \` — Executes this command as part of the lesson workflow.
- `--unnorm_key g1_stack_block \` — Executes this command as part of the lesson workflow.
- `--vlm_pretrained_path /home/ubuntu/VLA/models/unifolm-vla/Unifolm-VLM-Base` — Executes this command as part of the lesson workflow.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-vla
cd /home/ubuntu/VLA/unifolm-vla
python deployment/model_server/run_real_eval_server.py \
	--ckpt_path /home/ubuntu/VLA/models/unifolm-vla/Unifolm-VLA-Base/checkpoints/pytorch_model.pt \
	--port 8000 \
	--unnorm_key g1_stack_block \
	--vlm_pretrained_path /home/ubuntu/VLA/models/unifolm-vla/Unifolm-VLM-Base
```

Terminal B (shared client command template used for each demo):

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `unifolm-wma`.
- Working directory: `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate unifolm-wma` — Activates the `unifolm-wma` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` — Changes into `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` so relative paths/scripts run from the correct project.
- `python scripts/robot_client.py \` — Runs the Python entrypoint/script for this lesson in the active environment.
- `--robot_type g1_dex1 \` — Executes this command as part of the lesson workflow.
- `--action_horizon 16 \` — Executes this command as part of the lesson workflow.
- `--exe_steps 16 \` — Executes this command as part of the lesson workflow.
- `--observation_horizon 2 \` — Executes this command as part of the lesson workflow.
- `--language_instruction "<SET_PER_DEMO>" \` — Executes this command as part of the lesson workflow.
- `--num_rollouts_planned 1 \` — Executes this command as part of the lesson workflow.
- `--output_dir /home/ubuntu/VLA/logs/module3 \` — Executes this command as part of the lesson workflow.
- `--control_freq 15` — Executes this command as part of the lesson workflow.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy
python scripts/robot_client.py \
	--robot_type g1_dex1 \
	--action_horizon 16 \
	--exe_steps 16 \
	--observation_horizon 2 \
	--language_instruction "<SET_PER_DEMO>" \
	--num_rollouts_planned 1 \
	--output_dir /home/ubuntu/VLA/logs/module3 \
	--control_freq 15
```

Create log directory first:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `mkdir -p /home/ubuntu/VLA/logs/module3` — Creates `/home/ubuntu/VLA/logs/module3` if needed (safe to run repeatedly) for logs/output.

```bash
mkdir -p /home/ubuntu/VLA/logs/module3
```

---

## 3.1 Direct Command Execution

Instruction: Walk forward 2 meters and stop.

Metrics:

- Distance error.
- Execution latency.

Environment setup:

- Straight 3 m lane with tape marks at 1 m, 2 m, and 3 m.
- Start from full stop and neutral heading.

Exact client command:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `unifolm-wma`.
- Working directory: `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate unifolm-wma` — Activates the `unifolm-wma` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` — Changes into `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` so relative paths/scripts run from the correct project.
- `python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Walk forward 2 meters and stop." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module3/3_1 --control_freq 15` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy
python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Walk forward 2 meters and stop." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module3/3_1 --control_freq 15
```

---

## 3.2 Visual Target Alignment

Setup: red cube at 3 meters.

Instruction: Turn toward the red cube.

Metrics:

- Object centering precision.

Environment setup:

- Place red cube at eye-level visibility, ~3 m ahead.
- Keep background low-clutter to reduce distractors.
- Record before/after heading using floor heading markers.

Exact client command:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `unifolm-wma`.
- Working directory: `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate unifolm-wma` — Activates the `unifolm-wma` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` — Changes into `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` so relative paths/scripts run from the correct project.
- `python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Turn toward the red cube." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module3/3_2 --control_freq 15` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy
python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Turn toward the red cube." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module3/3_2 --control_freq 15
```

---

## 3.3 Multi-Step Instruction

Instruction: Walk forward 2 meters, turn left, then stop.

Metrics:

- Combined trajectory accuracy.

Environment setup:

- L-shaped taped path: 2 m forward then left segment.
- Use corner marker at turn point for consistent timing.

Exact client command:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `unifolm-wma`.
- Working directory: `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate unifolm-wma` — Activates the `unifolm-wma` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` — Changes into `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` so relative paths/scripts run from the correct project.
- `python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Walk forward 2 meters, turn left, then stop." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module3/3_3 --control_freq 15` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy
python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Walk forward 2 meters, turn left, then stop." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module3/3_3 --control_freq 15
```

---

## 3.4 Conditional Behavior

Instruction: If obstacle ahead, turn right.

Metrics:

- Correct conditional branching.

Environment setup:

- Place movable obstacle in front path for obstacle-present trials.
- Run paired trials: obstacle absent vs obstacle present.
- Keep obstacle position fixed for repeatability.

Exact client command:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `unifolm-wma`.
- Working directory: `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate unifolm-wma` — Activates the `unifolm-wma` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` — Changes into `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` so relative paths/scripts run from the correct project.
- `python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "If obstacle ahead, turn right." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module3/3_4 --control_freq 15` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy
python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "If obstacle ahead, turn right." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module3/3_4 --control_freq 15
```

---

## 3.5 Landmark Navigation

Instruction: Walk toward the table.

Metrics:

- Goal approach accuracy.

Environment setup:

- Use one clearly visible table as landmark.
- Measure initial distance and final stopping distance.
- Keep other furniture out of direct path.

Exact client command:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `unifolm-wma`.
- Working directory: `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate unifolm-wma` — Activates the `unifolm-wma` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` — Changes into `/home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy` so relative paths/scripts run from the correct project.
- `python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Walk toward the table." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module3/3_5 --control_freq 15` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy
python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Walk toward the table." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module3/3_5 --control_freq 15
```

## What to Explain During Teaching

- Language parsing to actionable policy.
- Observation-action loop latency effects.
- Failure modes: ambiguous instructions, occluded targets.
