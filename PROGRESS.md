# COMBINED BUILD: M4 + NAME FIXES + 3 DISPLAY FIXES (task 2026-12-15 Asia/Taipei) - owner [pt151u] 這邊先修好，再出
- Merge of namebug-1215 (4f7f13bc3 English party names after PKHeX edits / half-width Latin, 2c2fc48f8 bank-1 cell attr sends)
  into kanto-tw (M4 1e99238). home/text.asm TextScroll: namebug version kept (di; tile ids move; farcall TW_ScrollTextAttrs moves
  wAttrmap + wTWCellTile, clears the bank bit on the new blank line, sets wTWAttrDirty; ei) - a superset of the M4 inline wAttrmap
  scroll, which did not move wTWCellTile. save_names.asm auto-merged (namebug restore logic + M4 EGG fallback).
- NEW: saves from older builds crashed on Continue (found with the user's save dec15b/user.sav, in Vermilion Gym, on the M4
  test build 43e93a29 too): Continue keeps the saved wMapObjects (LoadMapAttributes_SkipObjects) incl. script pointers; M4 moved
  map scripts, so a gym trainer who spotted the player ran text from a stale address and the game reset to the title.
  engine/kanto_tw/continue_objects.asm TW_RefreshSavedMapObjects (map setup command $30, after LoadMapAttributes_SkipObjects in
  MapSetupScript_Continue) re-copies every ROM-owned field of the map's object events (sprite, movement, hours, palette/type,
  sight range, script pointer, event flag), keeps saved coords and object struct links.
- Fix 1 switch prompt lavender: _ExitMenu sets wTWAttrDirty after RestoreTileBackup (CloseWindow's ApplyTilemap is tiles-only in
  battle, so the restored back-pic attrs never reached VRAM; pal 7 stayed ~14 frames). Watch: 13 lavender frames -> 0.
- Fix 2 Bill's PC open: BillsPC fades to white (ClearBGPalettes) before ExitMenu, whose heal re-drew the 「要連線到誰的電腦？」
  glyphs into ring slots the LCD still showed as 「寶可夢保管系統已啟動」. VRAM swap events remain but under a white screen.
- Fix 3 HUD status glyph: drawn on the name's text row (player col 16, or 18 for 5-glyph names; enemy row 0) instead of the level
  row, so the HP bar no longer cuts its lower half. Checked 3/4/5-glyph player names and 3/4-glyph enemy names.
- Verified on ROM 0747b4cbdde70ea96b0da78e860b7a1d28256fd5 (2 MB): user save Misty run OK (party 皮卡丘/妙蛙花/噴火龍, 去吧！皮卡丘！,
  派出了 寶石海星！, enemy HUD 寶石海星), nickname save/reload OK; run_round2_m4.sh PyBoy + mGBA M4_ALL_OK (boundary + save/continue),
  PKHeX.Core both m4_final.sav valid (egg EGG). M4 glyph watch: swap 59->55, pal7 7->2 (1-frame, first glyph of a battle text),
  bankmiss 111->8. Harness: tools-tw/frames_m4seg.py (dump every frame of an M4 segment).
- Not fixed: TextScroll still shows a half-scrolled line for ~2-3 frames (also on namebug-1215); no test patch made, no push.

# MILESTONE 4: ROUTE 32 SOUTH -> AZALEA -> ILEX FOREST (task 2026-12-15 Asia/Taipei) - owner: 可以繼續了
- Code commit 1e99238 (on top of 21a813244). TEST BUILD NEWEST: patches/test/pokecrystal-kanto-tw-test-NEWEST-1e99238.bps
  SHA1 cd5982b79a89b67049ce53d1962735123f5d60a1 (v1.0), .ips SHA1 bf018f575f072b48d7d833f5bdd02f1c4676614d (v1.0/v1.1) -> all give
  43e93a29. Previous NEWEST renamed to ...-test-88fdf2b.*. Official patches/pokecrystal-kanto-tw.* unchanged (M3). ROM SHA1 43e93a29f47f2400cbe4f4e7e0061967fdf35219 (2 MB, MBC3+RTC, ROMX 76552 B free;
  regen.sh rc=0, all lints OK; glyph capacity unchanged, the only WARN is the existing adversarial stats page 2 case).
