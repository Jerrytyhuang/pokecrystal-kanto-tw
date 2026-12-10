set -e
cd /workspace/pokecrystal-kanto-tw
for t in gen_spinners round1_maps gen_rematch gen_era1_parties gen_johto_parties gen_johto_wild gen_era1_pics gen_gen1_wild gen1_src tw_maps build_font gen1_src; do python3 tools-tw/$t.py >/tmp/regen_$t.log 2>&1 || { echo FAIL $t; tail -5 /tmp/regen_$t.log; exit 1; }; done
python3 tools-tw/sprite_lists.py
python3 tools-tw/check_sprite_capacity.py | tail -3
make -j8 > /tmp/build.log 2>&1 || { rg -n "error|FATAL|FAIL" /tmp/build.log | rg -v "rgbasm|correct_party_errors" | head -20; tail -5 /tmp/build.log; exit 1; }
tail -3 /tmp/build.log
python3 tools-tw/lint_text_width.py | tail -1
python3 tools-tw/check_glyph_capacity.py | tail -8
python3 tools-tw/check_names.py | tail -1
python3 tools-tw/check_script_banks.py | tail -3
python3 tools-tw/gen_era1_pics.py --check 2>&1 | tail -3
python3 tools-tw/audit_era1_sprites.py 2>&1 | tail -3
python3 tools-tw/gen_johto_parties.py --check || { echo FAIL check_johto_trainers; exit 1; }
python3 tools-tw/gen_johto_wild.py --check || { echo FAIL check_johto_wild; exit 1; }
rg "ROMX:" pokecrystal.map
