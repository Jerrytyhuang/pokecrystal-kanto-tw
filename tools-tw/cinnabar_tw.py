#!/usr/bin/env python3
"""Round 1: Cinnabar Island, Pokemon Mansion, Cinnabar Gym (quiz + gates), Lab, Mart (zh-TW).
Switch/gate block data from pret/pokeyellow scripts (PokemonMansion*.asm, cinnabar_gym_quiz.asm)."""
import re, subprocess, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
T = ROOT / "tools-tw"
SW = "EVENT_MANSION_SWITCH_ON_G1"

# (bx, by, block when switch OFF, block when switch ON)
MANSION = {
    "1F": [(12, 6, 0x0e, 0x2d), (8, 3, 0x2d, 0x0e), (10, 8, 0x2d, 0x0e), (13, 13, 0x2d, 0x0e)],
    "2F": [(4, 2, 0x0e, 0x5f), (9, 4, 0x54, 0x0e), (3, 11, 0x5f, 0x0e)],
    "3F": [(7, 2, 0x0e, 0x5f), (7, 5, 0x5f, 0x0e)],
    "B1F": [(13, 8, 0x0e, 0x2d), (6, 11, 0x0e, 0x5f), (4, 3, 0x5f, 0x0e), (8, 8, 0x54, 0x0e)],
}
SWITCHES = {"1F": [(2, 5)], "2F": [(2, 11)], "3F": [(10, 5)], "B1F": [(20, 3), (18, 25)]}

def apply(label, tw):
    (T / "tw_drafts" / f"{label}.tw").write_text(tw)
    r = subprocess.run([sys.executable, str(T / "apply_draft.py"), label, str(T / "tw_drafts" / f"{label}.tw")], capture_output=True, text=True)
    print(r.stdout.strip().splitlines()[-1] if r.stdout.strip() else r.stderr[-600:])
    return ROOT / "maps/gen1/src" / f"{label}.src"

def add_events(p, callbacks=(), bgs=(), coords=()):
    s = p.read_text()
    if callbacks:
        s = s.replace("\tdef_callbacks\n", "\tdef_callbacks\n" + "".join(f"\t{c}\n" for c in callbacks), 1)
    if bgs:
        s = s.replace("\tdef_bg_events\n", "\tdef_bg_events\n" + "".join(f"\t{b}\n" for b in bgs), 1)
    if coords:
        s = s.replace("\tdef_coord_events\n", "\tdef_coord_events\n" + "".join(f"\t{c}\n" for c in coords), 1)
    p.write_text(s)

def mansion_raw(fl):
    P = f"PokemonMansion{fl}G1"
    out = [f"{P}SwitchCallback:", f"\tcheckevent {SW}", "\tiftrue .on"]
    for bx, by, off, on in MANSION[fl]:
        out.append(f"\tchangeblock {bx * 2}, {by * 2}, ${off:02x}")
    out += ["\tendcallback", ".on"]
    for bx, by, off, on in MANSION[fl]:
        out.append(f"\tchangeblock {bx * 2}, {by * 2}, ${on:02x}")
    out += ["\tendcallback", "",
            f"{P}SwitchScript:", "\topentext", f"\twritetext {P}SwitchText", "\tyesorno", "\tiffalse .no",
            f"\twritetext {P}SwitchPressedText", "\twaitbutton", "\tclosetext", "\tplaysound SFX_ENTER_DOOR",
            f"\tcheckevent {SW}", "\tiftrue .turnoff", f"\tsetevent {SW}", "\tsjump .redraw", ".turnoff", f"\tclearevent {SW}",
            ".redraw", f"\tscall {P}Redraw", "\treloadmappart", "\tend", ".no", f"\twritetext {P}SwitchNotPressedText",
            "\twaitbutton", "\tclosetext", "\tend", "",
            f"{P}Redraw:", f"\tcheckevent {SW}", "\tiftrue .on"]
    for bx, by, off, on in MANSION[fl]:
        out.append(f"\tchangeblock {bx * 2}, {by * 2}, ${off:02x}")
    out += ["\tend", ".on"]
    for bx, by, off, on in MANSION[fl]:
        out.append(f"\tchangeblock {bx * 2}, {by * 2}, ${on:02x}")
    out += ["\tend", "",
            f"T {P}SwitchText: 秘密開關！|要按下去嗎？",
            f"T {P}SwitchPressedText: 誰會不按呢？",
            f"T {P}SwitchNotPressedText: 還是先不要！", ""]
    return "\n".join(out) + "\n"

