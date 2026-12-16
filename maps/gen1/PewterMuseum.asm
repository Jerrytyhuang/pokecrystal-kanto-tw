; Pewter Museum of Science 1F/2F (Gen 1 layout, round 1).
; OLD AMBER is an event-flag key item (EVENT_GOT_OLD_AMBER_G1), revived in Cinnabar Lab.
	object_const_def
	const PEWTERMUSEUM1F_SCIENTIST1
	const PEWTERMUSEUM1F_GENTLEMAN
	const PEWTERMUSEUM1F_SCIENTIST2
	const PEWTERMUSEUM1F_SCIENTIST3

PewterMuseum1F_MapScripts:
	def_scene_scripts

	def_callbacks

PewterMuseum1FTicketScript:
	checkevent EVENT_PEWTER_MUSEUM_PAID
	iftrue .Done
	turnobject PEWTERMUSEUM1F_SCIENTIST1, LEFT
	opentext
	writetext PewterMuseum1FTicketText
	yesorno
	iffalse .Refused
	checkmoney YOUR_MONEY, 50
	ifequal HAVE_LESS, .NoMoney
	takemoney YOUR_MONEY, 50
	playsound SFX_TRANSACTION
	setevent EVENT_PEWTER_MUSEUM_PAID
	writetext PewterMuseum1FThankYouText
	waitbutton
	closetext
.Done:
	end
.NoMoney:
	writetext PewterMuseum1FNoMoneyText
	waitbutton
.Refused:
	writetext PewterMuseum1FComeAgainText
	waitbutton
	closetext
	applymovement PLAYER, PewterMuseum1FStepDownMovement
	end

PewterMuseum1FStepDownMovement:
	step DOWN
	step_end

PewterMuseum1FScientist1Script:
	faceplayer
	opentext
	checkevent EVENT_PEWTER_MUSEUM_PAID
	iftrue .Paid
	writetext PewterMuseum1FBackWayText
	waitbutton
	closetext
	end
.Paid:
	writetext PewterMuseum1FTakeYourTimeText
	waitbutton
	closetext
	end

PewterMuseum1FGentlemanScript:
	jumptextfaceplayer PewterMuseum1FGentlemanText

PewterMuseum1FScientist2Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_OLD_AMBER_G1
	iftrue .GotAmber
	writetext PewterMuseum1FAmberScientistText
	promptbutton
	setevent EVENT_GOT_OLD_AMBER_G1
	writetext PewterMuseum1FGotOldAmberText
	playsound SFX_KEY_ITEM
	waitsfx
	waitbutton
	closetext
	end
.GotAmber:
	writetext PewterMuseum1FAmberScientistAfterText
	waitbutton
	closetext
	end

PewterMuseum1FScientist3Script:
	jumptextfaceplayer PewterMuseum1FScientist3Text

PewterMuseum1FFossil1:
	jumptext PewterMuseum1FFossil1Text

PewterMuseum1FFossil2:
	jumptext PewterMuseum1FFossil2Text

PewterMuseum1FAmber:
	checkevent EVENT_GOT_OLD_AMBER_G1
	iftrue .Taken
	jumptext PewterMuseum1FAmberText
.Taken:
	jumptext PewterMuseum1FAmberTakenText

PewterMuseum1FTicketText:
	text "兒童票是５０元。"
	para "要參觀嗎？"
	done

PewterMuseum1FThankYouText:
	text "好的，５０元！"
	line "謝謝光臨！"
	done

PewterMuseum1FNoMoneyText:
	text "你的錢不夠喔。"
	done

PewterMuseum1FComeAgainText:
	text "歡迎再來！"
	done

PewterMuseum1FBackWayText:
	text "不可以從後門"
	line "偷溜進來喔！"
	para "唉，算了！"
	line "你知道琥珀"
	cont "是什麼嗎？"
	para "琥珀是樹脂"
	line "變成的化石。"
	para "聽說某處的研究所"
	line "想用琥珀讓古代"
	cont "寶可夢復活。"
	done

PewterMuseum1FTakeYourTimeText:
	text "請慢慢參觀！"
	done

PewterMuseum1FGentlemanText:
	text "真是壯觀的"
	line "化石啊！"
	done

PewterMuseum1FAmberScientistText:
	text "噓！我覺得這塊"
	line "琥珀裡有寶可夢"
	cont "的ＤＮＡ！"
	para "可是同事們都"
	line "不理我……"
	para "既然這樣，"
	line "你拿去吧！"
	para "幫我拿去寶可夢"
	line "研究所鑑定！"
	done

