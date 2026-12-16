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
	text "空木：喔！你就是"
	line "從關都過來的"
	cont "訓練家吧？"
	para "恭喜你！"
	line "你已經踏上城都"
	cont "地區的第一步了！"
	para "我是空木博士，"
	line "大木博士已經"
	cont "跟我聯絡過了，"
	cont "我一直在等你呢。"
	para "來，先跟我進"
	line "研究所再說吧！"
	done

NewBarkTownJohtoCardText:
	text "<PLAYER>的訓練家"
	line "卡片換成了"
	cont "城都的樣式！"
	done

NewBarkTownKrisHouseDoorText:
	text "門上了鎖。"
	para "克莉絲好像"
	line "出門旅行了。"
	done

Text_GearIsImpressive:
	text "空木博士的研究所"
	line "就在北邊喔。"
	para "聽說他是研究"
	line "寶可夢進化的"
	cont "專家呢！"
	done

Text_WaitPlayer:
	text "等一下，<PLAY_G>！"
	done

Text_WhatDoYouThinkYoureDoing:
	text "你想做什麼？"
	done

Text_ItsDangerousToGoAlone:
	text "沒有帶寶可夢"
	line "就出門很危險！"
	para "在前往下一個城鎮"
	line "的路上，"
	cont "野生寶可夢會從"
	cont "草叢裡跳出來。"
	done

Text_YourMonIsAdorable:
	text "哇！你的寶可夢"
	line "好可愛！"
	cont "真希望我也有一隻！"
	done

Text_TellMomIfLeaving:
	text "嗨，<PLAY_G>！"
	line "又要出發了嗎？"
	para "路上小心喔！"
	done

Text_CallMomOnGear:
	text "記得用寶可夢裝置"
	line "打電話給空木博士，"
	cont "告訴他你的近況喔。"
	done

Text_ElmDiscoveredNewMon:
	text "喲，<PLAYER>！"
	para "聽說空木博士"
	line "發現了一些"
	cont "新的寶可夢喔。"
	done

NewBarkTownRivalText1:
	text "<……>"
	para "這裡就是有名的"
	line "空木寶可夢研究所"
	cont "啊……"
	done

NewBarkTownRivalText2:
	text "……你在看什麼？"
	done

NewBarkTownSignText:
	text "若葉鎮"
	para "吹著新開始之風"
	line "的城鎮"
	done

NewBarkTownPlayersHouseSignText:
	text "克莉絲的家"
	done

NewBarkTownElmsLabSignText:
	text "空木寶可夢研究所"
	done

NewBarkTownElmsHouseSignText:
	text "空木博士的家"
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
