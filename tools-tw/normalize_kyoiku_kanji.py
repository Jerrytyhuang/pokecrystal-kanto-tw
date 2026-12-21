#!/usr/bin/env python3
"""Convert kanto-jp text to strict Japan Elementary School Grade 1-6 Kyōiku Kanji (1,026 chars)
for the new 8x8 1-tile dynamic font engine (kanto-jp).

- Downgrades any Kanji above Grade 6 (whole token) to Hiragana.
- Upgrades common Hiragana dialogue words to Grade 1-6 Kyōiku Kanji.
- Wraps textbox dialogue lines to <= 17 chars for 8x8 1-tile textboxes.
"""
import re
import subprocess
from pathlib import Path
import fugashi
import jaconv
import pykakasi

ROOT = Path(__file__).resolve().parent.parent
PREV_JP = Path("/tmp/kanto_jp_prev_commit.txt").read_text().strip()

# Official 2020 MEXT Kyōiku Kanji: 1,006 (kanjiapi grades 1-6) + 20 prefecture kanji = 1,026
PREF_20 = set("茨媛岡潟岐熊香佐埼崎滋鹿縄井沖栃奈梨阪阜")
KYOIKU_1026 = set(Path("/tmp/kyoiku_1026.txt").read_text(encoding="utf-8")) | PREF_20
assert len(KYOIKU_1026) == 1026, f"Expected 1026 Kyōiku Kanji, got {len(KYOIKU_1026)}"

tagger = fugashi.Tagger()
kks = pykakasi.kakasi()

KANJI_RE = re.compile(r'[\u4e00-\u9fff々〆ヵヶ]')
SPLIT_RE = re.compile(r'(<[^>]+>|\{[^}]+\}|[ 　]+)')

