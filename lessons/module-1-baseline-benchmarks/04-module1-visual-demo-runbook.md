# Module 1 — Visual Demo Runbook (Webcam + Live Overlay)

## One-time command template

Start iPhone camera stream first:

```bash
bash /home/ubuntu/VLA/scripts/run_iriun_clean.sh
```

Use this command for each scenario (change `--duration` as needed):

```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 30
```

If Gemini quota is blocked (429), use fallback mode:

```bash
/home/ubuntu/miniconda3/envs/g1-auto/bin/python /home/ubuntu/VLA/unitree-g1-autonomous/demo_visual_test.py \
  --camera-index 2 --query-interval 1.2 --no-record --allow-mock --duration 30
```

## Scenario 1 — Clear path baseline (start here)

- Duration: 20–30s
- Setup: Empty view in front of camera, no people crossing.
- Goal: Show stable overlay and baseline action/reason.

Command:

```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 30
```

## Scenario 2 — Person enters frame

- Duration: 20–30s
- Setup: Start clear, then person walks into center view at ~10s.
- Goal: Show `PERSON DETECTED`, people counter increase, stop-style action.

Command:

```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 30
```

## Scenario 3 — Obstacle introduced then removed

- Duration: 25–35s
- Setup: Place chair/box in center at ~8s, remove at ~20s.
- Goal: Show decision change with scene transition.

Command:

```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 35
```

## Scenario 4 — Side obstacle / off-center person

- Duration: 20–30s
- Setup: Keep center relatively clear, introduce subject on left or right side.
- Goal: Demonstrate non-centered risk perception.

Command:

```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 30
```

## Scenario 5 — Lighting change stress

- Duration: 20–30s
- Setup: Start in normal light, dim or brighten mid-run.
- Goal: Show robustness and overlay continuity.

Command:

```bash
GEMINI_API_KEY='YOUR_KEY' GEMINI_MODEL='gemini-2.5-flash' \
/home/ubuntu/VLA/scripts/run_visual_demo_live.sh --camera-index 2 --duration 30
```

## Operator notes

- Press `q` or `Esc` in preview to end early.
- If you see Gemini 429 errors, continue recording; local detector still provides visible behavior.
- For repeatable clips, keep camera framing fixed across all 5 scenarios.
