#!/usr/bin/env python3
"""Port Japanese text from `kanto-jp` branch into `kanto-jp-kana` (native 8x8 pure Kana).

- Pure text/data/map files: read from `kanto-jp`, convert Kanji/fullwidth/ASCII to pure Kana,
  wrap long dialogue lines to <= 17 chars for 8x8 textboxes.
- Engine/mobile files: preserve `kanto-en`'s DFS-free 8x8 code, and replace matching
  text-only label blocks with pure-Kana versions from `kanto-jp`.
"""
import re
import subprocess
import sys
from pathlib import Path
import fugashi
import jaconv
import pykakasi

ROOT = Path(__file__).resolve().parent.parent

tagger = fugashi.Tagger()
kks = pykakasi.kakasi()

# Curated Pokémon & Japanese game-term readings (applied longest-match before fugashi)
POKEMON_TERMS = [
    # High-priority multi-kanji game terms where morphological analyzers often misread
    ("四天王", "してんのう"),
    ("殿堂入り", "でんどういり"),
    ("殿堂", "でんどう"),
    ("一番道路", "１ばんどうろ"),
    ("番道路", "ばんどうろ"),
    ("水道", "すいどう"),
    ("研究所", "けんきゅうじょ"),
    ("発電所", "はつでんしょ"),
    ("遊園地", "ゆうえんち"),
    ("博物館", "はくぶつかん"),
    ("図書館", "としょかん"),
    ("百貨店", "デパート"),
    ("自転車", "じてんしゃ"),
    ("釣竿", "つりざお"),
    ("釣り竿", "つりざお"),
    ("ボロの釣竿", "ボロのつりざお"),
    ("いい釣竿", "いいつりざお"),
    ("すごい釣竿", "すごいつりざお"),
    ("ポケモン図鑑", "ポケモンずかん"),
    ("図鑑", "ずかん"),
    ("傷薬", "きずぐすり"),
    ("いい傷薬", "いいきずぐすり"),
    ("すごい傷薬", "すごいきずぐすり"),
    ("満タンの薬", "まんたんのくすり"),
    ("回復の薬", "かいふくのくすり"),
    ("解毒剤", "どくけし"),
    ("麻痺治し", "まひなおし"),
    ("火傷治し", "やけどなおし"),
    ("氷治し", "こおりなおし"),
    ("眠気覚まし", "ねむけざまし"),
    ("万能粉", "ばんのうごな"),
    ("不思議な飴", "ふしぎなアメ"),
    ("進化の石", "しんかのいし"),
    ("月の石", "つきのいし"),
    ("炎の石", "ほのおのいし"),
    ("雷の石", "かみなりのいし"),
    ("水の石", "みずのいし"),
    ("リーフの石", "リーフのいし"),
    ("太陽の石", "たいようのいし"),
    ("大切なもの", "たいせつなもの"),
    ("持ち物", "もちもの"),
    ("道具", "どうぐ"),
    ("技マシン", "わざマシン"),
    ("秘伝マシン", "ひでんマシン"),
    ("経験値", "けいけんち"),
    ("主人公", "しゅじんこう"),
    ("男の子", "おとこのこ"),
    ("女の子", "おんなのこ"),
    ("大人", "おとな"),
    ("子供", "こども"),
    ("子ども", "こども"),
    ("一人", "ひとり"),
    ("二人", "ふたり"),
    ("今日", "きょう"),
    ("明日", "あした"),
    ("昨日", "きのう"),
    ("今年", "ことし"),
    ("来年", "らいねん"),
    ("今", "いま"),
    ("最初", "さいしょ"),
    ("続き", "つづき"),
    ("名前", "なまえ"),
    ("入力", "にゅうりょく"),
    ("設定", "せってい"),
    ("時計", "とけい"),
    ("時間", "じかん"),
    ("曜日", "ようび"),
    ("月曜", "げつよう"),
    ("火曜", "かよう"),
    ("水曜", "すいよう"),
    ("木曜", "もくよう"),
    ("金曜", "きんよう"),
    ("土曜", "どよう"),
    ("日曜", "にちよう"),
    ("午前", "ごぜん"),
    ("午後", "ごご"),
    ("博士", "はかせ"),
    ("冒険", "ぼうけん"),
    ("勝負", "しょうぶ"),
    ("対戦", "たいせん"),
    ("相棒", "あいぼう"),
    ("仲間", "なかま"),
    ("相手", "あいて"),
    ("状態", "じょうたい"),
    ("回復", "かいふく"),
    ("進化", "しんか"),
    ("野生", "やせい"),
    ("草むら", "くさむら"),
    ("捕まえる", "つかまえる"),
    ("捕まえ", "つかまえ"),
    ("育てる", "そだてる"),
    ("育て", "そだて"),
    ("電光石火", "でんこうせっか"),
    ("十万ボルト", "１０まんボルト"),
    ("破壊光線", "はかいこうせん"),
    ("火炎放射", "かえんほうしゃ"),
    ("冷凍ビーム", "れいとうビーム"),
    ("地震", "じしん"),
    ("波乗り", "なみのり"),
    ("空を飛ぶ", "そらをとぶ"),
    ("居合い斬り", "いあいぎり"),
    ("怪力", "かいりき"),
    ("渦潮", "うずしお"),
    ("滝登り", "たきのぼり"),
    ("岩砕き", "いわくだき"),
    ("頭突き", "ずつき"),
    ("気合", "きあい"),
    ("急所", "きゅうしょ"),
    ("効果", "こうか"),
    ("抜群", "ばつぐん"),
    ("苦手", "にがて"),
    ("得意", "とくい"),
    ("一番", "いちばん"),
    ("最強", "さいきょう"),
    ("優勝", "ゆうしょう"),
    ("挑戦", "ちょうせん"),
    ("勝利", "しょうり"),
    ("敗北", "はいぼく"),
    ("通信", "つうしん"),
    ("交換", "こうかん"),
    ("記録", "きろく"),
    ("保存", "ほぞん"),
    ("電話", "でんわ"),
    ("番号", "ばんごう"),
    ("音楽", "おんがく"),
    ("音量", "おんりょう"),
    ("普通", "ふつう"),
    ("速い", "はやい"),
    ("遅い", "おそい"),
    ("上手", "じょうず"),
    ("下手", "へた"),
    ("本当", "ほんとう"),
    ("大丈夫", "だいじょうぶ"),
    ("大変", "たいへん"),
    ("大切", "たいせつ"),
    ("不思議", "ふしぎ"),
    ("秘密", "ひみつ"),
    ("伝説", "でんせつ"),
    ("幻", "まぼろし"),
    ("幽霊", "ゆうれい"),
    ("お化け", "おばけ"),
    ("洞窟", "どうくつ"),
    ("森", "もり"),
    ("山", "やま"),
    ("海", "うみ"),
    ("湖", "みずうみ"),
    ("島", "しま"),
    ("岬", "みさき"),
    ("峠", "とうげ"),
    ("塔", "とう"),
    ("屋敷", "やしき"),
    ("町", "まち"),
    ("村", "むら"),
    ("街", "まち"),
    ("駅", "えき"),
    ("港", "みなと"),
    ("船", "ふね"),
    ("電車", "でんしゃ"),
    ("関東", "カントー"),
    ("城都", "ジョウト"),
    ("格闘", "かくとう"),
    ("電気", "でんき"),
    ("飛行", "ひこう"),
    ("地面", "じめん"),
    ("炎", "ほのお"),
    ("氷", "こおり"),
    ("草", "くさ"),
    ("水", "みず"),
    ("毒", "どく"),
    ("虫", "むし"),
    ("岩", "いわ"),
    ("鋼", "はがね"),
    ("悪", "あく"),
    ("技", "わざ"),
    ("力", "ちから"),
    ("心", "こころ"),
    ("声", "こえ"),
    ("目", "め"),
    ("手", "て"),
    ("足", "あし"),
    ("体", "からだ"),
    ("頭", "あたま"),
    ("顔", "かお"),
    ("木", "き"),
    ("花", "はな"),
    ("風", "かぜ"),
    ("雨", "あめ"),
    ("雪", "ゆき"),
    ("雲", "くも"),
    ("空", "そら"),
    ("星", "ほし"),
    ("月", "つき"),
    ("光", "ひかり"),
    ("闇", "やみ"),
    ("影", "かげ"),
    ("音", "おと"),
    ("色", "いろ"),
    ("赤", "あか"),
    ("青", "あお"),
    ("緑", "みどり"),
    ("黄", "き"),
    ("白", "しろ"),
    ("黒", "くろ"),
    ("金", "きん"),
    ("銀", "ぎん"),
]
POKEMON_TERMS.sort(key=lambda kv: -len(kv[0]))

