# ポケットモンスター クリスタル・カントー完全版（日本語版 / `kanto-jp`）

[`pokecrystal-kanto-tw`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw) の **純日本語ブランチ（`kanto-jp`）** です。
`pret/pokecrystal`（北米版クリスタル）をベースにした「カントー第1世代（ピカチュウ版準拠）→ ジョウト第2世代（クリスタル版）→ 3年後のカントー」3部作構成のゲーム内容を 100% 維持しつつ、**12×12 動的フォントエンジン（DFS）** を活用して、全 915 ファイルのテキスト・UI・50音入力画面を漢字＋ひらがな／カタカナの日本語へと完全ローカライズしています。

- **繁體中文版（デフォルトブランチ）**: [`kanto-tw`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw)
- **英語版（ネイティブ 8×8 フォント）**: [`kanto-en`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en)
- **日本語版（12×12 DFS 漢字＋かな混在）**: [`kanto-jp`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp)

![日本語版ゲーム画面](docs/img/kanto_jp_showcase.png)

## 主な特徴

- **3部作フルキャンペーンを完全継承**：
  - **第1周（カントー編・ピカチュウ版準拠）**：イエロー版タイトル画面、マサラタウンから始まる冒険、ピカチュウ版のトレーナー構成（347組検証済み）、サファリゾーン、シルフカンパニー、ミュウツーなど。
  - **第2周（ジョウト編・クリスタル版）**：殿堂入り・クリア後にクリスタル版タイトル画面へ切り替わり、3年後のジョウト地方へ。
  - **第3周（3年後のカントー編）**：ジョウト制覇後、変化したカントー地方とシロガネ山でのレッド戦。
- **12×12 動的フォント（DFS）による漢字＋かな表示**：
  - 全文スキャンにより **1,443 文字** の日本語グリフ（ひらがな・カタカナ・漢字・全角記号）を `gfx/kanto_tw/font_12x12.bin`（38,088 バイト）に収録。
  - 50音順ひらがな・カタカナ・濁音／半濁音・全角英数に対応した **14 ページ × 15 文字** の日本語ネーム入力画面を実装。
  - メニュー・戦闘・図鑑・アイテム・ステータス画面の日本語ラベル画像を再描画。

## パッチ適用方法（ROM を自前ビルドせずに遊ぶ場合）

北米版『Pokémon Crystal』のクリーン ROM（v1.0 または v1.1）をご用意のうえ、`patches/` 内のパッチを適用してください。

| ファイル | 対応ベース ROM | SHA-1 |
| --- | --- | --- |
| `patches/pokecrystal-kanto-jp.bps` | Crystal US v1.0 (`f4cd194bdee0d04ca4eac29e09b8e4e9d818c133`) | `436b9c132f198dc27d9eac767c8373370c2829f2` |
| `patches/pokecrystal-kanto-jp.ips` | Crystal US v1.0 / v1.1 (`f2f52230b536214ef7c9924f483392993e226cfb`) | `75f1eec6d29f237d1a81de7d86af9b4b84b61c0d` |
| 出力 ROM (`pokecrystal.gbc`) | 2 MB / MBC3+TIMER+RAM+BATTERY | `a0e737402cefa45294e33fd91a14763a7effc0c6` |

Python スクリプトで適用する場合：

```bash
python3 tools-tw/apply_patch.py path/to/pokecrystal_us_v10.gbc patches/pokecrystal-kanto-jp.bps pokecrystal-kanto-jp.gbc
```

## ソースからのビルド方法

[RGBDS](https://rgbds.gbdev.io/)（`rgbasm` / `rgblink` / `rgbfix` / `rgbgfx`）および Python 3 が必要です。

```bash
# （テキスト編集後のみ）12×12 日本語フォントと文字マップを再生成
python3 tools-tw/build_font.py

# ROM のビルドと自動検証（レイアウト・言語・第1世代トレーナー・グリフ容量）
make -j4 pokecrystal.gbc
```

## 検証済み項目

- `check_rom_layout.py`: `OK (pokecrystal.gbc: 2 MB, MBC3+RTC, all banks < $80)`
- `check_text_lang.py`: 0 English dialogue lines in slice maps
- `check_era1_trainers.py`: `OK (347 era-1 trainer parties match Pokemon Yellow)`
- `check_glyph_capacity.py`: 全 10 画面検証通過
- `check_script_banks.py`: 0 cross-bank script pointers
- PyBoy 実機エミュレーション検証：第1周（イエロー版タイトル〜オーキド博士〜名前選択・50音入力）および第2周（クリスタル版タイトル）表示確認済み
- BPS / IPS パッチ：US v1.0・v1.1 ベース ROM からのビット一致生成を確認済み

## ライセンス・謝辞

- ベース逆アセンブル：[pret/pokecrystal](https://github.com/pret/pokecrystal)
- 12×12 ピクセルフォント：[Fusion Pixel Font](https://github.com/TakWolf/fusion-pixel-font)
- カントー3部作拡張・DFS エンジン：[Jerrytyhuang/pokecrystal-kanto-tw](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw)
