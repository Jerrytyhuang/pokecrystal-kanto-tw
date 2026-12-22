# Pokémon Crystal: Kanto Chronicles (4-Branch Multi-Language Project)

**Language (README):** [繁體中文](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/blob/kanto-tw/README.md) | **English (current)** | [日本語（漢字）](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/blob/kanto-tw/README.ja.md) | [にほんご（かな）](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/blob/kanto-tw/README.ja-kana.md)

A non-commercial fan expansion built on [pret/pokecrystal](https://github.com/pret/pokecrystal) (Generation II Game Boy Color engine) that packs **three full chronological eras** onto a single standard **2 MB MBC3 + RTC** cartridge: begin in Gen 1 Pallet Town (*Pokémon Yellow* era) with a following Pikachu, seamlessly transition into *Pokémon Crystal*'s Johto campaign in Round 2, revisit GSC-era Kanto in Round 3, and challenge **Champion Yukinari Oak** at the summit of Mt. Silver.

This repository is organized around **4 parallel language & font branches (3+1 languages)** — English, Traditional Chinese, Japanese (Kanji), and Japanese (Pure Kana):

> **Disclaimer**: This repository **does not distribute any ROMs**. Supply your own legally obtained official *Pokémon Crystal* ROM (USA v1.0 / v1.1 or Japan v1.0 `BXTJ`) and apply the provided patch. Do not redistribute patched ROMs.

---

## All Branches Overview (3+1 Languages)

| Branch | Language & Text Engine | Script / Localization Source | Built ROM SHA-1 (2 MB) | Link |
| :--- | :--- | :--- | :--- | :--- |
| **`kanto-en`** | **English** (Native 8×8 Stock Engine) | Upstream `pret/pokecrystal` stock English + 166 Era-1 Kanto maps localized in English | `a7bc594ca911fa313ce125990f80b6cf4276ff48` | [`kanto-en`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en) |
| **`kanto-tw`** (Default) | **Traditional Chinese** (12×12 Fusion Pixel DFS) | Official Taiwan 52poke nomenclature + 100% localized 389 maps, Pokédex, and phone calls | `10e4fceb82fec4472ed51634e8f68d2eeb18db66` | [`kanto-tw`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw) |
| **`kanto-jp`** | **Japanese — Kanji** (10×10 Fusion Pixel DFS, Grade-6 Kyōiku Kanji) | Rebuilt directly from `kanto-jp-kana` (official JP Crystal `BXTJ` + JP Yellow) | `5f0c6689fee8dcbfc623c8c60d3d840f912f49c8` | [`kanto-jp`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp) |
| **`kanto-jp-kana`** | **Japanese — Pure Kana** (Native 8×8 Misaki + Dakuten Engine) | Authentic official JP Crystal `BXTJ` + JP Yellow kana scripts | `237f94d3be458807e74e9714315b94fcf6bad380` | [`kanto-jp-kana`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana) |

> **Save Compatibility Note**: All four branches share identical core event flags (`HOENN_TICKET = 0x88`, `EVENT_GOT_HOENN_TICKET_FROM_OAK = 598`) and standard 32 KB SRAM layout. Because character encodings differ, **do not mix `.sav` files between 12×12 DFS branches (`kanto-tw`, `kanto-jp`) and native 8×8 branches (`kanto-en`, `kanto-jp-kana`)**.

---

## Branch Highlights

### 1. `kanto-en` — English Edition (Native 8×8 Engine)
- **Branch**: https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en
- **Preview**:
  ![kanto-en showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-en/docs/img/kanto_en_showcase.png)
- **Pure Native 8×8 Architecture**: Strips the 12×12 DFS renderer and Chinese naming screen while keeping 100% of Kanto Chronicles gameplay systems, audio, maps, sprites, and PKHeX blank-SRAM `sBox` compatibility.
- **Complete Authentic English Script**: Restores upstream `pret/pokecrystal` stock English for Johto/GSC Kanto, Pokédex, moves, items, trainers, phone calls, and UI, paired with full English localization for all 166 `maps/gen1/*.asm` Era-1 Kanto scripts, 29 hybrid maps, 213 Era-1 trainer names, and custom items (`OAK'S PARCEL`, `POKé FLUTE`, `HM08`, `HOENN TICKET`).

### 2. `kanto-tw` — Traditional Chinese Edition (12×12 Fusion Pixel DFS)
- **Branch**: https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw
- **Typography & Layout**: Uses **Fusion Pixel 12px** monospaced Traditional Chinese glyphs dynamically cached in VRAM Bank 1, with automatic squeezed long-name rendering (`place_string_sq`) and 12px numerals.
- **100% Localized & Deep-Audited**: All 389 maps, 251 Pokédex entries, items, moves, PC boxes, Battle Tower, and phone scripts localized to official Taiwan Pokémon terminology; deep-scanned to fix 223 orphan punctuation lines and unify Poké Ball naming.
- **Bidirectional PKHeX Compatibility**: Main save (`SRAM Bank $01`) keeps stock US offsets with ASCII fallback names, while Chinese player/rival/nickname strings are stored with checksums in `SRAM Bank $00` (`Kanto TW Names`).

### 3. `kanto-jp` — Japanese Kanji Edition (10×10 Fusion Pixel DFS · Grade-6 Kyōiku Kanji)
- **Branch**: https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp
- **Preview**:
  ![kanto-jp showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-jp/docs/img/kanto_jp_showcase.png)
- **Rebuilt Directly from Official Japanese Kana (`kanto-jp-kana`)**: Over **9,450 dialogue chunks across 590+ files** were rebuilt directly from official JP Crystal (`BXTJ`) + JP Yellow text using boundary-safe Educational Kanji conversion (325 longest-match rules + 50 context-guarded rules, 0 kanji corruptions) and Japanese DP kinsoku wrapping (`<= 18` tiles).
- **2 MB Dictionary Compression & Full Polish**: Uses built-in 1-byte Japanese dictionary tokens (`<POKEMON>`, `<TRAINER>`, `<ROCKET>`, `<PC>`, `<KOKO_WA>`, `<ROUTE>`, `<……>`, `<WATASHI>`, `<TM>`, `<KOUGEKI>`) and rebalanced `Map Scripts 26–29` to fit cleanly inside 2 MB. Fixed 20 Pokédex entries, 18 item descriptions, and 17 move descriptions (0 audit errors across 30,308 lines and 3,633 compiled texts).

### 4. `kanto-jp-kana` — Japanese Pure Kana Edition (Native 8×8 Misaki + Dakuten Engine)
- **Branch**: https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana
- **Preview**:
  ![kanto-jp-kana showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-jp-kana/docs/img/kanto_jp_kana_showcase.png)
- **Authentic Classic GBC 8×8 Feel**: 1-byte 8×8 kana font (Misaki Gothic 2nd) with automatic inter-line dakuten (`゛`) / handakuten (`゜`) rendering, 4-page kana naming screen, and ~199 KB of free ROMX slack.
- **Verified Official Scripts**: Uses authentic JP Crystal (`BXTJ`) + JP Yellow kana text with fixed currency formatting (`円`), VIP spelling, and Safari Ball wording (0 audit errors).

---

## Shared Core Features Across All 4 Branches

1. **Three Chronological Eras on One Cartridge**:
   - **Round 1 (Era-1 Kanto — Pokémon Yellow)**: Pallet Town Yellow opening, Pikachu follower with 10 PCM voice clips, 347 Yellow-accurate Era-1 trainer parties, Safari Zone battles, HM08 Rock Smash, and the Indigo Plateau Hall of Fame.
   - **Round 2 (Johto — Pokémon Crystal)**: After Round 1 Hall of Fame, receive HM07 Waterfall from Prof. Oak and cross Route 22 into New Bark Town to play Johto with scaled levels and 16 badges.
   - **Round 3 (Era-2 GSC Kanto & Mt. Silver Summit)**: Unlock GSC-era Kanto ([docs/kanto_eras.md](docs/kanto_eras.md)) and battle the new Mt. Silver summit boss — **Champion Yukinari Oak** (using the unused Gen 1 Venusaur Champion team) — to earn the **Hoenn Ticket (`HOENN_TICKET`)**.
2. **Automatic Yellow / Crystal Intro, Title Screen & Soundtrack Switching**:
   - **Round 1**: Full 18-scene *Pokémon Yellow* intro animation, Pikachu title screen, and Yellow overworld/battle/gym music.
   - **Round 2+**: Instant SRAM flag check at boot automatically switches back to *Pokémon Crystal*'s Suicune intro, title screen, and Crystal soundtrack.

### Screenshots

![Yellow & Crystal auto-switching intro and title screens](docs/img/v1.0-m7.4_yellow_title_grid.png)
![Round 1 Kanto gameplay overview](docs/img/round1_m2_overview_grid.png)
![Round 2 Johto & UI overview](docs/img/round2_m4_overview_grid.png)

---

## Downloads & Patching

Download the latest patches from [GitHub Releases](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases):

| Release | Included Patch Archives | Required Base ROM | Notes |
| :--- | :--- | :--- | :--- |
| **[`v2026.12.22-all`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/tag/v2026.12.22-all)** (Latest) | [`pokecrystal-kanto-tw-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-tw-v2026.12.22.zip)<br>[`pokecrystal-kanto-en-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-en-v2026.12.22.zip)<br>[`pokecrystal-kanto-jp-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-jp-v2026.12.22.zip)<br>[`pokecrystal-kanto-jp-kana-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-jp-kana-v2026.12.22.zip) | **TW / EN**: USA Crystal v1.1 / v1.0<br>**JP Kanji / Kana**: Japan `BXTJ` / USA v1.1<br>v1.1: `f2f52230b536214ef7c9924f483392993e226cfb`<br>v1.0: `f4cd194bdee0d04ca4eac29e09b8e4e9d818c133`<br>`BXTJ`: `95127b901bbce2407daf43cce9f45d4c27ef635d` | All 4 editions in one latest release (16 `.bps` / `.ips` patches), all 100% bit-exact round-trip verified |

Apply using [Floating IPS (Flips)](https://github.com/Alcaro/Flips) or the bundled CLI verifier:

```sh
python3 tools-tw/apply_patch.py base_crystal.gbc patch.bps output.gbc
sha1sum output.gbc
```

---

## Building from Source

Requires [rgbds](https://rgbds.gbdev.io/) 1.0.x and Python 3:

```sh
# Switch to any branch: kanto-en / kanto-tw / kanto-jp / kanto-jp-kana
git checkout kanto-en
make -j4 pokecrystal.gbc
```

Every build automatically runs `check_rom_layout.py` (enforcing strict 2 MB MBC3+RTC, all banks `< $80`), `check_text_lang.py`, `check_era1_trainers.py` (347 Yellow trainer parties), and sprite capacity checks.

---

## Cartridge Hardware Spec (2 MB MBC3+RTC)

| Header Offset | Value | Description |
| :--- | :--- | :--- |
| `$0143` (CGB Flag) | `$C0` | Game Boy Color exclusive (8.38 MHz double-speed, dual VRAM banks, 8 palettes) |
| `$0147` (Cart Type) | `$10` | `MBC3 + TIMER + RAM + BATTERY` (ROM/SRAM bank switching, hardware RTC, battery save) |
| `$0148` (ROM Size) | `$06` | 2 MB (2,097,152 bytes) — 128 × 16 KB banks (`$00`–`$7F`) |
| `$0149` (SRAM Size) | `$03` | 32 KB (32,768 bytes) — 4 × 8 KB battery-backed banks (`$00`–`$03`) |

---

## Documentation, Credits & Changelog

- Docs: [docs/kanto_eras.md](docs/kanto_eras.md) · [PROGRESS.md](PROGRESS.md) · [INSTALL.md](INSTALL.md) · [FAQ.md](FAQ.md) · [ATTRIBUTION.md](ATTRIBUTION.md)
- Credits: [pret/pokecrystal](https://github.com/pret/pokecrystal), pret/pokeyellow, pret/pokered, Fusion Pixel (SIL OFL 1.1), Misaki Gothic 2nd, 52poke Taiwan nomenclature (CC BY-NC-SA 3.0). Pokémon is © The Pokémon Company / Nintendo / GAME FREAK; non-commercial fan project.

<details>
<summary>Changelog</summary>

- **2026-12-22**: Rebuilt `kanto-jp` directly from `kanto-jp-kana` (`BXTJ` + JP Yellow) across 9,450+ chunks with 1-byte JP dictionary compression & released `v2026.12.22-jp`; completed `kanto-tw` deep scan phase 2 (223 orphan punctuation fixes); deployed Mt. Silver summit boss **Champion Yukinari Oak** & **Hoenn Ticket** (`HOENN_TICKET = 0x88`) across all 4 branches.
- **2026-12-21 (`v1.0-m7.4`)**: Ported full 18-scene *Pokémon Yellow* intro, Pikachu title screen, and automatic Round 1/Round 2 soundtrack switching; published multi-language patches.
- **2026-12-20 (`v1.0-m6.10`–`m7.1`)**: Completed 100% localization of all 389 maps and phone scripts.

</details>