# ASCII / fullwidth Latin words that must become Katakana because 8x8 JP font.png has no A-Z
LATIN_WORDS = [
    ("START", "スタート"),
    ("SELECT", "セレクト"),
    ("GAME", "ゲーム"),
    ("OVER", "オーバー"),
    ("NEW", "ニュー"),
    ("DNA", "ディーエヌエー"),
    ("TM", "わざマシン"),
    ("HM", "ひでんマシン"),
    ("PC", "パソコン"),
    ("TV", "テレビ"),
    ("DJ", "ディージェイ"),
    ("GS", "ジーエス"),
    ("OK", "オーケー"),
    ("VS", "ブイエス"),
    ("HP", "たいりょく"),
    ("PP", "ピーピー"),
    ("LV", "レベル"),
    ("Lv", "レベル"),
    ("UP", "アップ"),
    ("DX", "デラックス"),
    ("EX", "イーエックス"),
    ("SP", "スペシャル"),
    ("NO", "ナンバー"),
    ("ID", "アイディー"),
    ("BGM", "ビージーエム"),
    ("EXP", "けいけんち"),
    ("KO", "ケーオー"),
    ("SS", "サントアンヌ"),
    ("B1F", "ちか１かい"),
    ("B2F", "ちか２かい"),
    ("B3F", "ちか３かい"),
    ("B4F", "ちか４かい"),
    ("1F", "１かい"),
    ("2F", "２かい"),
    ("3F", "３かい"),
    ("4F", "４かい"),
    ("5F", "５かい"),
    ("6F", "６かい"),
    ("7F", "７かい"),
    ("8F", "８かい"),
    ("9F", "９かい"),
    ("10F", "１０かい"),
    ("11F", "１１かい"),
    ("RF", "おくじょう"),
]
LATIN_WORDS.sort(key=lambda kv: -len(kv[0]))