# 1. Whole-compound downgrades for terms containing non-Kyōiku Kanji (> Grade 6)
DOWNGRADE_OVERRIDES = [
    ("ポケモン図鑑", "ポケモンずかん"),
    ("図鑑", "ずかん"),
    ("冒険", "ぼうけん"),
    ("挑戦", "ちょうせん"),
    ("殿堂入り", "でんどういり"),
    ("殿堂", "でんどう"),
    ("捕まえる", "つかまえる"),
    ("捕まえた", "つかまえた"),
    ("捕まえ", "つかまえ"),
    ("捕獲", "ほかく"),
    ("大丈夫", "だいじょうぶ"),
    ("綺麗", "きれい"),
    ("嬉しい", "うれしい"),
    ("嬉しく", "うれしく"),
    ("凄い", "すごい"),
    ("凄く", "すごく"),
    ("遅い", "おそい"),
    ("交換", "こうかん"),
    ("傷薬", "きずぐすり"),
    ("いい傷薬", "いいきずぐすり"),
    ("すごい傷薬", "すごいきずぐすり"),
    ("満タンの薬", "まんたんの薬"),
    ("解毒剤", "どくけし"),
    ("麻痺治し", "まひなおし"),
    ("麻痺", "まひ"),
    ("火傷治し", "やけどなおし"),
    ("火傷", "やけど"),
    ("眠気覚まし", "ねむけざまし"),
    ("万能粉", "ばんのうごな"),
    ("釣竿", "つりざお"),
    ("釣り竿", "つりざお"),
    ("洞窟", "どうくつ"),
    ("幽霊", "ゆうれい"),
    ("お化け", "おばけ"),
    ("遊園地", "ゆうえんち"),
    ("居合い斬り", "いあいぎり"),
    ("居合斬り", "いあいぎり"),
    ("渦潮", "うずしお"),
    ("滝登り", "たきのぼり"),
    ("岩砕き", "いわくだき"),
    ("頭突き", "ずつき"),
    ("電光石火", "電光石火"),  # all 4 are Kyōiku!
    ("破壊光線", "はかい光線"),
    ("火炎放射", "かえんほうしゃ"),
    ("冷凍ビーム", "れいとうビーム"),
    ("抜群", "ばつぐん"),
    ("苦手", "にがて"),
    ("特徴", "とくちょう"),
    ("秘伝マシン", "ひでんマシン"),
    ("技マシン", "わざマシン"),
    ("炎の石", "ほのおの石"),
    ("雷の石", "かみなりの石"),
    ("炎", "ほのお"),
    ("雷", "かみなり"),
    ("誰", "だれ"),
    ("鍵", "かぎ"),
    ("謎", "なぞ"),
    ("嘘", "うそ"),
    ("噂", "うわさ"),
    ("罠", "わな"),
    ("俺", "おれ"),
    ("僕", "ぼく"),
    ("君", "きみ"),
    ("彼女", "かのじょ"),
    ("彼", "かれ"),
    ("寝る", "ねる"),
    ("寝て", "ねて"),
    ("寝た", "ねた"),
    ("眠る", "ねむる"),
    ("眠って", "ねむって"),
    ("逃げる", "にげる"),
    ("逃げた", "にげた"),
    ("逃げ", "にげ"),
    ("違う", "ちがう"),
    ("違って", "ちがって"),
    ("違い", "ちがい"),
    ("凄い", "すごい"),
    ("戻す", "もどす"),
    ("戻る", "もどる"),
    ("戻って", "もどって"),
    ("怖い", "こわい"),
    ("恐い", "こわい"),
    ("素晴らしい", "すばらしい"),
    ("凄い", "すごい"),
    ("狙う", "ねらう"),
    ("狙い", "ねらい"),
    ("挑む", "いどむ"),
    ("越える", "こえる"),
    ("超える", "こえる"),
    ("届く", "とどく"),  # 届 is G6, kept below
    ("頑張る", "がんばる"),
    ("頑張って", "がんばって"),
    ("頑張った", "がんばった"),
    ("頑張れ", "がんばれ"),
    ("頑張ろう", "がんばろう"),
    ("挨拶", "あいさつ"),
    ("綺麗", "きれい"),
    ("駄目", "だめ"),
    ("面倒", "めんどう"),
    ("邪魔", "じゃま"),
    ("素敵", "すてき"),
    ("可愛い", "かわいい"),
    ("綺麗", "きれい"),
    ("沢山", "たくさん"),
    ("色々", "いろいろ"),
    ("時々", "ときどき"),
    ("人々", "ひとびと"),
    ("様々", "さまざま"),
]
DOWNGRADE_OVERRIDES.sort(key=lambda kv: -len(kv[0]))

