	object_const_def
	const PALLETTOWN_TEACHER
	const PALLETTOWN_FISHER
	const PALLETTOWN_OAK
	const PALLETTOWN_PIKACHU

PalletTown_MapScripts:
	def_scene_scripts
	scene_script PalletTownNoopScene, SCENE_PALLETTOWN_OAK_STOPS_YOU
	scene_script PalletTownNoopScene, SCENE_PALLETTOWN_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PalletTownFlypointCallback
	callback MAPCALLBACK_OBJECTS, PalletTownFollowPikachuCallback

PalletTownNoopScene:
	end

PalletTownFlypointCallback:
	setflag ENGINE_FLYPOINT_PALLET
	endcallback

PalletTownFollowPikachuCallback:
	special InitFollowerPikachu
	endcallback

PalletTownOakStopsYouScript:
	playmusic MUSIC_PROF_OAK
	showemote EMOTE_SHOCK, PLAYER, 15
	turnobject PLAYER, DOWN
	opentext
	writetext PalletTownOakWaitText
	waitbutton
	closetext
	clearevent EVENT_HIDE_PALLET_OAK
	moveobject PALLETTOWN_OAK, 10, 8
	appear PALLETTOWN_OAK
	applymovement PALLETTOWN_OAK, PalletTownOakWalksToPlayerMovement
	turnobject PALLETTOWN_OAK, UP
	turnobject PLAYER, DOWN
	opentext
	writetext PalletTownOakCloseText
	waitbutton
	closetext
	turnobject PALLETTOWN_OAK, RIGHT
	pause 20
	cry PIKACHU
	pause 20
	playsound SFX_BALL_POOF
	waitsfx
	playsound SFX_CAUGHT_MON
	waitsfx
	opentext
	writetext PalletTownOakCaughtText
	waitbutton
	writetext PalletTownOakComeWithMeText
	waitbutton
	closetext
	special FadeOutToWhite
	setmapscene OAKS_LAB, SCENE_OAKSLAB_INTRO
	setscene SCENE_PALLETTOWN_NOOP
	disappear PALLETTOWN_OAK
	setevent EVENT_HIDE_PALLET_OAK
	warpfacing UP, OAKS_LAB, 4, 11
	end

PalletTownTeacherScript:
	jumptextfaceplayer PalletTownTeacherText

PalletTownFisherScript:
	jumptextfaceplayer PalletTownFisherText

PalletTownSign:
	jumptext PalletTownSignText

RedsHouseSign:
	jumptext RedsHouseSignText

OaksLabSign:
	jumptext OaksLabSignText

BluesHouseSign:
	jumptext BluesHouseSignText

PalletTownOakWalksToPlayerMovement:
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step_end

PalletTownOakWaitText:
	text "大木：等等！別出去！"
	done

PalletTownOakCloseText:
	text "大木：好險！"

	para "高高的草叢裡住著"
	line "野生寶可夢！"
	done

PalletTownOakCaughtText:
	text "大木：呼……"
	line "剛剛出現的是皮卡丘。"

	para "我先用寶貝球"
	line "捉住它了。"
	done

PalletTownOakComeWithMeText:
	text "大木：高草叢裡隨時"
	line "都可能跳出寶可夢。"

	para "你需要自己的"
	line "寶可夢來保護自己。"

	para "對了！跟我來吧！"
	done

PalletTownTeacherText:
	text "我也在養寶可夢。"

	para "牠們變強壯以後，"
	line "就能保護我了。"
	done

PalletTownFisherText:
	text "科技真是了不起！"

	para "現在可以把道具和"
	line "寶可夢當成資料，"
	cont "用電腦來存放呢。"
	done

PalletTownSignText:
	text "真新鎮"
	line "新旅程的色彩在此"
	para "展開！"
	done

RedsHouseSignText:
	text "<PLAYER>的家"
	done

OaksLabSignText:
	text "大木寶可夢研究所"
	done

BluesHouseSignText:
	text "<RIVAL>的家"
	done

PalletTown_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  5, REDS_HOUSE_1F, 1
	warp_event 13,  5, BLUES_HOUSE, 1
	warp_event 12, 11, OAKS_LAB, 1

	def_coord_events
	coord_event  8,  0, SCENE_PALLETTOWN_OAK_STOPS_YOU, PalletTownOakStopsYouScript
	coord_event  9,  0, SCENE_PALLETTOWN_OAK_STOPS_YOU, PalletTownOakStopsYouScript
	coord_event 10,  0, SCENE_PALLETTOWN_OAK_STOPS_YOU, PalletTownOakStopsYouScript
	coord_event 11,  0, SCENE_PALLETTOWN_OAK_STOPS_YOU, PalletTownOakStopsYouScript

	def_bg_events
	bg_event  7,  9, BGEVENT_READ, PalletTownSign
	bg_event  3,  5, BGEVENT_READ, RedsHouseSign
	bg_event 13, 13, BGEVENT_READ, OaksLabSign
	bg_event 11,  5, BGEVENT_READ, BluesHouseSign

	def_object_events
	object_event  3,  8, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PalletTownTeacherScript, -1
	object_event 12, 14, SPRITE_FISHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PalletTownFisherScript, -1
	object_event 10,  8, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_HIDE_PALLET_OAK
	object_event  6,  6, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_HIDE_FOLLOWER_PIKACHU