SINGLE_LATIN_KANA = {
    "A": "エー", "B": "ビー", "C": "シー", "D": "ディー", "E": "イー",
    "F": "エフ", "G": "ジー", "H": "エイチ", "I": "アイ", "J": "ジェイ",
    "K": "ケー", "L": "エル", "M": "エム", "N": "エヌ", "O": "オー",
    "P": "ピー", "Q": "キュー", "R": "アール", "S": "エス", "T": "ティー",
    "U": "ユー", "V": "ブイ", "W": "ダブリュー", "X": "エックス", "Y": "ワイ", "Z": "ゼット",
}

KANJI_RE = re.compile(r'[\u4e00-\u9fff々〆ヵヶ]')
# Control tags like <PLAYER>, <RIVAL>, <COLON>, <PKMN>, <NULL>, etc.
SPLIT_RE = re.compile(r'(<[^>]+>|[ 　]+)')

# Characters valid in our 8x8 JP charmap (for final sanity check)
VALID_CHARS = set(
    "アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワヲン"
    "ガギグゲゴザジズゼゾダヂヅデドバビブベボパピプペポ"
    "ァィゥェォッャュョ"
    "あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをん"
    "がぎぐげござじずぜぞだぢづでどばびぶべぼぱぴぷぺぽ"
    "ぁぇぉっゃゅょ"
    "０１２３４５６７８９0123456789"
    "ー！？。・…「」『』♂♀円×／： 　@#-.!?/:"
    "▷▶▼ﾟﾞ¯"
)


