#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <label> \"<command>\""
  echo "Example:"
  echo "  $0 2.1sim \"source /home/ubuntu/miniconda3/etc/profile.d/conda.sh && conda activate g1-auto && cd /home/ubuntu/VLA/unitree-g1-autonomous && python autonomous_mode.py --sim --log-level INFO\""
  echo
  echo "Optional env vars:"
  echo "  STREAM=1       # stream to terminal (default: 0; safer for VS Code)"
  echo "  TAIL_LINES=20  # lines to print from end of log when shown (default: 20)"
  echo "  SHOW_TAIL=0    # force showing tail even on success (default: 0)"
  echo "  MAX_SECONDS=0  # timeout seconds (0 = no timeout)"
  exit 2
fi

label="$1"
shift
cmd="$*"

ts="$(date +%Y%m%d_%H%M%S)"
out_dir="/home/ubuntu/VLA/logs/terminal"
mkdir -p "$out_dir"

log_file="$out_dir/${label}_${ts}.log"
exit_file="$out_dir/${label}_${ts}.exit"

echo "[record] label=$label"
echo "[record] log=$log_file"
echo "[record] command=$cmd"

stream="${STREAM:-0}"
tail_lines="${TAIL_LINES:-20}"
show_tail="${SHOW_TAIL:-0}"
max_seconds="${MAX_SECONDS:-0}"

if [[ "$max_seconds" != "0" ]]; then
  run_cmd=(timeout "$max_seconds" bash -lc "$cmd")
else
  run_cmd=(bash -lc "$cmd")
fi

if [[ "$stream" == "1" ]]; then
  "${run_cmd[@]}" 2>&1 | tee "$log_file"
  cmd_exit=${PIPESTATUS[0]}
else
  "${run_cmd[@]}" >"$log_file" 2>&1 || cmd_exit=$?
  cmd_exit=${cmd_exit:-0}
fi

echo "$cmd_exit" > "$exit_file"
echo "[record] exit_code=$cmd_exit (saved to $exit_file)"

if [[ "$cmd_exit" != "0" || "$show_tail" == "1" ]]; then
  echo "[record] showing last ${tail_lines} lines from log"
  tail -n "$tail_lines" "$log_file" || true
else
  echo "[record] success; tail hidden (set SHOW_TAIL=1 to print log tail)"
fi

exit "$cmd_exit"