# 2. High-confidence Hiragana -> Grade 1-6 Kyōiku Kanji upgrades (all target Kanji verified in KYOIKU_1026!)
HIRA_TO_KYOIKU = [
    ("しゅじんこう", "主人公"),
    ("おとこのこ", "男の子"),
    ("おんなのこ", "女の子"),
    ("けんきゅうじょ", "研究所"),
    ("けんきゅう", "研究"),
    ("はつでんしょ", "発電所"),
    ("はくぶつかん", "博物館"),
    ("としょかん", "図書館"),
    ("じてんしゃ", "自転車"),
    ("けいけんち", "経験値"),
    ("たすけあって", "助け合って"),
    ("たすけあう", "助け合う"),
    ("おこさないで", "起こさないで"),
    ("してんのう", "四天王"),
    ("ばんどうろ", "番道路"),
    ("たいせつ", "大切"),
    ("ともだち", "友達"),
    ("いきもの", "生き物"),
    ("もちもの", "持ち物"),
    ("やくそく", "約束"),
    ("しんぱい", "心配"),
    ("あんしん", "安心"),
    ("ちゅうい", "注意"),
    ("じゅんび", "準備"),
    ("れんしゅう", "練習"),
    ("べんきょう", "勉強"),
    ("はっけん", "発見"),
    ("かんせい", "完成"),
    ("せいこう", "成功"),
    ("しっぱい", "失敗"),
    ("まいにち", "毎日"),
    ("さいしょ", "最初"),
    ("つづき", "続き"),
    ("なまえ", "名前"),
    ("せかい", "世界"),
    ("はかせ", "博士"),
    ("くらす", "暮らす"),
    ("くらして", "暮らして"),
    ("じかん", "時間"),
    ("とけい", "時計"),
    ("ようび", "曜日"),
    ("にちようび", "日曜日"),
    ("げつようび", "月曜日"),
    ("かようび", "火曜日"),
    ("すいようび", "水曜日"),
    ("もくようび", "木曜日"),
    ("きんようび", "金曜日"),
    ("どようび", "土曜日"),
    ("ごぜん", "午前"),
    ("ごご", "午後"),
    ("なんじ", "何時"),
    ("なんぷん", "何分"),
    ("しょうぶ", "勝負"),
    ("たいせん", "対戦"),
    ("ゆうしょう", "優勝"),
    ("しんか", "進化"),
    ("どうぐ", "道具"),
    ("だいじ", "大事"),
    ("ほんとう", "本当"),
    ("ふしぎ", "不思議"),
    ("ひみつ", "秘密"),
    ("でんせつ", "伝説"),
    ("きろく", "記録"),
    ("せってい", "設定"),
    ("じぶん", "自分"),
    ("あいて", "相手"),
    ("なかま", "仲間"),
    ("しごと", "仕事"),
    ("でんわ", "電話"),
    ("ばんごう", "番号"),
    ("おんがく", "音楽"),
    ("どうろ", "道路"),
    ("くさむら", "草むら"),
    ("やせい", "野生"),
    ("ちから", "力"),
    ("こころ", "心"),
    ("からだ", "体"),
    ("あたま", "頭"),
    ("ことば", "言葉"),
    ("ひかり", "光"),
    ("でんき", "電気"),
    ("ひこう", "飛行"),
    ("じめん", "地面"),
    ("はがね", "鋼"),
    ("こおり", "氷"),
    ("たたかう", "戦う"),
    ("たたかって", "戦って"),
    ("つかう", "使う"),
    ("つかって", "使って"),
    ("そだてる", "育てる"),
    ("そだてて", "育てて"),
    ("はじまる", "始まる"),
    ("はじめる", "始める"),
    ("おわる", "終わる"),
    ("おわり", "終わり"),
    ("つよい", "強い"),
    ("よわい", "弱い"),
    ("はやい", "速い"),
    ("おおきい", "大きい"),
    ("ちいさい", "小さい"),
    ("あたらしい", "新しい"),
    ("たのしい", "楽しい"),
    ("かなしい", "悲しい"),
    ("わるい", "悪い"),
    ("ひとり", "一人"),
    ("ふたり", "二人"),
    ("いちばん", "一番"),
    ("さいご", "最後"),
    ("おとな", "大人"),
    ("こども", "子供"),
    ("げんき", "元気"),
    ("ゆうき", "勇気"),
    ("きもち", "気持ち"),
    ("りゆう", "理由"),
    ("もんだい", "問題"),
    ("こたえ", "答え"),
    ("ばしょ", "場所"),
    ("ちず", "地図"),
    ("せつめい", "説明"),
    ("あんない", "案内"),
    ("きょうみ", "興味"),
    ("きねん", "記念"),
    ("しゃしん", "写真"),
    ("てがみ", "手紙"),
    ("たから", "宝"),
    ("きぼう", "希望"),
    ("へいわ", "平和"),
    ("あんぜん", "安全"),
    ("きけん", "危険"),
    ("しぜん", "自然"),
    ("てんき", "天気"),
    ("きせつ", "季節"),
    ("じょうたい", "状態"),
    ("かいふく", "回復"),
    ("こうか", "効果"),
    ("きゅうしょ", "急所"),
    ("しゅるい", "種類"),
    ("のうりょく", "能力"),
    ("たいりょく", "体力"),
    ("せいせき", "成績"),
    ("ごうけい", "合計"),
    ("けっか", "結果"),
    ("つうしん", "通信"),
    ("きょう", "今日"),
    ("あした", "明日"),
    ("きのう", "昨日"),
    ("むかし", "昔"),
    ("さいきん", "最近"),
    ("にゅうりょく", "入力"),
    ("けってい", "決定"),
    ("しゅうりょう", "終了"),
    ("ほぞん", "保存"),
    ("へんじ", "返事"),
    ("りょこう", "旅行"),
    ("たんけん", "探検"),
    ("おとこのこ", "男の子"),
    ("おんなのこ", "女の子"),
    ("おかあさん", "お母さん"),
    ("おとうさん", "お父さん"),
    ("おにいさん", "お兄さん"),
    ("おねえさん", "お姉さん"),
    ("あそぶ", "遊ぶ"),
    ("あそんで", "遊んで"),
    ("まもる", "守る"),
    ("まもって", "守って"),
    ("さがす", "探す"),
    ("さがして", "探して"),
    ("みつける", "見つける"),
    ("みつけた", "見つけた"),
    ("しっている", "知っている"),
    ("おしえる", "教える"),
    ("おしえて", "教えて"),
    ("わすれる", "忘れる"),
    ("わすれた", "忘れた"),
    ("おぼえる", "覚える"),
    ("おぼえた", "覚えた"),
    ("おぼえられる", "覚えられる"),
    ("おぼえられない", "覚えられない"),
    ("かえる", "変える"),
    ("かわる", "変わる"),
    ("たべる", "食べる"),
    ("たべて", "食べて"),
    ("のむ", "飲む"),
    ("あるく", "歩く"),
    ("はしる", "走る"),
    ("およぐ", "泳ぐ"),
    ("はなす", "話す"),
    ("きく", "聞く"),
    ("みる", "見る"),
    ("もつ", "持つ"),
    ("とる", "取る"),
    ("つくる", "作る"),
    ("かう", "買う"),
    ("うる", "売る"),
    ("かつ", "勝つ"),
    ("まける", "負ける"),
    ("ひとと", "人と"),
    ("ひとは", "人は"),
    ("ひとが", "人が"),
    ("ひとを", "人を"),
    ("ひとの", "人の"),
]
# Verify EVERY Kanji in HIRA_TO_KYOIKU is strictly in KYOIKU_1026!
HIRA_TO_KYOIKU = [
    (src, dst) for src, dst in HIRA_TO_KYOIKU
    if all((ch in KYOIKU_1026) for ch in dst if KANJI_RE.match(ch))
]