def mansion():
    TR = {
     "1F": {"TrainerPokemonMansion1FG1A": "你是誰？/這裡不應該/有人才對。 || 好痛！ || 鑰匙？我不知道/你在說什麼。"},
     "2F": {"TrainerPokemonMansion2FG1A": "我出不去了！/這棟老房子/根本是個大迷宮！ || 不會吧！/我的戰利品！ || 開關會交替/打開和關上/不同的門！",
            "PokemonMansion2FG1Diary1Script": "日記：７月５日/南美洲，蓋亞那|在叢林深處/發現了新的/寶可夢。",
            "PokemonMansion2FG1Diary2Script": "日記：７月１０日/我們將新發現的/寶可夢命名為/夢幻。"},
     "3F": {"TrainerPokemonMansion3FG1A": "這個地方/超大的！ || 哎呀！ || 不知道我的/搭檔跑哪去了。",
            "TrainerPokemonMansion3FG1B": "我的老師以前/住在這裡。 || 呼！/太強了！ || 你被困住了？/試著從那邊/跳下去吧！",
            "PokemonMansion3FG1DiaryScript": "日記：２月６日/夢幻生下了/孩子。|我們將這個/新生命命名為/超夢。"},
     "B1F": {"TrainerPokemonMansionB1FG1A": "糟糕。/我現在/在哪裡啊？ || 嗚喔！ || 這裡到處都/找得到東西。",
             "TrainerPokemonMansionB1FG1B": "這裡是做/研究的好地方。 || 那是/怎樣啦？ || 我喜歡這裡！/很適合/我的研究！",
             "PokemonMansionB1FG1DiaryScript": "日記：９月１日/超夢的力量/實在太強了。|我們沒辦法/抑制牠凶暴的/本性……"},
    }
    for fl in ("1F", "2F", "3F", "B1F"):
        lab = f"PokemonMansion{fl}Gen1"
        P = f"PokemonMansion{fl}G1"
        lines = [f"@flags {SW}"]
        if fl == "1F":
            lines += [f"@warp {n} = CINNABAR_ISLAND, 2" for n in (1, 2, 3, 4, 7, 8)]
        lines += [f"{k} = {v}" for k, v in TR[fl].items()]
        raw = mansion_raw(fl)
        if fl == "B1F":
            lines += ["@flags EVENT_GOT_SECRET_KEY_G1"]
        if fl == "3F":
            raw += f"""{P}HoleTo1FScript:
	playsound SFX_KINESIS
	warp POKEMON_MANSION_1F_G1, 16, 14
	end

{P}HoleTo2FScript:
	playsound SFX_KINESIS
	warp POKEMON_MANSION_2F_G1, 18, 14
	end

"""
        lines.append("@raw")
        p = apply(lab, "\n".join(lines) + "\n" + raw)
        s = p.read_text()
        if fl == "B1F":
            m = re.search(r"(PokemonMansionB1FG1Item\d):\n\titemball SECRET_KEY\n", s)
            s = s.replace(m.group(0), f"""{m.group(1)}:
	opentext
	writetext PokemonMansionB1FG1FoundKeyText
	playsound SFX_ITEM
	waitsfx
	setevent EVENT_GOT_SECRET_KEY_G1
	writetext PokemonMansionB1FG1KeyInfoText
	waitbutton
	closetext
	disappear LAST_TALKED
	end

T PokemonMansionB1FG1FoundKeyText: <PLAYER>找到了/秘密鑰匙！
T PokemonMansionB1FG1KeyInfoText: <PLAYER>把秘密鑰匙/收進了重要物品裡。
""")
            s = re.sub(rf"OBJECTTYPE_ITEMBALL(, 0, {m.group(1)}, )", r"OBJECTTYPE_SCRIPT\1", s)
            p.write_text(s)
        bgs = [f"bg_event {x:2}, {y:2}, BGEVENT_UP, {P}SwitchScript" for x, y in SWITCHES[fl]]
        coords = []
        if fl == "3F":
            coords = [f"coord_event 16, 14, -1, {P}HoleTo1FScript", f"coord_event 17, 14, -1, {P}HoleTo1FScript",
                      f"coord_event 19, 14, -1, {P}HoleTo2FScript"]
        add_events(p, [f"callback MAPCALLBACK_TILES, {P}SwitchCallback"], bgs, coords)

