	object_const_def
	const NEWBARKTOWN_TEACHER
	const NEWBARKTOWN_FISHER
	const NEWBARKTOWN_RIVAL
	const NEWBARKTOWN_ELM

NewBarkTown_MapScripts:
	def_scene_scripts
	scene_script NewBarkTownNoop1Scene, SCENE_NEWBARKTOWN_TEACHER_STOPS_YOU
	scene_script NewBarkTownNoop2Scene, SCENE_NEWBARKTOWN_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, NewBarkTownFlypointCallback

NewBarkTownNoop1Scene:
	end

NewBarkTownNoop2Scene:
	end

NewBarkTownFlypointCallback:
	setflag ENGINE_FLYPOINT_NEW_BARK
	clearevent EVENT_FIRST_TIME_BANKING_WITH_MOM
	endcallback

NewBarkTownWelcomeRow6Scene:
	applymovement NEWBARKTOWN_ELM, NewBarkTownElmToRow6Movement
	sjump NewBarkTownWelcomeScript

NewBarkTownWelcomeRow7Scene:
	applymovement NEWBARKTOWN_ELM, NewBarkTownElmToRow7Movement
	sjump NewBarkTownWelcomeScript

NewBarkTownWelcomeRow8Scene:
	applymovement NEWBARKTOWN_ELM, NewBarkTownElmToRow8Movement
	sjump NewBarkTownWelcomeScript

NewBarkTownWelcomeRow9Scene:
	applymovement NEWBARKTOWN_ELM, NewBarkTownElmToRow9Movement
	sjump NewBarkTownWelcomeScript

NewBarkTownWelcomeScript:
; Kanto TW (round 2): Prof. Elm greets the player on their first step into Johto,
; switches Trainer Card to Johto style, and escorts them into Elm's Lab.
	turnobject PLAYER, LEFT
	turnobject NEWBARKTOWN_ELM, RIGHT
	showemote EMOTE_SHOCK, NEWBARKTOWN_ELM, 15
	opentext
	writetext NewBarkTownWelcomeText
	waitbutton
	setevent EVENT_ENTERED_JOHTO_TW
	setscene SCENE_NEWBARKTOWN_NOOP
	playsound SFX_LEVEL_UP
	writetext NewBarkTownJohtoCardText
	waitsfx
	waitbutton
	closetext
	warp ELMS_LAB, 4, 11
	end

NewBarkTownElmToRow6Movement:
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step_end

NewBarkTownElmToRow7Movement:
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

NewBarkTownElmToRow8Movement:
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step_end

NewBarkTownElmToRow9Movement:
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step_end

NewBarkTownKrisHouseDoor:
	jumptext NewBarkTownKrisHouseDoorText

NewBarkTown_TeacherStopsYouScene1:
	playmusic MUSIC_MOM
	turnobject NEWBARKTOWN_TEACHER, LEFT
	opentext
	writetext Text_WaitPlayer
	waitbutton
	closetext
	turnobject PLAYER, RIGHT
	applymovement NEWBARKTOWN_TEACHER, NewBarkTown_TeacherRunsToYouMovement1
	opentext
	writetext Text_WhatDoYouThinkYoureDoing
	waitbutton
	closetext
	follow NEWBARKTOWN_TEACHER, PLAYER
	applymovement NEWBARKTOWN_TEACHER, NewBarkTown_TeacherBringsYouBackMovement1
	stopfollow
	opentext
	writetext Text_ItsDangerousToGoAlone
	waitbutton
	closetext
	special RestartMapMusic
	end

NewBarkTown_TeacherStopsYouScene2:
	playmusic MUSIC_MOM
	turnobject NEWBARKTOWN_TEACHER, LEFT
	opentext
	writetext Text_WaitPlayer
	waitbutton
	closetext
	turnobject PLAYER, RIGHT
	applymovement NEWBARKTOWN_TEACHER, NewBarkTown_TeacherRunsToYouMovement2
	turnobject PLAYER, UP
	opentext
	writetext Text_WhatDoYouThinkYoureDoing
	waitbutton
	closetext
	follow NEWBARKTOWN_TEACHER, PLAYER
	applymovement NEWBARKTOWN_TEACHER, NewBarkTown_TeacherBringsYouBackMovement2
	stopfollow
	opentext
	writetext Text_ItsDangerousToGoAlone
	waitbutton
	closetext
	special RestartMapMusic
	end

