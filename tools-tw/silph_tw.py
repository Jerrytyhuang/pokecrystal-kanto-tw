#!/usr/bin/env python3
"""Round 1: write the Silph Co. tw drafts (zh-TW), apply them, and add the card-key doors.
Door data (block coords, locked block id) from pret/pokeyellow scripts/SilphCo*F.asm."""
import re, subprocess, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
T = ROOT / "tools-tw"
G = "EVENT_BEAT_SILPH_GIOVANNI_G1"

DOORS = {2: [(2, 2, 0x54), (2, 5, 0x54)], 3: [(4, 4, 0x5f), (8, 4, 0x5f)], 4: [(2, 6, 0x54), (6, 4, 0x54)],
         5: [(3, 2, 0x5f), (3, 6, 0x5f), (7, 5, 0x5f)], 6: [(2, 6, 0x5f)], 7: [(5, 3, 0x54), (10, 2, 0x54), (10, 6, 0x54)],
         8: [(3, 4, 0x5f)], 9: [(1, 4, 0x5f), (9, 2, 0x54), (9, 5, 0x54), (5, 6, 0x5f)], 10: [(5, 4, 0x54)],
         11: [(3, 6, 0x20)]}

def two(p, lab, before, after):
    return (f"{lab}:\n\tcheckevent {G}\n\tiftrue .after\n\tjumptextfaceplayer {lab}Text\n.after\n"
            f"\tjumptextfaceplayer {lab}AfterText\n\nT {lab}Text: {before}\nT {lab}AfterText: {after}\n\n")

TR = {}   # floor -> dict of KEY = zh
TWO = {}  # floor -> list of (label, before, after)
RAW = {}
TR[1] = {"SilphCo1FG1LinkReceptionistScript": "歡迎光臨！|社長在１１樓的/會議室！"}
TR[2] = {
 "TrainerSilphCo2FG1A": "救命啊！/我是西爾佛公司的/員工。 || 你怎麼/知道我是/火箭隊的？ || 我同時在/西爾佛公司和/火箭隊工作！",
 "TrainerSilphCo2FG1B": "這裡禁止進入！/回家去吧！ || 你很/厲害。 || 你解得開/這裡的迷宮嗎？",
 "TrainerSilphCo2FG1C": "小孩子/不准進來！ || 好強！ || 菱形的地板/是傳送板！|那可是/高科技的/傳送裝置！",
 "TrainerSilphCo2FG1D": "喂，小鬼！/你在這裡/做什麼？ || 我搞砸了！ || 西爾佛公司/將會被/火箭隊併吞！"}
RAW[2] = """SilphCo2FG1SilphWorkerFScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM36_SILPH_G1
	iftrue .got
	writetext SilphCo2FG1WorkerFGiveText
	promptbutton
	verbosegiveitem TM_SLUDGE_BOMB ; Gen 1 TM36 (Selfdestruct) -> Crystal TM36 by number
	iffalse .done
	setevent EVENT_GOT_TM36_SILPH_G1
.got
	writetext SilphCo2FG1WorkerFTMText
	waitbutton
.done
	closetext
	end

T SilphCo2FG1WorkerFGiveText: 呀！/不要傷害我！|我、我把這個/給你就是了！
T SilphCo2FG1WorkerFTMText: 招式學習器３６/是污泥炸彈！|用毒性的污泥/攻擊對手，/有時會讓對方/中毒！
"""
TR[3] = {
 "TrainerSilphCo3FG1A": "別來搗亂，/小鬼！ || 我/投降！ || 給你個提示？/用萬用鑰匙/就能打開門！",
 "TrainerSilphCo3FG1B": "比起西爾佛公司，/我更支持/火箭隊！ || 你真的/打敗我了！ || 哼……|火箭隊說只要/我幫他們，/就讓我研究/寶可夢！"}