HIRA_TO_KYOIKU_MAP = dict(HIRA_TO_KYOIKU)
HIRA_TO_KYOIKU_LONGER = sorted(HIRA_TO_KYOIKU, key=lambda kv: -len(kv[0]))

# ASCII words -> Japanese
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
    ("HP", "体力"),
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
    ("EXP", "経験値"),
    ("KO", "ケーオー"),
    ("SS", "サントアンヌ"),
    ("B1F", "地下1階"),
    ("B2F", "地下2階"),
    ("B3F", "地下3階"),
    ("B4F", "地下4階"),
    ("1F", "1階"),
    ("2F", "2階"),
    ("3F", "3階"),
    ("4F", "4階"),
    ("5F", "5階"),
    ("6F", "6階"),
    ("7F", "7階"),
    ("8F", "8階"),
    ("9F", "9階"),
    ("10F", "10階"),
    ("11F", "11階"),
    ("RF", "屋上"),
]
LATIN_WORDS.sort(key=lambda kv: -len(kv[0]))

SINGLE_LATIN_KANA = {
    "A": "エー", "B": "ビー", "C": "シー", "D": "ディー", "E": "イー",
    "F": "エフ", "G": "ジー", "H": "エイチ", "I": "アイ", "J": "ジェイ",
    "K": "ケー", "L": "エル", "M": "エム", "N": "エヌ", "O": "オー",
    "P": "ピー", "Q": "キュー", "R": "アール", "S": "エス", "T": "ティー",
    "U": "ユー", "V": "ブイ", "W": "ダブリュー", "X": "エックス", "Y": "ワイ", "Z": "ゼット",
}


