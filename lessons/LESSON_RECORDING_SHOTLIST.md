# Lesson Recording Shot List (G1 + Computer)

Use this as your filming checklist for each lesson.

## Standard Capture Setup (Use for all lessons)

- **Camera A (wide, tripod):** Full body of G1 + path/environment.
- **Camera B (close/mid):** Side angle focused on feet/turning/obstacle clearance.
- **Screen capture:** Terminal + logs + model output window.
- **Audio:** Narrate command, expected behavior, and pass/fail call.
- **Slate at start:** “Module X Lesson Y.Z, Trial N, Date, Environment”.

## Module 1 — Baseline Benchmarks

### 01 Install + Setup
- **Record on computer:** environment activation, dependency checks, any successful import output.
- **Record on G1:** boot to stand, mode switch, emergency stop location demo.
- **Suggested clip:** 10–20 sec “preflight ritual” sequence used before every trial.

### 02 Demonstrations (overview)
- **Record on computer:** open lesson file + metrics template/log file.
- **Record on G1:** one montage clip (straight walk, turn, obstacle, endurance).
- **Suggested clip:** explain what baseline means and what metrics will be reused later.

### 1.1 Linear Accuracy Test
- **G1 footage:** front and side views from start line to 3 m stop.
- **Computer footage:** run command + printed final state.
- **Record this:** tape measure check of final stop error and heading drift callout.

### 1.2 Square Path Test
- **G1 footage:** overhead-ish wide shot showing full square loop.
- **Computer footage:** command run and trial ID logging.
- **Record this:** return-to-start point comparison (loop closure error).

### 1.3 Ramp Incline Test
- **G1 footage:** side profile on ascent and descent.
- **Computer footage:** command launch + stop condition monitoring.
- **Record this:** close-up of foot placement near ramp transitions.

### 1.4 Obstacle Sidestep Test
- **G1 footage:** front angle for approach, side angle for sidestep clearance.
- **Computer footage:** command launch + note of obstacle position.
- **Record this:** minimum obstacle clearance with ruler/tape visual.

### 1.5 Endurance Walk Test
- **G1 footage:** time-lapse style wide shot + short close-up inserts.
- **Computer footage:** start command, midpoint stop/restart, end status.
- **Record this:** timestamp overlays at 0, 5, and 10 minutes.

## Module 2 — Vision Autonomy

### 01 Install
- **Record on computer:** API/env setup, launch command success, camera test check.
- **Record on G1:** camera alignment and lighting condition setup.
- **Suggested clip:** quick “known good” simulation run before hardware run.

### 02 Demonstrations (overview)
- **Record on computer:** perception loop logs and action outputs.
- **Record on G1:** obstacle/human/doorway montage.
- **Suggested clip:** explain safety gate behavior before each dynamic trial.

### 2.1 Obstacle Gap Navigation
- **G1 footage:** wide front shot through chair gap + side clearance shot.
- **Computer footage:** live log stream to `.log` file.
- **Record this:** frame where robot enters gap and lateral drift measurement.

### 2.2 Corridor Centering
- **G1 footage:** rear follow shot down corridor centerline.
- **Computer footage:** command run + drift notes.
- **Record this:** centerline markers at start/mid/end with deviation callouts.

### 2.3 Human Detection and Approach
- **G1 footage:** person + robot in same frame from side/front.
- **Computer footage:** detection output and approach decision logs.
- **Record this:** final stand-off distance check at stop.

### 2.4 Dynamic Obstacle Halt
- **G1 footage:** crossing person and robot braking response in one wide shot.
- **Computer footage:** timestamped stop decision in logs.
- **Record this:** crossing-to-stop latency (announce stopwatch result).

### 2.5 Doorway Identification
- **G1 footage:** approach to doorway with frame edges visible.
- **Computer footage:** logs showing doorway decision.
- **Record this:** alignment quality at threshold (left/right margin).

## Module 3 — UniFoLM-VLA

### 01 Install
- **Record on computer:** import checks, flash-attn check, CUDA check, checkpoint paths.
- **Record on G1:** optional short idle shot only (mostly computer lesson).
- **Suggested clip:** show server start and “ready” terminal state.

### 02 Demonstrations (overview)
- **Record on computer:** server terminal + client terminal side-by-side.
- **Record on G1:** one clip each of direct, visual, multi-step behavior.
- **Suggested clip:** explain server/client loop and action horizon in plain language.