TWO[3] = [("SilphCo3FG1SilphWorkerMScript", "我是西爾佛公司的/員工。/我該怎麼辦？", "<PLAYER>！/你和你的/寶可夢救了我們！")]
TR[4] = {
 "TrainerSilphCo4FG1A": "火箭隊已經/掌控了/西爾佛公司！ || 啊啊！ || 呼哈哈哈！/老大一直想/得到這個地方！",
 "TrainerSilphCo4FG1B": "我的寶可夢是/我忠實的士兵！ || 可惡！/你們這些/沒用的寶可夢！ || 門都上了/電子鎖！/要用萬用鑰匙/才能打開！",
 "TrainerSilphCo4FG1C": "發現入侵者！ || 你/是誰？ || 我最好去/１１樓報告/老大！"}
TWO[4] = [("SilphCo4FG1SilphWorkerMScript", "噓！/你沒看到我/正在躲嗎？", "咦？火箭隊/走了嗎？")]
TR[5] = {
 "TrainerSilphCo5FG1A": "聽說有個小孩/在這裡/到處亂晃。 || 轟！ || 跟火箭隊作對/可不是/聰明的事！",
 "TrainerSilphCo5FG1B": "我們在這層樓/研究精靈球/的技術！ || 可惡！/氣死我了！ || 我們在研發/什麼都抓得到的/終極精靈球！",
 "TrainerSilphCo5FG1C": "什麼？這裡/不該有/小孩子啊！ || 哎呀/天啊！ || 你才到５樓。/離老大那裡/還遠得很！",
 "TrainerSilphCo5FG1D": "對火箭隊/放尊重點！ || 咳咳……/咳咳…… || 說到這個。|瓦斯彈會進化成/雙彈瓦斯！",
 "SilphCo5FG1PokemonReport1Script": "這是寶可夢/報告！|寶可夢研究所/製造出了第一隻/虛擬實境寶可夢，/多邊獸。",
 "SilphCo5FG1PokemonReport2Script": "這是寶可夢/報告！|已經確認了/超過１６０種/寶可夢的招式。",
 "SilphCo5FG1PokemonReport3Script": "這是寶可夢/報告！|有４種寶可夢/只有透過連接線/交換才會進化。"}
TWO[5] = [("SilphCo5FG1SilphWorkerMScript", "火箭隊因為/有入侵者/鬧得天翻地覆。/就是你吧？", "火箭隊逃走了！/你是我們的/英雄！謝謝你！")]
TR[6] = {
 "TrainerSilphCo6FG1A": "我是火箭四兄弟/之一！ || 熄火/了！ || 沒關係！/我的兄弟們/會替我報仇！",
 "TrainerSilphCo6FG1B": "那個可惡的/社長！|竟然想把我/調到季克西分公司！ || 可惡！ || 季克西分公司？/那可是在俄羅斯的/無人之地啊！",
 "TrainerSilphCo6FG1C": "你敢背叛/火箭隊？ || 你這/叛徒！ || 如果你站在/正義那邊，/就是背叛邪惡！"}
TWO[6] = [("SilphCo6FG1SilphWorkerM1Script", "火箭隊衝進來/佔領了/這棟大樓！", "好啦，/該回去工作了！"),
          ("SilphCo6FG1SilphWorkerM2Script", "天啊，天啊。/救救我！", "我們訂婚了！/嘿嘿！"),
          ("SilphCo6FG1SilphWorkerF1Script", "你看他！/真是個膽小鬼！", "他太可憐了，/我只好/嫁給他了！"),
          ("SilphCo6FG1SilphWorkerF2Script", "火箭隊想用/寶可夢征服/全世界！", "火箭隊因為你/逃走了！"),
          ("SilphCo6FG1SilphWorkerM3Script", "他們一定是/看上了西爾佛的/寶可夢產品。", "等你長大了，/來西爾佛公司/上班吧！")]
TR[7] = {
 "TrainerSilphCo7FG1A": "啊哈！/我聞到了/小老鼠的味道！ || 熄燈/了！ || 光是到處亂竄，/是找不到/老大的！",
 "TrainerSilphCo7FG1B": "嘿嘿！|你把我當成/西爾佛的員工了？ || 我/完了！ || 你年紀雖小，/卻是個/高明的訓練家！",
 "TrainerSilphCo7FG1C": "我是火箭四兄弟/之一！ || 啊！/兄弟們，我輸了！ || 沒關係。/我的兄弟們/會幫我報仇！",
 "TrainerSilphCo7FG1D": "小孩入侵者？/一定就是你！ || 好吧！/我輸了！ || 在老大發火/之前，/快點回家吧！"}