def normalize_punct_digits(s: str) -> str:
    # Convert fullwidth digits/letters to halfwidth first
    out = []
    for ch in s:
        o = ord(ch)
        if 0xFF10 <= o <= 0xFF19:  # ０-９ -> 0-9 (1-byte stock digits!)
            out.append(chr(o - 0xFEE0))
        elif 0xFF21 <= o <= 0xFF3A:
            out.append(chr(o - 0xFEE0))
        elif 0xFF41 <= o <= 0xFF5A:
            out.append(chr(o - 0xFEE0).upper())
        else:
            out.append(ch)
    s = "".join(out)

    for src, dst in LATIN_WORDS:
        s = re.sub(rf'(?<![A-Za-z]){re.escape(src)}(?![A-Za-z])', dst, s, flags=re.IGNORECASE)

    def repl_latin(m):
        return "".join(SINGLE_LATIN_KANA.get(c.upper(), "") for c in m.group(0))
    s = re.sub(r'[A-Za-z]+', repl_latin, s)

    s = (s.replace(",", "、")
          .replace("，", "、")
          .replace("~", "ー")
          .replace("〜", "ー")
          .replace("～", "ー")
          .replace("―", "ー")
          .replace("—", "ー")
          .replace("–", "ー")
          .replace("－", "ー")
          .replace("(", "「")
          .replace(")", "」")
          .replace("（", "「")
          .replace("）", "」")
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
          .replace("⋯", "…")
          .replace("...", "…")
          .replace("..", "…")
          .replace("¥", "円")
          .replace("￥", "円")
          .replace("!", "！")
          .replace("?", "？")
          .replace("：", ":")
          .replace("／", "/"))
    return s


def has_non_kyoiku(s: str) -> bool:
    for ch in s:
        if KANJI_RE.match(ch) and ch not in KYOIKU_1026:
            return True
    return False


def convert_chunk_kyoiku(chunk: str) -> str:
    if not chunk:
        return chunk
    chunk = normalize_punct_digits(chunk)

    # Step 1: Apply curated non-Kyōiku compound downgrades
    for src, dst in DOWNGRADE_OVERRIDES:
        if src in chunk:
            chunk = chunk.replace(src, dst)

    # Step 2: Tokenize with fugashi:
    # - Any token containing a non-Kyōiku Kanji -> Hiragana
    # - Any pure-Hiragana token matching HIRA_TO_KYOIKU_MAP -> Grade 1-6 Kyōiku Kanji
    tokens = list(tagger(chunk))
    out = []
    for w in tokens:
        surf = w.surface
        if has_non_kyoiku(surf):
            kana = w.feature.kana
            if kana and kana != "*" and not KANJI_RE.search(kana):
                out.append(jaconv.kata2hira(kana))
            else:
                res = kks.convert(surf)
                out.append("".join(r["hira"] for r in res))
        elif surf in HIRA_TO_KYOIKU_MAP:
            out.append(HIRA_TO_KYOIKU_MAP[surf])
        else:
            out.append(surf)
    chunk = "".join(out)

    # Step 3: Multi-token Hiragana phrases in HIRA_TO_KYOIKU (like たすけあって, おこさないで, おとこのこ, ひとと)
    for src, dst in HIRA_TO_KYOIKU_LONGER:
        if len(src) >= 3 and src in chunk:
            chunk = chunk.replace(src, dst)

    # Step 4: Final strict guarantee — zero non-Kyōiku Kanji may survive
    if has_non_kyoiku(chunk):
        fixed = []
        for ch in chunk:
            if KANJI_RE.match(ch) and ch not in KYOIKU_1026:
                res = kks.convert(ch)
                fixed.append("".join(r["hira"] for r in res))
            else:
                fixed.append(ch)
        chunk = "".join(fixed)

    return chunk


def to_kyoiku_jp(text: str) -> str:
    parts = SPLIT_RE.split(text)
    out = []
    for p in parts:
        if not p:
            continue
        if (p.startswith("<") and p.endswith(">")) or (p.startswith("{") and p.endswith("}")):
            out.append(p)
        elif p.strip() == "":
            out.append(" ")
        else:
            out.append(convert_chunk_kyoiku(p))
    return re.sub(r' {2,}', ' ', "".join(out))


