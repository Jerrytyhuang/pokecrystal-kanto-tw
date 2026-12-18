	object_const_def
	const BLACKTHORNGYM1F_CLAIR
	const BLACKTHORNGYM1F_COOLTRAINER_M1
	const BLACKTHORNGYM1F_COOLTRAINER_M2
	const BLACKTHORNGYM1F_COOLTRAINER_F
	const BLACKTHORNGYM1F_GYM_GUIDE

BlackthornGym1F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, BlackthornGym1FBouldersCallback

BlackthornGym1FBouldersCallback:
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_1
	iffalse .skip1
	changeblock 8, 2, $3b ; fallen boulder 2
.skip1
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_2
	iffalse .skip2
	changeblock 2, 4, $3a ; fallen boulder 1
.skip2
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_3
	iffalse .skip3
	changeblock 8, 6, $3b ; fallen boulder 2
.skip3
	endcallback

BlackthornGymClairScript:
	faceplayer
	opentext
	checkflag ENGINE_RISINGBADGE
	iftrue .AlreadyGotBadge
	checkevent EVENT_BEAT_CLAIR
	iftrue .FightDone
	writetext ClairIntroText
	waitbutton
	closetext
	winlosstext ClairWinText, 0
	loadtrainer CLAIR, CLAIR1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CLAIR
	opentext
	writetext ClairText_GoToDragonsDen
	waitbutton
	closetext
	setevent EVENT_BEAT_COOLTRAINERM_PAUL
	setevent EVENT_BEAT_COOLTRAINERM_CODY
	setevent EVENT_BEAT_COOLTRAINERM_MIKE
	setevent EVENT_BEAT_COOLTRAINERF_FRAN
	setevent EVENT_BEAT_COOLTRAINERF_LOLA
	clearevent EVENT_MAHOGANY_MART_OWNERS
	setevent EVENT_BLACKTHORN_CITY_GRAMPS_BLOCKS_DRAGONS_DEN
	clearevent EVENT_BLACKTHORN_CITY_GRAMPS_NOT_BLOCKING_DRAGONS_DEN
	end

.FightDone:
	writetext ClairText_TooMuchToExpect
	waitbutton
	closetext
	end

.AlreadyGotBadge:
	checkevent EVENT_GOT_TM24_DRAGONBREATH
	iftrue .GotTM24
	writetext BlackthornGymClairText_YouKeptMeWaiting
	promptbutton
	giveitem TM_DRAGONBREATH
	iffalse .BagFull
	getitemname STRING_BUFFER_3, TM_DRAGONBREATH
	writetext BlackthornGymText_ReceivedTM24
	playsound SFX_ITEM
	waitsfx
	itemnotify
	setevent EVENT_GOT_TM24_DRAGONBREATH
	writetext BlackthornGymClairText_DescribeTM24
	promptbutton
	sjump .GotTM24

.BagFull:
	writetext BlackthornGymClairText_BagFull
	waitbutton
	closetext
	end

.GotTM24:
	writetext BlackthornGymClairText_League
	waitbutton
	closetext
	end

TrainerCooltrainermPaul:
	trainer COOLTRAINERM, PAUL, EVENT_BEAT_COOLTRAINERM_PAUL, CooltrainermPaulSeenText, CooltrainermPaulBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermPaulAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainermMike:
	trainer COOLTRAINERM, MIKE, EVENT_BEAT_COOLTRAINERM_MIKE, CooltrainermMikeSeenText, CooltrainermMikeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermMikeAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerfLola:
	trainer COOLTRAINERF, LOLA, EVENT_BEAT_COOLTRAINERF_LOLA, CooltrainerfLolaSeenText, CooltrainerfLolaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerfLolaAfterBattleText
	waitbutton
	closetext
	end

BlackthornGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_CLAIR
	iftrue .BlackthornGymGuideWinScript
	writetext BlackthornGymGuideText
	waitbutton
	closetext
	end

.BlackthornGymGuideWinScript:
	writetext BlackthornGymGuideWinText
	waitbutton
	closetext
	end

BlackthornGymStatue:
	checkflag ENGINE_RISINGBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, CLAIR, CLAIR1
	jumpstd GymStatue2Script

ClairIntroText:
	text "我是小椿。"

	para "世界最強的"
	line "龍屬性訓練家。"

	para "就連寶可夢聯盟的"
	line "四天王，"
	cont "我也能不分軒輊。"

	para "這樣你還想"
	line "挑戰我嗎？"

	para "……好吧。"
	line "來吧！"

	para "身為道館館主，"
	line "不管對手是誰，"
	cont "我都會全力以赴！"
	done

ClairWinText:
	text "我輸了？"

	para "真不敢相信。"
	line "一定是哪裡出錯了…"
	done