TWO[7] = [("SilphCo7FG1SilphWorkerM2Script", "火箭隊的目標/是什麼寶可夢/都抓得到的/大師球！", "因為火箭隊，/我們取消了/大師球計畫。"),
          ("SilphCo7FG1SilphWorkerM3Script", "要是火箭隊/佔領了西爾佛/或我們的寶可夢/就糟了！", "哇！你一個人/就趕走了/火箭隊？"),
          ("SilphCo7FG1SilphWorkerM4Script", "你！這裡/很危險啊！/你是來救我的？/不行啦！", "終於安全了！/謝謝你！")]
RAW[7] = """SilphCo7FG1SilphWorkerM1Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_LAPRAS_SILPH_G1
	iftrue .after
	writetext SilphCo7FG1LaprasOfferText
	promptbutton
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .full
	writetext SilphCo7FG1GotLaprasText
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke LAPRAS, 15
	setevent EVENT_GOT_LAPRAS_SILPH_G1
	writetext SilphCo7FG1LaprasInfoText
	waitbutton
	closetext
	end
.full
	writetext SilphCo7FG1PartyFullText
	waitbutton
	closetext
	end
.after
	checkevent EVENT_BEAT_SILPH_GIOVANNI_G1
	iftrue .saved
	writetext SilphCo7FG1BossWentUpText
	waitbutton
	closetext
	end
.saved
	writetext SilphCo7FG1SavedText
	waitbutton
	closetext
	end

T SilphCo7FG1LaprasOfferText: 喔！嗨！你不是/火箭隊的！/你是來救我們的？/真是謝謝你！|為了答謝你，/這隻寶可夢/就送給你吧。
T SilphCo7FG1GotLaprasText: <PLAYER>得到了/拉普拉斯！
T SilphCo7FG1LaprasInfoText: 牠是拉普拉斯。/非常聰明喔。|我們一直把牠/養在研究室裡，/但跟著你/一定會更好！|我想你會是/拉普拉斯的/好訓練家！|牠很會游泳，/可以載你/渡過水面喔！
T SilphCo7FG1PartyFullText: 你的同伴/好像已經滿了。
T SilphCo7FG1BossWentUpText: 火箭隊的老大/往會議室去了！/我們的社長/沒事吧？
T SilphCo7FG1SavedText: 終於得救了！/謝謝你！

SilphCo7FG1RivalTrigger:
	checkevent EVENT_BEAT_SILPH_RIVAL_G1
	iftrue .end
	playmusic MUSIC_RIVAL_ENCOUNTER
	turnobject PLAYER, DOWN
	opentext
	writetext SilphCo7FG1RivalText
	waitbutton
	closetext
	winlosstext SilphCo7FG1RivalWinText, SilphCo7FG1RivalLossText
	setlasttalked SILPHCO7FG1_RIVAL
	loadtrainer RIVAL1, RIVAL1_SILPH_G1
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	setevent EVENT_BEAT_SILPH_RIVAL_G1
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext SilphCo7FG1RivalAfterText
	waitbutton
	closetext
	applymovement SILPHCO7FG1_RIVAL, SilphCo7FG1RivalLeaveMovement
	disappear SILPHCO7FG1_RIVAL
	special RestartMapMusic
.end
	end

SilphCo7FG1RivalScript:
	jumptextfaceplayer SilphCo7FG1RivalText

SilphCo7FG1RivalLeaveMovement:
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

T SilphCo7FG1RivalText: <RIVAL>：哈哈哈！/我就知道在這裡/等你一定會/出現！|看來火箭隊/拖慢了你的/速度嘛！/不過我不在乎！|我在金黃市/看到你，就想看看/你有沒有變強！
T! SilphCo7FG1RivalWinText: 哎呀！|這麼說，你已經/準備好面對/火箭隊老大了！
T! SilphCo7FG1RivalLossText: <RIVAL>：該怎麼/說呢？|你還不夠格/跟我們這些/大人物玩啦！
T SilphCo7FG1RivalAfterText: 好啦，<PLAYER>！|我要繼續/往上爬了！|看著我的圖鑑，/我開始明白/什麼寶可夢強，/牠們又怎麼進化！|我要去/寶可夢聯盟/把四天王/踢下台！|我會成為/全世界最強的/訓練家！|<PLAYER>，/祝你好運啦！/別太緊張！/再會啦！
"""
TR[8] = {
 "TrainerSilphCo8FG1A": "你就到此/為止了！ || 毅力/不夠！ || 你要是不回頭，/我就要叫/支援了！",
 "TrainerSilphCo8FG1B": "你給我們/惹麻煩了！ || 咦？/我輸了？ || 你覺得西爾佛/大樓的迷宮/怎麼樣？",
 "TrainerSilphCo8FG1C": "我是火箭四兄弟/之一！ || 嗚！/兄弟們啊！ || 剩下的就交給/我的兄弟們了！"}