def display_len(s: str) -> int:
    tag_widths = {
        "<PLAYER>": 5, "<RIVAL>": 5, "<PLAY_G>": 7, "<MOM>": 4,
        "<RED>": 3, "<GREEN>": 4, "<TARGET>": 5, "<USER>": 5,
        "<ENEMY>": 4, "<TM>": 5, "<PC>": 4, "<ROCKET>": 6,
        "<TRAINER>": 5, "<POKEMON>": 4, "<PKMN>": 4, "<POKE>": 2,
        "<COLON>": 1, "<DOT>": 1, "<……>": 2, "<GA>": 2,
        "@": 0, "#": 2,
    }
    length = 0
    for part in re.split(r'(<[^>]+>|\{[^}]+\})', s):
        if not part:
            continue
        if part.startswith("<") and part.endswith(">"):
            length += tag_widths.get(part, 2)
        elif part.startswith("{") and part.endswith("}"):
            length += 4
        else:
            for ch in part:
                if ch == "@":
                    continue
                elif ch == "#":
                    length += 2
                else:
                    length += 1
    return length


NO_LINE_START = set("、。！？っゃゅょッャュョァィゥェォー」』・… ")


def wrap_lines(full_text: str, max_len: int = 17) -> list[str]:
    tokens = []
    for part in re.split(r'(<[^>]+>|\{[^}]+\})', full_text):
        if not part:
            continue
        if (part.startswith("<") and part.endswith(">")) or (part.startswith("{") and part.endswith("}")):
            tokens.append(part)
        else:
            for ch in part:
                tokens.append(ch)
    lines, cur, cur_len = [], [], 0
    for t in tokens:
        w = display_len(t)
        if cur_len + w > max_len and cur:
            if t in NO_LINE_START and cur_len + w <= max_len + 1:
                cur.append(t); cur_len += w
                continue
            lines.append("".join(cur).rstrip(" "))
            cur, cur_len = [], 0
            if t == " ":
                continue
        cur.append(t); cur_len += w
    if cur:
        s = "".join(cur).rstrip(" ")
        if s:
            lines.append(s)
    return lines or [""]


DIRECTIVE_RE = re.compile(
    r'^(\s*(?:[A-Za-z_.][A-Za-z0-9_.]*:{1,2}\s*)?)(text|next|line|cont|para|page|db|dname|li)(\s+)"([^"]*)"(.*)$'
)


def convert_asm_content(content: str, is_dex: bool = False, wrap_dialogue: bool = True) -> str:
    lines = content.splitlines(keepends=True)
    out = []
    i, n = 0, len(lines)
    while i < n:
        m = DIRECTIVE_RE.match(lines[i].rstrip("\r\n"))
        if not m:
            out.append(lines[i]); i += 1; continue
        indent, directive, sp, raw_str, tail = m.groups()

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
            conv_lines = [to_kyoiku_jp(s) for _, s, _ in block]
            if any(display_len(cl) > 17 for cl in conv_lines):
                merged = "".join(conv_lines)
                wrapped = wrap_lines(merged, max_len=17)
                for idx, wl in enumerate(wrapped):
                    d_out = directive if idx == 0 else ("line" if idx == 1 else "cont")
                    out.append(f'{indent}{d_out} "{wl}"\n')
            else:
                for (d_orig, _, t_orig), cl in zip(block, conv_lines):
                    out.append(f'{indent}{d_orig} "{cl}"{t_orig}\n')
            i = j
            continue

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
            conv_lines = [to_kyoiku_jp(s) for _, s in block]
            if any(display_len(cl) > 17 for cl in conv_lines):
                wrapped = wrap_lines("".join(conv_lines), max_len=17)[:3]
                for idx, wl in enumerate(wrapped):
                    d_out = directive if idx == 0 else "next"
                    out.append(f'{indent}{d_out} "{wl}"\n')
            else:
                for (d_orig, _), cl in zip(block, conv_lines):
                    out.append(f'{indent}{d_orig} "{cl}"\n')
            i = j
            continue

        has_at = raw_str.endswith("@")
        core = raw_str[:-1] if has_at else raw_str
        conv = to_kyoiku_jp(core)
        if directive == "dname":
            # 2-byte JP8: max 5 chars = 10 bytes (NAME_LENGTH - 1)
            conv = conv.replace(" ", "")[:5]
        if has_at:
            conv += "@"
        out.append(f'{indent}{directive}{sp}"{conv}"{tail}\n')
        i += 1
    return "".join(out)


