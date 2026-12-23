# ポケットモンスター クリスタル・カントーへん（4 ブランチ たげんご プロジェクト）

**げんご きりかえ（README）：** [繁體中文](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/blob/kanto-tw/README.md) | [English](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/blob/kanto-tw/README.en.md) | [日本語（漢字）](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/blob/kanto-tw/README.ja.md) | **にほんご（かな・いまここ）**

[pret/pokecrystal](https://github.com/pret/pokecrystal)（ゲームボーイカラー エンジン）を ベースに つくった **ひえいり ファン かくちょう ROM ハック** です。ひょうじゅん **2 MB（MBC3＋RTC）** カセット 1 ぽんに **3 しゅうめ までの ながい ぼうけん** を ぜんぶ しゅうろく！ 1 しゅうめは ピカチュウと いっしょに マサラタウン（『ピカチュウばん』）から たびだち、2 しゅうめで ジョウトちほう（『クリスタルばん』）、3 しゅうめで きんぎん じだいの カントーへ。そして シロガネやまの てっぺんで さいしゅうボス **チャンピオン・ユキナリ** に いどめます。

この プロジェクトは **3＋1 げんごの 4 ブランチ**（にほんご・かなばん、にほんご・かんじばん、はんたいじ ちゅうごくごばん、えいごばん）を メインとして へいこう かいはつ しています。

> **ちゅうい**：この リポジトリでは **ROM ほんたいは いっさい はいふ しません**。じぶんで ようい した こうしき『ポケットモンスター クリスタル』（にほんばん v1.0 `BXTJ` または ほくべいばん v1.0 / v1.1）の ROM に パッチを あてて あそんで ください。パッチを あてた ROM の さいはいふは しないで ください。

---

## ぜん ブランチ いちらん（3＋1 げんご モード）

| ブランチ | げんご・フォント | テキスト もとデータ | しゅつりょく ROM SHA-1（2 MB） | リンク |
| :--- | :--- | :--- | :--- | :--- |
| **`kanto-jp-kana`** | **にほんご・かなばん**（じゅんせい 8×8 みさきフォント＋だくてん） | こうしき にほんばん クリスタル `BXTJ`＋ピカチュウばん かなテキスト | `237f94d3be458807e74e9714315b94fcf6bad380` | [`kanto-jp-kana`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana) |
| **`kanto-jp`** | **にほんご・かんじばん**（10×10 Fusion Pixel DFS・しょう6 かんじ） | `kanto-jp-kana`（`BXTJ`＋ピカチュウばん）から ちょくせつ あんぜん へんかん | `5f0c6689fee8dcbfc623c8c60d3d840f912f49c8` | [`kanto-jp`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp) |
| **`kanto-tw`**（デフォルト） | **はんたいじ ちゅうごくごばん**（12×12 Fusion Pixel DFS） | たいわん こうしき やくめい＋ぜん 389 マップ・ずかん・でんわ 100% | `10e4fceb82fec4472ed51634e8f68d2eeb18db66` | [`kanto-tw`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw) |
| **`kanto-en`** | **えいごばん**（じゅんせい 8×8 エンジン） | ほんけ `pret/pokecrystal` えいご＋しょだい カントー 166 マップ えいやく | `a7bc594ca911fa313ce125990f80b6cf4276ff48` | [`kanto-en`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en) |

> **セーブデータ の ちゅうい**：4 つの ブランチは イベントフラグ（`HOENN_TICKET = 0x88`、`EVENT_GOT_HOENN_TICKET_FROM_OAK = 598`）と 32 KB SRAM こうぞうが きょうつう ですが、もじコードが ちがう ため **8×8 ブランチ（`kanto-jp-kana`・`kanto-en`）と 12×12 DFS ブランチ（`kanto-jp`・`kanto-tw`）の あいだで `.sav` を まぜて つかわない で ください**。

---

## かく ブランチ の しょうかい

### 1. `kanto-jp-kana` — にほんご・かなばん（じゅんせい 8×8 フォント＋だくてん エンジン）
- **ブランチ**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana
- **がめん プレビュー**：
  ![kanto-jp-kana showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-jp-kana/docs/img/kanto_jp_kana_showcase.png)
- **とうじの GBC そのままの 8×8 ひょうじ**：みさきゴシック だい2 ベースの 1 バイト 8×8 かなフォントと、ぎょうかんへの だくてん（`゛`）・はんだくてん（`゜`）じどう びょうが エンジンを とうさい。かるく うごき、ROMX あき ようりょうも やく 199 KB あります。
- **4 ページ きりかえ かな なまえ にゅうりょく**：「ひらがな 1 → ひらがな 2 → カタカナ 1 → カタカナ 2」を きりかえ、そのばで `゛` / `゜` を つけられます。
- **こうしき じゅんきょの ぜんマップ チェック**：にほんばん クリスタル `BXTJ` と ピカチュウばんの せりふを ベースに、`円` の ひょうき・VIP つづり・サファリボール ひょうきを しゅうせいし、エラー 0 けん を かくにん ずみです。

### 2. `kanto-jp` — にほんご・かんじばん（10×10 Fusion Pixel DFS・しょう6 かんじ）
- **ブランチ**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp
- **がめん プレビュー**：
  ![kanto-jp showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-jp/docs/img/kanto_jp_showcase.png)
- **`kanto-jp-kana` から ちょくせつ さいこうちく**：ぜんぶで **9,450 いじょうの かいわ（590 ファイル いじょう）**を `kanto-jp-kana` から ちょくせつ かんじ へんかん（ごへんかん ゼロ）。1 バイト じしょコード（`<POKEMON>`、`<TRAINER>`、`<ROCKET>`、`<PC>` など）で 2 MB に すっきり おさめ、ずかん 20 けん・どうぐ 18 けん・わざ 17 けんの せつめいも ぜんぶ チェック ずみです。

### 3. `kanto-tw` — はんたいじ ちゅうごくごばん（12×12 Fusion Pixel DFS）
- **ブランチ**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw
- **たいわん こうしき やくめい 100%**：Fusion Pixel 12px フォントを VRAM Bank 1 に どうてき キャッシュし、ぜん 389 マップ・251 ひきの ずかん・でんわ かいわを 100% はんたいじか。PKHeX との そうほうこう ごかんにも たいおう しています。

### 4. `kanto-en` — えいごばん（じゅんせい 8×8 エンジン）
- **ブランチ**：https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en
- **がめん プレビュー**：
  ![kanto-en showcase](https://raw.githubusercontent.com/Jerrytyhuang/pokecrystal-kanto-tw/kanto-en/docs/img/kanto_en_showcase.png)
- **じゅんせい 8×8 えいご エンジン**：ほんけ `pret/pokecrystal` の えいご テキストを ふくげん しつつ、しょだい カントー 166 マップ・こんごう 29 マップ・しょだい トレーナー 213 にん・せんよう どうぐ（`OAK'S PARCEL`、`POKé FLUTE`、`HM08`、`HOENN TICKET`）を ぜんぶ えいごか しています。

---

## 4 ブランチ きょうつうの おもな とくちょう

1. **3 しゅうめ までの ながい ぼうけん**：
   - **1 しゅうめ（しょだい カントー・ピカチュウばん）**：マサラタウンから つれている ピカチュウ（10 しゅの PCM ボイス つき）と たびだち、8 つの ジム・347 にんの ピカチュウばん トレーナー・サファリゾーン せんとう・ひでん 08 いわくだきを こえて でんどういり！
   - **2 しゅうめ（ジョウトちほう・クリスタルばん）**：オーキドはかせ から「たきのぼり」を もらい、22 ばんどうろ から ワカバタウンへ。16 この バッジと ポケモンリーグを めざします。
   - **3 しゅうめ（きんぎん カントー＆シロガネやま）**：きんぎん じだいの カントー（[docs/kanto_eras.md](docs/kanto_eras.md)）へ いこう。シロガネやまの てっぺんでは しょだい ぼつデータの フシギバナ チームを つかう **チャンピオン・ユキナリ** と たたかえ、かつと **ホウエンチケット（`HOENN_TICKET`）** を もらえます。
2. **1 しゅうめ／2 しゅうめ じどう きりかえ OP・タイトル・BGM**：
   - **1 しゅうめ**：ピカチュウばん 18 シーンの オープニング・ピカチュウ タイトルがめん・ピカチュウばん BGM。
   - **2 しゅうめ いこう**：きどうじに SRAM を チェックし、クリスタルばんの スイクン OP・タイトル・BGM へ じどう きりかえ。

### きょうつう スクリーンショット

![ピカチュウばん・クリスタルばん タイトル じどう きりかえ](docs/img/v1.0-m7.4_yellow_title_grid.png)
![1しゅうめ カントーへん がめん](docs/img/round1_m2_overview_grid.png)
![2しゅうめ ジョウトへん がめん](docs/img/round2_m4_overview_grid.png)

---

## パッチの ダウンロード と あてかた

さいしん パッチは [GitHub Releases](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases) から ダウンロード できます：

| Release | なかみ | たいおう ベース ROM | せつめい |
| :--- | :--- | :--- | :--- |
| **[`v2026.12.22-all`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/tag/v2026.12.22-all)**（さいしん） | [`pokecrystal-kanto-tw-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-tw-v2026.12.22.zip)<br>[`pokecrystal-kanto-en-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-en-v2026.12.22.zip)<br>[`pokecrystal-kanto-jp-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-jp-v2026.12.22.zip)<br>[`pokecrystal-kanto-jp-kana-v2026.12.22.zip`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/releases/download/v2026.12.22-all/pokecrystal-kanto-jp-kana-v2026.12.22.zip) | **はんたいじ／えいご**：ほくべいばん v1.1 / v1.0<br>**かんじ／かな**：にほんばん `BXTJ` / ほくべいばん v1.1<br>v1.1: `f2f52230b536214ef7c9924f483392993e226cfb`<br>v1.0: `f4cd194bdee0d04ca4eac29e09b8e4e9d818c133`<br>`BXTJ`: `95127b901bbce2407daf43cce9f45d4c27ef635d` | ぜん 4 げんご さいしん パック（16 こ `.bps`／`.ips`）、100% けんしょうずみ |

[Floating IPS (Flips)](https://github.com/Alcaro/Flips) または どうこん スクリプトで あてて ください：

```sh
python3 tools-tw/apply_patch.py ベースROM.gbc パッチ.bps しゅつりょく.gbc
sha1sum しゅつりょく.gbc
```

---

## ソース からの ビルド

[rgbds](https://rgbds.gbdev.io/) 1.0.x と Python 3 が ひつよう です：

```sh
# すきな ブランチを えらぶ：kanto-jp-kana / kanto-jp / kanto-tw / kanto-en
git checkout kanto-jp-kana
make -j4 pokecrystal.gbc
```

ビルドじに `check_rom_layout.py`（2 MB MBC3+RTC チェック）・`check_text_lang.py`・`check_era1_trainers.py`（347 にんの しょだい トレーナー チェック）が じどうで はしります。

---

## カセット の しよう（2 MB MBC3+RTC）

| ヘッダ ばんち | あたい | ないよう |
| :--- | :--- | :--- |
| `$0143`（CGB フラグ） | `$C0` | ゲームボーイカラー せんよう（8.38 MHz ばいそく・2 バンク VRAM・8 パレット） |
| `$0147`（カセット しゅべつ） | `$10` | `MBC3 + TIMER + RAM + BATTERY`（バンク きりかえ・とけい RTC・でんち セーブ） |
| `$0148`（ROM ようりょう） | `$06` | 2 MB（2,097,152 バイト・16 KB × 128 バンク `$00`–`$7F`） |
| `$0149`（SRAM ようりょう） | `$03` | 32 KB（32,768 バイト・8 KB × 4 バンク `$00`–`$03`） |

---

## かんれん ドキュメント・クレジット・こうしん りれき

- ドキュメント：[docs/kanto_eras.md](docs/kanto_eras.md) · [PROGRESS.md](PROGRESS.md) · [INSTALL.md](INSTALL.md) · [FAQ.md](FAQ.md) · [ATTRIBUTION.md](ATTRIBUTION.md)
- クレジット：[pret/pokecrystal](https://github.com/pret/pokecrystal)、pret/pokeyellow、pret/pokered、みさきゴシック だい2、Fusion Pixel（SIL OFL 1.1）、52poke（CC BY-NC-SA 3.0）。『ポケットモンスター』の ちょさくけんは The Pokémon Company・Nintendo・GAME FREAK に ぞくします。

<details>
<summary>こうしん りれき（Changelog）</summary>

- **2026-12-22**：`kanto-jp` を `kanto-jp-kana`（`BXTJ`＋ピカチュウばん）から ちょくせつ さいこうちく し `v2026.12.22-jp` を こうかい；`kanto-tw` だい 2 だんかい せいさ かんりょう；ぜん 4 ブランチの シロガネやまに **チャンピオン・ユキナリ** と **ホウエンチケット**（`HOENN_TICKET = 0x88`）を じっそう。
- **2026-12-21（`v1.0-m7.4`）**：ピカチュウばん 18 シーン OP・タイトルがめん・BGM じどう きりかえを じっそう。
- **2026-12-20（`v1.0-m6.10`–`m7.1`）**：ぜん 389 マップ＆でんわ テキスト かんぜん ほんやく たっせい。

</details>
