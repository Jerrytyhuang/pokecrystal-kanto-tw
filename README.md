# Pokémon Crystal: Kanto Chronicles — English Edition (`kanto-en`)

An expanded Game Boy Color ROM hack built on [`pret/pokecrystal`](https://github.com/pret/pokecrystal) that lets you play **three full chronological eras** on a single 2 MB MBC3+RTC cartridge in **native 8×8 English**:

1. **Round 1 — Gen 1 Kanto (Pokémon Yellow Era)**: Full 18-scene Pokémon Yellow opening intro & Pikachu title screen with Yellow intro/title BGM, Pikachu follower with voice PCM, Era-1 Kanto maps/trainers/gyms/Team Rocket/Safari Zone battle & HM08 Rock Smash, ending at the Indigo Plateau Champion battle.
2. **Round 2 — Johto (Pokémon Crystal Era)**: Three years later — automatically switches to the Crystal opening intro & Suicune title screen on SRAM boot, carrying over your Pokédex and legacy while playing through Johto.
3. **Round 3 — Post-Game GSC Kanto**: Return to Kanto three years after Round 1, plus Mt. Silver and all 16 badges.

> **Language Branches**
> - **`kanto-en` (this branch)**: Pure English edition using stock Pokémon Crystal's native 8×8 font engine (no 12×12 DFS overhead).
> - **`kanto-tw`**: Traditional Chinese (Taiwan) edition with 12×12 DFS font engine.
> - **`kanto-jp`**: Japanese edition (Kanji + Hiragana/Katakana) using the 12×12 DFS font engine.

---

## Screenshots

![kanto-en showcase](docs/img/kanto_en_showcase.png)

---

## Patching & Checksums

Apply either patch to a clean **Pokémon Crystal (USA) v1.0** ROM (`SHA-1: f4cd194bdee0d04ca4eac29e09b8e4e9d818c133`). The IPS patch also supports **USA v1.1** (`f2f52230b536214ef7c9924f483392993e226cfb`).

| File | Size | SHA-1 |
| --- | --- | --- |
| `pokecrystal.gbc` (built ROM) | 2,097,152 B (2 MB) | `e98530042134ea724229e548719d707d57144914` |
| `patches/pokecrystal-kanto-en.bps` | ~901 KB | `111893f4c10f59f844f4ea5652a4f361f55f5c10` |
| `patches/pokecrystal-kanto-en.ips` | ~1018 KB | `66b8b1219b2665b6af083af9bcfc1cac2c721d50` |

```bash
python3 tools-tw/apply_patch.py pokecrystal-us-v10.gbc patches/pokecrystal-kanto-en.bps pokecrystal-kanto-en.gbc
```

---

## Building from Source

Requires `rgbds` (`rgbasm`, `rgblink`, `rgbfix`, `rgbgfx`) and Python 3:

```bash
make -j4 pokecrystal.gbc
python3 tools-tw/check_script_banks.py
```

### Build Verification Checks
- `tools-tw/check_rom_layout.py`: Verifies 2 MB MBC3+RTC layout with all banks `< $80`.
- `tools-tw/check_era1_trainers.py`: Verifies all 347 Era-1 Kanto trainer parties match Pokémon Yellow.
- `tools-tw/check_script_banks.py`: Verifies 0 cross-bank script pointer mismatches.

---

## Key Architecture Notes (`kanto-en` vs `kanto-tw`)

- **Native 8×8 Stock English Text Engine**: Removes the 12×12 DFS Chinese font renderer, Chinese naming grid, and `Kanto TW Names` SRAM table while preserving 100% of Kanto Chronicles gameplay systems, audio, maps, sprites, and the blank-SRAM `sBox` PKHeX compatibility fix.
- **Full Authentic English Localization**: Stock Crystal Johto/GSC Kanto text, Pokédex, moves, items, trainers, phone calls, and UI restored directly from upstream `pret/pokecrystal` (`9ce4c4e50`), plus complete English localization of all 166 `maps/gen1/*.asm` Kanto Era-1 scripts, 29 hybrid maps, 213 Era-1 trainer names, and custom Kanto items (`OAK'S PARCEL`, `POKé FLUTE`, `HM08`).
