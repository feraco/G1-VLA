# Module 4 Demonstrations — UniFoLM-World-Model-Action

Repository: https://github.com/unitreerobotics/unifolm-world-model-action

## Dedicated Lesson Files

- [Module 4 Lesson 4.1](4.1.md)
- [Module 4 Lesson 4.2](4.2.md)
- [Module 4 Lesson 4.3](4.3.md)
- [Module 4 Lesson 4.4](4.4.md)

## Runtime Modes

- Decision-making mode (real-robot deployment pipeline)
- Interactive simulation mode (world-model rollout)

## How This Works (Operator View)

- World model predicts short-horizon future interaction outcomes.
- Action head chooses controls using predicted future context, not only current frame.
- Client executes policy chunks and re-queries repeatedly to adapt online.

## G1 Operational Setup (All Module 4 demos)

1. Start G1 in stable stand, then enable walking-capable mode.
2. Confirm server is running and client can connect before movement.
3. Keep environment controlled and repeatable across trials.
4. Assign operator + safety spotter; stop immediately if instability appears.

## Start Server (decision-making mode)

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: `unifolm-wma`.
- Working directory: `/home/ubuntu/VLA/unifolm-world-model-action` (the `cd` command in the block sets this).
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `source /home/ubuntu/miniconda3/etc/profile.d/conda.sh` — Loads Conda shell integration so `conda activate` works in this terminal.
- `conda activate unifolm-wma` — Activates the `unifolm-wma` Conda environment with the required dependencies.
- `cd /home/ubuntu/VLA/unifolm-world-model-action` — Changes into `/home/ubuntu/VLA/unifolm-world-model-action` so relative paths/scripts run from the correct project.
- `CUDA_VISIBLE_DEVICES=0 python3 scripts/evaluation/real_eval_server.py \` — Sets GPU visibility for this process and then launches the command that follows.
- `--seed 123 \` — Executes this command as part of the lesson workflow.
- `--ckpt_path /home/ubuntu/VLA/models/unifolm-wma/checkpoint.ckpt \` — Executes this command as part of the lesson workflow.
- `--config configs/inference/world_model_decision_making.yaml \` — Executes this command as part of the lesson workflow.
- `--savedir /home/ubuntu/VLA/logs/module4/server/videos \` — Executes this command as part of the lesson workflow.
- `--bs 1 --height 320 --width 512 \` — Executes this command as part of the lesson workflow.
- `--unconditional_guidance_scale 1.0 \` — Executes this command as part of the lesson workflow.
- `--ddim_steps 16 \` — Executes this command as part of the lesson workflow.
- `--ddim_eta 1.0 \` — Executes this command as part of the lesson workflow.
- `--video_length 16 \` — Executes this command as part of the lesson workflow.
- `--frame_stride 2 \` — Executes this command as part of the lesson workflow.
- `--timestep_spacing uniform_trailing \` — Executes this command as part of the lesson workflow.
- `--guidance_rescale 0.7 \` — Executes this command as part of the lesson workflow.
- `--perframe_ae` — Executes this command as part of the lesson workflow.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action
CUDA_VISIBLE_DEVICES=0 python3 scripts/evaluation/real_eval_server.py \
	--seed 123 \
	--ckpt_path /home/ubuntu/VLA/models/unifolm-wma/checkpoint.ckpt \
	--config configs/inference/world_model_decision_making.yaml \
	--savedir /home/ubuntu/VLA/logs/module4/server/videos \
	--bs 1 --height 320 --width 512 \
	--unconditional_guidance_scale 1.0 \
	--ddim_steps 16 \
	--ddim_eta 1.0 \
	--video_length 16 \
	--frame_stride 2 \
	--timestep_spacing uniform_trailing \
	--guidance_rescale 0.7 \
	--perframe_ae
```

## Start Interactive Simulation Mode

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

Create log directory first:

### Where to run
- Terminal: regular shell terminal on the Ubuntu host machine.
- Conda environment: use the environment specified in this lesson/module.
- Working directory: from the current lesson repo root unless changed in the block.
- Execution order: run lines top-to-bottom exactly as shown.

### What each command does
- `mkdir -p /home/ubuntu/VLA/logs/module4` — Creates `/home/ubuntu/VLA/logs/module4` if needed (safe to run repeatedly) for logs/output.

```bash
mkdir -p /home/ubuntu/VLA/logs/module4
```

---

## 4.1 Predictive Path Adjustment

Setup: static obstacle ahead.

Task: curve around obstacle before close proximity.

Metrics:

- Collision avoidance margin.
- Early path correction distance.

Environment setup:

- Place one static obstacle centered on initial path.
- Mark expected avoidance entry/exit points on floor.
- Start from identical distance each trial.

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
- `python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Static obstacle ahead: curve around it early and continue." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module4/4_1 --control_freq 15` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy
python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Static obstacle ahead: curve around it early and continue." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module4/4_1 --control_freq 15
```

---

## 4.2 Moving Obstacle Forecasting

Setup: person moving laterally across path.

Task: wait for safe crossing window.

Metrics:

- Timing accuracy.
- Collision avoidance success.

Environment setup:

- Human crosses laterally at fixed crossing line and pace.
- Use metronome/timer to trigger crossing timing consistently.
- Keep backup clearance corridor clear for emergency stop.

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
- `python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "A person is crossing from left to right. Wait for a safe gap, then continue." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module4/4_2 --control_freq 15` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy
python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "A person is crossing from left to right. Wait for a safe gap, then continue." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module4/4_2 --control_freq 15
```

---

## 4.3 Disturbance Recovery

Task: apply light push during locomotion.

Metrics:

- Time to regain stable gait.
- Step correction magnitude.

Environment setup:

- Apply only controlled light push at torso side, same direction each trial.
- Use same gait phase timing (e.g., 2nd second of forward walk).
- Safety spotter remains within immediate assist distance.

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
- `python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Walk forward steadily and recover balance after disturbance." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module4/4_3 --control_freq 15` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy
python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Walk forward steadily and recover balance after disturbance." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module4/4_3 --control_freq 15
```

---

## 4.4 Terrain Adaptation

Setup: mixed foam + hard floor.

Task: maintain stable gait.

Metrics:

- Center-of-mass stability.
- Foot placement variance.

Environment setup:

- Build lane with alternating foam and hard surface sections.
- Tape boundaries of each surface transition.
- Keep lighting constant to avoid perception confounds.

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
- `python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Walk across mixed foam and hard floor while maintaining stable gait." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module4/4_4 --control_freq 15` — Runs the Python entrypoint/script for this lesson in the active environment.

```bash
source /home/ubuntu/miniconda3/etc/profile.d/conda.sh
conda activate unifolm-wma
cd /home/ubuntu/VLA/unifolm-world-model-action/unitree_deploy
python scripts/robot_client.py --robot_type g1_dex1 --action_horizon 16 --exe_steps 16 --observation_horizon 2 --language_instruction "Walk across mixed foam and hard floor while maintaining stable gait." --num_rollouts_planned 1 --output_dir /home/ubuntu/VLA/logs/module4/4_4 --control_freq 15
```

## What to Explain During Teaching

- How future-state prediction changes immediate action decisions.
- Why world-model confidence matters for safety margins.
- Difference between reactive control and predictive control.

## Immediate Stop Conditions

- Prediction-policy mismatch causing oscillatory commands.
- Missed foot placement at terrain transition.
- Any near-collision with moving obstacle subject.
