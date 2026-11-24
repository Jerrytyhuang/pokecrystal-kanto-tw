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
debaaa60a595ead9c102b88ab23b4bf914a8d77e
```

補丁檔本身的 SHA1：`.bps` e11429cba331d7136580fa2a667c2f46c86f2fd9、`.ips` 000ca339c9efc06e8eda51c056178fba93c54a1e。

也可用本專案附的獨立套用器檢查（會驗證 BPS 的三組 CRC32）：

```sh
python3 tools-tw/apply_patch.py 你的水晶版.gbc patches/pokecrystal-kanto-tw.bps 輸出.gbc
sha1sum 輸出.gbc
```

請勿在網路上散佈套用後的 ROM。

## 自行組建

需要 [rgbds](https://rgbds.gbdev.io/) 1.0.x。在專案根目錄：

```sh
python3 tools-tw/build_font.py   # 掃描譯文、從 Fusion Pixel 產生字形與 charmap
make pokecrystal.gbc
```

組建產物 `pokecrystal.gbc` 已被 git 忽略，請勿提交 ROM。

## 切片 1（真新鎮 → 常青北門）現況

整段已在 PyBoy 中**從開機起以真實搖桿輸入**走完（`tools-tw/run_slice1.sh`；只用存檔點當中繼，不改 RAM、不傳送；野戰用「逃走」離開）：

1. 標題 → 大木開場 → 用「新名字」字盤自訂主角名（例：小智）
2. 臥室 → 真新鎮 → 走上 1 號道路時大木攔路、帶進研究所
3. 收下皮卡丘，用字盤取暱稱（例：皮皮）；勁敵名也用字盤自訂（例：小茂）；勁敵領走伊布
4. 跟隨皮卡丘一起穿過 1 號道路（遇野生寶可夢以選單「逃走」）到常青市
5. 交還包裹前，常青北邊被老爺爺擋住並推回
6. 常青商店取得「大木的包裹」→ 回研究所交給大木 → 得到寶可夢圖鑑與精靈球
7. 交還後可走出常青北邊，到達 2 號道路（皮卡丘仍跟在身後）

同一輪中也檢查了以下中文介面：開始選單、圖鑑清單與皮卡丘圖鑑頁（公制身高體重）、隊伍與子選單、能力畫面三頁、背包四個口袋、訓練家卡片、設定、戰鬥指令選單、全部道具說明與地名。組建時對未對應字元直接報錯（`-Werror=unmapped-char`），`tools-tw/lint_text_width.py` 檢查對白每行不超過 18 格（目前 0 筆）。

主要修正：12×12 字形寫入 VRAM 時先關中斷再切換 VRAM 銀行（避免 VBlank 把圖塊編號寫進屬性表、造成對白框花屏）；改名字盤不再卡死；暱稱不再被錯誤字元過濾清掉。

### 尚未完成

- 部分**圖片內建的英文字**未重繪：背包「POCKET/ITEMS」標題、訓練家卡片「STATUS」、「IDNo」、圖鑑底部「SELECT／START」。
- 切片外的文字多數仍是英文：2 號道路以後的對白、通用 NPC 文字（common／std_text）、部分戰鬥訊息、招式說明、電話。
- 圖鑑清單中的中文名在黑底上顯示為白底小框（可讀，但不美觀）。
- 開始選單開啟稍慢（字形載入），連按時可能吃掉一次輸入。
- 注音輸入未做；字盤為固定的常用字表。
- 常青市沿用水晶版地圖配置（未還原黃版，以免傳送點出錯）。
- 開始選單無「寶可裝置」（本切片未給予）；城都地區尚未作為可遊玩開場。

## 授權與致謝

詳見 [ATTRIBUTION.md](ATTRIBUTION.md)。重點：

- 引擎與反組譯：pret/pokecrystal
- 12×12 字形：Fusion Pixel 12px 等寬正體中文（SIL OFL 1.1）
- 台灣譯名表：52poke 資料（CC BY-NC-SA 3.0，僅限非商業、相同方式分享）
- 技術參考但**未複製**程式碼／字形／譯文：SnDream/pokecrystal_cn、TomJinW/pokegoldCHS
- 《寶可夢》著作權屬於 The Pokémon Company、Nintendo、GAME FREAK。本專案為非商業同人作品。