def normalize_punct_and_latin(s: str) -> str:
    # Convert fullwidth ASCII letters to halfwidth first so LATIN_WORDS matches both
    out = []
    for ch in s:
        o = ord(ch)
        if 0xFF21 <= o <= 0xFF3A:  # Ａ-Ｚ
            out.append(chr(o - 0xFEE0))
        elif 0xFF41 <= o <= 0xFF5A:  # ａ-ｚ
            out.append(chr(o - 0xFEE0).upper())
        else:
            out.append(ch)
    s = "".join(out)

    for src, dst in LATIN_WORDS:
        s = re.sub(rf'(?<![A-Za-z]){re.escape(src)}(?![A-Za-z])', dst, s, flags=re.IGNORECASE)

    # Replace any remaining isolated Latin letters
    def repl_latin(m):
        return "".join(SINGLE_LATIN_KANA.get(c.upper(), "") for c in m.group(0))
    s = re.sub(r'[A-Za-z]+', repl_latin, s)

    # Normalize Japanese punctuation to 8x8 charmap
    s = (s.replace("、", " ")
          .replace(",", " ")
          .replace("，", " ")
          .replace("〜", "ー")
          .replace("～", "ー")
          .replace("~", "ー")
          .replace("―", "ー")
          .replace("－", "ー")
          .replace("—", "ー")
          .replace("–", "ー")
          .replace("（", "「")
          .replace("）", "」")
          .replace("(", "「")
          .replace(")", "」")
          .replace("[", "「")
          .replace("]", "」")
          .replace("【", "『")
          .replace("】", "』")
          .replace("“", "「")
          .replace("”", "」")
          .replace("’", " ")
          .replace("'", " ")
          .replace(";", " ")
          .replace("；", " ")
          .replace("☆", "！")
          .replace("★", "！")
          .replace("♪", "！")
          .replace("♡", "！")
          .replace("♥", "！")
          .replace("→", "▶")
          .replace("←", "ー")
          .replace("↑", "ー")
          .replace("↓", "▼")
          .replace("ヴ", "ブ")
          .replace("ゔ", "ぶ")
          .replace("ぃ", "い")
          .replace("ぅ", "う")
          .replace("ヵ", "カ")
          .replace("ヶ", "ケ")
          .replace("⋯", "…")
          .replace("...", "…")
          .replace("..", "…")
          .replace("。", "。")
          .replace("¥", "円")
          .replace("￥", "円"))
    return s


def convert_chunk_to_kana(chunk: str) -> str:
    if not chunk:
        return chunk
    # Protect '円' (which is in 8x8 font.png at $f0) when preceded by a digit
    chunk = re.sub(r'([0-9０-９])円', r'\1' + '\x01', chunk)

    # Apply curated Pokémon terms first (preserving exact kana)
    for src, dst in POKEMON_TERMS:
        if src in chunk:
            chunk = chunk.replace(src, dst)

    if KANJI_RE.search(chunk):
        out = []
        for word in tagger(chunk):
            surf = word.surface
            if not KANJI_RE.search(surf):
                out.append(surf)
                continue
            kana = word.feature.kana
            if kana and kana != "*" and not KANJI_RE.search(kana):
                out.append(jaconv.kata2hira(kana))
            else:
                res = kks.convert(surf)
                out.append("".join(r["hira"] for r in res))
        chunk = "".join(out)

    # Restore protected 円
    chunk = chunk.replace("\x01", "円")

    # Normalize punctuation & any Latin letters
    chunk = normalize_punct_and_latin(chunk)

    # Safety fallback if any rare kanji survived
    if KANJI_RE.search(chunk):
        out = []
        for ch in chunk:
            if ch == "円":
                out.append(ch)
            elif KANJI_RE.search(ch):
                res = kks.convert(ch)
                out.append("".join(r["hira"] for r in res))
            else:
                out.append(ch)
        chunk = "".join(out)

    # Strip any stray unsupported characters cleanly
    cleaned = []
    for ch in chunk:
        if ch in VALID_CHARS:
            cleaned.append(ch)
    return "".join(cleaned)


def jp_to_kana(text: str) -> str:
    parts = SPLIT_RE.split(text)
    out = []
    for p in parts:
        if not p:
            continue
        if p.startswith("<") and p.endswith(">"):
            out.append(p)
        elif p.strip() == "":
            out.append(" ")
        else:
            out.append(convert_chunk_to_kana(p))
    result = "".join(out)
    # Collapse repeated spaces except leading/trailing intentional single space
    result = re.sub(r' {2,}', ' ', result)
    return result