ClairText_GoToDragonsDen:
	text "我才不承認呢。"

	para "雖然我輸了，"
	line "但你還沒有資格"
	cont "挑戰寶可夢聯盟。"

	para "對了，你去接受"
	line "龍使的試煉吧。"

	para "這間道館的後面"
	line "有個叫龍穴的地方。"

	para "那裡的中央"
	line "有一座小祠堂。"
	cont "去那裡吧。"

	para "只要你能證明自己"
	line "沒有鬆懈，"
	cont "我就會承認你"

	para "配得上擁有"
	line "這枚道館徽章！"
	done

ClairText_TooMuchToExpect:
	text "怎麼了？"

	para "對你來說"
	line "太困難了嗎？"
	done

BlackthornGymClairText_YouKeptMeWaiting:
	text "讓我等很久了！"

	para "喏！拿去吧！"
	done

BlackthornGymText_ReceivedTM24:
	text "<PLAYER>獲得了"
	line "招式學習器２４！"
	done

BlackthornGymClairText_DescribeTM24:
	text "裡面裝的是"
	line "龍息。"

	para "不，這跟我的口氣"
	line "沒有任何關係。"

	para "不要的話，"
	line "不拿也可以喔。"
	done

BlackthornGymClairText_BagFull:
	text "什麼嘛，你的包包"
	line "裝不下了嗎？"
	done

BlackthornGymClairText_League:
	text "怎麼了？"

	para "你不是要去挑戰"
	line "寶可夢聯盟嗎？"

	para "難道你不知道"
	line "在哪裡嗎？"

	para "從這裡回到"
	line "若葉鎮。"

	para "然後往東衝浪。"
	line "那條路非常艱險。"

	para "你可不准在"
	line "寶可夢聯盟輸掉喔！"

	para "要是輸了，"
	line "輸給你的我會"
	cont "更不甘心的！"

	para "全力以赴吧。"
	done

CooltrainermPaulSeenText:
	text "第一次跟龍屬性"
	line "對戰嗎？"

	para "讓我見識一下"
	line "牠們有多強吧！"
	done

CooltrainermPaulBeatenText:
	text "我的龍寶可夢"
	line "輸了？"
	done

CooltrainermPaulAfterBattleText:
	text "渡說他還想"
	line "再見到你？"
	cont "怎麼可能！"
	done

CooltrainermMikeSeenText:
	text "我輸掉的機率？"
	line "連百分之一都沒有！"
	done

CooltrainermMikeBeatenText:
	text "真奇怪。"
	done

CooltrainermMikeAfterBattleText:
	text "我現在明白自己的"
	line "不足之處了。"

	para "謝謝你讓我知道！"
	done

CooltrainerfLolaSeenText:
	text "龍是神聖的"
	line "寶可夢。"

	para "牠們充滿了"
	line "生命能量。"

	para "如果不認真點，"
	line "你是打不贏牠們的。"
	done

CooltrainerfLolaBeatenText:
	text "做得好！"
	done

CooltrainerfLolaAfterBattleText:
	text "龍屬性寶可夢"
	line "很怕龍屬性的招式。"
	done

BlackthornGymGuideText:
	text "喲！未來的冠軍！"

	para "漫長的旅程，"
	line "終於快要到終點了！"
	cont "包在我身上！"

	para "小椿使用的是"
	line "神秘又神聖的"
	cont "龍屬性寶可夢。"

	para "要對牠們造成傷害"
	line "可不簡單。"

	para "不過你知道嗎，"
	line "據說牠們很怕"
	cont "冰屬性的招式喔。"
	done

BlackthornGymGuideWinText:
	text "能打贏小椿，"
	line "你真是太棒了！"

	para "接下來只剩下挑戰"
	line "寶可夢聯盟了。"

	para "你離成為寶可夢冠軍"
	line "只差一步了！"
	done

BlackthornGym1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, BLACKTHORN_CITY, 1
	warp_event  5, 17, BLACKTHORN_CITY, 1
	warp_event  1,  7, BLACKTHORN_GYM_2F, 1
	warp_event  7,  9, BLACKTHORN_GYM_2F, 2
	warp_event  2,  6, BLACKTHORN_GYM_2F, 3
	warp_event  7,  7, BLACKTHORN_GYM_2F, 4
	warp_event  7,  6, BLACKTHORN_GYM_2F, 5

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, BlackthornGymStatue
	bg_event  6, 15, BGEVENT_READ, BlackthornGymStatue

	def_object_events
	object_event  5,  3, SPRITE_CLAIR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, BlackthornGymClairScript, -1
	object_event  6,  6, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerCooltrainermMike, -1
	object_event  1, 14, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerCooltrainermPaul, -1
	object_event  9,  2, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerCooltrainerfLola, -1
	object_event  7, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BlackthornGymGuideScript, -1