PewterMuseum1FGotOldAmberText:
	text "<PLAYER>獲得了"
	line "秘密琥珀！"
	done

PewterMuseum1FAmberScientistAfterText:
	text "噓！秘密琥珀的事"
	line "要保密喔！"
	done

PewterMuseum1FScientist3Text:
	text "我們以兩具非常"
	line "珍貴的史前寶可夢"
	cont "化石為傲！"
	done

PewterMuseum1FFossil1Text:
	text "化翼龍的化石"
	para "古代的寶可夢"
	done

PewterMuseum1FFossil2Text:
	text "鐮刀盔的化石"
	para "古代的寶可夢"
	done

PewterMuseum1FAmberText:
	text "琥珀清澈又"
	line "閃著金光！"
	done

PewterMuseum1FAmberTakenText:
	text "秘密琥珀已經"
	line "拿走了。"
	done

PewterMuseum1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 10,  7, PEWTER_CITY, 6
	warp_event 11,  7, PEWTER_CITY, 6
	warp_event 16,  7, PEWTER_CITY, 7
	warp_event 17,  7, PEWTER_CITY, 7
	warp_event  7,  7, PEWTER_MUSEUM_2F, 1

	def_coord_events
	coord_event  9,  4, -1, PewterMuseum1FTicketScript
	coord_event 10,  4, -1, PewterMuseum1FTicketScript

	def_bg_events
	bg_event  2,  3, BGEVENT_READ, PewterMuseum1FFossil1
	bg_event  2,  6, BGEVENT_READ, PewterMuseum1FFossil2
	bg_event 16,  2, BGEVENT_READ, PewterMuseum1FAmber

	def_object_events
	object_event 12,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FScientist1Script, -1
	object_event  1,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FGentlemanScript, -1
	object_event 15,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FScientist2Script, -1
	object_event 17,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FScientist3Script, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU

	object_const_def
	const PEWTERMUSEUM2F_YOUNGSTER
	const PEWTERMUSEUM2F_GRAMPS
	const PEWTERMUSEUM2F_SCIENTIST
	const PEWTERMUSEUM2F_TEACHER
	const PEWTERMUSEUM2F_POKEFAN_M

PewterMuseum2F_MapScripts:
	def_scene_scripts

	def_callbacks

PewterMuseum2FYoungsterScript:
	jumptextfaceplayer PewterMuseum2FYoungsterText

PewterMuseum2FGrampsScript:
	jumptextfaceplayer PewterMuseum2FGrampsText

PewterMuseum2FScientistScript:
	jumptextfaceplayer PewterMuseum2FScientistText

PewterMuseum2FTeacherScript:
	jumptextfaceplayer PewterMuseum2FTeacherText

PewterMuseum2FPokefanMScript:
	jumptextfaceplayer PewterMuseum2FPokefanMText

PewterMuseum2FShuttleSign:
	jumptext PewterMuseum2FShuttleText

PewterMuseum2FMoonStoneSign:
	jumptext PewterMuseum2FMoonStoneText

PewterMuseum2FYoungsterText:
	text "月之石？"
	para "那有什麼"
	line "特別的？"
	done

PewterMuseum2FGrampsText:
	text "人類第一次登陸"
	line "月球的那天，"
	para "我還特地買了"
	line "彩色電視來看！"
	done

PewterMuseum2FScientistText:
	text "我們現在有"
	line "太空展喔。"
	done

PewterMuseum2FTeacherText:
	text "我想要皮卡丘！"
	line "好可愛喔！"
	para "我拜託爸爸"
	line "幫我捉一隻！"
	done

PewterMuseum2FPokefanMText:
	text "好啦，很快就幫你"
	line "捉皮卡丘，"
	cont "我保證！"
	done

PewterMuseum2FShuttleText:
	text "太空梭"
	done

PewterMuseum2FMoonStoneText:
	text "掉落在月見山的"
	line "隕石。"
	para "（月之石？）"
	done

PewterMuseum2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  7, PEWTER_MUSEUM_1F, 5

	def_coord_events

	def_bg_events
	bg_event 11,  2, BGEVENT_READ, PewterMuseum2FShuttleSign
	bg_event  2,  5, BGEVENT_READ, PewterMuseum2FMoonStoneSign

	def_object_events
	object_event  1,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FYoungsterScript, -1
	object_event  0,  5, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FGrampsScript, -1
	object_event  7,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FScientistScript, -1
	object_event 11,  5, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FTeacherScript, -1
	object_event 12,  5, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FPokefanMScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
