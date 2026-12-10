#!/usr/bin/env bash
# The V8 Web Tooling Benchmark, the CPU test StarSling's board uses
# (Phoronix pts/node-web-tooling-1.0.1 = web-tooling-benchmark v0.5.3 under
# Node 22). Three passes, like Phoronix; each pass's geometric mean in runs/s
# goes to "$BENCH_OUT/score.json". Higher is better.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
work="${RUNNER_TEMP:-/tmp}/v8-tooling"
rm -rf "$work"
"$here/scripts/step.sh" clone git -c advice.detachedHead=false clone -q --depth 1 -b v0.5.3 https://github.com/v8/web-tooling-benchmark "$work"
cd "$work"
"$here/scripts/step.sh" install npm ci --no-audit --no-fund
scores=()
for pass in 1 2 3; do
  out=$("$here/scripts/step.sh" "run-$pass" node dist/cli.js)
  echo "$out" | tail -3
  s=$(echo "$out" | awk '/Geometric mean:/ { print $3 }')
  scores+=("${s:-null}")
done
printf '{"metric":"v8_web_tooling_runs_per_s","node":"%s","passes":[%s]}\n' \
  "$(node --version)" "$(IFS=,; echo "${scores[*]}")" > "$BENCH_OUT/score.json"
cat "$BENCH_OUT/score.json"