QUIZ = [  # (x, y, correct answer is YES, question)
    (15, 7, True, "綠毛蟲會進化成/巴大蝶？"),
    (10, 1, False, "寶可夢聯盟認證的/徽章共有９個？"),
    (9, 7, False, "蚊香蝌蚪會進化/３次？"),
    (9, 13, False, "電屬性招式對/地面屬性寶可夢/有效？"),
    (1, 13, True, "同種類、同等級的/寶可夢並不是/完全一樣的？"),
    (1, 7, False, "招式學習器２８/是墓碑攻擊？"),
]
GATES = [(9, 3, 0x54), (6, 3, 0x54), (6, 6, 0x54), (3, 8, 0x5f), (2, 6, 0x54), (2, 3, 0x54)]

def gym():
    lab = "CinnabarGymGen1"
    P = "CinnabarGymG1"
    koga = (ROOT / "maps/gen1/src/FuchsiaGymGen1.src").read_text()
    sc = koga[koga.index("FuchsiaGymG1KogaScript:"):koga.index("FuchsiaGymG1GymGuideScript:")]
    sets = "".join(f"\tsetevent EVENT_BEAT_CGYM_TRAINER_{i}_G1\n" for i in range(1, 8))
    sc = re.sub(r"(\tsetevent EVENT_BEAT_FGYM_TRAINER_\d_G1\n)+", sets, sc)
    sc = (sc.replace("FuchsiaGymG1", P).replace("KogaScript", "BlaineScript").replace("Koga", "Blaine")
          .replace("EVENT_BEAT_KOGA_G1", "EVENT_BEAT_BLAINE_G1").replace("KOGA, KOGA_GEN1", "BLAINE, BLAINE_GEN1")
          .replace("KOGA, KOGA_REMATCH", "BLAINE, BLAINE_REMATCH").replace("ENGINE_SOULBADGE", "ENGINE_VOLCANOBADGE")
          .replace("EVENT_GOT_TM06_KOGA_G1", "EVENT_GOT_TM38_BLAINE_G1")
          .replace("verbosegiveitem TM_TOXIC ; Gen 1 TM06 Toxic = Crystal TM06 Toxic", "verbosegiveitem TM_FIRE_BLAST ; Gen 1 TM38 Fire Blast = Crystal TM38 Fire Blast"))
    raw = sc
    raw += f"""{P}GymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BLAINE_G1
	iftrue .won
	writetext {P}GuideText
	waitbutton
	closetext
	end
.won
	writetext {P}GuideWonText
	waitbutton
	closetext
	end

{P}GatesCallback:
"""
    for k, (bx, by, blk) in enumerate(GATES, 1):
        raw += f"""	checkevent EVENT_CGYM_GATE{k}_G1
	iftrue .g{k}
	checkevent EVENT_BEAT_CGYM_TRAINER_{k}_G1
	iftrue .g{k}
	changeblock {bx * 2}, {by * 2}, ${blk:02x}
	sjump .n{k}
.g{k}
	changeblock {bx * 2}, {by * 2}, $0e
.n{k}
"""
    raw += "\tendcallback\n\n"
    for k, (x, y, yes, q) in enumerate(QUIZ, 1):
        bx, by, _ = GATES[k - 1]
        raw += f"""{P}Quiz{k}Script:
	opentext
	writetext {P}QuizIntroText
	promptbutton
	writetext {P}Question{k}Text
	yesorno
	{'iffalse' if yes else 'iftrue'} .wrong
	writetext {P}CorrectText
	waitbutton
	closetext
	checkevent EVENT_CGYM_GATE{k}_G1
	iftrue .done
	setevent EVENT_CGYM_GATE{k}_G1
	changeblock {bx * 2}, {by * 2}, $0e
	reloadmappart
	playsound SFX_ENTER_DOOR
.done
	end
.wrong
	writetext {P}WrongText
	waitbutton
	closetext
	end

T {P}Question{k}Text: {q}
"""
    raw += f"""T {P}BlaineIntroText: 哈！|我是夏伯！/紅蓮道館的/館主！|我火熱的寶可夢/會把挑戰者/全部燒成灰燼！|哈！你最好/帶好灼傷藥！
T! {P}BlaineWinText: 我燃燒殆盡了！|你贏得了/深紅徽章！
T {P}ReceivedBadgeText: <PLAYER>得到了/深紅徽章！
T {P}BadgeInfoText: 哈！|深紅徽章能提升/寶可夢的/特殊能力！
T {P}TakeThisText: 這個也/送給你吧！
T {P}TMExplanationText: 招式學習器３８/是大字爆炎！|教給火屬性的/寶可夢吧！|火恐龍或小火馬/都是不錯的選擇！
T {P}NoRoomText: 先騰出空間/放我的禮物！
T {P}AfterText: 大字爆炎是/最強的/火屬性招式！|別浪費在/水屬性寶可夢/身上啊！
T {P}RematchAskText: 夏伯：哈！|又來挑戰/我的火焰了嗎？
T {P}RematchAcceptText: 很好！/燃燒吧！
T! {P}RematchWinText: 我又燃燒/殆盡了！
T {P}RematchAfterText: 哈！/你的鬥志/比我的火焰/還要熱啊！
T {P}GuideText: 喲！未來的冠軍！|火爆的夏伯是/火屬性寶可夢的/專家！|用水澆熄他的/氣勢吧！|你最好多帶點/灼傷藥喔！
T {P}GuideWonText: <PLAYER>！/你打敗了那個/火爆男！
T {P}QuizIntroText: 寶可夢猜謎！|答對了，通往/下個房間的門/就會打開！
T {P}CorrectText: 完全正確！|請通過吧！
T {P}WrongText: 抱歉！/答錯了！
"""
    tw = ["@dropline TrainerCinnabarGymG1A", "@dropline CinnabarGymG1GymGuideScript",
          "@warp 1 = CINNABAR_ISLAND, 3", "@warp 2 = CINNABAR_ISLAND, 3",
          "@flags EVENT_BEAT_BLAINE_G1 EVENT_GOT_TM38_BLAINE_G1 " + " ".join(f"EVENT_CGYM_GATE{k}_G1" for k in range(1, 7)),
          "TrainerCinnabarGymG1B = 你知道寶可夢/噴出的火焰/有多燙嗎？ || 哇！/燙燙燙！ || 火，或者更精確/地說是燃燒……|嘰哩呱啦，/嘰哩呱啦……",
          "TrainerCinnabarGymG1C = 我以前是小偷，/當了訓練家後/就改邪歸正了！ || 我/投降！ || 我還是忍不住/想偷別人的/寶可夢！",
          "TrainerCinnabarGymG1D = 你贏不了的！/我把寶可夢/徹底研究過了！ || 哇啊！/我的研究！ || 我的理論/對你來說/太複雜了！",
          "TrainerCinnabarGymG1E = 我就是喜歡用/火屬性寶可夢！ || 太燙了/受不了！ || 真希望有/小偷寶可夢！/我一定會用！",
          "TrainerCinnabarGymG1F = 我知道夏伯/成為訓練家/的原因喔！ || 好痛！ || 夏伯在山裡/迷路時，出現了/一隻火焰鳥/寶可夢。|牠的光芒讓夏伯/找到了下山/的路！",
          "TrainerCinnabarGymG1G = 我去過很多/道館，但這裡/是我的最愛！ || 哇！/太燙了！ || 我們火屬性迷/最喜歡小火馬/和九尾了！",
          "TrainerCinnabarGymG1H = 火怕水！ || 噢！/被澆熄了！ || 水剋火！/但是火能融化/冰屬性寶可夢！",
          "@raw"]
    meta = T / "drafts" / f"{lab}.meta"
    m = meta.read_text().splitlines()
    m = [l for l in m if not l.startswith("BLAINE ")]
    m[0] = m[0].replace("EVENT_BEAT_CGYM_TRAINER_0_G1 ", "")
    meta.write_text("\n".join(m) + "\n")
    p = apply(lab, "\n".join(tw) + "\n" + raw)
    s = p.read_text()
    s = re.sub(r"(object_event\s+\d+,\s+\d+, )SPRITE_\w+(, \w+, 0, 0, -1, -1, \w+, )OBJECTTYPE_TRAINER, \d+, TrainerCinnabarGymG1A, -1",
               r"\1SPRITE_BLAINE\2OBJECTTYPE_SCRIPT, 0, CinnabarGymG1BlaineScript, -1", s)
    p.write_text(s)
    add_events(p, ["callback MAPCALLBACK_TILES, CinnabarGymG1GatesCallback"],
               [f"bg_event {x:2}, {y:2}, BGEVENT_UP, {P}Quiz{k}Script" for k, (x, y, _, _) in enumerate(QUIZ, 1)])

