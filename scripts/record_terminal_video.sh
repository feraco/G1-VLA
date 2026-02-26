#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <label> \"<command>\""
  echo "Example:"
  echo "  MAX_SECONDS=60 $0 2.1sim \"source /home/ubuntu/miniconda3/etc/profile.d/conda.sh && conda activate g1-auto && cd /home/ubuntu/VLA/unitree-g1-autonomous && python autonomous_mode.py --sim --log-level INFO\""
  echo
  echo "Outputs (under /home/ubuntu/VLA/logs/terminal_video):"
  echo "  <label>_<timestamp>.cast"
  echo "  <label>_<timestamp>.gif   (if agg render succeeds)"
  echo "  <label>_<timestamp>.mp4   (if ffmpeg available)"
  echo
  echo "Optional env vars:"
  echo "  MAX_SECONDS=0   # timeout seconds (0 = no timeout)"
  echo "  FPS=30          # output video fps"
  echo "  SHOW_TAIL=1     # print short tail of log file (default: 1)"
  echo "  TAIL_LINES=20   # number of lines for tail"
  exit 2
fi

label="$1"
shift
cmd="$*"

asciinema_bin="/home/ubuntu/VLA/.venv/bin/asciinema"
if [[ ! -x "$asciinema_bin" ]]; then
  echo "[video] missing asciinema at $asciinema_bin"
  echo "[video] install with: source /home/ubuntu/VLA/.venv/bin/activate && pip install asciinema"
  exit 1
fi

if ! command -v docker >/dev/null 2>&1; then
  echo "[video] docker is required to render cast to gif via agg"
  exit 1
fi

ts="$(date +%Y%m%d_%H%M%S)"
out_dir="${OUTPUT_DIR:-/home/ubuntu/VLA/logs/terminal_video}"
mkdir -p "$out_dir"

cast_file="$out_dir/${label}_${ts}.cast"
gif_file="$out_dir/${label}_${ts}.gif"
mp4_file="$out_dir/${label}_${ts}.mp4"
log_file="$out_dir/${label}_${ts}.record.log"
exit_file="$out_dir/${label}_${ts}.exit"

max_seconds="${MAX_SECONDS:-0}"
fps="${FPS:-30}"
cols="${COLS:-120}"
rows="${ROWS:-30}"
show_tail="${SHOW_TAIL:-1}"
tail_lines="${TAIL_LINES:-20}"

if [[ "$max_seconds" != "0" ]]; then
  run_mode="timeout"
else
  run_mode="direct"
fi

run_script="$(mktemp "$out_dir/${label}_${ts}.cmd.XXXXXX.sh")"
cat >"$run_script" <<EOF
#!/usr/bin/env bash
set -e
$cmd
EOF
chmod +x "$run_script"

if [[ "$run_mode" == "timeout" ]]; then
  run_cmd="timeout ${max_seconds}s bash $run_script"
else
  run_cmd="bash $run_script"
fi

echo "[video] label=$label"
echo "[video] cast=$cast_file"
echo "[video] gif=$gif_file"
echo "[video] mp4=$mp4_file"

# Capture command into .cast in an isolated pseudo-terminal and suppress live spam.
cmd_preview="$(printf '%s' "$run_cmd" | tr '\n' ' ' | tr -s ' ')"
if [ "${#cmd_preview}" -gt 180 ]; then
  cmd_preview="${cmd_preview:0:180}..."
fi
echo "[video] command=$cmd_preview"
record_cmd="$asciinema_bin rec -q --cols $cols --rows $rows -c \"$run_cmd\" \"$cast_file\""
cmd_exit=0
if ! script -q -c "$record_cmd" /dev/null >"$log_file" 2>&1; then
  cmd_exit=$?
fi

if [[ -f "$cast_file" ]]; then
  :
else
  echo "[video] failed to create cast file"
  rm -f "$run_script"
  exit 1
fi

# Try to render GIF with agg container (outputs gif directly from cast)
if docker run --rm -v "$out_dir:/data" ghcr.io/asciinema/agg:latest \
  "/data/$(basename "$cast_file")" "/data/$(basename "$gif_file")" >/dev/null 2>&1; then
  echo "[video] gif render: OK"
else
  echo "[video] gif render: FAILED (check docker/image/network)"
fi

# Convert GIF to MP4 if available
if [[ -f "$gif_file" ]] && command -v ffmpeg >/dev/null 2>&1; then
  if ffmpeg -y -i "$gif_file" -movflags +faststart -pix_fmt yuv420p -vf "fps=${fps},scale=trunc(iw/2)*2:trunc(ih/2)*2" "$mp4_file" >/dev/null 2>&1; then
    echo "[video] mp4 render: OK"
  else
    echo "[video] mp4 render: FAILED"
  fi
fi

echo "$cmd_exit" > "$exit_file"
echo "[video] run exit code recorded in $exit_file"

rm -f "$run_script"

if [[ "$show_tail" == "1" ]]; then
  echo "[video] recorder log tail:"
  tail -n "$tail_lines" "$log_file" || true
fi

echo "[video] saved files in $out_dir"
ls -lh "$out_dir" | tail -n 12

exit 0
