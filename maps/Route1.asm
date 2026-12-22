	object_const_def
	const ROUTE1_CLERK
	const ROUTE1_YOUNGSTER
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
	; Oak comes up from Pallet Town behind the player. The scene starts on
	; the bottom row (y 35) of the two-tile grass path (x 10 or 11), so
	; Oak's start tile is the player's own tile: step the player up first,
	; then bring Oak up in the player's column so he stops right behind.
	; (He used to spawn at a fixed (10, 35): on the player when entering at
	; x 10, and walking into the player if the path was blocked.)
	applymovement PLAYER, Route1PlayerMakesRoomMovement
	clearevent EVENT_HIDE_PALLET_OAK
	readvar VAR_XCOORD
	ifequal 10, .OakLeftColumn
	moveobject ROUTE1_OAK, 11, 35
	sjump .OakAppears
.OakLeftColumn:
	moveobject ROUTE1_OAK, 10, 35
.OakAppears:
	appear ROUTE1_OAK
	applymovement ROUTE1_OAK, Route1OakWalksToPlayerMovement
	turnobject ROUTE1_OAK, UP
	turnobject PLAYER, DOWN
	opentext
	writetext Route1OakWaitText
	waitbutton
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

Route1PlayerMakesRoomMovement:
	step UP
	step UP
	step_end

Route1OakWalksToPlayerMovement:
	step UP
	step_end

Route1OakWaitText:
	text "OAK: Hey! Wait!"
	line "Don't go out!"
	done

Route1OakCloseText:
	text "OAK: It's unsafe!"
	para "Wild #MON live"
	line "in tall grass!"
	done

Route1OakCaughtText:
	text "OAK: Whew..."
	line "That was PIKACHU."
	para "I caught it in a"
	line "# BALL first."
	done

Route1OakComeWithMeText:
	text "OAK: Wild #MON"
	line "can jump out at"
	cont "any time."
	para "You need your own"
	line "#MON for your"
	cont "protection."
	para "I know! Here, come"
	line "with me!"
	done

DEF EVENT_ROUTE1_GOT_POTION EQU EVENT_BEAT_SCHOOLBOY_DANNY ; reused flag, trainer removed

Route1ClerkScript:
	faceplayer
	opentext
	checkevent EVENT_ROUTE1_GOT_POTION
	iftrue .GotPotion
	writetext Route1ClerkText
	promptbutton
	verbosegiveitem POTION
	iffalse .NoRoom
	setevent EVENT_ROUTE1_GOT_POTION
.GotPotion:
	writetext Route1ClerkAfterText
	waitbutton
.NoRoom:
	closetext
	end

Route1YoungsterScript:
	jumptextfaceplayer Route1YoungsterText

Route1Sign:
	jumptext Route1SignText

Route1FruitTree:
	fruittree FRUITTREE_ROUTE_1

Route1ClerkText:
	text "Hi! I work at a"
	line "#MON MART."
	para "It's a convenient"
	line "shop, so please"
	cont "visit us in"
	cont "VIRIDIAN CITY."
	para "I know, I'll give"
	line "you a sample!"
	cont "Here you go!"
	done

Route1ClerkAfterText:
	text "Please visit us in"
	line "VIRIDIAN CITY!"
	done

Route1YoungsterText:
	text "See those ledges"
	line "along the road?"
	para "It's a bit scary,"
	line "but you can jump"
	cont "from them."
	para "You can get back"
	line "to PALLET TOWN"
	cont "quicker that way."
	done

Route1SignText:
	text "ROUTE 1"

	para "PALLET TOWN -"
	line "VIRIDIAN CITY"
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
	object_event  5, 24, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route1ClerkScript, -1
	object_event 15, 14, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Route1YoungsterScript, -1
	object_event  3,  7, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route1FruitTree, -1
	object_event 10, 35, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_HIDE_PALLET_OAK
	object_event  5, 16, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
