# 寶可夢水晶版・關都開場（繁體中文）

這是一份**非商業**同人改編：在 [pret/pokecrystal](https://github.com/pret/pokecrystal)
（金銀水晶引擎）上，從關都真新鎮開始《黃版》開場，並以台灣繁體中文顯示 12×12 文字。
城都地區稍後再開。

**本專案不提供 ROM。** 請自行準備合法取得的官方《寶可夢 水晶版》美國版 v1.0 ROM，
再套用補丁。

## 套用補丁

基準 ROM（官方美國水晶版 v1.0）SHA1：

```
f4cd194bdee0d04ca4eac29e09b8e4e9d818c133
```

補丁（相對上述基準）：

- `patches/pokecrystal-kanto-tw.bps`（建議）
- `patches/pokecrystal-kanto-tw.ips`

可用 [Floating IPS (flips)](https://github.com/Alcaro/Flips)、beat 或其他支援
BPS/IPS 的工具套用。套用成功後，產出 ROM 的 SHA1 應為：

```
2c16624c2aa7ab3fba71d3296840835995e720fa
```

請勿在網路上散佈套用後的 ROM。

## 自行組建

需要 [rgbds](https://rgbds.gbdev.io/) 1.0.x。在專案根目錄：

```sh
python3 tools-tw/build_font.py   # 掃描譯文、從 Fusion Pixel 產生字形與 charmap
make pokecrystal.gbc
```

組建產物 `pokecrystal.gbc` 已被 git 忽略，請勿提交 ROM。

## 里程碑 1（目前進度）

已完成：

- 新遊戲出生在真新鎮（赤紅家二樓），而非若葉鎮
- 黃版式開場：走到 1 號道路草叢時，大木博士攔住主角、收下皮卡丘；勁敵領走伊布
- 野外跟隨的皮卡丘（取得後會跟在身後）
- 常青商店「大木的包裹」劇情腳本，以及常青市北邊在交還包裹前的封鎖
- 12×12 繁體中文雙位元組文字引擎（自寫，字形來自 Fusion Pixel 12px zh_TW）
- 真新鎮／1 號道路／常青市（含商店、寶可夢中心、兩家住家）這一段的對白譯文，
  譯名依 52poke／任天堂台灣用法

已知限制與尚未完成：

- 自動驗證已走過：標題 → 新遊戲 → 真新鎮 → 1 號道路被大木攔住 → 研究所拿到皮卡丘 →
  跟隨皮卡丘出現在 1 號道路。常青商店取包裹並交還大木的全程步行，因水晶版 1 號道路
  的斷崖／樹叢繞路，自動化還沒跑完；腳本本身已寫在地圖裡，但尚未用 PyBoy 全程走完。
- 尚未實作中文命名畫面；主角預設英文名。圖鑑用十位元組英文種類名（如 PIKACHU），
  暫未改成中文。
- 時鐘星期縮寫、部分系統選單（背包、開始選單等）仍為英文。
- 城都地區尚未作為可遊玩開場；常青以北在交還包裹前會被擋住。
- 混合 8×8 英文與 12×12 漢字時，少數介面可能對不齊。

審閱用畫面見 `poc/review/`。

## 授權與致謝

詳見 [ATTRIBUTION.md](ATTRIBUTION.md)。重點：

- 引擎與反組譯：pret/pokecrystal
- 12×12 字形：Fusion Pixel 12px 等寬正體中文（SIL OFL 1.1）
- 台灣譯名表：52poke 資料（CC BY-NC-SA 3.0，僅限非商業、相同方式分享）
- 技術參考但**未複製**程式碼／字形／譯文：SnDream/pokecrystal_cn、TomJinW/pokegoldCHS
- 《寶可夢》著作權屬於 The Pokémon Company、Nintendo、GAME FREAK。本專案為非商業同人作品。