def display_len(s: str) -> int:
    """Estimate 8x8 tile width of a string (control tags take approximate width)."""
    tag_widths = {
        "<PLAYER>": 5, "<RIVAL>": 5, "<PLAY_G>": 7, "<MOM>": 4,
        "<RED>": 3, "<GREEN>": 4, "<TARGET>": 5, "<USER>": 5,
        "<ENEMY>": 4, "<TM>": 5, "<PC>": 4, "<ROCKET>": 6,
        "<TRAINER>": 5, "<POKEMON>": 4, "<PKMN>": 4, "<POKE>": 2,
        "<COLON>": 1, "<DOT>": 1, "<……>": 2, "<GA>": 2,
        "@": 0, "#": 2,
    }
    length = 0
    for part in re.split(r'(<[^>]+>)', s):
        if not part:
            continue
        if part.startswith("<") and part.endswith(">"):
            length += tag_widths.get(part, 2)
        else:
            for ch in part:
                if ch == "@":
                    continue
                elif ch == "#":
                    length += 2
                else:
                    length += 1
    return length


NO_LINE_START = set("。！？っゃゅょッャュョァィゥェォー」』・… ")


def wrap_jp_kana_lines(full_text: str, max_len: int = 17) -> list[str]:
    """Wrap a pure-kana paragraph into lines of <= max_len tiles without splitting tags."""
    tokens = []
    for part in re.split(r'(<[^>]+>)', full_text):
        if not part:
            continue
        if part.startswith("<") and part.endswith(">"):
            tokens.append(part)
        else:
            for ch in part:
                tokens.append(ch)

    lines = []
    cur = []
    cur_len = 0

    def tok_w(t):
        return display_len(t)

    i = 0
    while i < len(tokens):
        t = tokens[i]
        w = tok_w(t)
        if cur_len + w > max_len and cur:
            # Avoid starting next line with forbidden punctuation/small kana
            if t in NO_LINE_START and cur_len + w <= max_len + 1:
                cur.append(t)
                cur_len += w
                i += 1
                continue
            # Prefer breaking at last space in current line if close enough
            line_str = "".join(cur).rstrip(" ")
            lines.append(line_str)
            cur = []
            cur_len = 0
            if t == " ":
                i += 1
                continue
        cur.append(t)
        cur_len += w
        i += 1

    if cur:
        line_str = "".join(cur).rstrip(" ")
        if line_str:
            lines.append(line_str)
    return lines or [""]


DIRECTIVE_RE = re.compile(r'^(\s*(?:[A-Za-z_.][A-Za-z0-9_.]*:{1,2}\s*)?)(text|next|line|cont|para|page|db|dname|li)(\s+)"([^"]*)"(.*)$')