### 3.1 Direct Command Execution
- **G1 footage:** side shot of 2 m forward and stop.
- **Computer footage:** exact language instruction and client output directory.
- **Record this:** compare commanded distance vs measured final distance.

### 3.2 Visual Target Alignment
- **G1 footage:** target object and robot heading adjustment in same frame.
- **Computer footage:** instruction line + run output.
- **Record this:** final heading alignment to red cube.

### 3.3 Multi-Step Instruction
- **G1 footage:** L-path with visible turn marker.
- **Computer footage:** multi-step instruction string and result logs.
- **Record this:** whether each phase (forward, turn, stop) is completed in order.

### 3.4 Conditional Behavior
- **G1 footage:** two trials back-to-back (obstacle absent vs present).
- **Computer footage:** same instruction used in both trials.
- **Record this:** branch difference proof (no obstacle = no turn, obstacle = turn).

### 3.5 Landmark Navigation
- **G1 footage:** approach toward table from fixed start point.
- **Computer footage:** run command and output folder.
- **Record this:** final distance to landmark and trajectory smoothness.

## Module 4 — UniFoLM World-Model-Action

### 01 Install
- **Record on computer:** dependency/import checks + server startup command.
- **Record on G1:** brief ready-state shot.
- **Suggested clip:** show checkpoint location + successful server boot line.

### 02 Demonstrations (overview)
- **Record on computer:** world-model server output + client outputs.
- **Record on G1:** montage of obstacle prediction, disturbance recovery, terrain adaptation.
- **Suggested clip:** explain predictive vs reactive behavior.

### 4.1 Predictive Path Adjustment
- **G1 footage:** early arc around static obstacle from top-corner wide shot.
- **Computer footage:** instruction and run logs.
- **Record this:** first moment of path deviation (how early avoidance starts).

### 4.2 Moving Obstacle Forecasting
- **G1 footage:** human crossing with robot waiting then resuming.
- **Computer footage:** command logs and timing notes.
- **Record this:** safe-gap decision timing and restart smoothness.

### 4.3 Disturbance Recovery
- **G1 footage:** close side view during controlled push and recovery.
- **Computer footage:** run logs + verbal marker when push is applied.
- **Record this:** time from disturbance to stable gait recovery.

### 4.4 Terrain Adaptation
- **G1 footage:** full lane showing foam/hard transitions.
- **Computer footage:** same command across repeated trials.
- **Record this:** foot placement consistency at each transition.

## Module 5 — UniAct Motion Streaming

### 01 Install
- **Record on computer:** server start, model load success, client readiness.
- **Record on G1:** safe idle posture and operator station.
- **Suggested clip:** two-terminal setup (server + client) with narration.

### 02 Demonstrations (overview)
- **Record on computer:** `text.jsonl` edits and client runs.
- **Record on G1:** montage of continuous transitions and gesture clip.
- **Suggested clip:** explain why frame-indexed text timing matters.

### 5.1 Continuous Object Approach
- **G1 footage:** smooth approach to green object from side/front.
- **Computer footage:** `text.jsonl` with single instruction + client run.
- **Record this:** continuity of motion and final stop zone.

### 5.2 Real-Time Speed Modulation
- **G1 footage:** one continuous take showing speed-up then slow-down.
- **Computer footage:** frame-indexed instruction file and run command.
- **Record this:** transitions at frame ~150 and ~300.

### 5.3 Gesture Reproduction
- **G1 footage:** stationary upper-body shot focused on right arm.
- **Computer footage:** gesture instruction line and run output.
- **Record this:** gesture completeness and smoothness.

### 5.4 Continuous Heading Correction
- **G1 footage:** off-center target with visible heading reference tape.
- **Computer footage:** instruction + run output.
- **Record this:** no stop-rotate; continuous correction path.

### 5.5 Adaptive Gait Length
- **G1 footage:** baseline walk then larger-step walk from same angle.
- **Computer footage:** instruction change and run logs.
- **Record this:** step-length change vs stability tradeoff.

## Suggested Deliverables Per Lesson

- **Clip 1 (10–20s):** setup + command execution context.
- **Clip 2 (20–60s):** full behavior run (no cuts).
- **Clip 3 (10–20s):** metric readout + verbal pass/fail.
- **Screenshot:** terminal output or log snippet proving run completion.