TWO[8] = [("SilphCo8FG1SilphWorkerMScript", "西爾佛公司/是不是/完蛋了……", "謝謝你/救了我們！")]
TR[9] = {
 "TrainerSilphCo9FG1A": "你的寶可夢/好像很喜歡你/呢，小鬼！ || 嘎啊！ || 要是我也從你/這個年紀就開始/當訓練家……",
 "TrainerSilphCo9FG1B": "你的寶可夢/有弱點！/我會狠狠/攻擊那裡！ || 你把我/打垮了！ || 攻擊弱點/真的有用！/想想屬性吧！",
 "TrainerSilphCo9FG1C": "我是火箭四兄弟/之一！ || 哇！/兄弟們，我輸了！ || 我的兄弟們/會替我報仇！"}
RAW[9] = """SilphCo9FG1NurseScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_SILPH_GIOVANNI_G1
	iftrue .thanks
	writetext SilphCo9FG1NurseTiredText
	waitbutton
	closetext
	special FadeOutToBlack
	special HealParty
	playsound SFX_FULL_HEAL
	waitsfx
	special FadeInFromBlack
	opentext
	writetext SilphCo9FG1NurseDontGiveUpText
	waitbutton
	closetext
	end
.thanks
	writetext SilphCo9FG1NurseThanksText
	waitbutton
	closetext
	end

T SilphCo9FG1NurseTiredText: 你看起來/好累喔！/稍微小睡/一下吧！
T SilphCo9FG1NurseDontGiveUpText: 不要放棄喔！
T SilphCo9FG1NurseThanksText: 真的/太謝謝你了！
"""
TR[10] = {
 "TrainerSilphCo10FG1A": "歡迎來到/１０樓！/真高興你來/陪我玩！ || 我/嚇呆了！ || 可惜，/會議室還要/再上一層樓！",
 "TrainerSilphCo10FG1B": "別再玩這種/無聊的遊戲了！ || 沒有/接關了！ || 打敗我/你滿意了吧？/那就回家去吧！"}
TWO[10] = [("SilphCo10FG1SilphWorkerFScript", "哇啊啊啊！/我好怕！", "我哭的事/請幫我保密！")]
TR[11] = {
 "TrainerSilphCo11FG1B": "站住！你跟/老大有約嗎？ || 嘎啊！/被打垮了！ || 小心點，/老大喜歡/強悍的寶可夢！",
 "SilphCo11FG1BeautyScript": "秘書：謝謝你/救了我們/大家！|我們都很佩服/你的勇氣。"}
