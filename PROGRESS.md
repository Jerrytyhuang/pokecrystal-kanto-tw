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
- ROM free (12:50, measured from the .map TOTAL EMPTY of every ROM bank): ~318 KB. The earlier
  "~130 KB / 109 KB" figures were wrong (they only counted large banks).
- ROM free at start (old figure): ~130 KB in 2 MB (largest free banks: $79 13.8K, $77 12K, $59 10K, $6B 9.5K ...).
- In-scope Yellow English text: ~188 KB of asm. Expect to run out of 2 MB around Celadon/Saffron.
  Plan A: strip dead mobile-adapter code/data (lib/mobile, engine/mobile; US Crystal never runs it).
  Plan B: 4 MB MBC30 (needs the owner's OK; older emulators/flash carts may not map banks $80+).

## Approach
- Outdoor maps, dungeons, gyms, Gen-1-only interiors: converted from pokeyellow with
  `tools-tw/gen1_map.py` (blocks + tileset clones) and hand-written `maps/gen1/*.asm` (zh-TW).
- Pokecenters / Marts / ordinary houses: reuse Crystal interiors, era-1 events with zh-TW text.
- Trainer parties: Yellow data, annotated, checked by the lint.

## Segments (status)
1. Mt. Moon, Route 3/4, Cerulean, Route 24/25, Bill, Misty, Route 22 rival — maps/harness DONE; full-run
   re-verification IN PROGRESS (follower lost after a wild battle in Mt. Moon B1F, see log 12:20).
2. Route 5/6, Saffron gates, Vermilion (+interiors, Gym trash cans), S.S. Anne (rival, HM01), Surge —
   maps/events/trainers DONE (c70b244); harness seg5_route5_6/vermilion/ss_anne written, untested;
   seg5_surge TODO. Underground Path uses Crystal's maps.
3. Route 9/10, Rock Tunnel 1F/B1F, Lavender (+Pokecenters, Mart, Cubone house, Fuji house, Name Rater
   zh-TW) — maps/events/trainers DONE (5541b22); harness TODO. Pokémon Tower door has no warp yet.
4. Route 7/8, Celadon (Game Corner, Hideout, Silph Scope), Erika — TODO
5. Pokémon Tower, Snorlax, Routes 11-18, Cycling Road, Fuchsia (Safari, Surf, Strength), Koga — TODO
6. Saffron (Silph Co., rival, Dojo), Sabrina — TODO
7. Routes 19-21, Seafoam, Cinnabar (Mansion, Secret Key, lab), Blaine — TODO
8. Follower Pikachu like Yellow (added 12:27): talking to it shows the emotion picture box with its
   animation and plays a mood-dependent cry; happiness/mood logic recreated from pret pokeyellow
   (no SnDream/TomJinW code), state kept PKHeX-clean — DONE (76ba72f, 28085da). A next to the
   follower talks to it (CheckFacingObject fallback). Test: tools-tw/test_pikachu_talk.py (37 happiness/
   mood/status cases, docs-tw/pikachu_talk_matrix.png). Mood byte wTWPikaMood is WRAM only (not saved;
   0 = unset -> $80 neutral), happiness = Crystal MON_HAPPINESS. Map-specific emotions (Tower SCARED,
   Fan Club, Bill) TODO: PikachuMapSpecificEmotion table is empty. Thunderbolt = SFX only (no flash).
9. Yellow Pikachu PCM voice samples ported from pret pokeyellow audio source (not a ROM), played on
   interaction by mood, optionally as the battle cry of the PLAYER's Pikachu only (enemy, trainer and wild
   Pikachu keep the synthesized Crystal cry). PCM is large: Plan A (strip mobile) before
   any 4 MB decision (which needs the owner) — DONE: 24 clips via tools-tw/wav2pcm.py (own converter,
   output identical to pret's), player in ROM0 PlayPikachuPCMClip; own Pikachu's send-out (clip 11 / 37
   asleep) and faint (clip 4) cries, others keep Crystal cries. Battle path verified in full runs.
10. Player's own Pikachu: base 120 in all six stats IN BATTLE ONLY (added 12:29). Party/save keep
   standard Pikachu stats (PKHeX-legal); battle stats recomputed from base 120 + DVs + stat exp +
   level on send-out; HP scaled consistently on entry/exit. Enemy/wild Pikachu unchanged; summary
   screen standard. DONE (eb4bdf7); harness pika_power_check in every play_slice2 battle.
11. Rematch tiers for every new leader; gifts; Jessie & James; final patches, README, grid — TODO

## Tools added this milestone
- `tools-tw/round1_maps.py` + `round1_maps.txt`: registers maps (era variants / new ids, headers,
  attributes, connections, blocks, script sections) between `; r1maps` markers. Re-run after edits.
- `tools-tw/gen1_src.py`: maps/gen1/src/*.src (zh-TW text DSL) -> maps/gen1/*.asm. Run order:
  gen_rematch, gen_era1_parties, gen_gen1_wild, gen1_src, build_font, gen1_src, make.
- `tools-tw/gen_rematch.py`: CNAME lists the leaders wired so far (BROCK, MISTY, LT_SURGE).
- `engine/kanto_tw/vermilion_gym.asm`: Yellow trash-can locks; lock bytes live in the two mobile-room
  scene IDs (wMobileTradeRoomSceneID / wMobileBattleRoomSceneID; unreachable without a Mobile Adapter).
- Harness: `tools-tw/play_round1.py` (SEGMENTS list; checkpoints s20c.. s25_misty).

## Next steps
- Full runs on /workspace/ktw-work/r1m.gbc: PyBoy /tmp/r1m_pb.log (states /workspace/ktw-states-r1m).
  Resume with KTW_FROM=<segment>.
- Harness seg5_route5_6 / seg5_vermilion / seg5_ss_anne written, untested; seg5_surge TODO (teach Cut
  through the TM/HM pocket, Cut the tree, trash cans, Surge).
- Segment 3 (Routes 9/10, Rock Tunnel, Lavender) onward.

## Log
- 10:40 Started. Wrote this file.
- 11:00 Seg 1: Mt. Moon done (TM12 -> Crystal TM12 Sweet Scent). Cerulean/Route 24/25/gym/trashed house
  (Gen 1 maps) + Melanie/Badge House/Pokecenter/Mart/Bill (Crystal interiors) + new Bike Shop id; Yellow
  trainers (lint: 51 parties OK), Misty + rematch tiers, Route 22 Yellow rival, Yellow Cerulean mart stock.
  SPRITE_OFFICER replaces SPRITE_OAK in CeruleanGroupSprites (group entered only by warp).
  ROM: 116 KB free. Commit b094f3e.
- 11:30 Resumed after interruption. WIP e55c0b6 (flags, Surge party + rematch tiers).
- 11:40 Seg 2 maps: Route 5/6 (Gen 1), Saffron gates (era-1 variants, thirsty guard; flag
  EVENT_GAVE_GUARD_DRINK_G1 for seg 5), Vermilion City (Gen 1; warps 1-7 keep Crystal numbering),
  Pokecenter/Mart (Yellow stock)/Old Rod/Pidgey/HM houses + Fan Club (Crystal blocks), Vermilion Gym
  (Gen 1, trash-can locks), new ids VERMILION_DOCK_G1 + ten SS_ANNE_*_G1 maps (Yellow trainers, rival
  Rival2Data 1 as class RIVAL1, captain HM01). Gen 1 TM numbers kept: TM08 -> Rock Smash, TM24 ->
  DragonBreath, TM44 Rest. Saffron sprite list = Cerulean list (Cerulean<->Route 5 connection);
  Vermilion list keeps Crystal's sprites + Gen 1 ones. Lint: 78 era-1 parties OK. 109 KB ROMX free.
  Commit c70b244. Harness: use_healing_items survives a wild battle starting as the menu opens.
- 11:50 Engine: era-1 sprite reload on group-changing connections (21db705). Cut swaps for the Gen 1
  overworld tileset. Full runs r1e started on 21db705.
- 12:05 Seg 3 maps (5541b22): Routes 9/10 (Route 10 = whole Gen 1 route as variant of ROUTE_10_NORTH),
  Rock Tunnel 1F/B1F (lit; no Flash aide yet), Lavender + interiors, Yellow Lavender/Pewter mart stock,
  Name Rater text zh-TW. 30 Yellow trainers (lint: 108 parties OK). "Enemy Trainer AI" split out of
  "Enemy Trainers" (bank was full). TM30 -> Crystal TM30 Thunder (number rule).
- 12:20 r1e PyBoy failed in seg3_mtmoon: after a wild battle in Mt. Moon B1F the follower had no object
  struct and the player struct got sprite $0c (drawn as Pikachu). Reproduced (/tmp/watch_bad.state).
  Harness: fight_trainer heals at 75% and rewinds on a faint; follower_vram reads WRAM bank 1.
- 12:28 Fix: follower spawned from stale map-object coords on warps (InitializeVisibleSprites ran before
  the follower was placed), was despawned as out of view, and its dangling follow link let the
  follower code write into the player's struct. Now PlaceFollowerPikachu runs before
  InitializeVisibleSprites, the already-loaded path moves the struct to the player's tile, and
  DeleteMapObject drops the follow link when it deletes the follower.
- 12:45 Own-Pikachu battle stats (eb4bdf7, fix 8cc…): engine/kanto_tw/pikachu_power.asm. Own Pikachu =
  species PIKACHU + player's OT ID + no caught data (gift) + EVENT_GOT_STARTER_PIKACHU. InitBattleMon and
  the level-up refresh recompute wBattleMon stats from base 120 (CalcMonStats with DVs/stat exp/level);
  HP scaled in (floor, >=1 if alive) and back (ceil, exact round trip) in UpdateBattleMon; healing items
  rescale. ROM0 space: removed unreferenced DeleteFollowerMapObject. Harness: pika_power_check() in every
  play_slice2 battle (r1h PyBoy: OK so far).
- 12:50 Pikachu PCM plan: 25 cries referenced by Yellow's emotions/pic scripts/battle (ids 1-6, 9-11, 13,
  15, 18-20, 25, 26, 29, 31, 33-35, 37-40) = ~101 KB; fits without Plan A.
- 13:00 Follower talk fixes: picture-box state moved out of the WRAM0 "Miscellaneous" union (it overlapped
  wSurroundingTiles and corrupted the map) into "Miscellaneous WRAM 1"; text-mode transfer like OpenText
  (Reanchor, MenuBox, HDMA, hWY=$90); portrait palette written into wBGPals2 slot 7 and restored.
  Matrix test OK. Harness: Pewter Mart now Yellow stock -> buy Potions. Fresh full run r1m started.
