# 寶可夢水晶版・關都編年史（多語系四分支專案）

**語言切換（README）：** **繁體中文（目前）** | [English](README.en.md) | [日本語（漢字）](README.ja.md) | [にほんご（かな）](README.ja-kana.md)

在 [pret/pokecrystal](https://github.com/pret/pokecrystal)（第二世代金銀水晶引擎）上打造的**非商業同人擴充改編**：一張標準 **2 MB MBC3＋即時時鐘（RTC）** 卡帶完整收錄**三週目跨世代冒險**——從《寶可夢 黃》初代關都真新鎮展開旅程、無縫銜接《寶可夢 水晶》城都二週目與金銀時期關都三週目，並在白銀山頂迎戰最終頭目**冠軍・大木雪成（Champion Yukinari Oak）**。

本專案以 **4 個平行維護的語言／字形分支（3+1 語言）**作為核心，涵蓋繁體中文、英文、日文（漢字）與日文（純假名）四種完整版本：

> **免責聲明**：本專案**不提供任何 ROM**。請自行準備合法取得的官方《寶可夢 水晶版》ROM（美版 v1.0 / v1.1 或日版 v1.0 `BXTJ`），再套用本專案提供的補丁。請勿在網路上散佈套用後的 ROM。

---

## 全分支總覽（3+1 語言版本一覽）

| 分支 | 語言與字形引擎 | 文本基準來源 | 產出 ROM SHA-1（2 MB） | 直達連結 |
| :--- | :--- | :--- | :--- | :--- |
| **`kanto-tw`**（預設） | **繁體中文**（台灣官譯・12×12 Fusion Pixel DFS） | 52poke 台灣官方譯名＋全地圖／電話／圖鑑 100% 繁中化 | `10e4fceb82fec4472ed51634e8f68d2eeb18db66` | [`kanto-tw`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw) |
| **`kanto-en`** | **英文版**（原生 8×8 原版字形引擎） | 上游 `pret/pokecrystal` 原版英文＋166 張初代關都地圖全英文化 | `a7bc594ca911fa313ce125990f80b6cf4276ff48` | [`kanto-en`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en) |
| **`kanto-jp`** | **日文・漢字版**（10×10 Fusion Pixel DFS・小 6 教育漢字） | 直接由 `kanto-jp-kana`（官方日版水晶 `BXTJ`＋日版皮卡丘）安全轉換 | `5f0c6689fee8dcbfc623c8c60d3d840f912f49c8` | [`kanto-jp`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp) |
| **`kanto-jp-kana`** | **日文・純假名版**（原生 8×8 美咲字形＋行間濁點引擎） | 官方日版水晶 `BXTJ`＋官方日版皮卡丘原版假名文本 | `237f94d3be458807e74e9714315b94fcf6bad380` | [`kanto-jp-kana`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana) |

> **存檔相容提醒**：四個分支皆共用相同的核心事件旗標（`HOENN_TICKET = 0x88`、`EVENT_GOT_HOENN_TICKET_FROM_OAK = 598`）與標準 32 KB SRAM 結構；但因字元編碼表不同，**12×12 DFS 分支（`kanto-tw`、`kanto-jp`）與原生 8×8 分支（`kanto-jp-kana`、`kanto-en`）彼此的 `.sav` 存檔不建議跨編碼混用**。

---

## 各分支詳細介紹

### 1. `kanto-tw` — 繁體中文版（12×12 Fusion Pixel DFS）
- **分支連結**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw
- **字形與排版**：採用 **Fusion Pixel 12px** 等寬正體中文字形與動態 VRAM Bank 1 快取引擎，支援長名稱自動擠壓顯示（`place_string_sq`）與 12px 數字渲染，避免截斷或破框。
- **在地化品質**：全遊戲 **389 / 389 張地圖**、全部 251 隻寶可夢圖鑑、道具／招式說明、電腦系統、對戰塔、通用系統訊息與電話對話 100% 繁中化，並依 52poke 台灣官方譯名對齊（如「寶貝球」「妙蛙花」「大木雪成」「豐緣船票」）；已完成深度掃描並修正 223 處孤立標點與全部寶貝球譯名統一。
- **PKHeX 雙向相容**：主存檔（SRAM Bank `$01`）維持與官方美版一致的欄位位移與英文後備名，中文主角名、勁敵名與暱稱另存於 Bank `$00` 的 `Kanto TW Names` 並附校驗碼，可直接以 **PKHeX** 開啟與驗證。

### 2. `kanto-en` — 英文版（原生 8×8 引擎）
- **分支連結**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en
- **實機預覽**：
  ![kanto-en showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-en/docs/img/kanto_en_showcase.png)
- **原生 8×8 英文架構**：移除 12×12 DFS 與中文名稱輸入系統，完整還原上游 `pret/pokecrystal` 官方英文文本（城都／金銀關都對話、圖鑑、招式、道具、電話與 UI），同時完整英文化 166 張初代關都地圖（`maps/gen1/*.asm`）、29 張混合地圖、213 名初代訓練家名稱與專屬道具（`OAK'S PARCEL`、`POKé FLUTE`、`HM08`、`HOENN TICKET`）。

### 3. `kanto-jp` — 日文・漢字版（10×10 Fusion Pixel DFS・小 6 教育漢字準拠）
- **分支連結**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp
- **實機預覽**：
  ![kanto-jp showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-jp/docs/img/kanto_jp_showcase.png)
- **官方原汁原味重建**：全遊戲 **9,450+ 段對話（涵蓋 590+ 檔案）** 直接以 `kanto-jp-kana`（官方日版水晶 `BXTJ`＋日版皮卡丘）為原文基準重建，套用邊界安全教育漢字轉換（325 條最長優先精確規則＋50 條語境保護規則，零誤字轉換），並移除假名版わかち書き空白。
- **精準排版與壓縮**：採用 `fusion-pixel-10px-monospaced-ja`（10×10 字形置中於 12×12 儲存格，全 1,058 字元），搭配動態規劃日文禁則折行（嚴格 `<= 18` 格寬）；啟用內建 1-byte 日文字典控制碼（`<POKEMON>`、`<TRAINER>`、`<ROCKET>`、`<PC>`、`<KOKO_WA>`、`<ROUTE>`、`<……>`、`<WATASHI>`、`<TM>`、`<KOUGEKI>`）與重平衡 `Map Scripts 26–29`，完整收納於 2 MB ROM 內。
- **全面校對**：完成 20 筆圖鑑條目、18 筆道具說明、17 筆招式說明與選單標籤全面修正，30,308 行文本與 3,633 段已編譯對話掃描均為 **0 錯誤**。

### 4. `kanto-jp-kana` — 日文・純假名版（原生 8×8 假名＋濁點引擎）
- **分支連結**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana
- **實機預覽**：
  ![kanto-jp-kana showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-jp-kana/docs/img/kanto_jp_kana_showcase.png)
- **純正 GBC 8×8 假名體驗**：還原當年 Game Boy 版《金・銀・水晶》的 1-byte 8×8 像素字形（美咲ゴシック第 2 基底），搭配行間濁點（`゛`）／半濁點（`゜`）自動繪製引擎，無 12×12 DFS 額外負擔，ROMX 剩餘空間高達約 199 KB。
- **4 頁式 8×8 假名輸入**：支援「ひらがな 1 → ひらがな 2 → カタカナ 1 → カタカナ 2」切換與即時濁點／半濁點附加。
- **全量文本審計**：完整採用日版水晶 `BXTJ` 與日版皮卡丘官方台詞，修正金額標記（`円` 順序）、VIP 拼寫與サファリボール用語，全地圖審計 **0 錯誤**。

---

## 全分支共通核心特色

### 1. 三階段跨世代冒險流程（一週目 → 二週目 → 三週目）
- **一週目（關都・初代時期）**：從真新鎮《寶可夢 黃》開場展開冒險，攜帶跟隨在身後的皮卡丘挑戰關都 8 座道館、347 名《黃版》原版陣容訓練家、狩獵地帶對戰模式、火箭隊、四天王與冠軍，登錄關都名人堂。
- **二週目（城都地區）**：通關後回真新鎮向大木博士領取「攀瀑」，經 22 號道路四岔路口進入若葉鎮展開城都冒險；訓練家與野生寶可夢依等級曲線調整，收齊 16 枚徽章後開啟城都四天王與聯盟。
- **三週目（關都・金銀時期與白銀山頂）**：制霸城都後，關都切換為金銀版時代地圖（詳見 [docs/kanto_eras.md](docs/kanto_eras.md)）。登上白銀山頂後，最終頭目替換為**冠軍・大木雪成（Champion Yukinari Oak / チャンピオン ユキナリ）**（使用初代未採用的妙蛙花冠軍隊伍），擊敗後可獲贈**豐緣船票（`HOENN_TICKET`）**。

### 2. 一／二週目自動切換片頭、標題與雙版本配樂
- **一週目（無存檔或尚未進入城都）**：自動播放完整移植的《寶可夢 黃》18 幕片頭動畫、黃版皮卡丘標題畫面（LOGO 彈跳、「Pika!」氣泡、眨眼動畫與皮卡丘 PCM 叫聲），全關都原野、城鎮、戰鬥與道館全面採用黃版原版音樂。
- **二週目起（已領取攀瀑進入城都）**：開機瞬間檢查 SRAM 旗標並自動切換回《寶可夢 水晶》原版水君片頭動畫、水晶版標題畫面與水晶版配樂。

### 3. 遊戲實機截圖

#### 一週目《黃版》片頭與皮卡丘標題畫面（二週目自動切換水晶版）
![黃版片頭與標題畫面（含二週目水晶版自動切換）](docs/img/v1.0-m7.4_yellow_title_grid.png)

#### 一週目關都冒險（初代地圖・跟隨皮卡丘・四天王與關都徽章）
![一週目關都實機截圖](docs/img/round1_m2_overview_grid.png)

#### 二週目城都與 12×12 介面（電腦系統・戰鬥・訓練家卡）
![二週目城都與繁中介面實機截圖](docs/img/round2_m4_overview_grid.png)

---

## 下載與套用補丁

請至 [GitHub Releases](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases) 下載最新補丁包：

| Release | 內含補丁 | 適用基準 ROM | 說明 |
| :--- | :--- | :--- | :--- |
| **[`v2026.12.22-all`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/tag/v2026.12.22-all)**（最新） | [`pokecrystal-kanto-tw-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-tw-v2026.12.22.zip)<br>[`pokecrystal-kanto-en-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-en-v2026.12.22.zip)<br>[`pokecrystal-kanto-jp-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-jp-v2026.12.22.zip)<br>[`pokecrystal-kanto-jp-kana-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-jp-kana-v2026.12.22.zip) | **繁中／英文**：美版水晶 v1.1 / v1.0<br>**日文漢字／純假名**：日版 `BXTJ` / 美版 v1.1<br>v1.1: `f2f52230b536214ef7c9924f483392993e226cfb`<br>v1.0: `f4cd194bdee0d04ca4eac29e09b8e4e9d818c133`<br>`BXTJ`: `95127b901bbce2407daf43cce9f45d4c27ef635d` | 3+1 全語言最新整合包（共 16 份 `.bps`／`.ips`），全部通過 100% 位元精確雙向還原驗證 |

```sh
python3 tools-tw/apply_patch.py 你的基準水晶ROM.gbc 補丁檔案.bps 輸出.gbc
sha1sum 輸出.gbc
```

---

## 自行組建（依分支切換）

需要安裝 [rgbds](https://rgbds.gbdev.io/) 1.0.x 與 Python 3：

```sh
# 選擇任一分支：kanto-tw / kanto-en / kanto-jp / kanto-jp-kana
git checkout kanto-tw
make -j4 pokecrystal.gbc
```

> 每次編譯自動執行 `check_rom_layout.py`（強制 2 MB MBC3+RTC）、`check_text_lang.py`、`check_era1_trainers.py`（347 組黃版訓練家）與精靈容量檢查。`pokecrystal.gbc` 已被 `.gitignore` 忽略，請勿提交 ROM 檔案。

---

## 卡帶硬體規格（2 MB MBC3+RTC）

| 標頭位址 | 數值 | 意義 |
| :--- | :--- | :--- |
| `$0143`（CGB 旗標） | `$C0` | Game Boy Color 專用模式（8.38 MHz 雙倍時脈、雙 VRAM Bank、8 組調色盤） |
| `$0147`（卡帶類型） | `$10` | `MBC3 + TIMER + RAM + BATTERY`（ROM／SRAM 切頁、硬體 RTC、電池存檔） |
| `$0148`（ROM 容量） | `$06` | 2 MB（2,097,152 B），共 128 個 16 KB Bank（`$00`–`$7F`） |
| `$0149`（SRAM 容量） | `$03` | 32 KB（32,768 B），共 4 個 8 KB 電池記憶 Bank（`$00`–`$03`） |

---

## 相關文件、授權與更新紀錄

- 文件：[docs/kanto_eras.md](docs/kanto_eras.md) · [PROGRESS.md](PROGRESS.md) · [INSTALL.md](INSTALL.md) · [FAQ.md](FAQ.md) · [ATTRIBUTION.md](ATTRIBUTION.md)
- 致謝：[pret/pokecrystal](https://github.com/pret/pokecrystal)、pret/pokeyellow、pret/pokered、Fusion Pixel（SIL OFL 1.1）、美咲ゴシック第 2、52poke 台灣譯名表（CC BY-NC-SA 3.0）。《寶可夢》著作權屬於 The Pokémon Company、Nintendo、GAME FREAK，本專案為非商業同人作品。

<details>
<summary>展開更新紀錄（Changelog）</summary>

- **2026-12-22**：`kanto-jp` 直接由 `kanto-jp-kana`（`BXTJ`＋日版皮卡丘）重建 9,450+ 段對話、啟用 1-byte 日文字典控制碼並發布 `v2026.12.22-jp`；`kanto-tw` 完成深掃修正 223 處孤立標點；全四分支實裝白銀山頂**冠軍・大木雪成**與**豐緣船票**（`HOENN_TICKET = 0x88`）。
- **2026-12-21（`v1.0-m7.4`）**：移植《寶可夢 黃》18 幕片頭動畫、皮卡丘標題畫面與雙版本配樂自動切換，發布多語言補丁包。
- **2026-12-20（`v1.0-m6.10`–`m7.1`）**：全遊戲 389 張地圖與全部電話對話 100% 繁中化完工。

</details>