def island():
    lab = "CinnabarIslandGen1"
    P = "CinnabarIslandG1"
    tw = f"""@drop CinnabarIslandG1MartSign
@drop CinnabarIslandG1PokeCenterSign
CinnabarIslandG1GirlScript = 紅蓮道館的夏伯/是個怪人，/在這裡住了/好幾十年了。
CinnabarIslandG1GamblerScript = 科學家們在那棟/燒毀的建築裡/做實驗。
CinnabarIslandG1Sign = 紅蓮島/燃燒著熱情的/火焰之鎮
CinnabarIslandG1PokemonLabSign = 寶可夢研究所
CinnabarIslandG1GymSign = 紅蓮島寶可夢道館/館主：夏伯|火爆的/猜謎大師！
@raw
{P}MartSign:
	jumpstd MartSignScript

{P}PokeCenterSign:
	jumpstd PokecenterSignScript

{P}GymDoorScript:
	checkevent EVENT_GOT_SECRET_KEY_G1
	iftrue .open
	opentext
	writetext {P}DoorLockedText
	waitbutton
	closetext
	applymovement PLAYER, {P}StepDownMovement
.open
	end

{P}StepDownMovement:
	step DOWN
	step_end

T {P}DoorLockedText: 門鎖上了……
"""
    p = apply(lab, tw)
    s = p.read_text()
    new = """	def_warp_events
	warp_event 11, 11, CINNABAR_POKECENTER_1F, 1
	warp_event  6,  3, POKEMON_MANSION_1F_G1, 2
	warp_event 18,  3, CINNABAR_GYM_G1, 1
	warp_event  6,  9, CINNABAR_LAB_G1, 1
	warp_event 15, 11, CINNABAR_MART_G1, 1
"""
    s = re.sub(r"\tdef_warp_events\n(\twarp_event[^\n]*\n)+", new, s)
    p.write_text(s)
    add_events(p, (), (f"bg_event 12, 11, BGEVENT_READ, {P}PokeCenterSign", f"bg_event 16, 11, BGEVENT_READ, {P}MartSign"),
               (f"coord_event 18,  4, -1, {P}GymDoorScript",))

