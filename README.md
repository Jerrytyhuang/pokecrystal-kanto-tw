# ポケットモンスター クリスタル・カントー編（多言語 4 ブランチプロジェクト）

**言語切替（README）：** [繁體中文](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/blob/kanto-tw/README.md) | [English](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/blob/kanto-tw/README.en.md) | **日本語（漢字・現在）** | [にほんご（かな）](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/blob/kanto-tw/README.ja-kana.md)

[pret/pokecrystal](https://github.com/pret/pokecrystal)（第 2 世代ゲームボーイカラーエンジン）をベースに制作した**非営利ファン拡張 ROM ハック**です。標準 **2 MB（MBC3＋RTC）** カートリッジ 1 本に**3 周目構成の壮大な物語**を収録——1 周目はピカチュウを連れた初代カントー（『ピカチュウ版』準拠）から始まり、2 周目でジョウト地方（『クリスタル版』本編）、3 周目で金銀時代のカントー地方へ進み、シロガネ山頂で最終ボス**チャンピオン・ユキナリ（大木雪成）**に挑みます。

本リポジトリは **3＋1 言語の 4 ブランチ**（日本語・漢字版、日本語・純かな版、繁体字中国語版、英語版）を主軸として並行開発しています。

> **免責事項**：本プロジェクトは**ROM 本体を一切配布しません**。ご自身で合法的に用意した公式『ポケットモンスター クリスタル』（日本版 v1.0 `BXTJ` または北米版 v1.0 / v1.1）の ROM にパッチを適用してご利用ください。パッチ適用済み ROM の再配布は厳禁です。

---

## 全ブランチ一覧（3＋1 言語モード）

| ブランチ | 言語・フォント方式 | テキスト基準 | 出力 ROM SHA-1（2 MB） | リンク |
| :--- | :--- | :--- | :--- | :--- |
| **`kanto-jp`** | **日本語・漢字版**（10×10 Fusion Pixel DFS・小 6 教育漢字） | `kanto-jp-kana`（公式日本版クリスタル `BXTJ`＋ピカチュウ版）から直接安全変換 | `5f0c6689fee8dcbfc623c8c60d3d840f912f49c8` | [`kanto-jp`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp) |
| **`kanto-jp-kana`** | **日本語・純かな版**（純正 8×8 美咲フォント＋行間濁点） | 公式日本版クリスタル `BXTJ`＋ピカチュウ版純正かなテキスト | `237f94d3be458807e74e9714315b94fcf6bad380` | [`kanto-jp-kana`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana) |
| **`kanto-tw`**（既定） | **繁体字中国語版**（12×12 Fusion Pixel DFS・台湾公式訳） | 52poke 台湾公式訳名＋全 389 マップ・図鑑・電話 100% 翻訳 | `10e4fceb82fec4472ed51634e8f68d2eeb18db66` | [`kanto-tw`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw) |
| **`kanto-en`** | **英語版**（純正 8×8 オリジナルエンジン） | 上流 `pret/pokecrystal` 純正英語＋初代カントー 166 マップ完全英訳 | `a7bc594ca911fa313ce125990f80b6cf4276ff48` | [`kanto-en`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en) |

> **セーブデータ互換性の注意**：全 4 ブランチでイベントフラグ（`HOENN_TICKET = 0x88`、`EVENT_GOT_HOENN_TICKET_FROM_OAK = 598`）と 32 KB SRAM 構造を統一していますが、文字コード体系が異なるため **12×12 DFS ブランチ（`kanto-jp`・`kanto-tw`）と純正 8×8 ブランチ（`kanto-jp-kana`・`kanto-en`）間での `.sav` 共有は非推奨**です。

---

## 各ブランチ詳細

### 1. `kanto-jp` — 日本語・漢字版（10×10 Fusion Pixel DFS・小 6 教育漢字準拠）
- **ブランチ**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp
- **実機スクリーンショット**：
  ![kanto-jp showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-jp/docs/img/kanto_jp_showcase.png)
- **公式日本語版からの直接再構築**：全 **9,450 以上の会話ブロック（590 ファイル超）**を `kanto-jp-kana`（公式日本版クリスタル `BXTJ`＋ピカチュウ版）から直接変換。境界判定付きの安全な教育漢字変換（最長一致 325 語＋文脈保護 50 ルール・誤変換ゼロ）と分かち書き空白の除去を実施しました。
- **高視認性 10×10 漢字フォント＆禁則折り返し**：`fusion-pixel-10px-monospaced-ja`（1,058 文字）を 12×12 セル中央に配置し、動的計画法による禁則処理付き `<= 18` タイル折り返しを適用。内蔵 1 バイト辞書コード（`<POKEMON>`、`<TRAINER>`、`<ROCKET>`、`<PC>`、`<KOKO_WA>`、`<ROUTE>`、`<……>`、`<WATASHI>`、`<TM>`、`<KOUGEKI>`）と `Map Scripts 26–29` の再配置により、標準 2 MB 枠へ完全に収めています。
- **全量品質監査 0 エラー**：図鑑 20 件・道具説明 18 件・わざ説明 17 件・メニュー表記を全面修正し、30,308 行・3,633 コンパイル済みテキストの監査でエラー 0 件を確認済みです。

### 2. `kanto-jp-kana` — 日本語・純かな版（純正 8×8 フォント＋行間濁点エンジン）
- **ブランチ**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana
- **実機スクリーンショット**：
  ![kanto-jp-kana showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-jp-kana/docs/img/kanto_jp_kana_showcase.png)
- **当時の GBC そのままの 8×8 表現**：美咲ゴシック第 2 ベースの 1 バイト 8×8 かなフォントと行間濁点（`゛`）・半濁点（`゜`）自動描画エンジンを搭載。4 ページ切替式のかな名前入力画面を備え、ROMX 空き容量は約 199 KB を確保しています。
- **公式準拠の徹底監査**：`BXTJ`＋ピカチュウ版の純正かな台詞をベースに、金額表記（`円` の語順）、VIP 表記、サファリボール表記を整備し、全マップ監査エラー 0 件を達成しています。

### 3. `kanto-tw` — 繁体字中国語版（12×12 Fusion Pixel DFS）
- **ブランチ**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw
- **12×12 繁体字中国語エンジン**：Fusion Pixel 12px 等幅フォントを VRAM Bank 1 へ動的キャッシュし、長名称の自動圧縮表示（`place_string_sq`）に対応。全 389 マップ・図鑑 251 種・電話会話を台湾公式訳名（52poke）へ完全統一し、孤立句読点 223 箇所も修正済みです。
- **PKHeX 双方向互換**：メインセーブ（SRAM Bank `$01`）を北米版互換構造に保ち、中国語名は Bank `$00` の `Kanto TW Names` へチェックサム付きで保存します。

### 4. `kanto-en` — 英語版（純正 8×8 エンジン）
- **ブランチ**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en
- **実機スクリーンショット**：
  ![kanto-en showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-en/docs/img/kanto_en_showcase.png)
- **純正 8×8 英語環境**：12×12 DFS を外し、上流 `pret/pokecrystal` の公式英語テキストを完全復元しつつ、初代カントー 166 マップ・混合 29 マップ・初代トレーナー 213 名・専用道具（`OAK'S PARCEL`、`POKé FLUTE`、`HM08`、`HOENN TICKET`）をすべて英語化しています。

---

## 全ブランチ共通の主な特徴

1. **3 周目構成のクロスジェネレーション冒険**：
   - **1 周目（初代カントー・ピカチュウ版準拠）**：マサラタウンから連れているピカチュウ（10 種の PCM ボイス収録）と旅立ち、初代カントー 8 ジム・347 名のピカチュウ版トレーナー・サファリゾーン戦闘・ひでん 08 いわくだきを経て殿堂入り。
   - **2 周目（ジョウト地方・クリスタル版）**：オーキド博士から「たきのぼり」を受け取り、22 番道路からワカバタウンへ。レベルカーブ調整済みのジョウト編と 16 バッジ・ポケモンリーグを攻略。
   - **3 周目（金銀カントー＆シロガネ山頂）**：金銀時代のカントー（[docs/kanto_eras.md](docs/kanto_eras.md)）へ移行。シロガネ山頂の最終ボスは初代没データのフシギバナ編成を率いる**チャンピオン・ユキナリ**へ刷新され、勝利すると**ホウエンチケット（`HOENN_TICKET`）**を入手できます。
2. **1 周目／2 周目 自動切替オープニング・タイトル・BGM**：
   - **1 周目**：ピカチュウ版 18 シーンのオープニング、ピカチュウタイトル画面、カントー全編ピカチュウ版オリジナル BGM を再生。
   - **2 周目以降**：起動時に SRAM フラグを即座に判定し、クリスタル版のスイクンオープニング・タイトル画面・クリスタル版 BGM へ自動切替。

### 共通スクリーンショット

![ピカチュウ版・クリスタル版タイトル自動切替](docs/img/v1.0-m7.4_yellow_title_grid.png)
![1周目カントー編実機画面](docs/img/round1_m2_overview_grid.png)
![2周目ジョウト編＆UI画面](docs/img/round2_m4_overview_grid.png)

---

## パッチのダウンロードと適用方法

最新のパッチは [GitHub Releases](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases) から入手できます：

| Release | 収録パッチ | 対応ベース ROM | 備考 |
| :--- | :--- | :--- | :--- |
| **[`v2026.12.22-all`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/tag/v2026.12.22-all)**（最新） | [`pokecrystal-kanto-tw-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-tw-v2026.12.22.zip)<br>[`pokecrystal-kanto-en-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-en-v2026.12.22.zip)<br>[`pokecrystal-kanto-jp-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-jp-v2026.12.22.zip)<br>[`pokecrystal-kanto-jp-kana-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-jp-kana-v2026.12.22.zip) | **繁中／英語**：北米版クリスタル v1.1 / v1.0<br>**日文漢字／純かな**：日本版 `BXTJ` / 北米版 v1.1<br>v1.1: `f2f52230b536214ef7c9924f483392993e226cfb`<br>v1.0: `f4cd194bdee0d04ca4eac29e09b8e4e9d818c133`<br>`BXTJ`: `95127b901bbce2407daf43cce9f45d4c27ef635d` | 全 4 言語の最新統合リリース（全 16 個の `.bps`／`.ips` パッチ）、100% 往復検証済み |

[Floating IPS (Flips)](https://github.com/Alcaro/Flips) または同梱スクリプトで適用します：

```sh
python3 tools-tw/apply_patch.py ベースROM.gbc パッチ.bps 出力.gbc
sha1sum 出力.gbc
```

---

## ソースからのビルド

[rgbds](https://rgbds.gbdev.io/) 1.0.x と Python 3 が必要です：

```sh
# 任意のブランチを選択：kanto-jp / kanto-jp-kana / kanto-tw / kanto-en
git checkout kanto-jp
make -j4 pokecrystal.gbc
```

ビルド時に `check_rom_layout.py`（2 MB MBC3+RTC 検証）・`check_text_lang.py`・`check_era1_trainers.py`（347 名の初代トレーナー検証）が自動実行されます。

---

## カートリッジ仕様（2 MB MBC3+RTC）

| ヘッダ番地 | 値 | 内容 |
| :--- | :--- | :--- |
| `$0143`（CGB フラグ） | `$C0` | ゲームボーイカラー専用（8.38 MHz 倍速・2 バンク VRAM・8 パレット） |
| `$0147`（カートリッジ種別） | `$10` | `MBC3 + TIMER + RAM + BATTERY`（ROM/SRAM バンク切替・RTC・電池セーブ） |
| `$0148`（ROM 容量） | `$06` | 2 MB（2,097,152 バイト・16 KB × 128 バンク `$00`–`$7F`） |
| `$0149`（SRAM 容量） | `$03` | 32 KB（32,768 バイト・8 KB × 4 バンク `$00`–`$03`） |

---

## 関連ドキュメント・ライセンス・更新履歴

- ドキュメント：[docs/kanto_eras.md](docs/kanto_eras.md) · [PROGRESS.md](PROGRESS.md) · [INSTALL.md](INSTALL.md) · [FAQ.md](FAQ.md) · [ATTRIBUTION.md](ATTRIBUTION.md)
- 謝辞：[pret/pokecrystal](https://github.com/pret/pokecrystal)、pret/pokeyellow、pret/pokered、Fusion Pixel（SIL OFL 1.1）、美咲ゴシック第 2、52poke 台湾訳名表（CC BY-NC-SA 3.0）。『ポケットモンスター』の著作権は The Pokémon Company・Nintendo・GAME FREAK に帰属します。

<details>
<summary>更新履歴（Changelog）</summary>

- **2026-12-22**：`kanto-jp` を `kanto-jp-kana`（`BXTJ`＋ピカチュウ版）から直接再構築（9,450+ ブロック・誤変換ゼロ・1 バイト辞書圧縮）し `v2026.12.22-jp` を公開；`kanto-tw` 第 2 段階精査完了；全 4 ブランチのシロガネ山頂に**チャンピオン・ユキナリ**と**ホウエンチケット**（`HOENN_TICKET = 0x88`）を実装。
- **2026-12-21（`v1.0-m7.4`）**：ピカチュウ版 18 シーン OP・タイトル画面・BGM 自動切替を実装。
- **2026-12-20（`v1.0-m6.10`–`m7.1`）**：全 389 マップ＆電話テキスト完全翻訳達成。

</details>
