# Attribution / 授權與來源說明

This project does not include, and must not be redistributed with, any
copyrighted Pokémon ROM image. Patches in `patches/` are meant to be applied
by the user to a legally obtained official Pokémon Crystal (USA, v1.0) ROM.

本專案不含、也不得隨附任何受著作權保護的《寶可夢》ROM 檔。`patches/` 內的
補丁僅供使用者自行套用到合法取得的官方《寶可夢 水晶版》（美國，v1.0）ROM。

## pret/pokecrystal

Disassembly, build system, and the Gold/Silver/Crystal engine source come
from [pret/pokecrystal](https://github.com/pret/pokecrystal). This repository
started from that tree and adds an independent Traditional Chinese / Kanto
story layer.

反組譯與金銀水晶引擎源碼來自 pret/pokecrystal。本專案在該樹狀結構上獨立加入
繁體中文與關都開場改編。

## Fusion Pixel 12px monospaced zh_TW (SIL Open Font License 1.1)

The 12×12 CJK glyphs packed in `gfx/kanto_tw/font_12x12.bin` were generated
from the Fusion Pixel 12px monospaced Traditional Chinese bitmap font
(`tools-tw/fonts/fusion-pixel-12px-monospaced-zh_tw.bdf`).

The full OFL 1.1 text is in `tools-tw/fonts/OFL-fusion-pixel.txt`. The font
is used under that license; the Reserved Font Name terms of the OFL apply
to the unmodified font files, not to the derived 1bpp glyph pack baked into
a fan game patch.

12×12 漢字點陣來自 Fusion Pixel 12px 等寬正體中文點陣字型（SIL OFL 1.1）。
授權全文見 `tools-tw/fonts/OFL-fusion-pixel.txt`。

## Fusion Pixel 8px monospaced zh_TW (SIL Open Font License 1.1)

The few Chinese labels baked into menu graphics (`gfx/pack/pack_menu.png`
口袋／道具, `gfx/trainer_card/card_status.png` 狀態,
`gfx/trainer_card/trainer_card.png` 編號, `gfx/pokedex/pokedex.png` bottom bar)
were redrawn by `tools-tw/redraw_gfx_labels.py` from the Fusion Pixel 8px
monospaced Traditional Chinese font
(`tools-tw/fonts/fusion-pixel-8px-monospaced-zh_tw.bdf`), same OFL 1.1 terms.

選單圖片內建的少數中文標籤（口袋、道具、狀態、編號、圖鑑底列）以 Fusion Pixel 8px
等寬正體中文重繪（SIL OFL 1.1）。

## pret/pokeyellow and pret/pokered (Gen 1 maps)

The round-1 ("初代") Kanto maps — Viridian City, Route 2, Viridian Forest,
Pewter City, the Pewter Gym, Museum, gates and their blocksets / object data —
are converted at build time by `tools-tw/gen1_map.py` from the pret
disassemblies of Pokémon Yellow / Red (pret/pokeyellow, pret/pokered).
Trainer parties and levels for these maps follow the Yellow data. The
Gen 1 sprite colours used for the Crystal "Red" player sprites follow the
public pokered-gbc colourisation palettes as reference.

一週目（初代）關都地圖（常磐市、2 號道路、常磐森林、尼比市、尼比道館、博物館與關口）
在組建時由 `tools-tw/gen1_map.py` 從 pret/pokeyellow／pokered 反組譯資料轉換；
訓練家隊伍與等級依黃版資料。

## 52poke name tables (CC BY-NC-SA 3.0)

Official Traditional Chinese (Taiwan) names for Pokémon, people, places,
moves, items, and types were reused from this project's earlier Yellow work
in `tools-tw/names/*.tsv`, which themselves follow 52poke / Nintendo Taiwan
usage and are offered here under CC BY-NC-SA 3.0. Any reuse of those tables
must keep the same non-commercial, share-alike terms.

寶可夢、人物、地名、招式、道具與屬性的台灣繁體譯名，沿用先前黃版專案的
`tools-tw/names/*.tsv`（52poke／任天堂台灣用法），以 CC BY-NC-SA 3.0 提供。

## PokeAPI (metric height / weight)

Metric Pokédex heights and weights (shown as m / ㎏ on the dex page) were
taken from the `pokemon.csv` data file of
[PokeAPI/pokeapi](https://github.com/PokeAPI/pokeapi) (BSD 3-Clause). Only
the numeric values were used.

圖鑑頁的公制身高／體重數值取自 PokeAPI 的 `pokemon.csv`（BSD 3-Clause），僅使用數值。

## Hand-drawn glyphs

The `㎏` glyph and the few half-width punctuation glyphs not present in
Fusion Pixel were drawn by hand for this project and are released under
the same OFL 1.1 terms as the rest of the glyph pack.

`㎏` 等 Fusion Pixel 沒有的少數字形為本專案手繪，與字形包同樣以 OFL 1.1 提供。

## Technical reference only (not copied)

The following existing Chinese GSC projects were **read as technical
reference** for architecture (double-byte text, glyph cache, bank
constraints). Their source code, glyph ROMs, and translated text were **not**
copied into this tree, because a clear license or written permission to
redistribute those assets was not relied upon:

以下中文金銀水晶相關專案僅作為技術參考（雙位元組文字、字形快取、bank
限制）。其程式碼、字形 ROM 與譯文**沒有**複製進本專案：

- [SnDream/pokecrystal_cn](https://github.com/SnDream/pokecrystal_cn)
  (GB2312-style DFS layout and cache ideas; no top-level LICENSE in the
  clone that was consulted)
- [TomJinW/pokegoldCHS](https://github.com/TomJinW/pokegoldCHS)
  (README / license notes; Simplified Chinese Gold)

The 12×12 renderer in `engine/kanto_tw/dfs.asm` and the encoding pipeline in
`tools-tw/build_font.py` were written for this project.

`engine/kanto_tw/dfs.asm` 與 `tools-tw/build_font.py` 為本專案自行撰寫。

## Pokémon

Pokémon, the characters, and the original game are copyright of
The Pokémon Company, Nintendo, and Game Freak. This is a non-commercial fan
project; no infringement is intended.