def lab():
    apply("CinnabarLabGen1", """@drop warp 3
@drop warp 4
@warp 1 = CINNABAR_ISLAND, 4
@warp 2 = CINNABAR_ISLAND, 4
CinnabarLabG1FishingGuruScript = 我們在這裡/深入研究/寶可夢。|常常有人帶著/稀有的寶可夢/來請我們檢查。
CinnabarLabG1Photo = 研究所創辦人/藤博士的照片！
CinnabarLabG1MeetingRoomSign = 寶可夢研究所/會議室
CinnabarLabG1RAndDSign = 寶可夢研究所/研發室
CinnabarLabG1TestingRoomSign = 寶可夢研究所/測試室
""")
    P = "CinnabarLabFossilRoomG1"
    apply("CinnabarLabFossilRoomGen1", f"""@dropline {P}Scientist1Script
@dropline {P}Scientist2Script
@warp 1 = CINNABAR_LAB_G1, 3
@warp 2 = CINNABAR_LAB_G1, 3
@flags EVENT_REVIVED_FOSSIL_G1
@raw
{P}Scientist1Script:
	faceplayer
	opentext
	checkevent EVENT_REVIVED_FOSSIL_G1
	iftrue .done
	writetext {P}HiyaText
	promptbutton
	checkevent EVENT_GOT_HELIX_FOSSIL_G1
	iftrue .helix
	checkevent EVENT_GOT_DOME_FOSSIL_G1
	iftrue .dome
	writetext {P}NoFossilText
	waitbutton
	closetext
	end
.helix
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .full
	writetext {P}HelixText
	promptbutton
	writetext {P}BackToLifeText
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke OMANYTE, 30
	setevent EVENT_REVIVED_FOSSIL_G1
	closetext
	end
.dome
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .full
	writetext {P}DomeText
	promptbutton
	writetext {P}BackToLifeText
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke KABUTO, 30
	setevent EVENT_REVIVED_FOSSIL_G1
	closetext
	end
.full
	writetext {P}FullText
	waitbutton
	closetext
	end
.done
	writetext {P}ComeAgainText
	waitbutton
	closetext
	end

{P}Scientist2Script:
	jumptextfaceplayer {P}Scientist2Text

T {P}HiyaText: 嗨呀！|我是很重要的/博士！|我在這裡研究/稀有的寶可夢/化石！|你！你有化石/要給我嗎？
T {P}NoFossilText: 沒有！/真是太可惜！
T {P}HelixText: 喔！那是/貝殼化石！|是已經滅絕的/寶可夢菊石獸/的化石！|我的復活機器/會讓那隻寶可夢/重新活過來！
T {P}DomeText: 喔！那是/甲殼化石！|是已經滅絕的/寶可夢化石盔/的化石！|我的復活機器/會讓那隻寶可夢/重新活過來！
T {P}BackToLifeText: 你的化石/復活了！
T {P}FullText: 你的同伴/已經滿了！
T {P}ComeAgainText: 哎呀！/你再來喔！
T {P}Scientist2Text: 我在研究/讓寶可夢化石/復活的機器！
""")

def mart():
    P = "CinnabarMartG1"
    src = f"""; Cinnabar Mart (round 1; Crystal mart blocks, Yellow stock).
	object_const_def

CinnabarMartGen1_MapScripts:
	def_scene_scripts

	def_callbacks

{P}ClerkScript:
	opentext
	pokemart MARTTYPE_STANDARD, MART_CINNABAR_G1
	closetext
	end

NPC {P}SilphWorkerFScript: 不要嫌麻煩，/要經常存檔！
NPC {P}ScientistScript: 我們這間/寶可夢研究所/很有名喔，/大家都知道。

;;TEXTS
CinnabarMartGen1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, CINNABAR_ISLAND, 5
	warp_event  3,  7, CINNABAR_ISLAND, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  1,  3, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, {P}ClerkScript, -1
	object_event  6,  2, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, {P}SilphWorkerFScript, -1
	object_event  7,  6, SPRITE_SCIENTIST, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, {P}ScientistScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
"""
    (ROOT / "maps/gen1/src/CinnabarMartGen1.src").write_text(src)

if __name__ == "__main__":
    mansion(); gym(); island(); lab(); mart()
