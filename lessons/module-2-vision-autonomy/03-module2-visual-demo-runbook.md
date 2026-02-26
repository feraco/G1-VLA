# Module 2 — Visual Demo Runbook (Webcam Live, Sim-Style)

## Goal
Demonstrate Module 2 reactive visual autonomy behaviors with live webcam overlay and terminal decision output.

## Start iPhone camera stream (Iriun)
```bash
bash /home/ubuntu/VLA/scripts/run_iriun_clean.sh
```

## Primary live command (Gemini)
```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 35
```

## Fallback live command (local detector if Gemini quota is blocked)
```bash
/home/ubuntu/miniconda3/envs/g1-auto/bin/python /home/ubuntu/VLA/unitree-g1-autonomous/demo_visual_test.py \
  --camera-index 2 --query-interval 1.2 --no-record --allow-mock --duration 35
```

## Recording routine (same for all scenarios)
1. Start screen recording.
2. Place scene setup for the scenario.
3. Run command (Gemini; fallback if 429 quota error).
4. Perform the timed cue (person/object/doorway movement).
5. Stop demo with `q` or `Esc`.
6. Save clip as `M2_{scenario}.mp4`.

---

## 2.1 Visual Demo — Obstacle Gap Navigation
- Scene: two chairs with a clear middle gap.
- Cue plan:
  - 0–8s: static gap view.
  - 8–20s: move camera slightly toward gap centerline.
  - 20–35s: hold center and show stability.
- What to show: stable centering decisions, no unsafe drift.

Run:
```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 35
```

## 2.2 Visual Demo — Corridor Centering
- Scene: narrow corridor-like framing (walls/furniture edges visible).
- Cue plan:
  - 0–10s: centered viewpoint.
  - 10–25s: slight left/right offset introduced.
  - 25–35s: re-center to midpoint.
- What to show: correction behavior and stable final action.

Run:
```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 35
```

## 2.3 Visual Demo — Human Detection and Approach Proxy
- Scene: one person standing ~3–4 m in front of camera.
- Cue plan:
  - 0–10s: person out of frame.
  - 10–25s: person enters and stays in center.
  - 25–35s: person steps slightly closer.
- What to show: `PERSON DETECTED`, people count increase, stop/avoid style decisions.

Run:
```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 35
```

## 2.4 Visual Demo — Dynamic Obstacle Halt Proxy
- Scene: clear path with cross-traffic lane in front of camera.
- Cue plan:
  - 0–12s: clear scene.
  - 12–22s: person crosses frame left-to-right.
  - 22–35s: path clears again.
- What to show: rapid safety-style transition during crossing event.

Run:
```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 35
```

## 2.5 Visual Demo — Doorway Identification Proxy
- Scene: open doorway clearly visible at center or slight offset.
- Cue plan:
  - 0–10s: doorway centered.
  - 10–24s: partial obstruction added near doorway edge.
  - 24–35s: obstruction removed.
- What to show: alignment-related reasoning shifts with doorway visibility changes.

Run:
```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 35
```

---

## Quick operator checks
- If Gemini is active, watch for `gemini_action` lines in terminal.
- If Gemini is blocked, watch `gemini_error=429` and continue with fallback behavior.
- Ensure overlay shows `FINAL ACTION`, `GEMINI ACTION`, and people count.