def convert_asm_content(content: str, is_dex: bool = False, wrap_dialogue: bool = True) -> str:
    """Convert all string directives in an ASM file to pure Kana, re-wrapping long dialogue blocks."""
    lines = content.splitlines(keepends=True)
    out = []
    i = 0
    n = len(lines)

    while i < n:
        m = DIRECTIVE_RE.match(lines[i].rstrip("\r\n"))
        if not m:
            out.append(lines[i])
            i += 1
            continue

        indent, directive, sp, raw_str, tail = m.groups()

        # Re-wrap contiguous text/line/cont/para blocks if any converted line exceeds 17 chars
        if wrap_dialogue and directive in ("text", "para") and not is_dex and "@" not in raw_str:
            block = [(directive, raw_str, tail)]
            j = i + 1
            while j < n:
                mj = DIRECTIVE_RE.match(lines[j].rstrip("\r\n"))
                if mj and mj.group(2) in ("line", "cont"):
                    block.append((mj.group(2), mj.group(4), mj.group(5)))
                    j += 1
                else:
                    break

            converted_lines = [jp_to_kana(s) for _, s, _ in block]
            # Check if any line exceeds 17 tiles
            if any(display_len(cl) > 17 for cl in converted_lines):
                # Merge paragraph (joining with space if needed, avoiding double space)
                merged = ""
                for cl in converted_lines:
                    if not merged:
                        merged = cl
                    elif merged.endswith(" ") or cl.startswith(" ") or merged[-1] in "。！？「『ー":
                        merged += cl
                    else:
                        merged += cl
                wrapped = wrap_jp_kana_lines(merged, max_len=17)
                for idx, wl in enumerate(wrapped):
                    if idx == 0:
                        d_out = directive
                    elif idx == 1:
                        d_out = "line"
                    else:
                        d_out = "cont"
                    out.append(f'{indent}{d_out} "{wl}"\n')
            else:
                for (d_orig, _, t_orig), cl in zip(block, converted_lines):
                    out.append(f'{indent}{d_orig} "{cl}"{t_orig}\n')
            i = j
            continue

        # Special handling for Pokedex entries (3 lines per page, <= 17 chars each)
        if is_dex and directive in ("text", "page"):
            block = [(directive, raw_str)]
            j = i + 1
            while j < n:
                mj = DIRECTIVE_RE.match(lines[j].rstrip("\r\n"))
                if mj and mj.group(2) == "next":
                    block.append(("next", mj.group(4)))
                    j += 1
                else:
                    break
            converted_lines = [jp_to_kana(s) for _, s in block]
            if any(display_len(cl) > 17 for cl in converted_lines):
                merged = "".join(converted_lines)
                wrapped = wrap_jp_kana_lines(merged, max_len=17)[:3]
                for idx, wl in enumerate(wrapped):
                    d_out = directive if idx == 0 else "next"
                    out.append(f'{indent}{d_out} "{wl}"\n')
            else:
                for (d_orig, _), cl in zip(block, converted_lines):
                    out.append(f'{indent}{d_orig} "{cl}"\n')
            i = j
            continue

        # Single-line directive (db, dname, li, next, etc.)
        # Preserve trailing '@' if present
        has_at = raw_str.endswith("@")
        core = raw_str[:-1] if has_at else raw_str
        # Skip non-text db lines that are pure ASCII identifiers or empty
        conv = jp_to_kana(core)
        if directive == "dname":
            # dname must be <= 10 bytes (NAME_LENGTH - 1)
            conv = conv.replace(" ", "")[:10]
        if has_at:
            conv += "@"
        out.append(f'{indent}{directive}{sp}"{conv}"{tail}\n')
        i += 1

    return "".join(out)


def git_show(branch: str, path: str) -> str | None:
    res = subprocess.run(
        ["git", "show", f"{branch}:{path}"],
        cwd=ROOT, capture_output=True, text=True
    )
    return res.stdout if res.returncode == 0 else None


def extract_label_text_blocks(content: str) -> dict[str, list[str]]:
    """Extract {label: [lines]} for labels whose body consists exclusively of string/text directives."""
    blocks = {}
    lines = content.splitlines(keepends=True)
    cur_label = None
    cur_lines = []
    valid_text_only = True

    TEXT_LINE_RE = re.compile(
        r'^\s*(text|next|line|cont|para|page|done|prompt|text_end|text_ram|text_bcd|'
        r'text_decimal|text_pause|text_dots|text_today|text_low|text_start|text_far|'
        r'sound_dex_fanfare_50_79|sound_item|sound_caught_mon|sound_get_item_1|'
        r'sound_get_key_item|sound_get_tm|sound_level_up|sound_dex_fanfare_20_49|'
        r'db\s+"|;|$)'
    )

    for line in lines:
        lm = re.match(r'^([A-Za-z_][A-Za-z0-9_.]*):{1,2}\s*(;.*)?$', line.rstrip("\r\n"))
        if lm:
            if cur_label and valid_text_only and any('"' in l for l in cur_lines):
                blocks[cur_label] = cur_lines
            cur_label = lm.group(1)
            cur_lines = []
            valid_text_only = True
        elif cur_label is not None:
            if not TEXT_LINE_RE.match(line):
                valid_text_only = False
            cur_lines.append(line)

    if cur_label and valid_text_only and any('"' in l for l in cur_lines):
        blocks[cur_label] = cur_lines
    return blocks


def merge_engine_text_from_jp(en_content: str, jp_content: str) -> str:
    """Keep kanto-en's code 100% intact, replacing only text-only label blocks from kanto-jp (converted to pure kana)."""
    jp_blocks = extract_label_text_blocks(jp_content)
    en_blocks = extract_label_text_blocks(en_content)

    lines = en_content.splitlines(keepends=True)
    out = []
    i = 0
    n = len(lines)
    replaced = 0

    while i < n:
        lm = re.match(r'^([A-Za-z_][A-Za-z0-9_.]*):{1,2}\s*(;.*)?$', lines[i].rstrip("\r\n"))
        if lm and lm.group(1) in en_blocks and lm.group(1) in jp_blocks:
            label = lm.group(1)
            out.append(lines[i])
            i += 1
            # Skip en block lines
            i += len(en_blocks[label])
            # Convert jp block lines to pure kana
            jp_text = "".join(jp_blocks[label])
            out.append(convert_asm_content(jp_text, is_dex=False, wrap_dialogue=True))
            replaced += 1
            continue
        out.append(lines[i])
        i += 1
    return "".join(out), replaced