RAW[11] = """SilphCo11FG1SilphPresidentScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_MASTER_BALL_G1
	iftrue .got
	writetext SilphCo11FG1PresidentText
	promptbutton
	verbosegiveitem MASTER_BALL
	iffalse .done
	setevent EVENT_GOT_MASTER_BALL_G1
.got
	writetext SilphCo11FG1MasterBallText
	waitbutton
.done
	closetext
	end

SilphCo11FG1BossTrigger:
	checkevent EVENT_BEAT_SILPH_JESSIE_JAMES_G1
	iftrue .giovanni
	playmusic MUSIC_ROCKET_ENCOUNTER
	appear SILPHCO11FG1_JESSIE
	appear SILPHCO11FG1_JAMES
	opentext
	writetext SilphCo11FG1JJText1
	waitbutton
	writetext SilphCo11FG1JJText2
	waitbutton
	closetext
	winlosstext SilphCo11FG1JJText3, 0
	setlasttalked SILPHCO11FG1_JAMES
	loadtrainer EXECUTIVEM, JESSIE_JAMES_SILPH
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_SILPH_JESSIE_JAMES_G1
	opentext
	writetext SilphCo11FG1JJText4
	waitbutton
	closetext
	special FadeOutToBlack
	disappear SILPHCO11FG1_JESSIE
	disappear SILPHCO11FG1_JAMES
	special FadeInFromBlack
.giovanni
	checkevent EVENT_BEAT_SILPH_GIOVANNI_G1
	iftrue .end
	turnobject PLAYER, UP
	opentext
	writetext SilphCo11FG1GiovanniText
	waitbutton
	closetext
	winlosstext SilphCo11FG1GiovanniWinText, 0
	setlasttalked SILPHCO11FG1_GIOVANNI
	loadtrainer EXECUTIVEM, GIOVANNI_SILPH
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_SILPH_GIOVANNI_G1
	opentext
	writetext SilphCo11FG1GiovanniAfterText
	waitbutton
	closetext
	special FadeOutToBlack
	disappear SILPHCO11FG1_GIOVANNI
	disappear SILPHCO11FG1_ROCKET
	special FadeInFromBlack
.end
	end

SilphCo11FG1GiovanniScript:
	jumptextfaceplayer SilphCo11FG1GiovanniText

SilphCo11FG1JJScript:
	jumptextfaceplayer SilphCo11FG1JJText2

T SilphCo11FG1PresidentText: 社長：謝謝你/拯救了西爾佛！|你在我們危急時/救了我們，/我永遠不會忘記！|我一定要/好好答謝你！|我很有錢，/什麼都可以/給你！|來，這個/應該可以吧！
T SilphCo11FG1MasterBallText: 社長：那可是/在哪裡都/買不到的喔！|這是我們秘密的/大師球試作品！|不管什麼寶可夢/都一定抓得到！|不過使用的時候/要低調一點喔。
T SilphCo11FG1JJText1: 給我站住，/臭小鬼！
T SilphCo11FG1JJText2: 我們老大/正在開會！|你最好/別去打擾他！
T! SilphCo11FG1JJText3: 又是/這樣……
T SilphCo11FG1JJText4: 火箭隊/以光速/飛走了！|又來了……
T SilphCo11FG1GiovanniText: 啊，<PLAYER>！/我們又見面了！|我正在跟社長/討論一項/重要的生意。|大人的事/小孩子別插手……|否則，就讓你/嘗嘗痛苦的滋味！
T! SilphCo11FG1GiovanniWinText: 啊啊！！/我又輸了！？
T SilphCo11FG1GiovanniAfterText: 可惡！/你毀了我們/對西爾佛的計畫！|但是，火箭隊/絕對不會倒下！|<PLAYER>！/別忘了，所有的/寶可夢都是為了/火箭隊而存在的！|我得走了，/但我一定會/回來的！
"""

