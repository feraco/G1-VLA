# Module 1 — Visual Demo Run Plan (Camera + On-Screen AI Overlay)

## Goal
Run repeatable, visually pleasing simulation-style demos with live camera preview and terminal output.

## Prerequisites
- Camera connected and visible as `/dev/video0` (or update index).
- Conda env `g1-auto` available.
- Script available: `unitree-g1-autonomous/demo_visual_test.py`.
- (Optional) Gemini API key with available quota.

## Demo Modes

### Start iPhone camera stream (Iriun)
```bash
bash /home/ubuntu/VLA/scripts/run_iriun_clean.sh
```

### Mode A — Gemini Live (best when quota available)
```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2
```

### Mode B — Local Mock Overlay (fallback when quota is exhausted)
```bash
conda run -n g1-auto python /home/ubuntu/VLA/unitree-g1-autonomous/demo_visual_test.py \
  --camera-index 2 --query-interval 1.2 --no-record --allow-mock
```

## Recording Workflow (External Recorder)
Use your preferred screen recorder while the preview window is open.

Suggested order per take:
1. Start screen recorder.
2. Start terminal command (Mode A or B).
3. Show camera with clear foreground/background contrast.
4. Move objects/person into frame to trigger changing decisions.
5. Stop with `q` or `Esc`.
6. Stop screen recorder and label clip.

## Suggested Demo Set (5 clips)
1. **Idle scene** (10–15s): static room, overlay visible.
2. **Obstacle introduced** (15–20s): object enters center frame.
3. **Human in frame** (15–20s): person crosses in front.
4. **Lighting change** (10–15s): dim/bright transition.
5. **Cluttered scene** (15–20s): multiple objects at varying depth.

## Operational Notes
- If API returns `429 quota exceeded`, switch to Mode B immediately.
- For stable live demos, keep `--query-interval` at `5.0` to `8.0` seconds in Gemini mode.
- Camera selection: iPhone Iriun stream is currently index `2` (`/dev/video2`).
- Quick OpenCV sanity check in the same env:
	```bash
	conda run -n g1-auto python -c "import cv2; print(cv2.__version__)"
	```

## Stop / Cleanup
```bash
pkill -f 'demo_visual_test.py' || true
```
