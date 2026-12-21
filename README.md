# ポケットモンスター クリスタル・カントー編（日本語・漢字版 / 8×8 美咲フォント・小6教育漢字準拠）

![kanto-jp showcase](docs/img/kanto_jp_showcase.png)

ゲームボーイカラー版『ポケットモンスター クリスタル』をベースに、**カントー地方（ピカチュウ版準拠）→ ジョウト地方 → 真・カントー地方**の 3 周目ストーリーを楽しめる拡張 ROM ハックの **日本語・漢字モードブランチ（`kanto-jp`）** です。

> **ひらがな・カタカナのみの純正 8×8 版** をお探しの場合は [`kanto-jp-kana`](https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana) ブランチをご利用ください。

## 主な特徴
- **8×8 ネイティブサイズ 1 タイル漢字 DFS エンジン（`JP8` / 美咲ゴシック第2）**：1 文字あたり 8×8 ピクセル（1 タイル）の動的フォントキャッシュ（VRAM 96 スロット常駐）を採用。従来の 12×12 フォントのような枠はみ出しや行間圧迫を解消し、1 行最大 18 文字のゆったりとした読みやすさを実現しました（全 931 グリフ収録：ひらがな・カタカナ・全角記号・教育漢字 752 字）。
- **日本小学校 6 年生「教育漢字（1,026 字）」基準に完全準拠**：文部科学省 2020 年度指導要領の小学 1〜6 年生教育漢字に合わせ、全 872 マップ・データおよび UI テキストを正規化。教育漢字外の難読漢字はすべてひらがなへ統一し、日常的なひらがな語句は適切な小 6 までの漢字へ表記を統一しています。
- **4 ページ式 8×8 かな名前入力画面（BW スタイル）**：漢字モードでも名前入力はひらがな・カタカナ 4 ページ式（`SELECT` または「かえる」で切替、`゛`/`゜` 濁点・半濁点対応）で快適に操作できます。
- **カントー 3 周目フルコンテンツ収録**：1 周目ピカチュウ版オープニング＆タイトル、連れているピカチュウの会話、サファリゾーン、347 名の初代トレーナーパーティ、2 周目以降のジョウト＆クリスタル本編を完全収録。
- **標準 2 MB（MBC3 + RTC）仕様**：実機・フラッシュカート・主要 GBC エミュレータで動作します。
- ※ 文字コード体系が異なるため、セーブデータ（`.sav`）は純かな版（`kanto-jp-kana`）と非互換です。

## パッチ適用方法

北米版『Pokémon Crystal』のクリーンな ROM を用意し、以下のパッチを適用してください。

| パッチファイル | 対応ベース ROM | SHA-1 |
| :--- | :--- | :--- |
| `patches/pokecrystal-kanto-jp.bps` | US v1.0 (`f4cd194bdee0d04ca4eac29e09b8e4e9d818c133`) | `5c3c48c1ad560aed246062277e2385a8884c4033` |
| `patches/pokecrystal-kanto-jp.ips` | US v1.0 / US v1.1 (`f2f52230b536214ef7c9924f483392993e226cfb`) | `51d819e9fc7e6a2ac1f49317d73f9a8c29532385` |

- **出力 ROM (`pokecrystal.gbc`, 2 MB, MBC3+TIMER+RAM+BATTERY)** SHA-1：`2cd505a8f908ad1b38d00842fffd1a6ec52966f5`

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
| `kanto-jp` | 日本語・漢字モード（8×8 美咲 DFS・小6教育漢字準拠） | https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp |
| `kanto-jp-kana` | 日本語・ひらがな／カタカナモード（純正 8×8） | https://github.com/Jerrytyhuang/pokecrystal-kanto-tw/tree/kanto-jp-kana |
