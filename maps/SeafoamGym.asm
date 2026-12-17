	object_const_def
	const SEAFOAMGYM_BLAINE
	const SEAFOAMGYM_GYM_GUIDE

SeafoamGym_MapScripts:
	def_scene_scripts
	scene_script SeafoamGymNoopScene ; unusable

	def_callbacks

SeafoamGymNoopScene:
	end

SeafoamGymBlaineScript:
	faceplayer
	opentext
	checkflag ENGINE_VOLCANOBADGE
	iftrue .FightDone
	writetext BlaineIntroText
	waitbutton
	closetext
	winlosstext BlaineWinLossText, 0
	loadtrainer BLAINE, BLAINE1
	startbattle
	iftrue .ReturnAfterBattle
	appear SEAFOAMGYM_GYM_GUIDE
.ReturnAfterBattle:
	reloadmapafterbattle
	setevent EVENT_BEAT_BLAINE
	opentext
	writetext ReceivedVolcanoBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_VOLCANOBADGE
	writetext BlaineAfterBattleText
	waitbutton
	closetext
	end

.FightDone:
	writetext BlaineFightDoneText
	waitbutton
	closetext
	end

SeafoamGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_TALKED_TO_SEAFOAM_GYM_GUIDE_ONCE
	iftrue .TalkedToSeafoamGymGuideScript
	writetext SeafoamGymGuideWinText
	waitbutton
	closetext
	setevent EVENT_TALKED_TO_SEAFOAM_GYM_GUIDE_ONCE
	end

.TalkedToSeafoamGymGuideScript:
	writetext SeafoamGymGuideWinText2
	waitbutton
	closetext
	end

BlaineIntroText:
	text "夏伯：哇啊啊！"

	para "我在紅蓮島的道館"
	line "被火山噴發燒掉了。"

	para "但我現在在這洞窟"
	line "重新當起道館館主。"

	para "只要贏了我，"
	line "就給你徽章！"

	para "哈！你最好先準備"
	line "灼傷藥！"
	done

BlaineWinLossText:
	text "夏伯：真厲害。"
	line "我已經燒盡了…"

	para "收下深紅徽章吧！"
	done

ReceivedVolcanoBadgeText:
	text "<PLAYER>獲得了"
	line "深紅徽章！"
	done

BlaineAfterBattleText:
	text "夏伯：這次我輸了，"
	line "但下次不會輸。"

	para "等紅蓮道館重建好，"
	line "我們再來比一場！"
	done

BlaineFightDoneText:
	text "夏伯：我的火屬性"
	line "寶可夢會變得更強。"
	cont "等著瞧吧！"
	done

SeafoamGymGuideWinText:
	text "唷！"

	para "…咦？已經結束了？"

	para "抱歉抱歉！紅蓮道館"
	line "不見了，我一直找"
	cont "不到你在哪。"

	para "不過就算沒我建議，"
	line "你也強得沒話說！"
	done

SeafoamGymGuideWinText2:
	text "只要道館館主在，"
	line "哪裡都能當道館。"

	para "不需要什麼建築物。"
	done

SeafoamGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  5, ROUTE_20, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_BLAINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SeafoamGymBlaineScript, -1
	object_event  6,  5, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SeafoamGymGuideScript, EVENT_SEAFOAM_GYM_GYM_GUIDE
