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
	text "OAK: Hey! Wait!"
	line "Don't go out!"
	done

PalletTownOakCloseText:
	text "OAK: It's unsafe!"
	para "Wild #MON live"
	line "in tall grass!"
	done

PalletTownOakCaughtText:
	text "OAK: Whew..."
	line "That was PIKACHU."
	para "I caught it in a"
	line "# BALL first."
	done

PalletTownOakComeWithMeText:
	text "OAK: Wild #MON"
	line "can jump out at"
	cont "any time."
	para "You need your own"
	line "#MON for your"
	cont "protection."
	para "I know! Here, come"
	line "with me!"
	done

PalletTownTeacherText:
	text "I'm raising #-"
	line "MON too."

	para "They serve as my"
	line "private guards."
	done

PalletTownFisherText:
	text "Technology is"
	line "incredible!"

	para "You can now trade"
	line "#MON across"
	cont "time like e-mail."
	done

PalletTownSignText:
	text "PALLET TOWN"

	para "A Tranquil Setting"
	line "of Peace & Purity"
	done

RedsHouseSignText:
	text "RED'S HOUSE"
	done

OaksLabSignText:
	text "OAK #MON"
	line "RESEARCH LAB"
	done

BluesHouseSignText:
	text "BLUE'S HOUSE"
	done

PalletTown_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  5, REDS_HOUSE_1F, 1
	warp_event 13,  5, BLUES_HOUSE, 1
	warp_event 12, 11, OAKS_LAB, 1

	def_coord_events

	def_bg_events
	bg_event  7,  9, BGEVENT_READ, PalletTownSign
	bg_event  3,  5, BGEVENT_READ, RedsHouseSign
	bg_event 13, 13, BGEVENT_READ, OaksLabSign
	bg_event 11,  5, BGEVENT_READ, BluesHouseSign

	def_object_events
	object_event  3,  8, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PalletTownTeacherScript, -1
	object_event 12, 14, SPRITE_FISHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PalletTownFisherScript, -1
	object_event 10,  8, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_HIDE_PALLET_OAK
	object_event  6,  6, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