NewBarkTownTeacherScript:
	faceplayer
	opentext
	checkevent EVENT_TALKED_TO_MOM_AFTER_MYSTERY_EGG_QUEST
	iftrue .CallMom
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue .TellMomYoureLeaving
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue .MonIsAdorable
	writetext Text_GearIsImpressive
	waitbutton
	closetext
	end

.MonIsAdorable:
	writetext Text_YourMonIsAdorable
	waitbutton
	closetext
	end

.TellMomYoureLeaving:
	writetext Text_TellMomIfLeaving
	waitbutton
	closetext
	end

.CallMom:
	writetext Text_CallMomOnGear
	waitbutton
	closetext
	end

NewBarkTownFisherScript:
	jumptextfaceplayer Text_ElmDiscoveredNewMon

NewBarkTownRivalScript:
	opentext
	writetext NewBarkTownRivalText1
	waitbutton
	closetext
	turnobject NEWBARKTOWN_RIVAL, LEFT
	opentext
	writetext NewBarkTownRivalText2
	waitbutton
	closetext
	follow PLAYER, NEWBARKTOWN_RIVAL
	applymovement PLAYER, NewBarkTown_RivalPushesYouAwayMovement
	stopfollow
	pause 5
	turnobject NEWBARKTOWN_RIVAL, DOWN
	pause 5
	playsound SFX_TACKLE
	applymovement PLAYER, NewBarkTown_RivalShovesYouOutMovement
	applymovement NEWBARKTOWN_RIVAL, NewBarkTown_RivalReturnsToTheShadowsMovement
	end

NewBarkTownSign:
	jumptext NewBarkTownSignText

NewBarkTownPlayersHouseSign:
	jumptext NewBarkTownPlayersHouseSignText

NewBarkTownElmsLabSign:
	jumptext NewBarkTownElmsLabSignText

NewBarkTownElmsHouseSign:
	jumptext NewBarkTownElmsHouseSignText

NewBarkTownTeacherToRow6Movement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step_end

NewBarkTownTeacherBackFromRow6Movement:
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

NewBarkTownTeacherToRow7Movement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

NewBarkTownTeacherBackFromRow7Movement:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

NewBarkTownTeacherToRow8Movement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step_end

NewBarkTownTeacherBackFromRow8Movement:
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

NewBarkTownTeacherToRow9Movement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step_end

NewBarkTownTeacherBackFromRow9Movement:
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

NewBarkTown_TeacherRunsToYouMovement1:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step_end

NewBarkTown_TeacherRunsToYouMovement2:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head DOWN
	step_end

NewBarkTown_TeacherBringsYouBackMovement1:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head LEFT
	step_end

NewBarkTown_TeacherBringsYouBackMovement2:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head LEFT
	step_end

NewBarkTown_RivalPushesYouAwayMovement:
	turn_head UP
	step DOWN
	step_end

NewBarkTown_RivalShovesYouOutMovement:
	turn_head UP
	fix_facing
	jump_step DOWN
	remove_fixed_facing
	step_end

NewBarkTown_RivalReturnsToTheShadowsMovement:
	step RIGHT
	step_end

NewBarkTownWelcomeText:
	text "ウツギ「おお！きみ"
	line "がカントーからきた"
	cont "<TRAINER>だね？」"
	para "おめでとう！"
	line "ジョウトちほうへの"
	cont "だいいちほだね！"
	para "ぼくがウツギ博士だ"
	line "よ。オーキド博士か"
	cont "られんらくをも"
	cont "ら<TM>ずっとま<TM>"
	cont "いたよ。"
	para "さあまずはぼくの"
	line "研究所へはいろう！"
	done

NewBarkTownJohtoCardText:
	text "<PLAYER>のカード"
	line "がジョウトしように"
	cont "きりかわ<KOUGEKI>！"
	done

NewBarkTownKrisHouseDoorText:
	text "かぎがかか<TM>"
	line "いる。"
	para "クリスはたびにで"
	line "<WATASHI>みたいだ。"
	done