def write_tw(i):
    lines = []
    if i == 1:
        lines += ["@warp 1 = SAFFRON_CITY, 7", "@warp 2 = SAFFRON_CITY, 7", "@drop warp 5"]
    if i == 11:
        lines += ["@warp 3 = SILPH_CO_11F_G1, 3"]
    flags = [G]
    if i == 2: flags.append("EVENT_GOT_TM36_SILPH_G1"); lines.append("@dropline SilphCo2FG1SilphWorkerFScript")
    if i == 7:
        flags += ["EVENT_GOT_LAPRAS_SILPH_G1", "EVENT_BEAT_SILPH_RIVAL_G1"]
        lines += ["@dropline SilphCo7FG1SilphWorkerM1Script", "@dropline SilphCo7FG1RivalScript",
                  "@objflag SilphCo7FG1RivalScript = EVENT_BEAT_SILPH_RIVAL_G1"]
    if i == 9: lines.append("@dropline SilphCo9FG1NurseScript")
    if i == 11:
        flags += ["EVENT_GOT_MASTER_BALL_G1", "EVENT_BEAT_SILPH_JESSIE_JAMES_G1", "EVENT_SILPH_JJ_HIDDEN_G1"]
        lines += ["@dropline SilphCo11FG1SilphPresidentScript", "@dropline TrainerSilphCo11FG1A", "@dropline SilphCo11FG1JessieJamesScript"]
    for f in DOORS.get(i, []):
        pass
    for k in range(len(DOORS.get(i, []))):
        flags.append(f"EVENT_SILPH{i}_DOOR{k + 1}_G1")
    lines.append("@flags " + " ".join(flags))
    # rockets/scientists vanish once Giovanni is beaten
    src = (T / "drafts" / f"SilphCo{i}FGen1.src").read_text()
    for m in re.finditer(r"OBJECTTYPE_TRAINER, \d+, (\w+), -1", src):
        lines.append(f"@objflag {m.group(1)} = {G}")
    for k, v in TR.get(i, {}).items():
        lines.append(f"{k} = {v}")
    raw = RAW.get(i, "")
    for lab, b, a in TWO.get(i, []):
        lines.append(f"@dropline {lab}")
        raw += two(i, lab, b, a)
    raw += door_raw(i)
    lines.append("@raw")
    (T / "tw_drafts" / f"SilphCo{i}FGen1.tw").write_text("\n".join(lines) + "\n" + raw)

def door_raw(i):
    ds = DOORS.get(i, [])
    if not ds:
        return ""
    w = gen1_width(i)
    blk = (ROOT / f"maps/gen1/SilphCo{i}FGen1.blk").read_bytes()
    out = [f"SilphCo{i}FG1DoorsCallback:"]
    for k, (bx, by, closed) in enumerate(ds, 1):
        out += [f"\tcheckevent EVENT_SILPH{i}_DOOR{k}_G1", f"\tiftrue .open{k}", f"\tchangeblock {bx * 2}, {by * 2}, ${closed:02x}", f".open{k}"]
    out += ["\tendcallback", ""]
    for k, (bx, by, closed) in enumerate(ds, 1):
        opened = blk[by * w + bx]
        out += [f"SilphCo{i}FG1Door{k}Script:", f"\tcheckevent EVENT_SILPH{i}_DOOR{k}_G1", "\tiftrue .end",
                "\tcheckitem CARD_KEY", "\tiffalse .locked", "\topentext", "\twriteText_placeholder",
                "\twaitbutton", "\tclosetext", f"\tchangeblock {bx * 2}, {by * 2}, ${opened:02x}", "\treloadmappart",
                "\tplaysound SFX_ENTER_DOOR", f"\tsetevent EVENT_SILPH{i}_DOOR{k}_G1", ".end", "\tend",
                ".locked", f"\tjumptext SilphCo{i}FG1NeedCardKeyText", ""]
    out += [f"T SilphCo{i}FG1CardKeyText: 賓果！|萬用鑰匙/打開了門！", f"T SilphCo{i}FG1NeedCardKeyText: 可惡！/需要萬用鑰匙！", ""]
    return "\n".join(out).replace("\twriteText_placeholder", f"\twritetext SilphCo{i}FG1CardKeyText") + "\n"

def gen1_width(i):
    for line in Path("/workspace/pokeyellow-zh/constants/map_constants.asm").read_text().splitlines():
        m = re.match(rf"\s*map_const SILPH_CO_{i}F,\s*(\d+),\s*(\d+)", line)
        if m:
            return int(m.group(1))
    raise SystemExit(f"no width for {i}")

