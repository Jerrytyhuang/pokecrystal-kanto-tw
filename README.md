# 寶可夢水晶版・關都編年史（多語系四分支專案）
### Pokémon Crystal: Kanto Chronicles / ポケットモンスター クリスタル・カントー編

在 [pret/pokecrystal](https://github.com/pret/pokecrystal)（第二世代金銀水晶引擎）上打造的**非商業同人擴充改編**：一張標準 **2 MB MBC3＋即時時鐘（RTC）** 卡帶完整收錄**三週目跨世代冒險**——從《寶可夢 黃》初代關都真新鎮展開旅程、無縫銜接《寶可夢 水晶》城都二週目與金銀時期關都三週目，並在白銀山頂迎戰最終頭目**冠軍・大木雪成（Champion Yukinari Oak）**。

本專案以 **4 個平行維護的語言／字形分支**作為核心，涵蓋繁體中文、日文漢字、日文純假名與英文四種完整版本：

> **免責聲明**：本專案**不提供任何 ROM**。請自行準備合法取得的官方《寶可夢 水晶版》ROM（美版 v1.0 / v1.1 或日版 v1.0 `BXTJ`），再套用本專案提供的補丁。請勿在網路上散佈套用後的 ROM。

---

## 全分支總覽（主要版本一覽）

| 分支 | 語言與字形引擎 | 文本基準來源 | 產出 ROM SHA-1（2 MB） | 直達連結 |
| :--- | :--- | :--- | :--- | :--- |
| **`kanto-tw`**（預設） | **繁體中文**（台灣官譯・12×12 Fusion Pixel DFS） | 52poke 台灣官方譯名＋全地圖／電話／圖鑑 100% 繁中化 | `10e4fceb82fec4472ed51634e8f68d2eeb18db66` | [`kanto-tw`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw) |
| **`kanto-jp`** | **日文・漢字版**（10×10 Fusion Pixel DFS・小 6 教育漢字） | 直接由 `kanto-jp-kana`（官方日版水晶 `BXTJ`＋日版皮卡丘）安全轉換 | `5f0c6689fee8dcbfc623c8c60d3d840f912f49c8` | [`kanto-jp`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp) |
| **`kanto-jp-kana`** | **日文・純假名版**（原生 8×8 美咲字形＋行間濁點引擎） | 官方日版水晶 `BXTJ`＋官方日版皮卡丘原版假名文本 | `237f94d3be458807e74e9714315b94fcf6bad380` | [`kanto-jp-kana`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana) |
| **`kanto-en`** | **英文版**（原生 8×8 原版字形引擎） | 上游 `pret/pokecrystal` 原版英文＋166 張初代關都地圖全英文化 | `a7bc594ca911fa313ce125990f80b6cf4276ff48` | [`kanto-en`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en) |

> **存檔相容提醒**：四個分支皆共用相同的核心事件旗標（`HOENN_TICKET = 0x88`、`EVENT_GOT_HOENN_TICKET_FROM_OAK = 598`）與標準 32 KB SRAM 結構；但因字元編碼表不同，**12×12 DFS 分支（`kanto-tw`、`kanto-jp`）與原生 8×8 分支（`kanto-jp-kana`、`kanto-en`）彼此的 `.sav` 存檔不建議跨編碼混用**。

---

## 各分支詳細介紹

### 1. `kanto-tw` — 繁體中文版（12×12 Fusion Pixel DFS）
- **分支連結**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw
- **字形與排版**：採用 **Fusion Pixel 12px** 等寬正體中文字形與動態 VRAM Bank 1 快取引擎，支援長名稱自動擠壓顯示（`place_string_sq`）與 12px 數字渲染，避免截斷或破框。
- **在地化品質**：全遊戲 **389 / 389 張地圖**、全部 251 隻寶可夢圖鑑、道具／招式說明、電腦系統、對戰塔、通用系統訊息與電話對話 100% 繁中化，並依 52poke 台灣官方譯名對齊（如「寶貝球」「妙蛙花」「大木雪成」「豐緣船票」）；已完成深度掃描並修正 223 處孤立標點與全部寶貝球譯名統一。
- **PKHeX 雙向相容**：主存檔（SRAM Bank `$01`）維持與官方美版一致的欄位位移與英文後備名，中文主角名、勁敵名與暱稱另存於 Bank `$00` 的 `Kanto TW Names` 並附校驗碼，可直接以 **PKHeX** 開啟與驗證。

### 2. `kanto-jp` — 日文・漢字版（10×10 Fusion Pixel DFS・小 6 教育漢字準拠）
- **分支連結**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp
- **實機預覽**：
  ![kanto-jp showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-jp/docs/img/kanto_jp_showcase.png)
- **官方原汁原味重建**：全遊戲 **9,450+ 段對話（涵蓋 590+ 檔案）** 直接以 `kanto-jp-kana`（官方日版水晶 `BXTJ`＋日版皮卡丘）為原文基準重建，套用邊界安全教育漢字轉換（325 條最長優先精確規則＋50 條語境保護規則，零誤字轉換），並移除假名版わかち書き空白。
- **精準排版與壓縮**：採用 `fusion-pixel-10px-monospaced-ja`（10×10 字形置中於 12×12 儲存格，全 1,058 字元），搭配動態規劃日文禁則折行（嚴格 `<= 18` 格寬，無行首禁則與片假名腰斬）；啟用內建 1-byte 日文字典控制碼（`<POKEMON>`、`<TRAINER>`、`<ROCKET>`、`<PC>`、`<KOKO_WA>`、`<ROUTE>`、`<……>`、`<WATASHI>`、`<TM>`、`<KOUGEKI>`）與重平衡 `Map Scripts 26–29`，完整收納於 2 MB ROM 內。
- **全面校對**：完成 20 筆圖鑑條目、18 筆道具說明、17 筆招式說明與選單標籤全面修正，30,308 行文本與 3,633 段已編譯對話掃描均為 **0 錯誤**。

### 3. `kanto-jp-kana` — 日文・純假名版（原生 8×8 假名＋濁點引擎）
- **分支連結**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana
- **實機預覽**：
  ![kanto-jp-kana showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-jp-kana/docs/img/kanto_jp_kana_showcase.png)
- **純正 GBC 8×8 假名體驗**：還原當年 Game Boy 版《金・銀・水晶》的 1-byte 8×8 像素字形（美咲ゴシック第 2 基底），搭配行間濁點（`゛`）／半濁點（`゜`）自動繪製引擎，無 12×12 DFS 額外負擔，ROMX 剩餘空間高達約 199 KB。
- **4 頁式 8×8 假名輸入**：支援「ひらがな 1 → ひらがな 2 → カタカナ 1 → カタカナ 2」切換與即時濁點／半濁點附加。
- **全量文本審計**：完整採用日版水晶 `BXTJ` 與日版皮卡丘官方台詞，修正金額標記（`円` 順序）、VIP 拼寫與サファリボール用語，全地圖審計 **0 錯誤**。

### 4. `kanto-en` — 英文版（原生 8×8 引擎）
- **分支連結**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en
- **實機預覽**：
  ![kanto-en showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-en/docs/img/kanto_en_showcase.png)
- **原生 8×8 英文架構**：移除 12×12 DFS 與中文名稱輸入系統，完整還原上游 `pret/pokecrystal` 官方英文文本（城都／金銀關都對話、圖鑑、招式、道具、電話與 UI），同時完整英文化 166 張初代關都地圖（`maps/gen1/*.asm`）、29 張混合地圖、213 名初代訓練家名稱與專屬道具（`OAK'S PARCEL`、`POKé FLUTE`、`HM08`、`HOENN TICKET`）。
- **完整保留所有關都編年史系統**：包含一／二週目自動切換黃版片頭與配樂、皮卡丘跟隨與語音、347 名黃版訓練家、白銀山頂冠軍大木雪成戰與 PKHeX 相容性修正。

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

### 最新 Release 補丁一覽

| Release | 內含補丁 | 適用基準 ROM | 說明 |
| :--- | :--- | :--- | :--- |
| **[`v2026.12.22-jp`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/tag/v2026.12.22-jp)** | `pokecrystal-kanto-jp-from-jp-v10.zip`<br>`pokecrystal-kanto-jp-kana-from-jp-v10.zip` | **日版水晶 v1.0（`BXTJ`）**<br>`SHA-1: 95127b901bbce2407daf43cce9f45d4c27ef635d` | 最新日文漢字版（`kanto-jp`）與日文純假名版（`kanto-jp-kana`），各含雙向驗證通過的 `.bps` 與 `.ips` |
| **[`v1.0-m7.4-multilang`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/tag/v1.0-m7.4-multilang)** | 繁中／英文／日文三版本補丁包 | **美版水晶 v1.0 / v1.1**<br>v1.0: `f4cd194bdee0d04ca4eac29e09b8e4e9d818c133`<br>v1.1: `f2f52230b536214ef7c9924f483392993e226cfb` | 適用官方美版水晶 ROM 的多語言補丁集合（亦包含於各分支 `patches/` 目錄） |

### 套用方式
- **圖形工具**：使用 [Floating IPS (Flips)](https://github.com/Alcaro/Flips) 或支援 BPS／IPS 的工具套用補丁（建議優先使用 `.bps`，內建來源與輸出 CRC32 校驗）。
- **命令列（內建驗證器）**：

```sh
python3 tools-tw/apply_patch.py 你的基準水晶ROM.gbc 補丁檔案.bps 輸出.gbc
sha1sum 輸出.gbc
```

---

## 自行組建（依分支切換）

需要安裝 [rgbds](https://rgbds.gbdev.io/) 1.0.x 與 Python 3。依需求切換分支後直接編譯：

```sh
# 選擇任一分支：kanto-tw / kanto-jp / kanto-jp-kana / kanto-en
git checkout kanto-tw

# 若為 kanto-tw 且有修改譯文，需先重建字形表：
# python3 tools-tw/build_font.py

make -j4 pokecrystal.gbc
```

每次編譯均會自動執行完整完整性驗證：
- `tools-tw/check_rom_layout.py`：強制驗證 ROM 為標準 2 MB MBC3+RTC 且所有區段位於 Bank `< $80`。
- `tools-tw/check_text_lang.py`：檢查主線地圖無意外殘留未譯英文。
- `tools-tw/check_era1_trainers.py`：驗證 347 組一週目關都訓練家隊伍與《寶可夢 黃》一致。
- `tools-tw/sprite_lists.py --check` / `tools-tw/check_sprite_capacity.py`：驗證地圖精靈表與容量安全。

> 組建產物 `pokecrystal.gbc` 已被 `.gitignore` 忽略，請勿提交 ROM 檔案。

---

## 卡帶與記憶體架構解析（2 MB MBC3+RTC）

Game Boy Color 的 CPU（Sharp LR35902）僅有 **16 位元位址匯流排（64 KB）**，本專案所有四個分支皆嚴格維持零售美版相同的 **2 MB MBC3 + RTC** 規格，確保相容 mGBA、BGB、SameBoy 與市售 MBC3 實體燒錄卡：

| 標頭位址 | 數值 | 意義 |
| :--- | :--- | :--- |
| `$0143`（CGB 旗標） | `$C0` | **Game Boy Color 專用模式**：8.38 MHz 雙倍時脈、雙 VRAM Bank、8 組調色盤 |
| `$0147`（卡帶類型） | `$10` | **`MBC3 + TIMER + RAM + BATTERY`**：支援 ROM／SRAM 切頁、硬體即時時鐘與電池存檔 |
| `$0148`（ROM 容量） | `$06` | **2 MB（2,097,152 B）**，共 128 個 16 KB Bank（`$00`–`$7F`） |
| `$0149`（SRAM 容量） | `$03` | **32 KB（32,768 B）**，共 4 個 8 KB 電池記憶 Bank（`$00`–`$03`） |

### 關鍵工程設計
- **零額外消耗稀有記憶體**：黃版 18 幕片頭、皮卡丘標題畫面與雙套配樂路由皆置於浮動 `ROMX` 區段，開機階段安全借用尚未初始化的 `wOverworldMapBlocks`（`$C800`）作為臨時工作區。
- **12×12 DFS 動態字形快取（`kanto-tw` / `kanto-jp`）**：字形壓縮存於 `ROMX`，畫面出現的字元即時解碼至 **VRAM Bank 1**，切換 Bank 前鎖定中斷避免花屏；`kanto-jp` 並透過 1-byte 日文字典控制碼在 2 MB 內完整容納官方日文文本。
- **開機秒判一／二週目**：開機進入片頭前短暫讀取 SRAM Bank `$01` 校驗碼與 `EVENT_GOT_HM07_FROM_OAK_TW`，即時決定播放黃版或水晶版開場與配樂。
- **大體積多媒體共存**：2 MB 內同時納入初代關都圖磚（~15.9 KB）、10 段皮卡丘 PCM 語音（~90 KB）、皮卡丘互動表情圖（~22 KB）、黃版片頭與標題圖資（~10 KB）與完整雙版本配樂。

---

## 相關文件與授權致謝

- [docs/kanto_eras.md](docs/kanto_eras.md)：關都時代切換（初代／金銀）設計說明
- [PROGRESS.md](PROGRESS.md)：詳細開發進度與系統規格
- [INSTALL.md](INSTALL.md) / [FAQ.md](FAQ.md) / [STYLE.md](STYLE.md) / [ATTRIBUTION.md](ATTRIBUTION.md)

**授權與致謝**（詳見 [ATTRIBUTION.md](ATTRIBUTION.md)）：
- **引擎與反組譯**：[pret/pokecrystal](https://github.com/pret/pokecrystal)、pret/pokeyellow、pret/pokered
- **字形**：Fusion Pixel 12px / 10px（SIL OFL 1.1）、美咲ゴシック第 2（8×8 假名版）
- **台灣譯名表**：52poke 資料（CC BY-NC-SA 3.0，僅限非商業、相同方式分享）
- 《寶可夢》著作權屬於 The Pokémon Company、Nintendo、GAME FREAK。本專案為非商業同人作品。

---

## 更新紀錄（Changelog）

### 2026-12-22 — 多分支全量深掃、日文漢字版重建與白銀山頂更新
- **`kanto-jp`（`v2026.12.22-jp`）**：直接由 `kanto-jp-kana`（官方日版水晶 `BXTJ`＋日版皮卡丘）全面重建 9,450+ 段對話與 590+ 檔案，徹底消除舊版 150+ 處教育漢字誤轉、啟用 1-byte 日文字典控制碼、修復 20 筆圖鑑／18 筆道具／17 筆招式說明，並發布日版水晶 v1.0 基準補丁包。
- **`kanto-jp-kana`**：修正金額 `円` 順序、VIP 拼寫與サファリボール用語，發布日版水晶 v1.0 基準補丁包，全地圖 0 錯誤。
- **`kanto-tw`**：完成第二階段深度掃描，修復 223 處電話與通用對話孤立標點並統一最後 4 處寶貝球譯名。
- **全四分支共通**：白銀山頂最終頭目替換為**冠軍・大木雪成（Champion Yukinari Oak）**（初代未採用妙蛙花隊伍），擊敗後贈送**豐緣船票（`HOENN_TICKET = 0x88`）**。

<details>
<summary>展開早期里程碑（v1.0-m7 / m6 / m5 / M4–M2 開發紀錄）</summary>

#### v1.0-m7 系列（全譯完工、邏輯健檢、黃版視聽還原）
- **`v1.0-m7.4`**（2026-12-21）：移植《寶可夢 黃》完整 18 幕片頭動畫與皮卡丘標題畫面，依 SRAM 存檔狀態在一／二週目之間自動切換黃版／水晶版開場；同步發布多語言補丁包。
- **`v1.0-m7.3`**（2026-12-21）：一週目全面替換《寶可夢 黃》原版音樂，二週目起自動切換為《寶可夢 水晶》配樂。
- **`v1.0-m7.2`**（2026-12-21）：全面深度邏輯健檢與修復，修正寶可夢裝置電話 UI 與 VRAM 顯示問題。
- **`v1.0-m7.1`**（2026-12-20）：全遊戲電話文本 100% 繁中化，達成全劇情與對話完譯里程碑。
- **`v1.0-m7.0`**（2026-12-20）：通用系統對話與對戰塔訓練家全面繁中化。

#### v1.0-m6 系列（全地圖 100% 繁中化與關都／城都體驗修正）
- **`v1.0-m6.10`**（2026-12-20）：達成全遊戲 **389 / 389（100%）** 地圖中文化。
- **`v1.0-m6.5`**（2026-12-20）：新增華藍洞窟，修正飛翔落點、三週目秘傳招式、建築出口與噴霧續用提示。
- **`v1.0-m6.0` – `m6.4`**（2026-12-18 – 12-19）：加入狩獵地帶對戰模式、秘傳 08 碎岩、PKHeX 存檔相容性修正、月見山與冠軍之路 2F 碰撞修正與二週目等級曲線調整。

#### v1.0-m5 與早期基礎建設（M2–M4）
- 完成真新鎮至石英高原一週目關都完結、16 枚徽章城都聯盟、衝浪皮卡丘、正輝的電腦繁中化、黃版原版訓練家立繪與關都徽章圖樣。

</details>