Text_GearIsImpressive:
	text "あらかっこいい"
	line "ポケギアね！"
	cont "お母さんにか<TM>も"
	cont "ら<KOUGEKI>の？"
	para "<POKEMON>の進化を"
	line "研究し<WATASHI>すごい"
	cont "博士なんだ！"
	done

Text_WaitPlayer:
	text "あっ！<PLAY_G>"
	done

Text_WhatDoYouThinkYoureDoing:
	text "一人でどこいく"
	line "の！？"
	done

Text_ItsDangerousToGoAlone:
	text "もう！<POKEMON>も"
	line "たずに道路にいくな"
	cont "んてあぶないよ！"
	para "となりまちまでは"
	line "野生の<POKEMON>が"
	cont "とびだす草むらばか"
	cont "りなんだから"
	done

Text_YourMonIsAdorable:
	text "あら！かわいい"
	line "<POKEMON>！あたしも"
	cont "ほしいなあ"
	done

Text_TellMomIfLeaving:
	text "あら<PLAY_G>また"
	line "でかけるの？"
	para "でかけるときはお"
	line "母さんにちゃんと"
	cont "いわないとね！"
	done

Text_CallMomOnGear:
	text "ポケギアがあればい"
	line "つでもお母さんに"
	done

Text_ElmDiscoveredNewMon:
	text "よっ！<PLAYER>"
	para "ウツギ博士が新しい"
	line "<POKEMON>見つけたん"
	cont "だ<TM>な"
	done

NewBarkTownRivalText1:
	text "<……><……><……>"
	para "ここがゆうめいな"
	line "ウツギ<POKEMON>"
	cont "研究しょ<……>"
	done

NewBarkTownRivalText2:
	text "<……>なんだよひと"
	line "のことじろじろみて"
	cont "んなよ"
	done

NewBarkTownSignText:
	text "<KOKO_WA>ワカバタウン"
	line "はじまりをつげる"
	cont "風がふくまち"
	para "始まりの風がふく"
	line "静かな町"
	done

NewBarkTownPlayersHouseSignText:
	text "<KOKO_WA><PLAYER>"
	line "のいえ"
	done

NewBarkTownElmsLabSignText:
	text "ウツギ<POKEMON>"
	line "研究しょ"
	done

NewBarkTownElmsHouseSignText:
	text "<KOKO_WA>ウツギのいえ"
	done

NewBarkTown_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  6,  3, ELMS_LAB, 1
	warp_event 13,  4, PLAYERS_HOUSE_1F, 1 ; Kanto TW: Kris's house is locked (warp moved into the wall)
	warp_event  3, 11, PLAYERS_NEIGHBORS_HOUSE, 1
	warp_event 11, 13, ELMS_HOUSE, 1

	def_coord_events
	; Kanto TW: the round-2 player arrives with a team by sea from Route 27 (east)
	coord_event 17,  6, SCENE_NEWBARKTOWN_TEACHER_STOPS_YOU, NewBarkTownWelcomeRow6Scene
	coord_event 17,  7, SCENE_NEWBARKTOWN_TEACHER_STOPS_YOU, NewBarkTownWelcomeRow7Scene
	coord_event 17,  8, SCENE_NEWBARKTOWN_TEACHER_STOPS_YOU, NewBarkTownWelcomeRow8Scene
	coord_event 17,  9, SCENE_NEWBARKTOWN_TEACHER_STOPS_YOU, NewBarkTownWelcomeRow9Scene

	def_bg_events
	bg_event  8,  8, BGEVENT_READ, NewBarkTownSign
	bg_event 11,  5, BGEVENT_READ, NewBarkTownPlayersHouseSign
	bg_event  3,  3, BGEVENT_READ, NewBarkTownElmsLabSign
	bg_event  9, 13, BGEVENT_READ, NewBarkTownElmsHouseSign
	bg_event 13,  5, BGEVENT_UP, NewBarkTownKrisHouseDoor

	def_object_events
	object_event  6,  8, SPRITE_TEACHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, NewBarkTownTeacherScript, -1
	object_event 12,  9, SPRITE_FISHER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, NewBarkTownFisherScript, -1
	object_event  3,  2, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, NewBarkTownRivalScript, EVENT_RIVAL_NEW_BARK_TOWN
	object_event 13,  7, SPRITE_ELM, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_ENTERED_JOHTO_TW
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
