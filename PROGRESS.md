# Round 1 (era 1, Yellow) through Cinnabar — progress log

Owner request (2026-12-03 10:39 Asia/Taipei): 「直接先做到紅蓮島，我們在慢慢測試」. Build round 1 continuously
playable through Blaine (7th badge). Deliver only the final patch.

Base commit: f412984 (Pewter + Yellow Route 3/4 + Mt. Moon without Silver, ALL_OK in mGBA and PyBoy).

## Rules (keep)
- Era-1 trainers = Yellow parties/levels (`tools-tw/check_era1_trainers.py`, `; yellow <Class>Data <n>`).
- PKHeX-clean saves: NUM_EVENTS / SRAM unchanged; new flags reuse `const_skip ; unused in Crystal`.
- 2 MB MBC3+RTC (`check_rom_layout.py`). WARN the owner before leaving 2 MB.
- No ROM downloads; no SnDream / TomJinW code, glyphs or text (do NOT use /workspace/pokeyellow-zh-tw
  or /workspace/pokeyellow-zh-chs); translate from /workspace/pokeyellow-zh (pret English) ourselves.
- Lints: sprite_lists, check_sprite_capacity (connected outdoor groups share a list!), follower audit,
  English tiles, stray glyphs, box overflow, colour, facing-NPC check.
- Harness: real joypad input, per-segment save-state checkpoints, mGBA (`KTW_EMU=mgba`) AND PyBoy
  (`env -u KTW_EMU`). Never trust a "PyBoy" run without `env -u KTW_EMU -u KTW_RAM`.

## Budget
- ROM free at start: ~130 KB in 2 MB (largest free banks: $79 13.8K, $77 12K, $59 10K, $6B 9.5K ...).
- In-scope Yellow English text: ~188 KB of asm. Expect to run out of 2 MB around Celadon/Saffron.
  Plan A: strip dead mobile-adapter code/data (lib/mobile, engine/mobile; US Crystal never runs it).
  Plan B: 4 MB MBC30 (needs the owner's OK; older emulators/flash carts may not map banks $80+).

## Approach
- Outdoor maps, dungeons, gyms, Gen-1-only interiors: converted from pokeyellow with
  `tools-tw/gen1_map.py` (blocks + tileset clones) and hand-written `maps/gen1/*.asm` (zh-TW).
- Pokecenters / Marts / ordinary houses: reuse Crystal interiors, era-1 events with zh-TW text.
- Trainer parties: Yellow data, annotated, checked by the lint.

## Segments (status)
1. Mt. Moon (1F/B1F/B2F, Rockets, fossils), Route 3/4 (Gen 1), Cerulean, Route 24/25, Bill, Misty,
   Route 22 + Cerulean rival — IN PROGRESS
2. Route 5/6, Underground Path, Vermilion, S.S. Anne (Cut, rival), Lt. Surge — TODO
3. Route 9/10, Rock Tunnel, Lavender, Route 7/8, Celadon (Game Corner, Hideout, Silph Scope), Erika,
   Pokémon Tower (rival, Marowak, Mr. Fuji, Poké Flute) — TODO
4. Snorlax, Routes 11-18, Cycling Road, Fuchsia (Safari Zone, Surf, Strength), Koga — TODO
5. Saffron (Silph Co., rival, Dojo), Sabrina — TODO
6. Routes 19-21, Seafoam, Cinnabar (Mansion, Secret Key, lab), Blaine — TODO
7. Rematch tiers for every new leader; Yellow gifts (Bulbasaur/Charmander/Squirtle); Jessie & James;
   final patches, README, overview grid — TODO

## Tools added this milestone
- `tools-tw/round1_maps.py` + `round1_maps.txt`: registers maps (era variants / new ids, headers,
  attributes, connections, blocks, script sections) between `; r1maps` markers. Re-run after edits.
- `tools-tw/gen1_src.py`: maps/gen1/src/*.src (zh-TW text DSL) -> maps/gen1/*.asm. Run order:
  gen_rematch, gen_era1_parties, gen_gen1_wild, gen1_src, build_font, gen1_src, make.
- `tools-tw/gen_rematch.py`: CNAME lists the leaders wired so far (BROCK, MISTY).
- Harness: `tools-tw/play_round1.py` (SEGMENTS list; checkpoints s20c.. s25_misty).

## Next steps
- Verify seg3_* / seg4_* in PyBoy and mGBA (runs: /tmp/r1_pb2.log, /tmp/r1_mg2.log, ROM
  /workspace/ktw-work/r1b.gbc); fix failures.
- Era-1 field-move badges (Cut=Cascade etc.) before Vermilion.
- Segment 2 (Vermilion): Route 5/6 + Underground Path, Cerulean south connection, S.S. Anne.

## Log
- 10:40 Started. Wrote this file.
- 11:00 Seg 1: Mt. Moon done (TM12 -> Crystal TM12 Sweet Scent). Cerulean/Route 24/25/gym/trashed house
  (Gen 1 maps) + Melanie/Badge House/Pokecenter/Mart/Bill (Crystal interiors) + new Bike Shop id; Yellow
  trainers (lint: 51 parties OK), Misty + rematch tiers, Route 22 Yellow rival, Yellow Cerulean mart stock.
  SPRITE_OFFICER replaces SPRITE_OAK in CeruleanGroupSprites (group entered only by warp).
  ROM: 116 KB free. Commit b094f3e.
