#!/bin/bash
# Round 2 milestone 4: continue the M3 save (after Falkner, r2_final.sav) with real joypad input
# through Azalea / Ilex Forest to the Route 34 gate, then save/continue.
# Usage: KTW_M3_SAV=<r2_final.sav> [KTW_STATES=dir KTW_SHOTS=dir KTW_FROM=segment] run_round2_m4.sh
set -o pipefail
cd "$(dirname "$0")"
export KTW_STATES=${KTW_STATES:-/workspace/ktw-states-m4}
export KTW_SHOTS=${KTW_SHOTS:-/workspace/ktw-shots-m4}
if [ -z "$KTW_FROM" ]; then rm -rf "$KTW_STATES" "$KTW_SHOTS"; fi
mkdir -p "$KTW_STATES" "$KTW_SHOTS"
skip=${KTW_FROM:+1}
PY=${PY:-/workspace/pyboy-venv/bin/python}
run() { if [ -n "$skip" ]; then [ "$2" = "$KTW_FROM" ] && skip= || { echo "--- skip $2"; return; }; fi; echo "=== $1 $2"; $PY "$1" "$2" 2>&1 | grep -v -i "sdl2\|warn"; rc=${PIPESTATUS[0]}; [ "$rc" = 0 ] || { echo "SEGMENT $2 FAILED rc=$rc"; exit 1; }; }
: "${KTW_M3_SAV:?set KTW_M3_SAV to the M3 r2_final.sav}"
cp "$KTW_M3_SAV" "$KTW_STATES/m3_start.sav"; cp "$KTW_M3_SAV.names.json" "$KTW_STATES/m3_start.sav.names.json" 2>/dev/null
KTW_RAM=$KTW_STATES/m3_start.sav run play_round2_m4.py seg30_start
for s in $(${PY} play_round2_m4.py --list); do
  case $s in seg30_start|seg35_save|seg35_continue) ;; *) run play_round2_m4.py $s ;; esac
done
KTW_SAV_OUT=$KTW_STATES/m4_final.sav run play_round2_m4.py seg35_save
KTW_RAM=$KTW_STATES/m4_final.sav run play_round2_m4.py seg35_continue
echo M4_ALL_OK