def git_show(rev: str, path: str) -> str | None:
    res = subprocess.run(["git", "show", f"{rev}:{path}"], cwd=ROOT, capture_output=True, text=True)
    return res.stdout if res.returncode == 0 else None


def main():
    # Convert all maps/ and data/ files from PREV_JP (previous kanto-jp commit)
    diff_out = subprocess.check_output(
        ["git", "diff", "--name-only", f"kanto-en..{PREV_JP}"],
        cwd=ROOT, text=True
    ).splitlines()

    skip = {
        "data/text/name_input_chars.asm",
        "data/text/unused_dakutens.asm",
        "data/trainers/parties.asm",
        "data/types/search_strings.asm",
        "data/radio/buenas_passwords.asm",
    }

    count = 0
    for rel in diff_out:
        if not rel.endswith(".asm") or rel.startswith("data/kanto_tw/") or rel in skip:
            continue
        if rel.startswith("maps/") or rel.startswith("data/"):
            jp_src = git_show(PREV_JP, rel)
            if jp_src is None:
                continue
            is_dex = rel.startswith("data/pokemon/dex_entries/")
            wrap_dlg = (
                rel.startswith("maps/")
                or rel.startswith("data/text/")
                or rel.startswith("data/phone/text/")
                or rel.startswith("data/battle_tower/")
                or rel.startswith("data/radio/")
            )
            (ROOT / rel).write_text(convert_asm_content(jp_src, is_dex=is_dex, wrap_dialogue=wrap_dlg), encoding="utf-8")
            count += 1

    # Also upgrade UI strings already in engine/ and home/ (currently pure kana from kanto-jp-kana)
    ui_files = [
        "home/menu.asm",
        "home/text.asm",
        "engine/menus/main_menu.asm",
        "engine/menus/start_menu.asm",
        "engine/menus/options_menu.asm",
        "engine/menus/naming_screen.asm",
        "engine/menus/init_gender.asm",
        "engine/menus/intro_menu.asm",
        "engine/menus/delete_save.asm",
        "engine/menus/trainer_card.asm",
        "engine/battle/menu.asm",
        "engine/battle/core.asm",
        "engine/items/pack.asm",
        "engine/items/mart.asm",
        "engine/pokemon/stats_screen.asm",
        "engine/pokemon/mon_menu.asm",
        "engine/pokemon/party_menu.asm",
        "engine/pokedex/pokedex.asm",
        "engine/rtc/timeset.asm",
        "engine/rtc/print_hours_mins.asm",
        "engine/kanto_tw/safari_battle.asm",
        "data/player_names.asm",
    ]
    for rel in ui_files:
        p = ROOT / rel
        if p.exists():
            p.write_text(convert_asm_content(p.read_text(encoding="utf-8"), is_dex=False, wrap_dialogue=False), encoding="utf-8")

    # Audit final Kanji set across maps/ and data/
    used_kanji = set()
    non_kyoiku = set()
    for p in list((ROOT / "maps").rglob("*.asm")) + list((ROOT / "data").rglob("*.asm")):
        if "kanto_tw" in str(p):
            continue
        for line in p.read_text(encoding="utf-8", errors="ignore").splitlines():
            if '"' in line:
                for ch in KANJI_RE.findall(line):
                    used_kanji.add(ch)
                    if ch not in KYOIKU_1026:
                        non_kyoiku.add(ch)

    print(f"Converted {count} maps/data files + {len(ui_files)} UI files to Grade 1-6 Kyōiku Kanji!")
    print(f"Unique Kanji used: {len(used_kanji)} (non-Kyōiku remaining: {len(non_kyoiku)} {sorted(non_kyoiku)[:10]})")


if __name__ == "__main__":
    main()
