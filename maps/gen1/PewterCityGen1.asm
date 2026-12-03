; Pewter City, Gen 1 layout (round 1).  Scripts: PewterCity_MapScripts.
	object_const_def
	const PEWTERCITYG1_COOLTRAINER_F
	const PEWTERCITYG1_COOLTRAINER_M
	const PEWTERCITYG1_SUPER_NERD1
	const PEWTERCITYG1_SUPER_NERD2
	const PEWTERCITYG1_YOUNGSTER

PewterCityG1EastGuardScript:
	checkflag ENGINE_BOULDERBADGE
	iftrue .Pass
	turnobject PEWTERCITYG1_YOUNGSTER, LEFT
	turnobject PLAYER, RIGHT
	opentext
	writetext PewterCityG1YoungsterFollowMeText
	waitbutton
	closetext
	applymovement PLAYER, PewterCityG1StepWestMovement
.Pass:
	end

PewterCityG1StepWestMovement:
	step LEFT
	step_end

PewterCityG1CooltrainerFScript:
	jumptextfaceplayer PewterCityG1CooltrainerFText

PewterCityG1CooltrainerMScript:
	jumptextfaceplayer PewterCityG1CooltrainerMText

PewterCityG1SuperNerd1Script:
	faceplayer
	opentext
	writetext PewterCityG1DidYouCheckMuseumText
	yesorno
	iffalse .No
	writetext PewterCityG1FossilsAmazingText
	waitbutton
	closetext
	end
.No:
	writetext PewterCityG1YouHaveToGoText
	waitbutton
	closetext
	end

PewterCityG1SuperNerd2Script:
	faceplayer
	opentext
	writetext PewterCityG1WhatAmIDoingText
	yesorno
	iffalse .No
	writetext PewterCityG1ThatsRightText
	waitbutton
	closetext
	end
.No:
	writetext PewterCityG1SprayingRepelText
	waitbutton
	closetext
	end

PewterCityG1YoungsterScript:
	faceplayer
	opentext
	checkflag ENGINE_BOULDERBADGE
	iftrue .Badge
	writetext PewterCityG1YoungsterFollowMeText
	waitbutton
	closetext
	end
.Badge:
	writetext PewterCityG1YoungsterTakeOnText
	waitbutton
	closetext
	end

PewterCityG1TrainerTips:
	jumptext PewterCityG1TrainerTipsText

PewterCityG1PoliceNotice:
	jumptext PewterCityG1PoliceNoticeText

PewterCityG1MuseumSign:
	jumptext PewterCityG1MuseumSignText

PewterCityG1GymSign:
	jumptext PewterCityG1GymSignText

PewterCityG1Sign:
	jumptext PewterCityG1SignText

PewterCityG1CooltrainerFText:
	text "聽說皮皮是從"
	line "月亮來的！"
	para "月之石掉到"
	line "月見山之後，"
	cont "牠們就出現了。"
	done

PewterCityG1CooltrainerMText:
	text "這裡認真的"
	line "訓練家不多！"
	para "大家都像捕蟲"
	line "少年那樣玩玩，"
	para "不過尼比道館的"
	line "小剛可是非常"
	cont "投入的！"
	done

PewterCityG1DidYouCheckMuseumText:
	text "你去過博物館"
	line "了嗎？"
	done

PewterCityG1FossilsAmazingText:
	text "月見山的化石"
	line "很驚人吧？"
	done

PewterCityG1YouHaveToGoText:
	text "真的嗎？"
	line "你一定要去看看！"
	para "就在那邊！"
	line "要買門票，"
	cont "但很值得喔！"
	done

PewterCityG1WhatAmIDoingText:
	text "噓——！"
	line "你知道我在"
	cont "做什麼嗎？"
	done

PewterCityG1ThatsRightText:
	text "沒錯！"
	line "這可是苦差事！"
	done

PewterCityG1SprayingRepelText:
	text "我在噴除蟲噴霧，"
	line "不讓寶可夢跑進"
	cont "我的花園！"
	done

PewterCityG1YoungsterFollowMeText:
	text "你是訓練家吧？"
	para "小剛正在找"
	line "新的挑戰者！"
	para "先去道館"
	line "挑戰他吧！"
	done

PewterCityG1YoungsterTakeOnText:
	text "有實力的話，"
	line "就去挑戰下一個"
	cont "道館吧！"
	done

PewterCityG1TrainerTipsText:
	text "訓練家小提示"
	para "只要上場參加"
	line "對戰，就算時間"
	cont "很短，寶可夢也"
	cont "能得到經驗值！"
	done

PewterCityG1PoliceNoticeText:
	text "注意！"
	para "月見山有小偷"
	line "在偷寶可夢化石！"
	para "有任何消息請"
	line "通報尼比警局！"
	done

PewterCityG1MuseumSignText:
	text "尼比科學博物館"
	done

PewterCityG1GymSignText:
	text "尼比市"
	line "寶可夢道館"
	cont "館主：小剛"
	para "堅如磐石的"
	line "寶可夢訓練家！"
	done

PewterCityG1SignText:
	text "尼比市"
	line "灰色岩石之城"
	done

PewterCityGen1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	; 1-5 match the vanilla interiors' return warps
	warp_event 29, 13, PEWTER_NIDORAN_SPEECH_HOUSE, 1
	warp_event 16, 17, PEWTER_GYM, 1
	warp_event 23, 17, PEWTER_MART, 2
	warp_event 13, 25, PEWTER_POKECENTER_1F, 1
	warp_event  7, 29, PEWTER_SNOOZE_SPEECH_HOUSE, 1
	warp_event 14,  7, PEWTER_MUSEUM_1F, 1
	warp_event 19,  5, PEWTER_MUSEUM_1F, 3

	def_coord_events
	coord_event 35, 17, -1, PewterCityG1EastGuardScript
	coord_event 36, 17, -1, PewterCityG1EastGuardScript
	coord_event 37, 18, -1, PewterCityG1EastGuardScript
	coord_event 37, 19, -1, PewterCityG1EastGuardScript

	def_bg_events
	bg_event 19, 29, BGEVENT_READ, PewterCityG1TrainerTips
	bg_event 33, 19, BGEVENT_READ, PewterCityG1PoliceNotice
	bg_event 24, 17, BGEVENT_READ, PewterCityMartSign
	bg_event 14, 25, BGEVENT_READ, PewterCityPokecenterSign
	bg_event 15,  9, BGEVENT_READ, PewterCityG1MuseumSign
	bg_event 11, 17, BGEVENT_READ, PewterCityG1GymSign
	bg_event 25, 23, BGEVENT_READ, PewterCityG1Sign

	def_object_events
	object_event  8, 15, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PewterCityG1CooltrainerFScript, -1
	object_event 17, 25, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterCityG1CooltrainerMScript, -1
	object_event 27, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterCityG1SuperNerd1Script, -1
	object_event 26, 25, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterCityG1SuperNerd2Script, -1
	object_event 35, 16, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterCityG1YoungsterScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
