#!/usr/bin/env bash
# A small, typical CI job: clone a real repository, install from a pinned
# lockfile, run its test suite. Express 5.1.0 (1,234 tests, a few seconds of
# CPU), so start time and install speed dominate, as in most PR checks.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
work="${RUNNER_TEMP:-/tmp}/small-test"
rm -rf "$work"
"$here/scripts/step.sh" clone git clone -q --depth 1 -b v5.1.0 https://github.com/expressjs/express "$work"
cp "$here/suites/pins/express-5.1.0.package-lock.json" "$work/package-lock.json"
cd "$work"
"$here/scripts/step.sh" install npm ci --no-audit --no-fund --package-lock=true
"$here/scripts/step.sh" test npm test
