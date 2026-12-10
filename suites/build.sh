#!/usr/bin/env bash
# A real build with a dependency cache: the TypeScript compiler at v5.7.3.
# The workflow restores ~/.npm with actions/cache before this script, keyed by
# runner label, so the first run on a label is a cold cache and later runs are
# warm. CACHE_HIT (true/false) is recorded next to the timings.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
work="${RUNNER_TEMP:-/tmp}/build"
rm -rf "$work"
"$here/scripts/step.sh" clone git clone -q --depth 1 -b v5.7.3 https://github.com/microsoft/TypeScript "$work"
cd "$work"
"$here/scripts/step.sh" install npm ci --no-audit --no-fund --prefer-offline
"$here/scripts/step.sh" build npx hereby local