- Opened (zh-TW text for every map, 15 new tools-tw/tw_maps/*.tw): Route 32 south half (egg gate kept: the aide in the Violet
  Pokecenter gives the Togepi egg, a full party deposits a mon at 正輝的電腦 first), Union Cave 1F/B1F/B2F, Route 33, Azalea Town
  (Pokecenter, Mart, Charcoal Kiln, Kurt's house), Slowpoke Well B1F/B2F (火箭隊手下 x4, Kurt), Azalea Gym (阿筆: 巴大蝶
  L21, 大針蜂 L21, 飛天螳螂 L24 -> 昆蟲徽章 + TM49), the 阿銀 battle in Azalea (Gastly 18 / Zubat 21 / starter evo 24),
  Ilex Forest Azalea gate, Ilex Forest (Cut tree passable with the Kanto Cascade badge + Charmander's Cut; the Farfetch'd/HM01
  quest is still there but not needed or exercised) and the Route 34 / Ilex gate.
- BOUNDARIES: Goldenrod = two officers on the north exit of Route34IlexForestGate (4,1)/(5,1): 「再過去就是滿金市。正在施工，暫時禁止
  通行。」. Ruins of Alph from Union Cave = two hikers on the B1F ruins warps (3,3)/(3,11). Route 32 north half / Violet unchanged.
- Johto levels x1.5 (L' = min((3L+1)//2, 65)) for all new trainers (check_johto_trainers: 328 trainers <= 65). Fishing and
  headbutt/rock-smash tree mons: levels scaled at runtime (engine/events/fish.asm, treemons.asm); species not re-evolved.
  Verified: Ilex pond Old Rod catches Magikarp/Poliwag L15 (L10 x1.5). Headbutt needs TM02 (not in the test save): code only.
- Kanto stays Gen 1 era: wKantoEra 0 / EVENT_HIDE_OAKS_ASSISTANTS era bits < 3 checked at the boundary.
- Bill's PC (first reachable now: egg gate) fully zh-TW: whose-PC menu, 正輝的電腦 / box menus, deposit/withdraw/release/move
  texts; layouts moved for 2-row glyphs (1-row message boxes -> 2 rows, list/menus up one row, box title at row 0); box screen
  return redraws the top menu (TW_DisableAltRing + attr clear + reprint). PC prompt 「要做什麼？」.
- Glyph fixes found by the M4 watch:
  - TextScroll (home/text.asm) now scrolls wAttrmap too and sends attrs (wTWAttrDirty): alt-ring glyphs scrolled from the lower
    line kept the bank-0 attribute, so the LCD showed battle-pic tiles in trainer send-out text (「…將派出…」), ~100 frames each.
    M4 watch pal7 events 1236 -> 7.
  - Level-up stat box (engine/battle/core.asm): restore tiles + SCGB_BATTLE_COLORS together; the HP bar stayed in palette 7
    (lavender) for ~60 frames after the box closed.
  - Pokecenter PC: the stale "已啟動" text box under the redrawn whose-PC menu is cleared after a sub-PC returns.
  - Save: an egg in the party is saved with the name EGG (TWN_EggFallback); PKHeX "Egg must be nicknamed" fixed.
- Verified 2026-12-15 (Asia/Taipei) on ROM 43e93a29, real joypad from the M3 save: PyBoy ALL_OK 17:38, mGBA ALL_OK 17:37
  (run_round2_m4.sh incl. seg34_fish: Old Rod Magikarp L15). PKHeX.Core on both m4_final.sav: SAV2 C, checksums valid, 6 party
  mons legal (egg named EGG), badges Johto 03.
- Glyph watch (play_m4glyph.py, 9 segments, final ROM): swap 59 (all on white fade frames at battle exit, except 3 = a ~10 frame
  transient when Bill's PC opens), pal7 7 (player back pic in palette 7 for ~14 frames at the trainer-switch prompt 「…要換寶可夢
  嗎？」; shared battle code, pre-existing, not fixed), bankmiss 111 (overworld tileset false positives + 1 battle cell, LCD ok).
- Grid: docs/img/round2_m4_overview_grid.png (tools-tw/make_m4_grid.py).
- Harness: tools-tw/run_round2_m4.sh + play_round2_m4.py (seg30_start..seg35_continue, checkpoints s82-s91, real joypad from the
  M3 save), play_m4glyph.py (play_r2glyph watcher over M4 segments; watcher whitelists the font ellipsis tile $75).

# ROUND-2 GLYPH FIXES A-E (task 2026-12-15 Asia/Taipei) - owner: 可以繼續了
- Code commit 88fdf2b (on top of e9a5ae711). ROM SHA1 e0398138868df2b633aa2054933424aadf790953 (2 MB, MBC3+RTC, regen.sh lints OK).
- TEST BUILD NEWEST: patches/test/pokecrystal-kanto-tw-test-NEWEST-88fdf2b.bps SHA1 07b50bbe3f9bda100181b71897eb24392576c8d8 (v1.0),
  .ips SHA1 0d0ca73a20f51381cbe4d3070178e106be179834 (v1.0/v1.1) -> both give e0398138. Previous NEWEST renamed to ...-test-54447dc.*.
  Official patches/pokecrystal-kanto-tw.* unchanged.
- A send-out / E evolution (user's dex_a/dex_b = Ivysaur->Venusaur evolution, not the Pokedex): the animated front pic's frames are
  loaded into VRAM bank 1 $9000 tiles 0-$63 (alt slots 0-24) while text glyphs sat in those slots. TW_PicFramesBegin/End/Keep hold
  alt slots < 25 for the pic, move visible text glyphs out of them first (re-placed + poked), release after the cry / animation.
  Evolution "Congratulations" text: text_ram inside a line now (was drawn at the wrong place / left border clipped).
- B bank-0 garbage (bold EF/GH = FontExtra tiles $64-$67, HP-bar pieces) in glyph cells: tile ids reached the LCD before the
  bank-1 attribute. Every BG transfer now sends tile+attr together: TW_AtomicBGTransfer (WaitBGMap2 attrs, ApplyAttrmap with LCD on,
  CopyTilemapAtOnce), TW_VBlankTilesAttrs (3 rows tiles+attrs per VBlank when attrs are dirty), HealRegion skips the copy in mode 0.
  TW_FixGlyphAttrs drops the bank bit of cells whose glyph was drawn over.
- C 戰屬/水包 after the move-info box: the allocator reused slots still shown on the LCD (hBGMapMode 0). New slot state 2 (LCD only)
  from TW_LcdScan (BG map read in H-blank, cached until the next BG transfer); after MoveSelectionScreen the menu is restored with
  mode 0 + LoadTempTilemapToTilemap and one atomic transfer.
- D blue flash: the pal7 events were real (Spearow/Pikachu drawn lavender for 1-3 frames: tiles streamed before the restored attrs).
  Fixed by the same atomic transfers; 0 pal7 events after.
- Results (play_r2glyph.py, real joypad): rival battle before pal7 118 / swap 52 / bankmiss 336; after 0 / 0 / 29 (all = HUD HP-bar
  cells under the poison glyph, LCD correct); bridge battle before swap 18 pal7 54, after 0; evolution clean.
  Grid /workspace/ktw-r2fix/grid_r2.png.
- Known, not fixed: battle HUD status glyph (毒 etc.) is 2 rows tall and the HP bar overwrites its lower half (shows like 丰), pre-existing.

# GLYPH RECYCLING + BATTLE PALETTE FIX (task 2026-12-11 Asia/Taipei) - owner [pt127u]
- Code commit 54447dc (on top of 79383a174 WIP glyph hold/overworld alt ring/stats pic reserve/ClearBox hold). ROM SHA1 09de8c8f1f56481b8c8720b527707063bcae08c5.
- TEST BUILD NEWEST: patches/test/pokecrystal-kanto-tw-test-NEWEST-54447dc.bps SHA1 7f4a8fb0b5c5d32baee5746b469e1f703e44e489 (v1.0),
  .ips SHA1 7c91338d61765384e061c17d2f5d494eb4060d9f (v1.0/v1.1) -> both give 09de8c8f. Previous NEWEST renamed to ...-test-2241307.*.
  Stock ROMs rebuilt from pret source (9ce4c4e, make crystal/crystal11). Official patches/pokecrystal-kanto-tw.* unchanged.
- Glyph corruption: closed menu cells stay on the LCD (hBGMapMode frozen) while the allocator freed their slots -> hold mask (90 frames)
  for slots of any cleared/backed-up cell; overworld menus get 30 slots (alt ring tiles $60-$77 of bank 1); stats screen reserves the
  alt slots the animated pic uses and sends attrmap with the page; ClearBox keeps hl.
- Battle PALETTE bug: the move-menu info box is drawn top-right over the enemy pic; Textbox fills its attrmap with palette 7 (the lavender
  party-menu palette) and nothing restored it, so after backing out of FIGHT / using a move both mons were drawn in palette 7 (blue/lavender).
  Fix: engine/battle/core.asm re-runs SCGB_BATTLE_COLORS after the move menu closes. Palette RAM was never wrong; only the attrmap.
- Trainer card page 2: "BADGES" graphic caption replaced by zh-TW text 徽章 (PlaceString).
- tools-tw/check_glyph_capacity.py (in Makefile ROM check + regen.sh): worst-case distinct glyphs per fixed screen vs slot capacity.
- Harness: play_battlemenu.py seg_bm_repro/moves/menus/watch/save_ow/stats_ow/card_ow/pal; grid /workspace/ktw-glyph-grid/before_after_glyph_palette_grid.png

# PIKACHU LEARNS SURF AT L10 (task 2026-12-10 16:07 Asia/Taipei) - owner [pt118u]: 10級學衝浪
- Change: `db 10, SURF` added to PikachuEvosAttacks (data/pokemon/evos_attacks.asm), between L8 THUNDER_WAVE and
  L11 QUICK_ATTACK. HM03 compatibility kept (SURF still in Pikachu's tmhm list, 44d5caa). No engine change; the
  field-move / A-press Surf and the surfboard sprite (PLAYER_SURF_PIKA) are unchanged.
- ROM SHA1 d855b47a979a487526a1fda81ecd783220d193b5 (2 MB MBC3+RTC, ROMX 75638 B free); regen.sh rc=0, all lints OK.
- TEST BUILD NEWEST: patches/test/pokecrystal-kanto-tw-test-NEWEST-2241307.bps (v1.0) SHA1 21b1dc2c786ec0d0d53d278e7649b25b3660c6f7,
  .ips (v1.0/v1.1) SHA1 844f9bab991675c573bd7958c891615b70cb5ebf -> all give d855b47a. Previous NEWEST-44d5caa renamed to
  pokecrystal-kanto-tw-test-44d5caa.*. Official patches/pokecrystal-kanto-tw.* unchanged (7e42554d / e8e61491 -> 47e36d25).
- Starter / gift levels:
  - Oak's Lab starter: `givepoke PIKACHU, 5` -> learns Surf naturally at L10 (normal level-up prompt).
  - Celadon Game Corner prize: `givepoke PIKACHU, 25`. A generated mon runs FillMoves (engine/pokemon/move_mon.asm),
    which applies every level-up move up to its level; with 4 full slots the oldest is shifted out. Order up to L25:
    Thundershock, Growl, Tail Whip, Thunder Wave, SURF, Quick Attack, Double Team, Slam -> final set
    SURF, Quick Attack, Double Team, Slam. So a prize Pikachu already has Surf when received (no prompt).
    Decision: no extra code; rely on FillMoves. (Code analysis; the prize purchase itself was not played: 0 coins.)
  - A Pikachu already in the party that is above L10 (e.g. an existing save made before this change) does NOT get
    Surf retroactively: level-up FillMoves skips entries at or below the previous level. It can still learn Surf via HM03.
    Wild Pikachu are L4 (Viridian Forest), so they learn it at L10 too.
- Level-up prompt text is zh-TW: 「皮皮／想要學習／衝浪」->「要忘記舊招式來／學習衝浪嗎？」 是/否 -> 「要忘記／哪個招式？」 ->
  「1、2…噗！」. At L10 the starter already has 4 moves (L8 Thunder Wave), so it goes through the forget flow.
- Verified (tools-tw/play_l10.py + run_slice2_full.sh from the L10 checkpoint, joypad only), PyBoy + mGBA:
  - Route 1 grind from s5_route1_south (Pikachu L6): L10 -> forget-move flow -> forgot Growl -> moves
    [Thundershock, SURF, Tail Whip, Thunder Wave].
  - Continued the round-1 story chain with that Pikachu up to s50_pallet (after Sabrina): Pikachu L63 keeps Surf
    (moves Slam, Surf, Thunderbolt, Thunder). Harness FORGET_ORDER extended with Thunderbolt/Agility/Thunder/Light Screen
    (Surf never chosen).
  - Pallet (5,13) facing down, A-press on water -> wPlayerState 8 (PLAYER_SURF_PIKA), surfboard Pikachu sprite;
    surfing south and the Pallet -> Route 21 connection keep 8 (screenshot sp_l10_pika_surf_route21).
- PKHeX: a save at s50_pallet (PyBoy and mGBA) shows Pikachu L63 "Invalid Move 2: Invalid Move" (Surf). This is
  EXPECTED: Crystal's Pikachu learnset has no Surf, and the owner accepted it ([pt118u]). The other party mons are valid.

# SURFING PIKACHU (task 2026-12-10 13:45 Asia/Taipei) - owner: 衝浪的寶可夢如果是皮卡丘系統預設就有衝浪板皮卡丘的圖
- Commit 44d5caa. ROM SHA1 5bd5f14856ecfc94a3124bf33de8ffa36ceb360f (2 MB MBC3+RTC, ROMX 75640 B free).
- TEST BUILD NEWEST: patches/test/pokecrystal-kanto-tw-test-NEWEST-44d5caa.bps SHA1 c5d83da1f822e5a4f58b7f58bacd497c278acb15 (v1.0),
  .ips SHA1 30bc245d803e034a75c2440f00c3e4b7683ceacc (v1.0/v1.1). BPS v1.0 and IPS v1.1 both give 5bd5f148...
  Official patches/pokecrystal-kanto-tw.* unchanged (M3 release 47e36d25).
- Finding: Crystal's PLAYER_SURF_PIKA logic (GetSurfType: species of wCurPartyMon == PIKACHU -> state 8 ->
  SPRITE_SURFING_PIKACHU) already worked with our Red player sprite and the follower (FollowerSyncState puts
  Pikachu in its ball for any non-walking state). No engine change.
- But Pikachu could not learn HM03 Surf (Crystal/Yellow TM/HM list), so the sprite was unreachable in normal play.
  Change: SURF added to Pikachu's tmhm list (data/pokemon/base_stats/pikachu.asm). Yellow's Surfing Pikachu only
  came from events/Stadium; this makes it obtainable with HM03.
- Art: Crystal gfx/sprites/surfing_pikachu.2bpp == pret pokeyellow gfx/sprites/surfing_pikachu.2bpp (identical);
  coloured by the player's PAL_OW_RED object palette (yellow Pikachu, orange board). Nothing taken from a ROM.
- Choice rule = Crystal/Yellow party menu: the mon whose SURF you pick. A-press on water uses the first party
  mon that knows Surf (CheckPartyMove), so if Lapras (knows Surf) is ahead of Pikachu, A-press gives normal surf.
- Verified (tools-tw/play_surfpika.py, joypad only, checkpoints from the M3 chains), PyBoy + mGBA:
  - Round 1 Pallet: teach HM03 to Pikachu -> A-press surf -> state 8, surfboard Pikachu; connection Pallet ->
    Route 21 keeps 8; in-game save -> Continue -> 8.
  - Round 1: party-menu Surf on Pikachu -> 8; on Squirtle (also knows Surf) -> 4 normal surf.
  - Round 1 non-Pikachu (Pikachu without Surf): state 4, normal surf; save/continue -> 4.
  - Round 2 Route 27: Pikachu taught Surf and swapped to front -> A-press -> 8; landed -> 0 and follower back;
    Tohjo Falls surf -> 8; save/continue -> 8. Non-Pikachu: 4; save/continue -> 4.
- Not tested: Fly / Escape Rope / Dig while surfing (scripts set PLAYER_NORMAL before the warp; landing spots are land).
- Grid: docs/img/surf_pikachu_before_after_grid.png

# MILESTONE 3 (started 2026-12-10 09:45 Asia/Taipei): round 2 opening - Kanto HoF -> Johto -> Falkner
Owner (zh): 回到真新鎮之後博士給攀瀑；之後往冠軍之路前進，原本接待口會變成金銀版的四岔路口，可以往下直達城都.
Scope (parent brief 09:45 + steering 09:50):
1. After HoF + Continue: Oak (Pallet lab) gives HM07 Waterfall (zh-TW scene).
2. Route 22 gate -> Crystal VICTORY_ROAD_GATE once HM07 event set (round-1 Gen 1 gate before). West=Route 22,
   north=Route 23 Gen1 / VR / Indigo (round-1 chain), south=Route 26 -> 27 -> Tohjo -> New Bark (Crystal maps).
3. Johto opening adapted (story bridge in PROGRESS + README): Elm, Mr. Pokemon/Oak cameo, egg, Silver steals,
   Cherrygrove rival, Route 30/31, Dark Cave optional, Violet, Sprout Tower, Falkner. All zh-TW from pret English.
4. Johto trainers + wild x1.5 with evolutions, cap so Clair's ace = 65; lint (new check like check_era1_trainers);
   rematch tiers = newest badge leader level (monotonic).
5. Trainer card: Johto page once in Johto (Kanto page stays). Steering: on first entering New Bark from Route 27
   an NPC walks up: 「你已經踏上城都地區的第一步了！」; from then the card is Johto style (Johto badge page, Kanto
   badges on another page). One-time flag. Kanto page badges = Gen 1 Yellow badge art (pret pokeyellow png),
   colourised per badge. Harness-check + before/after shots in the grid.
6. Fixes: Dojo Hitmonlee PKHeX-legal moves (PKHeX.Core); Giovanni face on Kanto card slot 8 (was '?').
7. Chain from HoF checkpoint (+ round 1 from power-on / checkpoints) -> Falkner -> save/continue, ALL_OK PyBoy+mGBA;
   lints; 2 MB (stop+report if 4 MB needed); BPS/IPS; README zh-TW; M3 grid.
## M3 plan / status (updated 2026-12-10 11:05 Asia/Taipei)
- [x] fixes: dojo Hitmonlee PKHeX-legal, Giovanni face, Kanto badge colours (Gen 1 Yellow art from pret pokeyellow png)
- [x] trainer-card ★冠軍 after the round-1 HoF (EVENT_KANTO_HALL_OF_FAME_G1), page 1 of both card styles
- [x] Oak HM07 scene; Waterfall badge before the Johto League = Earth Badge (CheckFieldMoveBadgeFlag, also the
      overworld A-press path TryWaterfallOW)
- [x] gate swap (Crystal VICTORY_ROAD_GATE once EVENT_GOT_HM07_FROM_OAK_TW)
- [x] Routes 26/27, Tohjo, New Bark welcome (EVENT_ENTERED_JOHTO_TW, Johto-style card), Elm story, Silver = 阿銀
- [x] zh-TW maps New Bark .. Violet, Sprout Tower, Route 32/36/46 (+ Elm phone, Pokégear phone UI)
- [x] M3 boundary: Route 32 Cooltrainer keeps blocking the south after the Zephyr Badge (rock fall in Union
      Cave text; Violet PC aide no longer opens the scene); Ruins of Alph gates (Route 32 / Route 36) have the
      officer + NPC standing on the Ruins side; National Park gate closed (coord events + contest off);
      Dark Cave Violet entrance: Black Belt on the Blackthorn-side ladder. Sudowoodo blocks Route 36 west.
- [x] level scaling generator + lint (gen_johto_parties/gen_johto_wild --check; check_johto_trainers)
- [x] Era: Kanto stays Gen 1 (wKantoEra < 3) through M3; era 3 is set only in Crystal's HallOfFame.asm
      (Johto Champion). Going back south from Johto shows the Gen 1 maps (harness seg29_kanto_return:
      Violet -> New Bark -> Tohjo -> Route 27/26 -> gate -> Route 22 -> Viridian, era byte checked < 3).
- [x] harness play_round2.py seg24..seg29 + seg28_save/continue pass on the dev build (PyBoy)
- [x] test patches NEWEST = 03a3d0c (ROM 47e36d25ba044d17379e70fab6ac24efbcb44565), BPS/IPS v1.0+v1.1 checked
- [x] fresh full chains on ROM 47e36d25, ALL_OK both: mGBA /workspace/ktw-m3-full-mgba (resumed once at
      seg19_viridian_gym: EXP-text blink check), PyBoy /workspace/ktw-m3-full-pyboy ALL_OK 12:01 (resumed at
      seg23_champion: harness sampled stale box tiles during the HoF reset fade; harness-only fix)
- [x] PKHeX on both r2_final.sav: SAV2 C, checksums valid, 6 party mons legal (Hitmonlee fixed); box Cyndaquil not checked
- [x] README zh-TW, grid docs/img/round1_m3_overview_grid.png, official patches = M3 build (see below)

### M3 story bridge (as implemented)
Round-1 Champion (Red + Pikachu) continues in Pallet -> Oak: Johto's Prof. Elm asked him to send a strong trainer;
gives HM07 攀瀑 (usable with the Earth Badge until the Johto League). The Route 22 gate is now Crystal's four-way
gate; south = Route 26/27 -> Tohjo Falls -> New Bark. A teacher walks up: 「你已經踏上城都地區的第一步了！」 (card
switches to the Johto style, Kanto badges on the next page). Elm (Oak sent word) lets the player pick a starter
(party full -> PC), Pokégear + Elm's number, errand to Mr. Pokémon (Mystery Egg; Oak cameo "upgrades" the
Pokédex), Elm's disaster call (starter stolen), 阿銀 battle in Cherrygrove, officer learns the name, egg to Elm
(Poké Balls), Routes 30/31, Violet, Sprout Tower (阿銀 cameo, HM05), Falkner -> Zephyr Badge. M3 stops there:
the Route 32 Cooltrainer blocks the south (rock fall in Union Cave), Ruins/National Park gates closed.

### Round-2 level scaling
- Johto trainers and wild Pokémon: L' = min((3L+1)//2, 65) (= round-half-up 1.5 L, capped). Clair's ace (L40 -> 60)
  is anchored to the cap 65 so the Blackthorn leader is L65; species evolve at L' (Gen 2 level evolutions),
  movesets kept while the species is unchanged. Generators: tools-tw/gen_johto_parties.py, gen_johto_wild.py
  (--check in regen.sh); lint check_johto_trainers.py (all 328 round-2 parties <= 65). Fishing, headbutt and
  treemon tables are not scaled yet.
- Gym rematch tier = newest badge leader's level, never lower than the current Kanto tier: max(T(8)=55,
  1.5 x newest Johto leader ace). In M3 (Falkner ace 21) that stays 55; it reaches 65 only after Clair.
  No Johto rematch tiers are implemented yet (M4).

### M3 known gaps
- Fishing / headbutt / treemon not scaled; phone number offers and rematch calls off; radio not translated;
  starter goes to the PC (party of 6); trainer-card "BADGES" header is English gfx; 965 shared English
  lines (outside the M3 maps) not audited.

# M3 RELEASE (2026-12-10 12:05 Asia/Taipei): same ROM as the test build below
- ROM code = 03a3d0c; patched ROM SHA1 47e36d25ba044d17379e70fab6ac24efbcb44565 (2 MB, ROMX 75640 B free)
- patches/pokecrystal-kanto-tw.bps SHA1 7e42554d72862e2acf2dfd05c2ea405054ba9e07 (v1.0); .ips e8e61491351579972e1f8368a474aa565eebbe53 (v1.0/v1.1)

# TEST BUILD (2026-12-10 10:55 Asia/Taipei) - M3 candidate
- NEWEST: ROM code = 03a3d0c (HEAD 9dea9d5 adds only harness/docs); patched ROM SHA1 47e36d25ba044d17379e70fab6ac24efbcb44565
- patches/test/pokecrystal-kanto-tw-test-NEWEST-03a3d0c.bps SHA1 7e42554d72862e2acf2dfd05c2ea405054ba9e07 (US Crystal v1.0)
- patches/test/pokecrystal-kanto-tw-test-NEWEST-03a3d0c.ips SHA1 e8e61491351579972e1f8368a474aa565eebbe53 (v1.0 or v1.1)
- Checked: BPS on v1.0, IPS on v1.0 and v1.1 all give 47e36d25...; full chains in progress.

# M2 RELEASE (2026-12-10 01:20 Asia/Taipei): round 1 to the Kanto Hall of Fame - DONE
- ROM code = 915d69d (same ROM as the 23:50 test build); patched ROM SHA1 852061389db9fec1349086cd297a87071e1ed9de
- patches/pokecrystal-kanto-tw.bps SHA1 04ccc7d2b1ff5fa04e14427255dbbb39a00c8ca8 (US Crystal v1.0)
- patches/pokecrystal-kanto-tw.ips SHA1 39a33a28071fd7f9feab5503dd31a5c9716fa2d8 (v1.0 or v1.1)
- Checked: BPS on v1.0, IPS on v1.0 and v1.1 -> 85206138...; regen.sh lints all OK; 2 MB MBC3+RTC, ROMX 71254 B free.
- Full chains (real joypad, per-segment checkpoints, no teleports), ROM full31.gbc = 85206138...:
  - PyBoy: boot -> HoF -> after_hof continue -> seg2_save -> seg2_continue ALL_OK 01:12 (resumed once at
    seg21_victory_road after a harness fix: battle PACK open retry, 7651472).
  - mGBA: boot -> ... ALL_OK 01:10 (resumed at seg19_grind_route23, seg22_bruno [7651472], seg23_champion
    [3c3ce5d: start menu left open after a field item]); harness-only changes.
- PKHeX.Core on both final.sav: SAV2 C, both checksums valid, opens. Legality: only the Fighting Dojo Hitmonlee
  (L30, default moves Rolling Kick / Jump Kick) is flagged (Gen 2 Hitmonlee only from Tyrogue at L20+). Not fixed.
- Trainer card Kanto page: 8th leader face (Giovanni) is a "?" tile; badges show. Not fixed.
- README M2 section (zh-TW) + docs/img/round1_m2_overview_grid.png (mGBA full31 shots).

# TEST BUILD (2026-12-09 23:50 Asia/Taipei) - same ROM as the M2 release above
- NEWEST: ROM code = 915d69d; patched ROM SHA1 852061389db9fec1349086cd297a87071e1ed9de
- patches/test/pokecrystal-kanto-tw-test-915d69d.bps  SHA1 04ccc7d2b1ff5fa04e14427255dbbb39a00c8ca8 (US Crystal v1.0)
- patches/test/pokecrystal-kanto-tw-test-915d69d.ips  SHA1 39a33a28071fd7f9feab5503dd31a5c9716fa2d8 (v1.0 or v1.1)
- Checked: BPS on v1.0, IPS on v1.0 and v1.1 all give 85206138...; boots and plays in the PyBoy/mGBA full runs (full31).
- Fixes over 16ced06 (player-blocking): Lorelei/Bruno/Agatha exits had no warp collision after the win (could not leave the room);
  entering Bruno's / Agatha's room crashed to a reset (walk-in movement pointed into Lorelei's bank);
  Route 22 League sign read text from another bank. New lint check_script_banks.
- 16ced06 / c2e69d3 / 6c6e33f below are superseded.
## Superseded test build (22:40)
- ROM code = 16ced06 (VR 2F switch fix c2e69d3 + VR 3F switch opens Yellow's block); patched ROM SHA1 a2fa91032cdd95bdbf6d140056ca6ecb41132f4b
- patches/test/pokecrystal-kanto-tw-test-16ced06.bps  SHA1 9c83603243236f38e0be4b089ca4c83ef54db0b5 (US Crystal v1.0)
- patches/test/pokecrystal-kanto-tw-test-16ced06.ips  SHA1 9f7f3f7b2e3575b0aa1656ef5d1e1bcf390c7480 (v1.0 or v1.1)
- Checked: BPS on v1.0, IPS on v1.0 and v1.1 all give a2fa9103...; boots and plays in the PyBoy/mGBA full runs (full29).
- Older test builds c2e69d3 / 6c6e33f below are superseded (6c6e33f: VR 2F switch never fires; c2e69d3: VR 3F switch opens the wrong block).
## Superseded test build (22:25)
- NEWEST: ROM code = c2e69d3 (Victory Road 2F/3F boulder switch fix); patched ROM SHA1 e95359d91b152ebaeb918ca9015cbd727b076a6d
- patches/test/pokecrystal-kanto-tw-test-c2e69d3.bps  SHA1 fa0eb297a76764a8f91f3aab017e47a27e92e899 (US Crystal v1.0)
- patches/test/pokecrystal-kanto-tw-test-c2e69d3.ips  SHA1 1c8df2b61e61bbefb7674aec5c28a8873abb6d38 (v1.0 or v1.1)
- Checked: BPS on v1.0, IPS on v1.0 and v1.1 all give e95359d9...; same ROM boots and plays in the PyBoy/mGBA full runs (full28).
- Older test build 6c6e33f (below) has a Victory Road switch bug (the 2F switch never fires); use c2e69d3.
## Older test build (22:10)
- ROM code = 6c6e33f (HEAD 7d4e804 adds only harness/docs); patched ROM SHA1 def5b3fc5a949821dc8266f94b5330944944c5bf
- patches/test/pokecrystal-kanto-tw-test-6c6e33f.bps  SHA1 52c442f27f95ac04eded419e4894d1418d704dfc (US Crystal v1.0)
- patches/test/pokecrystal-kanto-tw-test-6c6e33f.ips  SHA1 2887271c40711a65122c1e1d5b17ca913b1e830a (v1.0 or v1.1)
- Checked: BPS on v1.0, IPS on v1.0 and v1.1 all give def5b3fc...; boots to the intro in mGBA and PyBoy.
- Full PyBoy/mGBA runs on this ROM are still in progress (Victory Road and later not yet verified).

# MILESTONE 2 (started 2026-12-09 15:20 Asia/Taipei): round 1 to the Kanto Hall of Fame
Owner said 「繼續」 after the through-Blaine patch (0b7c224). Scope (from the parent brief):
1. Viridian Gym + Giovanni (badge 8; Yellow unlock = 7 badges), Route 22 rival #2 (Yellow Rival2 7-9),
   Route 22 gate, Route 23 badge guards, Victory Road 1F-3F (boulders/switches), Indigo Plateau + lobby,
   Lorelei / Bruno / Agatha / Lance, Champion rival (Rival3 by Eevee evolution: lab lost -> Vaporeon,
   lab won + Route 22 #1 won -> Jolteon, else Flareon), Hall of Fame, credits, continue (no soft-lock, saves OK).
   Johto hook may be a stub.
2. Gaps: (a) init active box sBox on new game (blank-SRAM mGBA save -> PKHeX opens), (b) gym leaders don't
   offer the rematch right after the badge, (c) follower in remaining interiors / not on the player's tile
   after doors (if feasible), (d) translate main-path + common-interior English (Celadon Dept. Store ...),
   (e) Seafoam segment by segment.
3. Chained power-on -> Hall of Fame + save/continue, ALL_OK in PyBoy and mGBA; lints; 2 MB (ask before 4 MB);
   BPS/IPS rebuilt+verified; README zh-TW; grid (Giovanni, rival, Victory Road, E4 x4, Champion, HoF).
## M2 status (update 2026-12-09 15:40 Asia/Taipei)
- DONE (built, 2 MB, lints OK, 79962 B ROMX free; NOT yet play-tested): commits 7fbdf00, 907e650, e125e82
  - gaps (a) new-game save empties sBox (verify with mGBA + PKHeX.Core), (b) rematch only on a later visit
  - Gen 1 PLATEAU tileset; maps: ViridianGymGen1 (variant), new ids Route22GateGen1, Route23Gen1,
    VictoryRoad1F/2F/3FGen1, IndigoPlateauGen1, IndigoPlateauLobbyEra1 (Crystal blocks), Loreleis/Brunos/
    Agathas/LancesRoomGen1, ChampionsRoomGen1, HallOfFameGen1. Indigo chain = new ids (not era variants)
    because round 2 still needs Crystal's Indigo Plateau / Victory Road / E4.
  - Route22Era1 warp -> ROUTE_22_GATE_G1; Route 22 rival #2 after the Earth Badge.
  - Rival Eevee variants (Yellow wRivalStarter): EVENT_RIVAL_LAB_WON_G1 (OaksLab .Won) +
    EVENT_ROUTE22_RIVAL1_WON_G1 -> J/F/V for Tower, Silph, Route 22 #2, Champion.
  - Trainers: Giovanni (BLUE class, GiovanniData 3 + Yellow special moves, tier 6-8 rematch), Viridian
    Gym x8, VR x11, Lorelei (KAREN), Bruno, Agatha (KAREN), Lance (WILL), Champion (RIVAL1, Rival3Data 1-3).
    tools-tw/yellow_moves.py computes Gen 1 default movesets + SpecialTrainerMoves.
  - Event flags: new ones live in the const_next gaps before 1000 and 1600 (tail had no room).
  - SPAWN_INDIGO_G1 (whiteout point during the E4); post-HoF continue -> Pallet unless Crystal's
    EVENT_BEAT_ELITE_FOUR (Johto hook stub: EVENT_KANTO_HALL_OF_FAME_G1).
- HARNESS (16:05): tools-tw/play_round1_m2.py (`--list`), segments seg18_cinnabar_prep .. seg23_champion.
  Team battles: tools-tw/m2_ai.py (type chart + damage estimate from the built data), play_slice2
  TEAM_MODE hooks (FAINT_PICK, whole-party loss, wild RUN uses the battler's HP, learn-move uses
  wCurPartyMon). Plan: Cinnabar mart (Hyper Potion/Revive/Full Heal), Surf -> Lapras, Strength -> Squirtle,
  Lapras leads; Route 23 grass grind (Lapras switch-trains with Pikachu, ~L42, ~10 min PyBoy);
  Viridian Gym spinners (spin_interact), Giovanni + gap (b) check (farewell same visit, rematch asked on
  the next visit); Route 22 rival #2; Route 23 badge rows; VR boulder BFS solver (plan_push / vr_reach).
  Dev start state (NOT a verification run): /workspace/ktw-work/probe_m2_boot.py continues the r15
  round1_blaine.sav on the new ROM into /workspace/ktw-dev-m2 (it blanks stale map objects in RAM).
- FIXED by the harness so far: Route 23 follower drawn with the player's tiles (IndigoGroupSprites now
  PIKACHU/OFFICER/SWIMMER_GUY/POKE_BALL; sprite_lists audits INDIGO); teach_hm party cursor.
- SPRITES (16:40, commit 2242b0b): Yellow trainer pics ported from pokeyellow + colourised (rival 1-3 =
  Blue, Jessie&James, Giovanni, Lorelei, Agatha, Channeler, Cue Ball, Engineer, Gambler, Tamer, Rocker) in
  their own section/pointer table (Era1PicRemap, era-1 only); overworld J&J/Lorelei/Agatha sprites.
  Lints: gen_era1_pics --check (332 trainers, 66 remapped, 0 mismatches), audit_era1_sprites (649 objects, 0).
- MENU TEXT CORRUPTION (16:55, commit d5a7c05). Root cause: TW_AllocSlot only treated glyph slots visible
  in wTilemap as busy; glyphs that only lived in a screen backup (window stack via _PushWindow/_ExitMenu,
  wTempTilemap via LoadTilemapToTempTilemap) were re-used, so a restored box showed other characters
  (repro: refuse to save -> start menu came back as "1小智 :角 徽章 ?是 否開").  Fix: the allocator also
  avoids slots referenced by backups (cached mask wTWBackupMask, rebuilt on backup changes), and, when the
  ring overflowed anyway, the restore heals: slot owners are saved per backup (wTWTempKeys/wTWWinKeys)
  and stale cells are blanked + re-drawn after the restore (TW_HealRegion).  Successful save skips the
  heal of the start menu (it closes unseen).  Harness: glyph_check.py (VRAM pixel read-back of every
  glyph cell incl. 12 px digit pairs, slot-owner check, PyBoy restore watch at
  LoadTempTilemapToTilemap.healed / _ExitMenu.loop); play_slice2 checks + screenshots every level-up stat
  box (labels + values vs party stats) and the screen after it closes, learn-move prompt / forget list /
  learned text, save info box (主角 name 徽章 圖鑑 時間), refusal -> start menu, saved text, after close.
  Dev runs on full7: 6 level-ups + 1 move learn + save/refuse all ok, 309 restore checks 0 hits.
- 17:00-18:40 (box was replaced ~17:30: /tmp wiped, libmgba/make reinstalled via apt, /tmp/pyboy-venv -> symlink
  to /workspace/pyboy-venv; chain logs now in /workspace/ktw-work/full_*.log). Fixes found by dev runs of
  play_round1_m2 (dev start: probe_m2_boot.py + debug map reload, DEV ONLY) and the chains:
  - mart buy menu: bank-0 low glyph ring (909e8ad), low-ring scan reads the tilemap only (7587f96) so taps
    are not dropped; harness waits for the quantity box / retries YES.
  - TM/HM party menu: alt-ring (bank-1) names + textbox were drawn with stale VRAM attributes (garbage,
    pre-existing since r15). WaitBGMap now also sends attributes when a bank-1 glyph was placed with
    hBGMapMode 0 (wTWAttrDirty); wTempTilemap restore puts bank bits back (wTWTempCellTile) - fixes the
    party names after the forget-move box. Compat 可以/不行 moved right of the level.  (b14f351)
  - allocator passes: free > main-ring backup-only (healable) > alt backup-only > evict.
  - (tried + reverted in bc868ea: invalidating alt slots after GetAnimatedFrontpic broke Pokedex pins.)
  - level-up stat box: 3-digit stats covered the label's 2nd glyph (攻擊 -> 攻?) (2acc749).
  - zh-TW: Route 5 gate teacher, prize-room TM menu spacing; text-width lint resolves {d:CONST}.
  - harness: naming-screen A retry; mart cursor by menu index; teach_hm scroll end needs 3 equal screens.
- 18:40-18:50: Pokedex entry overflow in mGBA fixed (4dd3a86: DexPin ignores backups; backups made before the
  alt ring was on no longer count overworld tile ids < $78 as alt slots - wTWAltFloor/wTWTempPreAlt/wTWMarkNoAlt);
  slice 1 passes in both emulators.  Battle "come back" texts started with a 2nd comma and wrapped past the box
  (02004e2).  The player's squeezed HUD name (4-glyph names are packed, slots carry no glyph key, so the heal
  cannot redraw them) showed party-menu glyphs after switching / cancelling the party or bag menu: core.asm
  redraws both HUDs after those menus close (2bed26c).
- RUNS (18:50): fresh chains on full25 (2bed26c, sha1 c37c71be...): PyBoy /workspace/ktw-states-p25,
  mGBA /workspace/ktw-states-m25, logs /workspace/ktw-work/full_{p,m}25.log.
- 19:00-20:00: harness: mart quantity steps with varied holds (038f9f6), heal before Mt. Moon J&J (a00b596).
  PyBoy p25 failed seg7_route8: learn-move YES/NO box showed a garbled 否 (alt-ring slot reused from the
  glyph cache after the enemy's animated front pic had overwritten VRAM bank 1 $9000). Fix cc44b75: clear the
  alt-ring cache keys after GetAnimatedFrontpic, now preserving hl/de/bc (the earlier attempt clobbered them,
  which is what broke the Pokedex). Slice 1 incl. Pokedex OK in both emulators on full26.
  mGBA shim caches 256-byte pages between steps (c1d51f1).
- RUNS (20:00): full26 (cc44b75): PyBoy /workspace/ktw-states-p26, mGBA /workspace/ktw-states-m26,
  logs /workspace/ktw-work/full_{p,m}26.log.
- 20:00-21:30 (full26 chains): Giovanni + gap (b) verified in mGBA (farewell same visit, rematch offered on the
  next visit). Harness fixes: Cycling Road dead-end pockets, Viridian Gym Pokecenter trip when out of potions,
  DEF-alias event flags, VR boulders outside the loaded object window, EXP blink logged as a known gap.
  ROM fix 6c6e33f: Crystal's stone table only fires on pit tiles, so the Gen 1 Victory Road floor switches
  (dummy warps on floor tiles) never opened their walls; boulders on non-pit stone-table warps now run the
  switch script once and then stay as plain objects.
- RUNS (21:30): fresh chains on full27 (6c6e33f): /workspace/ktw-states-{p,m}27, logs ktw-work/full_{p,m}27.log.
- RUNS: PyBoy p7 (/workspace/ktw-states-p7, log /tmp/full_p7.log), mGBA m7 (/workspace/ktw-states-m7,
  /tmp/full_m7.log) on /workspace/ktw-work/full7.gbc.
- TODO: run seg19 gym -> seg23 champion, fix what they find, Seafoam check, follower (c), translations (d),
  fresh PyBoy + mGBA runs (run_slice2_full.sh must also run play_round1_m2.py --list), patches, README, grid.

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

## Segments (status)  (updated 2026-12-08 17:35 Asia/Taipei)
1. Mt. Moon, Route 3/4, Cerulean, Route 24/25, Bill, Misty, Route 22 rival — DONE; harness seg3/seg4.
2. Route 5/6, Saffron gates, Vermilion, S.S. Anne (rival, HM01), Surge — DONE; harness seg5_*.
3. Route 9/10, Rock Tunnel, Lavender — DONE; harness seg6_*.
4. Route 7/8, Celadon (Game Corner, Hideout, Silph Scope), Erika — DONE; harness seg7-seg9.
5. Pokémon Tower (Fuji), Routes 11-15, Snorlax (Route 12), Fuchsia (Safari, HM03 Surf, Gold Teeth ->
   HM04), Koga + rematch — DONE (2c45d1e). Diglett's Cave era-1 variant DONE (27183f0).
   Routes 16-18 / Cycling Road (forced bike) / Route 16 Snorlax / Fly house HM02 — DONE (0d70bd4).
   Harness: seg11_celadon_drink, seg11_cycling_road, seg12_safari, seg12_koga, seg13_routes15_12 —
   WRITTEN, being run.
6. Saffron City, gate drinks, Silph Co 1F-11F (card keys, rival, Lapras, Jessie & James, Giovanni,
   Master Ball), Sabrina + rematch — DONE (462ef06). Fighting Dojo — DONE (0d70bd4).
   Harness: seg13_saffron_gate, seg14_silph_card_key, seg14_silph_giovanni, seg15_dojo_sabrina
   (routes planned by tools-tw/silph_plan.py) — WRITTEN, being run.
7. Route 21 (Pallet -> Cinnabar by Surf), Cinnabar Island, Pokémon Mansion 1F-B1F (switches, Secret
   Key), Cinnabar Gym (quiz gates, Blaine + rematch, TM38 Fire Blast), Lab fossil revival, Mart —
   DONE (2c56c18). Routes 19/20 + Seafoam 1F-B4F (boulders/holes, Articuno) — DONE (946dbc1, 2c45972).
   Harness: seg16_to_pallet (Saffron -> Route 6 gate -> Vermilion -> Diglett's Cave -> Route 2 cuts ->
   Pallet; nobody in the party learns Fly), seg16_route21 (Surf), seg17_mansion (tools-tw/mansion_plan.py,
   holes + switches), seg17_blaine (quiz gates) — WRITTEN; seg16/seg17_mansion pass in dev tests.
   Seafoam is not on the main run.
8. Follower Pikachu like Yellow — DONE (76ba72f, 28085da); map-specific emotions DONE (8c871da);
   Pikachu goes into its ball while biking/surfing and comes back out walking (afc8264).
9. Yellow Pikachu PCM voice samples — DONE.
10. Own Pikachu base-120 battle stats — DONE (eb4bdf7).
11. Gen 1 ledges on Gen 1 tilesets: jumped from the approach tile, not walkable (61b28cf). Before this
    fix the Gen 1 ledge tile was plain land in Crystal's engine (walkable both ways).
12. Final: full PyBoy + mGBA verification, BPS/IPS patches, README, grid — TODO.

## Tools added this milestone
- `tools-tw/round1_maps.py` + `round1_maps.txt`: registers maps (era variants / new ids, headers,
  attributes, connections, blocks, script sections) between `; r1maps` markers. Re-run after edits.
- `tools-tw/gen1_src.py`: maps/gen1/src/*.src (zh-TW text DSL) -> maps/gen1/*.asm. Run order:
  gen_rematch, gen_era1_parties, gen_gen1_wild, gen1_src, build_font, gen1_src, make.
- `tools-tw/gen_rematch.py`: CNAME lists the leaders wired so far (BROCK, MISTY, LT_SURGE).
- `engine/kanto_tw/vermilion_gym.asm`: Yellow trash-can locks; lock bytes live in the two mobile-room
  scene IDs (wMobileTradeRoomSceneID / wMobileBattleRoomSceneID; unreachable without a Mobile Adapter).
- Harness: `tools-tw/play_round1.py` (SEGMENTS list; checkpoints s20c.. s25_misty).

## Next steps (2026-12-09 02:10 Asia/Taipei)
- Content: done for round 1. All segments are chained (SEGMENTS in play_round1.py) power-on -> Blaine.
- Last ROM change 837ec9a: FollowerSyncState kept a clobbered map-object index when putting Pikachu
  in its ball (bike/surf) -> MaskObject wrote -1 at wObjectMasks+garbage (seen: Old Rod slot in the key
  items -> Card Key invisible to checkitem at Silph 9F). Also 023dd2a Poke Flute name.
  Build: /workspace/ktw-work/r15.gbc (sha1 bb308470915728b73ba8f37ee91fbcc9bd46f731).
- Patches rebuilt from r15 and verified (f54817c): .bps 820e6f07…, .ips a38f51aa…. Redo if the ROM changes.
- FINAL verification = fresh r15 runs (started 02:05): PyBoy r15*.log, states /workspace/ktw-states-r15,
  shots /workspace/ktw-shots-r15; mGBA r15m*.log, states/shots *-r15m.
  (r13/r14 runs are superseded: their saves carry the corrupted bag.)
- Harness now checks the bag lists at every follower check (bag_intact).
- Resume after harness-only fixes with KTW_FROM=<segment>; always set KTW_ROM/KTW_STATES/KTW_SHOTS.
- Then: lints, README zh-TW, overview grid.

## Status 2026-12-09 03:55 Asia/Taipei
- PyBoy r15: ALL_OK power-on -> Blaine -> slice-2 save/continue (r15g.log; r15h.log re-ran seg17_blaine
  with the gym-leader rematch decline -> ALL_OK). Post-Blaine save /workspace/ktw-states-r15/round1_blaine.sav:
  parse_gen2_save PKHeX-safe, PKHeX.Core checksumsValid True (party 6, OT RED).
- Lints (regen.sh) pass; rebuilt ROM sha1 still bb308470… (no ROM change since 837ec9a; patches stay f54817c).
- README zh-TW round-1 section + docs/img/round1_overview_grid.png (cf57dba). grid.py now uses Noto Sans CJK TC.
- mGBA r15m: fresh from power-on (02:05), slow; at seg6_route9 at 03:50. Resume with
  `env -u KTW_RAM KTW_EMU=mgba KTW_FROM=<seg> KTW_ROM=/workspace/ktw-work/r15.gbc KTW_STATES=/workspace/ktw-states-r15m KTW_SHOTS=/workspace/ktw-shots-r15m`.

## Status 2026-12-09 07:15 Asia/Taipei
- mGBA r15m (r15m5.log): ALL_OK power-on -> Blaine -> slice-2 save/continue (06:53), same ROM bb308470…
  Harness-only fixes on the way: more potions (65765cf), run from wild battles when attack PP low (016b100),
  hideout Giovanni rewindable + forced-switch cursor (557ae13). No ROM change -> patches unchanged (f54817c).
- Post-Blaine mGBA save /workspace/ktw-states-r15m/round1_blaine.sav: parse_gen2_save PKHeX-safe, but PKHeX.Core
  says "null save": byte 0x2D11 (sBox species list terminator, active box) is 00 in blank-SRAM (mGBA default)
  saves; EraseBoxes only clears sBox1-14. With 0x2D11 = ff PKHeX opens it, checksumsValid True. Known gap
  (vanilla behaviour, not blocking).
- Lints pass; README mGBA line + gap updated.

## Log
- 02:10 Silph harness: planner treats people as walls, avoids 5F x=28 column (Rocket plugs it,
  left alone), Card Key via 2F->8F->9F->5F pads, doors opened from their walkable near half.
  ROM bug found via a per-frame RAM watch (probe_watch.py): see 837ec9a.
- 00:50 Harness: Fuchsia Mart Hyper Potions (by list index; the screen decoder can't read some
  4-glyph names), bag cursor by index, Routes 15/14 split into segments with a Fuchsia Center heal
  each (Pikachu's PP), Route 14 -> 13 on row 10, Koga exit row 17, Farfetch'd name, teach_hm scrolls
  to HMs, cycling_ride longer sideways holds (mGBA). ROM: Poke Flute name.
- 00:00 r13 harness: follower check expects Pikachu in its ball while biking (Crystal lets the bike
  through gates) or surfing; Safari gate worker talked to across the counter; leave the Safari Zone
  via North/East (the Center's west entrance is a closed pocket).
- 20:40 Harness fixes on the real r11 run: teach_hm retries a dropped YES; Water/Grass helper
  (Bulbasaur/Squirtle) switches in vs Rock/Ground trainers on Route 9-10 / Rock Tunnel (Pikachu alone
  lost to Geodude/Onix hikers); Agility/Light Screen declined; Route 10 fenced Pokemaniac skipped;
  Lavender -> Route 8 on row 8; Celadon TM41 gramps unreachable (known gap); stray-tile check only
  with a textbox open (cafe tables); Rocket Hideout: SW grunts off-route, door grunt fought after
  the elevator, B1F -> B2F by the north stairs.
- 20:30 Talking to the follower reset its movement type, so it stopped following and later
  corrupted the player sprite (ROM fix bab5dae, fresh r11 runs). Harness: Electric moves first unless
  resisted (Slam PP lasts for Ground foes on Route 9); Super Potions bought in Vermilion for Route 9 /
  Rock Tunnel (Pikachu reached the B1F Hiker at 9/92 HP with no items).
- 19:10 Full-run findings: Mt. Moon/Route 4 field poison could faint the lone Pikachu (harness tops up);
  Gen 1 Cerulean south exit is behind the trashed house (harness route); follower Pikachu missing in
  Underground Path + Celadon/Saffron/Fuchsia/Cinnabar Crystal interiors (ROM fix 32698d7); Vermilion Gym
  trash cans: `checkevent` clobbered the can index so only can 0 could be the first lock (ROM fix
  8a12e9e); Cut trees regrow on map reload (harness re-cuts); Route 9 mouth Cut tree; trainers that spot
  the player on the way are accepted as bystanders; Mt. Moon 1F Hiker needs ~L26 (harness trains in
  the cave, heals in Pewter); Cinnabar quiz answers closed with B.
- 17:35 Found by the new segments (cc0780c, 3ad7440): Gen 1 warps on plain ground (all Saffron gates,
  Route 11/12/15/16/18 gates, Vermilion dock, Celadon Mansion back door, Cerulean back doors, Route 2
  gates) could not be entered in Crystal's engine; gen1_map.py now makes them warp carpets facing the
  building. Mansion 1F switch gate kept wiping the east exit carpets; it now uses carpet clones.
  Harness: script_idle read wScriptRunning from the mapped WRAM bank (wrong during a battle transition ->
  Misty's battle was missed), talk across counters (Bike Shop), same-map warp pads, Diglett's Cave
  order, surfing Pikachu (state 8), forced YES only for switches/quizzes, Pikachu emotion check (Tower).
- 17:20 Route 4 <-> Cerulean offset fix (1ccf693) verified: r5 passed seg4_cerulean. r5 then failed
  seg4_nugget_bridge: gift scripts tested `givepoke` with iffalse, but givepoke returns 0 for "added to
  party" (1 box, 2 no room) -> Damian said "release" while still giving Charmander. Fixed all gifts
  (e7c617a). Bike Voucher -> Bicycle exchange added to seg6_to_route9. Fresh run r6 started.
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
- 14:09 WIP d11d05e (Saffron gates/city). Harness: path_to_edge E/W edges; pika_power_check applies
  paralysis/burn.
- 14:04 Seg 5a 2c45d1e: Routes 11-15, Fuchsia, Safari, Koga + rematch; 4th font bank; link engine floats.
- 14:16 Seg 6 462ef06: Saffron, Silph Co 1F-11F, Sabrina + rematch (tools-tw/silph_tw.py).
- 14:21 Seg 7 2c56c18: Route 21, Cinnabar, Mansion, Gym/Blaine + rematch, Lab, Mart
  (tools-tw/cinnabar_tw.py, TILESET_GEN1_LAB registered). 269 era-1 parties OK. ROMX 113 KB free, 2 MB.
- 14:28 r2 PyBoy failed seg4_cerulean: harness modelled Crystal ledges/side walls wrongly (Route 4 is a
  Crystal map). Found real bug: Gen 1 ledges were walkable in-game. Fixed engine + harness (61b28cf).
  Fresh full run r3: /tmp/ktw_r3.gbc, /tmp/r3_pb.log, states /workspace/ktw-states-r3.
