#!/usr/bin/env bash
# Times one command and appends a line to "$BENCH_OUT/steps.jsonl":
#   {"step": NAME, "seconds": 12.345, "exit": 0}
# Usage: scripts/step.sh NAME command [args...]
# Exits with the command's own exit code, so a failed step still fails the job.
set -uo pipefail
name="$1"; shift
: "${BENCH_OUT:?BENCH_OUT must be set}"
mkdir -p "$BENCH_OUT"
start=$(date +%s.%N)
"$@"
code=$?
end=$(date +%s.%N)
secs=$(awk -v s="$start" -v e="$end" 'BEGIN { printf "%.3f", e - s }')
printf '{"step":"%s","seconds":%s,"exit":%d}\n' "$name" "$secs" "$code" >> "$BENCH_OUT/steps.jsonl"
echo "::notice title=${name}::${secs} s (exit ${code})"
exit "$code"