def main():
    # Get all differing files between kanto-en and kanto-jp
    diff_out = subprocess.check_output(
        ["git", "diff", "--name-only", "kanto-en..kanto-jp"],
        cwd=ROOT, text=True
    ).splitlines()

    skip_exact = {
        "data/text/name_input_chars.asm",
        "data/text/unused_dakutens.asm",
        "data/trainers/parties.asm",  # handle carefully below (preserve exact trainer data)
    }

    pure_count = 0
    engine_count = 0
    engine_blocks_total = 0

    for rel in diff_out:
        if not rel.endswith(".asm"):
            continue
        if rel.startswith("data/kanto_tw/"):
            continue
        if rel in skip_exact:
            continue

        if rel.startswith("maps/") or rel.startswith("data/"):
            jp_src = git_show("kanto-jp", rel)
            if jp_src is None:
                continue
            is_dex = rel.startswith("data/pokemon/dex_entries/")
            # Don't re-wrap fixed-format tables (names, landmarks, menu labels)
            wrap_dlg = (
                rel.startswith("maps/")
                or rel.startswith("data/text/")
                or rel.startswith("data/phone/text/")
                or rel.startswith("data/battle_tower/")
                or rel.startswith("data/radio/")
            )
            converted = convert_asm_content(jp_src, is_dex=is_dex, wrap_dialogue=wrap_dlg)
            (ROOT / rel).write_text(converted, encoding="utf-8")
            pure_count += 1
        elif rel.startswith("engine/") or rel.startswith("mobile/"):
            if rel == "engine/kanto_tw/naming.asm":
                continue
            p = ROOT / rel
            if not p.exists():
                continue
            jp_src = git_show("kanto-jp", rel)
            if jp_src is None:
                continue
            en_src = p.read_text(encoding="utf-8")
            merged, rep = merge_engine_text_from_jp(en_src, jp_src)
            if rep > 0:
                p.write_text(merged, encoding="utf-8")
                engine_count += 1
                engine_blocks_total += rep

    # Handle data/trainers/parties.asm: replace ONLY trainer name db "...@" lines from kanto-jp
    en_parties = (ROOT / "data/trainers/parties.asm").read_text(encoding="utf-8").splitlines(keepends=True)
    jp_parties = git_show("kanto-jp", "data/trainers/parties.asm").splitlines(keepends=True)
    if len(en_parties) == len(jp_parties):
        out_p = []
        for el, jl in zip(en_parties, jp_parties):
            if re.match(r'^\s*db\s+"[^"]*@"', jl):
                out_p.append(convert_asm_content(jl, is_dex=False, wrap_dialogue=False))
            else:
                out_p.append(el)
        (ROOT / "data/trainers/parties.asm").write_text("".join(out_p), encoding="utf-8")
        print("Updated data/trainers/parties.asm trainer names cleanly!")
    else:
        # Fallback: convert jp_parties directly
        print(f"parties.asm line diff ({len(en_parties)} vs {len(jp_parties)}), converting jp_parties trainer names by index")
        jp_names = [jl for jl in jp_parties if re.match(r'^\s*db\s+"[^"]*@"', jl)]
        idx = 0
        out_p = []
        for el in en_parties:
            if re.match(r'^\s*db\s+"[^"]*@"', el) and idx < len(jp_names):
                out_p.append(convert_asm_content(jp_names[idx], is_dex=False, wrap_dialogue=False))
                idx += 1
            else:
                out_p.append(el)
        (ROOT / "data/trainers/parties.asm").write_text("".join(out_p), encoding="utf-8")
        print(f"Replaced {idx} trainer names in data/trainers/parties.asm!")

    print(f"Done! Converted {pure_count} maps/data files and merged {engine_blocks_total} text blocks across {engine_count} engine/mobile files.")


if __name__ == "__main__":
    main()
