; Pewter Gym, Gen 1 layout and Brock (round 1).  Scripts: PewterGym_MapScripts.
; Rematch: after the first win (and the TM), talking to Brock offers a
; rematch whose party is picked by badge count (BROCK_REMATCH1..8, generated
; by tools-tw/gen_rematch.py).  Rematches pay prize money only.
	object_const_def
	const PEWTERGYMG1_BROCK
	const PEWTERGYMG1_CAMPER
	const PEWTERGYMG1_GYM_GUIDE

PewterGymG1BrockScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BROCK_GEN1
	iftrue .Beaten
	writetext PewterGymG1BrockIntroText
	waitbutton
	closetext
	winlosstext PewterGymG1BrockWinText, 0
	loadtrainer BROCK, BROCK_GEN1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BROCK_GEN1
	setevent EVENT_BEAT_PEWTER_GYM_JR_TRAINER
	opentext
	writetext PewterGymG1ReceivedBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_BOULDERBADGE
	setevent EVENT_GYM_LEADER_JUST_BEATEN_G1
	writetext PewterGymG1BadgeInfoText
	waitbutton
	sjump .GiveTM

.Beaten:
	checkevent EVENT_GOT_TM34_PEWTER
	iffalse .GiveTM
	checkevent EVENT_GYM_LEADER_JUST_BEATEN_G1 ; rematch only on a later visit
	iftrue .NoRematch
	writetext PewterGymG1RematchAskText
	yesorno
	iffalse .NoRematch
	writetext PewterGymG1RematchAcceptText
	waitbutton
	closetext
	winlosstext PewterGymG1RematchWinText, 0
	readvar VAR_BADGES
	ifgreater 7, .Tier8
	ifequal 7, .Tier7
	ifequal 6, .Tier6
	ifequal 5, .Tier5
	ifequal 4, .Tier4
	ifequal 3, .Tier3
	ifequal 2, .Tier2
	loadtrainer BROCK, BROCK_REMATCH1
	sjump .Fight
.Tier2:
	loadtrainer BROCK, BROCK_REMATCH2
	sjump .Fight
.Tier3:
	loadtrainer BROCK, BROCK_REMATCH3
	sjump .Fight
.Tier4:
	loadtrainer BROCK, BROCK_REMATCH4
	sjump .Fight
.Tier5:
	loadtrainer BROCK, BROCK_REMATCH5
	sjump .Fight
.Tier6:
	loadtrainer BROCK, BROCK_REMATCH6
	sjump .Fight
.Tier7:
	loadtrainer BROCK, BROCK_REMATCH7
	sjump .Fight
.Tier8:
	loadtrainer BROCK, BROCK_REMATCH8
.Fight:
	startbattle
	reloadmapafterbattle
	opentext
	writetext PewterGymG1RematchAfterText
	waitbutton
	closetext
	end

.NoRematch:
	writetext PewterGymG1BrockAdviceText
	waitbutton
	closetext
	end

.GiveTM:
	writetext PewterGymG1TakeThisText
	promptbutton
	verbosegiveitem TM_SWAGGER
	iffalse .NoRoom
	setevent EVENT_GOT_TM34_PEWTER
	writetext PewterGymG1TMExplanationText
	waitbutton
	closetext
	end
.NoRoom:
	writetext PewterGymG1NoRoomText
	waitbutton
	closetext
	end

TrainerCamperPewterGym:
	trainer CAMPER, CAMPER_PEWTER_GYM, EVENT_BEAT_PEWTER_GYM_JR_TRAINER, PewterGymG1CamperSeenText, PewterGymG1CamperBeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer PewterGymG1CamperAfterText

PewterGymG1GuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BROCK_GEN1
	iftrue .Won
	writetext PewterGymG1GuideText
	waitbutton
	closetext
	end
.Won:
	writetext PewterGymG1GuideWonText
	waitbutton
	closetext
	end

PewterGymG1BrockIntroText:
	text "我是小剛！"
	line "尼比道館的館主！"
	para "我相信堅硬的"
	line "防禦和毅力！"
	para "所以我的寶可夢"
	line "全都是岩石屬性！"
	para "你還是要挑戰我？"
	line "好吧！讓我看看"
	cont "你的實力！"
	done

PewterGymG1BrockWinText:
	text "我太小看你了。"
	done

PewterGymG1ReceivedBadgeText:
	text "這是你勝利的"
	line "證明，灰色徽章！"
	para "<PLAYER>得到了"
	line "灰色徽章！"
	done

PewterGymG1BadgeInfoText:
	text "那是寶可夢聯盟"
	line "的正式徽章！"
	para "擁有它的訓練家，"
	line "寶可夢會變得"
	cont "更強！"
	done

PewterGymG1TakeThisText:
	text "等等！"
	line "這個也拿去吧！"
	done

PewterGymG1TMExplanationText:
	text "招式學習器裡"
	line "記錄著招式，"
	cont "可以教給寶可夢！"
	para "學習器３４是"
	line "虛張聲勢！"
	para "能讓對手混亂，"
	line "但也會提升對手"
	cont "的攻擊喔！"
	done

PewterGymG1NoRoomText:
	text "你的包包"
	line "放不下了！"
	done

PewterGymG1BrockAdviceText:
	text "世上有各式各樣"
	line "的訓練家！"
	para "有人為了對戰，"
	line "有人當寵物養。"
	para "我的目標是成為"
	line "寶可夢培育家。"
	para "認真修行的話，"
	line "就去華藍市的"
	cont "道館試試身手！"
	done

PewterGymG1RematchAskText:
	text "喔，是你啊！"
	para "我的寶可夢也"
	line "變強了。"
	para "要再比一場嗎？"
	done

PewterGymG1RematchAcceptText:
	text "好！這次可"
	line "不會輸了！"
	done

PewterGymG1RematchWinText:
	text "你還是那麼強！"
	done

PewterGymG1RematchAfterText:
	text "好對戰！"
	line "隨時再來挑戰！"
	done

PewterGymG1CamperSeenText:
	text "站住，小鬼！"
	para "你要挑戰小剛"
	line "還早了好幾光年！"
	done

PewterGymG1CamperBeatenText:
	text "可惡！"
	para "光年不是時間，"
	line "是距離啦！"
	done

PewterGymG1CamperAfterText:
	text "你很強，但還是"
	line "比不上小剛！"
	done

PewterGymG1GuideText:
	text "嗨！我看得出你"
	line "有成為冠軍的"
	cont "潛力！"
	para "我不是訓練家，"
	line "但我能教你"
	cont "怎麼贏！"
	para "對戰時第一隻"
	line "上場的，是隊伍"
	cont "最上面的寶可夢！"
	para "調整寶可夢的"
	line "順序，對戰會"
	cont "輕鬆很多！"
	para "電屬性招式對"
	line "小剛的地面屬性"
	cont "寶可夢沒用喔！"
	done

PewterGymG1GuideWonText:
	text "果然沒錯！"
	line "你是冠軍的料！"
	done

PewterGymGen1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 13, PEWTER_CITY, 2
	warp_event  5, 13, PEWTER_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  1, SPRITE_BROCK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterGymG1BrockScript, -1
	object_event  3,  6, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 5, TrainerCamperPewterGym, -1
	object_event  7, 10, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterGymG1GuideScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
