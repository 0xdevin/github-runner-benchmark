#!/usr/bin/env bash
# Does nothing. What a job costs and how long it waits before any work: the
# floor every other job pays on top of its own work.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
"$here/scripts/step.sh" echo true
