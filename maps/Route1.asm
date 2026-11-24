	object_const_def
	const ROUTE1_YOUNGSTER
	const ROUTE1_COOLTRAINER_F
	const ROUTE1_FRUIT_TREE
	const ROUTE1_OAK
	const ROUTE1_PIKACHU

Route1_MapScripts:
	def_scene_scripts
	scene_script Route1NoopScene, SCENE_ROUTE1_OAK_STOPS_YOU
	scene_script Route1NoopScene, SCENE_ROUTE1_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, Route1FollowPikachuCallback

Route1NoopScene:
	end

Route1FollowPikachuCallback:
	special InitFollowerPikachu
	endcallback

Route1OakStopsYouScript:
	playmusic MUSIC_PROF_OAK
	showemote EMOTE_SHOCK, PLAYER, 15
	turnobject PLAYER, DOWN
	opentext
	writetext Route1OakWaitText
	waitbutton
	closetext
	clearevent EVENT_HIDE_PALLET_OAK
	moveobject ROUTE1_OAK, 10, 35
	appear ROUTE1_OAK
	applymovement ROUTE1_OAK, Route1OakWalksToPlayerMovement
	turnobject ROUTE1_OAK, UP
	turnobject PLAYER, DOWN
	opentext
	writetext Route1OakCloseText
	waitbutton
	closetext
	turnobject ROUTE1_OAK, RIGHT
	pause 20
	cry PIKACHU
	pause 20
	playsound SFX_BALL_POOF
	waitsfx
	playsound SFX_CAUGHT_MON
	waitsfx
	opentext
	writetext Route1OakCaughtText
	waitbutton
	writetext Route1OakComeWithMeText
	waitbutton
	closetext
	special FadeOutToWhite
	setmapscene OAKS_LAB, SCENE_OAKSLAB_INTRO
	setscene SCENE_ROUTE1_NOOP
	disappear ROUTE1_OAK
	setevent EVENT_HIDE_PALLET_OAK
	warpfacing UP, OAKS_LAB, 4, 11
	end

Route1OakWalksToPlayerMovement:
	step UP
	step UP
	step UP
	step_end

Route1OakWaitText:
	text "大木：等等！"
	line "別出去！"
	done

Route1OakCloseText:
	text "大木：好險！"

	para "高高的草叢裡住著"
	line "野生寶可夢！"
	done

Route1OakCaughtText:
	text "大木：呼……"
	line "剛剛出現的是皮卡丘。"

	para "我先用寶貝球"
	line "捉住它了。"
	done

Route1OakComeWithMeText:
	text "大木：高草叢裡隨時"
	line "都可能跳出寶可夢。"

	para "你需要自己的"
	line "寶可夢來保護自己。"

	para "對了！跟我來吧！"
	done

TrainerSchoolboyDanny:
	trainer SCHOOLBOY, DANNY, EVENT_BEAT_SCHOOLBOY_DANNY, SchoolboyDannySeenText, SchoolboyDannyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SchoolboyDannyAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerfQuinn:
	trainer COOLTRAINERF, QUINN, EVENT_BEAT_COOLTRAINERF_QUINN, CooltrainerfQuinnSeenText, CooltrainerfQuinnBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerfQuinnAfterBattleText
	waitbutton
	closetext
	end

Route1Sign:
	jumptext Route1SignText

Route1FruitTree:
	fruittree FRUITTREE_ROUTE_1

SchoolboyDannySeenText:
	text "訓練家碰面時，"
	line "第一件事就是對戰！"
	done

SchoolboyDannyBeatenText:
	text "啊嗚……我的戰績"
	line "又輸了……"
	done

SchoolboyDannyAfterBattleText:
	text "對訓練家來說，"
	line "見面就對戰是"
	para "理所當然的。"
	done

CooltrainerfQuinnSeenText:
	text "喂，就是你！"
	line "要對戰嗎？"
	done

CooltrainerfQuinnBeatenText:
	text "徹底輸掉了……"
	done

CooltrainerfQuinnAfterBattleText:
	text "你很強。"

	para "一定是努力訓練過"
	line "了吧。"
	done

Route1SignText:
	text "1號道路"

	para "真新鎮　——"
	line "常青市"
	done

Route1_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events
	coord_event   7, 35, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event   8, 35, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event   9, 35, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  10, 35, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  11, 35, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  12, 35, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  13, 35, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event   7, 34, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event   8, 34, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event   9, 34, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  10, 34, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  11, 34, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  12, 34, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  13, 34, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event   7, 33, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event   8, 33, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event   9, 33, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  10, 33, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  11, 33, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  12, 33, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  13, 33, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event   7, 32, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event   8, 32, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event   9, 32, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  10, 32, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  11, 32, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  12, 32, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript
	coord_event  13, 32, SCENE_ROUTE1_OAK_STOPS_YOU, Route1OakStopsYouScript

	def_bg_events
	bg_event  7, 27, BGEVENT_READ, Route1Sign

	def_object_events
	object_event  4, 12, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerSchoolboyDanny, -1
	object_event  9, 25, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerCooltrainerfQuinn, -1
	object_event  3,  7, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route1FruitTree, -1
	object_event 10, 35, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_HIDE_PALLET_OAK
	object_event  5, 16, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_HIDE_FOLLOWER_PIKACHU