def post(i):
    ds = DOORS.get(i, [])
    p = ROOT / f"maps/gen1/src/SilphCo{i}FGen1.src"
    s = p.read_text()
    cb = []
    if ds:
        cb.append(f"\tcallback MAPCALLBACK_TILES, SilphCo{i}FG1DoorsCallback")
        bgs = []
        for k, (bx, by, _) in enumerate(ds, 1):
            for dy in (0, 1):
                for dx in (0, 1):
                    bgs.append(f"\tbg_event {bx * 2 + dx:2}, {by * 2 + dy:2}, BGEVENT_READ, SilphCo{i}FG1Door{k}Script")
        s = s.replace("\tdef_bg_events\n", "\tdef_bg_events\n" + "\n".join(bgs) + "\n", 1)
    if cb:
        s = s.replace("\tdef_callbacks\n", "\tdef_callbacks\n" + "\n".join(cb) + "\n", 1)
    if i == 7:
        s = s.replace("\tdef_coord_events\n", "\tdef_coord_events\n\tcoord_event  3,  2, -1, SilphCo7FG1RivalTrigger\n\tcoord_event  3,  3, -1, SilphCo7FG1RivalTrigger\n", 1)
        objs = re.findall(r"^\tobject_event .*?, (\w+), [-\w]+$", s, re.M)
        consts = "".join(f"\tconst SILPHCO7FG1_{'RIVAL' if 'Rival' in o else 'OBJ%d' % n}\n" for n, o in enumerate(objs))
        s = re.sub(r"\tobject_const_def\n(\tconst [^\n]*\n)*", "\tobject_const_def\n" + consts, s, count=1)
    if i == 11:
        s = s.replace("\tdef_coord_events\n", "\tdef_coord_events\n\tcoord_event  6, 13, -1, SilphCo11FG1BossTrigger\n\tcoord_event  7, 12, -1, SilphCo11FG1BossTrigger\n", 1)
        s = re.sub(r"(object_event\s+\d+,\s+\d+, SPRITE_\w+, \w+, 0, 0, -1, -1, \w+, )OBJECTTYPE_TRAINER, \d+, TrainerSilphCo11FG1A, [-\w]+",
                   rf"\1OBJECTTYPE_SCRIPT, 0, SilphCo11FG1GiovanniScript, {G}", s)
        s = re.sub(r"(SPRITE_ROCKET_GIRL|SPRITE_ROCKET)(, \w+, 0, 0, -1, -1, \w+, OBJECTTYPE_SCRIPT, 0, )SilphCo11FG1JessieJamesScript, -1",
                   r"\1\2SilphCo11FG1JJScript, EVENT_SILPH_JJ_HIDDEN_G1", s)
        s = re.sub(r"(OBJECTTYPE_SCRIPT, 0, SilphCo11FG1JJScript, EVENT_SILPH_JJ_HIDDEN_G1)", r"\1", s)
        s = s.replace("\tobject_const_def\n", "\tobject_const_def\n\tconst SILPHCO11FG1_PRESIDENT\n\tconst SILPHCO11FG1_BEAUTY\n\tconst SILPHCO11FG1_GIOVANNI\n\tconst SILPHCO11FG1_JAMES\n\tconst SILPHCO11FG1_ROCKET\n\tconst SILPHCO11FG1_JESSIE\n", 1)
        # the Rocket by the door also leaves with Giovanni (already via objflag)
    p.write_text(s)

if __name__ == "__main__":
    for i in range(1, 12):
        write_tw(i)
        meta = T / "drafts" / f"SilphCo{i}FGen1.meta"
        if i == 11:
            m = meta.read_text().splitlines()
            m = [l for l in m if not l.startswith("GIOVANNI ")]
            m[0] = m[0].replace("EVENT_BEAT_SILPH11_TRAINER_0_G1 ", "")
            m += ["EXECUTIVEM GIOVANNI_SILPH GiovanniData 2 坂木", "EXECUTIVEM JESSIE_JAMES_SILPH RocketData 45 武藏小次郎"]
            meta.write_text("\n".join(m) + "\n")
        if i == 7:
            m = meta.read_text().rstrip("\n") + "\nRIVAL1 RIVAL1_SILPH_G1 Rival2Data 5 ?\n"
            if "RIVAL1_SILPH_G1" not in meta.read_text():
                meta.write_text(m)
        r = subprocess.run([sys.executable, str(T / "apply_draft.py"), f"SilphCo{i}FGen1", str(T / "tw_drafts" / f"SilphCo{i}FGen1.tw")], capture_output=True, text=True)
        print(r.stdout.strip().splitlines()[-1] if r.stdout.strip() else r.stderr[-400:])
        post(i)
