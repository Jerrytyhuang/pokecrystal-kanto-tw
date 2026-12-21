# ポケットモンスター クリスタル・カントー編（日本語・漢字版 / 10×10 Fusion Pixel フォント・小6教育漢字準拠）

![kanto-jp showcase](docs/img/kanto_jp_showcase.png)

ゲームボーイカラー版『ポケットモンスター クリスタル』をベースに、**カントー地方（ピカチュウ版準拠）→ ジョウト地方 → 真・カントー地方**の 3 周目ストーリーを楽しめる拡張 ROM ハックの **日本語・漢字モードブランチ（`kanto-jp`）** です。

> **ひらがな・カタカナのみの純正 8×8 版** をお探しの場合は [`kanto-jp-kana`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana) ブランチをご利用ください。

## 主な特徴
- **10×10 Fusion Pixel (`ja`) 漢字 DFS エンジン（12×12 セル中央配置）**：`fusion-pixel-10px-monospaced-ja`（10×10 ピクセル）を 12×12 DFS セル中央に配置し、上下左右 1px の余白を確保。8×8 よりくっきり鮮明で、12×12 よりすっきり軽やかな視認性を実現しました（全 1,058 グリフ収録 / 10 チャンク 28,848 bytes）。
- **日本小学校 6 年生「教育漢字（1,026 字）」基準に完全準拠**：文部科学省 2020 年度指導要領の小学 1〜6 年生教育漢字に合わせ、全 872 マップ・データおよび UI テキストを正規化。教育漢字外の難読漢字はすべてひらがなへ統一し、日常的なひらがな語句は適切な小 6 までの漢字へ表記を統一しています。
- **かな名前入力画面（ページ切替式・漢字 IME なし）**：漢字モードでも名前入力はかな入力でシンプルに操作できます。
- **カントー 3 周目フルコンテンツ収録**：1 周目ピカチュウ版オープニング＆タイトル、連れているピカチュウの会話、サファリゾーン、347 名の初代トレーナーパーティ、2 周目以降のジョウト＆クリスタル本編を完全収録。
- **標準 2 MB（MBC3 + RTC）仕様**：実機・フラッシュカート・主要 GBC エミュレータで動作します。
- ※ 文字コード体系が異なるため、セーブデータ（`.sav`）は純かな版（`kanto-jp-kana`）と非互換です。

## パッチ適用方法

北米版『Pokémon Crystal』のクリーンな ROM を用意し、以下のパッチを適用してください。

| パッチファイル | 対応ベース ROM | SHA-1 |
| :--- | :--- | :--- |
| `patches/pokecrystal-kanto-jp.bps` | US v1.0 (`f4cd194bdee0d04ca4eac29e09b8e4e9d818c133`) | `dc9026b5adf5de2f2d72aa65473687aa8b72bd6b` |
| `patches/pokecrystal-kanto-jp.ips` | US v1.0 / US v1.1 (`f2f52230b536214ef7c9924f483392993e226cfb`) | `b4c402a8b80ef511e4d14987aa140ea056980c7d` |

- **出力 ROM (`pokecrystal.gbc`, 2 MB, MBC3+TIMER+RAM+BATTERY)** SHA-1：`e4bfae8c73b58082d7d1015ba104dc756e66f479`

```bash
python3 tools-tw/apply_patch.py pokecrystal-us-v10.gbc patches/pokecrystal-kanto-jp.bps pokecrystal-kanto-jp.gbc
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
| `kanto-jp` | 日本語・漢字モード（10×10 Fusion Pixel DFS・小6教育漢字準拠） | https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp |
| `kanto-jp-kana` | 日本語・ひらがな／カタカナモード（純正 8×8） | https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana |
