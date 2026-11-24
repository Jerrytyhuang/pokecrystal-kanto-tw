#!/bin/bash
# Run slice-1 segments in order; each loads the previous save state.
# KTW_ROM selects the ROM (default: release build in repo root).
set -o pipefail
cd "$(dirname "$0")"
export KTW_SHOTS=${KTW_SHOTS:-/workspace/ktw-shots}
PY=${PY:-/tmp/pyboy-venv/bin/python}
for seg in "$@"; do
  echo "=== $seg"
  $PY play_slice1.py "$seg" 2>&1 | grep -v -i "sdl2\|warn"
  rc=${PIPESTATUS[0]}
  if [ "$rc" != 0 ]; then echo "SEGMENT $seg FAILED rc=$rc"; exit 1; fi
done
