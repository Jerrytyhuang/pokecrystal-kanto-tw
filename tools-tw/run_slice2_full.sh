#!/bin/bash
# Full joypad-only run: power-on -> round 1 Hall of Fame -> save/continue -> round 2 (Johto) -> Falkner -> save/continue.
# Fresh checkpoint dir; every segment loads only checkpoints made earlier in this run.
set -o pipefail
cd "$(dirname "$0")"
export KTW_STATES=${KTW_STATES:-/workspace/ktw-states-full}
export KTW_SHOTS=${KTW_SHOTS:-/workspace/ktw-shots-full}
# KTW_FROM=<segment>: resume this run at that segment (keeps earlier checkpoints)
if [ -z "$KTW_FROM" ]; then rm -rf "$KTW_STATES" "$KTW_SHOTS"; fi
mkdir -p "$KTW_STATES" "$KTW_SHOTS"
skip=${KTW_FROM:+1}
PY=${PY:-/tmp/pyboy-venv/bin/python}
run() { if [ -n "$skip" ]; then [ "$2" = "$KTW_FROM" ] && skip= || { echo "--- skip $2"; return; }; fi; echo "=== $1 $2"; $PY "$1" "$2" 2>&1 | grep -v -i "sdl2\|warn"; rc=${PIPESTATUS[0]}; [ "$rc" = 0 ] || { echo "SEGMENT $2 FAILED rc=$rc"; exit 1; }; }
for s in seg_boot seg_player_name seg_to_pallet seg_oak_left_column seg_lab seg_leave_lab seg_to_viridian seg_mart seg_return_oak seg_north_blocked seg_menus seg_north_gate; do run play_slice1.py $s; done
for s in seg2_options seg2_grind_route2 seg2_sweep seg2_forest seg2_to_pewter seg2_pewter_town seg2_gym seg2_rematch seg2_route3; do run play_slice2.py $s; done
for s in $(${PY} play_round1.py --list); do run play_round1.py $s; done
for s in $(${PY} play_round1_m2.py --list); do run play_round1_m2.py $s; done
export KTW_SAVE_FROM=${KTW_SAVE_FROM:-s67_pallet_after_hof}
export KTW_SAV_OUT=$KTW_STATES/final.sav
run play_slice2.py seg2_save
KTW_RAM=$KTW_STATES/final.sav run play_slice2.py seg2_continue
echo ROUND1_OK
# Round 2 (M3): Continue from the round-1 Hall of Fame save -> Falkner -> save/continue.
[ -n "$KTW_SKIP_R2" ] && { echo ALL_OK; exit 0; }
unset KTW_SAVE_FROM
export KTW_SAV_OUT=$KTW_STATES/r2_final.sav
KTW_RAM=$KTW_STATES/final.sav run play_round2.py seg24_start
for s in $(${PY} play_round2.py --list); do
  case $s in seg24_start|seg28_continue) ;; *) run play_round2.py $s ;; esac
done
KTW_RAM=$KTW_STATES/r2_final.sav run play_round2.py seg28_continue
echo ALL_OK
