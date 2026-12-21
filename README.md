# ポケットモンスター クリスタル・カントー編（日本語・かな版 / 8×8 原生フォント）

![kanto-jp-kana showcase](docs/img/kanto_jp_kana_showcase.png)

ゲームボーイカラー版『ポケットモンスター クリスタル』をベースに、**カントー地方（ピカチュウ版準拠）→ ジョウト地方 → 真・カントー地方**の 3 周目ストーリーを楽しめる拡張 ROM ハックの **純正 8×8 日本語かな（ひらがな・カタカナ）ブランチ（`kanto-jp-kana`）** です。

> **漢字まじり版（12×12 フォント）** をお探しの場合は [`kanto-jp`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp) ブランチをご利用ください。

## 主な特徴
- **純正 8×8 日本語かなフォント＆濁点・半濁点エンジン**：当時のゲームボーイ版『金・銀・クリスタル』と同じ 1 バイト 8×8 ピクセルフォント（美咲ゴシック第2ベース）と、行間への濁点（`゛`）・半濁点（`゜`）自動描画を実装。
- **4 ページ式 8×8 かな名前入力画面**：`SELECT` または「かえる」で「ひらがな１ → ひらがな２（濁点・半濁点・数字・記号）→ カタカナ１ → カタカナ２」を切り替え、入力直後の文字に `゛` / `゜` を付与できます。
- **カントー 3 周目フルコンテンツ収録**：1 周目ピカチュウ版オープニング＆タイトル、連れているピカチュウの会話、サファリゾーン、347 名の初代トレーナーパーティ、2 周目以降のジョウト＆クリスタル本編を完全収録。
- **標準 2 MB（MBC3 + RTC）仕様**：全 124 ROMX バンク使用（空き容量 約 199.4 KB）。実機・フラッシュカート・主要 GBC エミュレータで動作します。
- ※ フォント・文字コード体系が異なるため、セーブデータ（`.sav`）は漢字版（`kanto-jp`）と非互換です。

## パッチ適用方法

北米版『Pokémon Crystal』のクリーンな ROM を用意し、以下のパッチを適用してください。

| パッチファイル | 対応ベース ROM | SHA-1 |
| :--- | :--- | :--- |
| `patches/pokecrystal-kanto-jp-kana.bps` | US v1.0 (`f4cd194bdee0d04ca4eac29e09b8e4e9d818c133`) | `d9c98a63aecca0b9ae3c6b00f450fe4e7b1abce3` |
| `patches/pokecrystal-kanto-jp-kana.ips` | US v1.0 / US v1.1 (`f2f52230b536214ef7c9924f483392993e226cfb`) | `c3df6201705f6402c087871a9d63c05ffdfcb192` |

- **出力 ROM (`pokecrystal.gbc`, 2 MB, MBC3+TIMER+RAM+BATTERY)** SHA-1：`e04ff98292cb88c345d97fa37387ee118b7a9371`

```bash
python3 tools-tw/apply_patch.py pokecrystal-us-v10.gbc patches/pokecrystal-kanto-jp-kana.bps pokecrystal-kanto-jp-kana.gbc
```

## ソースからのビルド

RGBDS と Python 3 がインストールされた環境で実行します：

```bash
make -j4 pokecrystal.gbc
```

## 他言語・他モードブランチ

| ブランチ | 言語・文字方式 | リンク |
| :--- | :--- | :--- |
| `kanto-tw` | 繁体字中国語（12×12 DFS） | https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-tw |
| `kanto-en` | 英語（純正 8×8） | https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-en |
| `kanto-jp` | 日本語・漢字モード（12×12 DFS） | https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp |
| `kanto-jp-kana` | 日本語・ひらがな／カタカナモード（純正 8×8） | https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana |
