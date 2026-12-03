; Route 3, round 1 (Pokemon Yellow trainers on the GSC layout; see docs/kanto_eras.md).
; Parties/levels come from Yellow's Route 3 (tools-tw/check_era1_trainers.py checks them);
; the Crystal Route 3 trainers (L29-35) only exist in round 3 (maps/Route3.asm).
	object_const_def
	const ROUTE3ERA1_BUG_CATCHER1
	const ROUTE3ERA1_YOUNGSTER1
	const ROUTE3ERA1_LASS1
	const ROUTE3ERA1_BUG_CATCHER2
	const ROUTE3ERA1_YOUNGSTER2
	const ROUTE3ERA1_LASS2
	const ROUTE3ERA1_BUG_CATCHER3
	const ROUTE3ERA1_LASS3
	const ROUTE3ERA1_SUPER_NERD
	const ROUTE3ERA1_PIKACHU

Route3Era1_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, Route3Era1PikachuCallback

Route3Era1PikachuCallback:
	special InitFollowerPikachu
	endcallback

TrainerR3BugCatcher1:
	trainer BUG_CATCHER, BUG_CATCHER_R3A, EVENT_BEAT_R3_TRAINER_0, R3BugCatcher1SeenText, R3BugCatcher1BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3BugCatcher1AfterText

TrainerR3Youngster1:
	trainer YOUNGSTER, YOUNGSTER_R3A, EVENT_BEAT_R3_TRAINER_1, R3Youngster1SeenText, R3Youngster1BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3Youngster1AfterText

TrainerR3Lass1:
	trainer LASS, LASS_R3A, EVENT_BEAT_R3_TRAINER_2, R3Lass1SeenText, R3Lass1BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3Lass1AfterText

TrainerR3BugCatcher2:
	trainer BUG_CATCHER, BUG_CATCHER_R3B, EVENT_BEAT_R3_TRAINER_3, R3BugCatcher2SeenText, R3BugCatcher2BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3BugCatcher2AfterText

TrainerR3Youngster2:
	trainer YOUNGSTER, YOUNGSTER_R3B, EVENT_BEAT_R3_TRAINER_4, R3Youngster2SeenText, R3Youngster2BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3Youngster2AfterText

TrainerR3Lass2:
	trainer LASS, LASS_R3B, EVENT_BEAT_R3_TRAINER_5, R3Lass2SeenText, R3Lass2BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3Lass2AfterText

TrainerR3BugCatcher3:
	trainer BUG_CATCHER, BUG_CATCHER_R3C, EVENT_BEAT_R3_TRAINER_6, R3BugCatcher3SeenText, R3BugCatcher3BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3BugCatcher3AfterText

TrainerR3Lass3:
	trainer LASS, LASS_R3C, EVENT_BEAT_R3_TRAINER_7, R3Lass3SeenText, R3Lass3BeatenText, 0, .Script
.Script:
	endifjustbattled
	jumptextfaceplayer R3Lass3AfterText

Route3Era1SuperNerdScript:
	jumptextfaceplayer Route3Era1SuperNerdText

Route3Era1Sign:
	jumptext Route3Era1SignText

Route3Era1SuperNerdText:
	text "呼……我得先"
	line "休息一下……"
	cont "唉……"

	para "從華藍市過來的"
	line "那條隧道，"
	cont "真是累死人了！"
	done

Route3Era1SignText:
	text "3號道路"
	line "前方是月見山"
	done

R3BugCatcher1SeenText:
	text "嘿！我在常磐"
	line "森林見過你！"
	done

R3BugCatcher1BeatenText:
	text "你又打敗"
	line "我了！"
	done

R3BugCatcher1AfterText:
	text "世上還有很多"
	line "森林裡沒有的"
	cont "寶可夢喔！"
	done

R3Youngster1SeenText:
	text "嗨！我最愛短褲！"
	line "又舒服又好穿！"
	done

R3Youngster1BeatenText:
	text "不敢相信！"
	done

R3Youngster1AfterText:
	text "你有把寶可夢"
	line "存進電腦嗎？"
	cont "一個箱子能放"
	cont "二十隻喔！"
	done

R3Lass1SeenText:
	text "你剛才看我了，"
	line "對不對？"
	done

R3Lass1BeatenText:
	text "你好壞！"
	done

R3Lass1AfterText:
	text "不想打的話，"
	line "就別一直"
	cont "盯著人看！"
	done

R3BugCatcher2SeenText:
	text "你是訓練家嗎？"
	line "來對戰吧！"
	done

R3BugCatcher2BeatenText:
	text "要是我有新的"
	line "寶可夢就贏了！"
	done

R3BugCatcher2AfterText:
	text "電腦裡的箱子"
	line "滿了的話，"
	cont "換一個就好！"
	done

R3Lass2SeenText:
	text "你剛才的眼神，"
	line "好讓人在意喔！"
	done

R3Lass2BeatenText:
	text "對人家溫柔"
	line "一點嘛！"
	done

R3Lass2AfterText:
	text "想避開戰鬥，"
	line "就別讓人"
	cont "看到你！"
	done

R3Youngster2SeenText:
	text "嘿！你居然"
	line "沒穿短褲！"
	done

R3Youngster2BeatenText:
	text "輸了！"
	line "輸了！輸了！"
	done

R3Youngster2AfterText:
	text "我一年到頭"
	line "都穿短褲，"
	cont "連冬天也一樣！"
	done

R3BugCatcher3SeenText:
	text "來跟我的新"
	line "寶可夢對戰吧！"
	done

R3BugCatcher3BeatenText:
	text "被打得像"
	line "晚餐一樣慘！"
	done

R3BugCatcher3AfterText:
	text "訓練過的寶可夢"
	line "比野生的"
	cont "還要強喔！"
	done

R3Lass3SeenText:
	text "呀！你是不是"
	line "碰到我了？"
	done

R3Lass3BeatenText:
	text "就這樣嗎？"
	done

R3Lass3AfterText:
	text "4號道路就在"
	line "月見山的山腳。"
	done

Route3Era1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 52,  1, MOUNT_MOON, 1

	def_coord_events

	def_bg_events
	bg_event 49, 13, BGEVENT_READ, Route3Era1Sign

	def_object_events
	object_event  6,  7, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerR3BugCatcher1, -1
	object_event 13,  2, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerR3Youngster1, -1
	object_event 19,  2, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerR3Lass1, -1
	object_event 22,  7, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerR3BugCatcher2, -1
	object_event 27, 11, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerR3Youngster2, -1
	object_event 35,  6, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerR3Lass2, -1
	object_event 37, 12, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerR3BugCatcher3, -1
	object_event 51,  6, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerR3Lass3, -1
	object_event 53,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route3Era1SuperNerdScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
