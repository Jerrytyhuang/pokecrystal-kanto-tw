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
	text "オーキド「まて！"
	line "でてはいかん！"
	done

PalletTownOakCloseText:
	text "オーキド「あぶなかった！"

	para "くさむらにはやせいの"
	line "ポケモンがいるぞ！"
	done

PalletTownOakCaughtText:
	text "オーキド「ふう……"
	line "いまのはピカチュウじゃ。"

	para "モンスターボールで"
	line "つかまえておいたぞ。"
	done

PalletTownOakComeWithMeText:
	text "オーキド「くさむらでは"
	line "とびだしてくるぞ。"

	para "みをまもるためにも"
	line "じぶんのポケモンがいる。"

	para "そうだ！ついてこい！"
	done

PalletTownTeacherText:
	text "わたしも"
	line "ポケモンを そだててるの！"
	cont "いまじゃ ガードマンの かわりよ！"
	done

PalletTownFisherText:
	text "かがくの ちからって すげー！"

	para "いまの パソコンつうしんは"
	line "じだいを こえて"
	cont "ポケモンの やりとりが できるんだと"
	done

PalletTownSignText:
	text "ここは マサラ タウン"
	line "マサラは まっしろ けがれなき いろ"
	done

RedsHouseSignText:
	text "ここは レッド のいえ"
	done

OaksLabSignText:
	text "ここは オーキド はかせの"
	line "ポケモン けんきゅうじょ"
	done

BluesHouseSignText:
	text "ここは グりーン のいえ"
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
