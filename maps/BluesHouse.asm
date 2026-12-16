	object_const_def
	const BLUESHOUSE_DAISY
	const BLUESHOUSE_PIKACHU

BluesHouse_MapScripts:
	def_scene_scripts

	def_callbacks

DaisyScript:
	faceplayer
	opentext
	readvar VAR_HOUR
	ifequal 15, .ThreePM
	checkevent EVENT_KANTO_ERA_GSC_BIT
	iftrue .GSC
	writetext DaisyHelloEra1Text
	waitbutton
	closetext
	end
.GSC:
	writetext DaisyHelloText
	waitbutton
	closetext
	end

.ThreePM:
	checkflag ENGINE_DAISYS_GROOMING
	iftrue .AlreadyGroomedMon
	writetext DaisyOfferGroomingText
	yesorno
	iffalse .Refused
	writetext DaisyWhichMonText
	waitbutton
	special DaisysGrooming
	ifequal $0, .Refused
	ifequal $1, .CantGroomEgg
	setflag ENGINE_DAISYS_GROOMING
	writetext DaisyAlrightText
	waitbutton
	closetext
	special FadeOutToWhite
	playmusic MUSIC_HEAL
	pause 60
	special FadeInFromWhite
	special RestartMapMusic
	opentext
	writetext GroomedMonLooksContentText
	special PlayCurMonCry
	promptbutton
	writetext DaisyAllDoneText
	waitbutton
	closetext
	end

.AlreadyGroomedMon:
	writetext DaisyAlreadyGroomedText
	waitbutton
	closetext
	end

.Refused:
	writetext DaisyRefusedText
	waitbutton
	closetext
	end

.CantGroomEgg:
	writetext DaisyCantGroomEggText
	waitbutton
	closetext
	end

DaisyHelloEra1Text:
	text "奈奈美：寶可夢也"
	line "是有生命的喔！"

	para "如果牠們累了，"
	line "就讓牠們好好"
	cont "休息吧。"
	done

DaisyHelloText:
	text "奈奈美：嗨！我弟"
	line "弟是常磐市的"

	para "道館館主。"

	para "可是他常常出門，"
	line "害訓練家們"
	para "很困擾。"
	done

DaisyOfferGroomingText:
	text "奈奈美：嗨！來得"
	line "正好，我正要"
	para "喝茶。"

	para "要不要一起喝？"

	para "啊，你的寶可夢"
	line "有點髒了。"

	para "要我幫忙梳理"
	line "一隻嗎？"
	done

DaisyWhichMonText:
	text "奈奈美：要梳理"
	line "哪一隻呢？"
	done

DaisyAlrightText:
	text "奈奈美：好，"
	line "馬上就給你梳好。"
	done

GroomedMonLooksContentText:
	text_ram wStringBuffer3
	text "看起來"
	line "很舒服。"
	done

DaisyAllDoneText:
	text "奈奈美：好了，"
	line "梳完囉！"

	para "你看，是不是"
	line "很漂亮？"

	para "真是可愛的"
	line "寶可夢。"
	done

DaisyAlreadyGroomedText:
	text "奈奈美：我總是在"
	line "這個時間喝茶。"

	para "來一起喝吧。"
	done

DaisyRefusedText:
	text "奈奈美：不想梳理"
	line "嗎？那我們就"

	para "喝茶吧。"
	done

DaisyCantGroomEggText:
	text "奈奈美：抱歉，"
	line "蛋沒辦法梳理。"
	done

BluesHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, PALLET_TOWN, 2
	warp_event  3,  7, PALLET_TOWN, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_DAISY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DaisyScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
