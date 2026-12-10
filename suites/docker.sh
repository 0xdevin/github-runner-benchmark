#!/usr/bin/env bash
# docker build of a small Node app image (Express 5.1.0 from the lockfile in
# suites/docker/). Runners without a working Docker record "unsupported" instead of
# failing, so the matrix still finishes.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo '{"status":"unsupported","reason":"no working docker on this runner"}' > "$BENCH_OUT/score.json"
  echo "::warning title=docker::No working Docker on this runner; recorded as unsupported"
  exit 0
fi
ctx="${RUNNER_TEMP:-/tmp}/docker-ctx"
rm -rf "$ctx"; mkdir -p "$ctx"
cp "$here/suites/docker/Dockerfile" "$here/suites/docker/package.json" "$here/suites/docker/package-lock.json" "$ctx/"
"$here/scripts/step.sh" pull docker pull -q node:22-bookworm-slim
"$here/scripts/step.sh" build docker build -q --no-cache -t bench-app "$ctx"
echo '{"status":"ok"}' > "$BENCH_OUT/score.json"
