#!/usr/bin/env bash
# Writes what the job actually ran on to "$BENCH_OUT/system.json", so a result
# is read against the machine it came from, not the label it asked for.
set -uo pipefail
: "${BENCH_OUT:?BENCH_OUT must be set}"
mkdir -p "$BENCH_OUT"

cpu_model=$(lscpu 2>/dev/null | awk -F: '/Model name/ { gsub(/^[ \t]+/, "", $2); print $2; exit }')
os=$(. /etc/os-release 2>/dev/null && echo "${PRETTY_NAME:-unknown}")
mem_mb=$(awk '/MemTotal/ { printf "%d", $2 / 1024 }' /proc/meminfo)
disk_free_gb=$(df -Pk "${GITHUB_WORKSPACE:-$HOME}" 2>/dev/null | awk 'NR == 2 { printf "%.1f", $4 / 1048576 }')
docker_ok=false
if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then docker_ok=true; fi
kvm_ok=false; [ -e /dev/kvm ] && kvm_ok=true

# Round trip to the two hosts every suite depends on. Three tries each, the median kept.
probe() {
  local url="$1" t=()
  for _ in 1 2 3; do
    t+=("$(curl -s -o /dev/null -w '%{time_total}' --max-time 10 "$url" || echo null)")
  done
  printf '%s\n' "${t[@]}" | sort -n | sed -n 2p
}
gh_rtt=$(probe https://api.github.com/zen)
npm_rtt=$(probe https://registry.npmjs.org/-/ping)

python3 - "$BENCH_OUT/system.json" <<PY
import json, sys
def num(v):
    try: return float(v)
    except Exception: return None
json.dump({
  "runner_name": "${RUNNER_NAME:-}",
  "runner_os": "${RUNNER_OS:-}",
  "arch": "$(uname -m)",
  "kernel": "$(uname -r)",
  "os": """$os""",
  "cpu_model": """$cpu_model""",
  "nproc": int("$(nproc)"),
  "memory_mb": int("${mem_mb:-0}"),
  "disk_free_gb": num("$disk_free_gb"),
  "docker": $([ "$docker_ok" = true ] && echo True || echo False),
  "kvm": $([ "$kvm_ok" = true ] && echo True || echo False),
  "rtt_api_github_s": num("$gh_rtt"),
  "rtt_npm_registry_s": num("$npm_rtt"),
}, open(sys.argv[1], "w"), indent=2)
PY
cat "$BENCH_OUT/system.json"
