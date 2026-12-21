; Viridian City, Gen 1 layout (round 1).
; Scene scripts and callbacks: ViridianCity_MapScripts (maps/ViridianCity.asm).
	object_const_def
	const VIRIDIANCITYG1_YOUNGSTER1
	const VIRIDIANCITYG1_GAMBLER
	const VIRIDIANCITYG1_YOUNGSTER2
	const VIRIDIANCITYG1_GIRL
	const VIRIDIANCITYG1_OLD_MAN_SLEEPY
	const VIRIDIANCITYG1_FISHER
	const VIRIDIANCITYG1_OLD_MAN
	const VIRIDIANCITYG1_PIKACHU

ViridianCityG1OldManBlocksScript:
	checkevent EVENT_DELIVERED_OAKS_PARCEL
	iftrue .Open
	opentext
	writetext ViridianCityG1PrivatePropertyText
	waitbutton
	closetext
	applymovement PLAYER, ViridianCityBlockedStepDownMovement
	end
.Open:
	setscene SCENE_VIRIDIANCITY_NOOP
	end

ViridianCityG1GymDoorScript:
	readvar VAR_BADGES
	ifgreater 6, .Open
	opentext
	writetext ViridianCityG1GymLockedText
	waitbutton
	closetext
	applymovement PLAYER, ViridianCityBlockedStepDownMovement
.Open:
	end

ViridianCityG1Youngster1Script:
	jumptextfaceplayer ViridianCityG1Youngster1Text

ViridianCityG1GamblerScript:
	faceplayer
	opentext
	readvar VAR_BADGES
	ifgreater 6, .Returned
	writetext ViridianCityG1GymClosedText
	waitbutton
	closetext
	end
.Returned:
	writetext ViridianCityG1LeaderReturnedText
	waitbutton
	closetext
	end

ViridianCityG1Youngster2Script:
	faceplayer
	opentext
	writetext ViridianCityG1CaterpillarQuestionText
	yesorno
	iffalse .No
	writetext ViridianCityG1CaterpillarAnswerText
	waitbutton
	closetext
	end
.No:
	writetext ViridianCityG1OkThenText
	waitbutton
	closetext
	end

ViridianCityG1GirlScript:
	faceplayer
	opentext
	checkevent EVENT_DELIVERED_OAKS_PARCEL
	iftrue .Forest
	writetext ViridianCityG1GirlCoffeeText
	waitbutton
	closetext
	end
.Forest:
	writetext ViridianCityG1GirlForestText
	waitbutton
	closetext
	end

ViridianCityG1OldManSleepyScript:
	jumptextfaceplayer ViridianCityG1PrivatePropertyText

ViridianCityG1OldManScript:
	jumptextfaceplayer ViridianCityG1HadMyCoffeeText

ViridianCityG1TrainerTips1:
	jumptext ViridianCityG1TrainerTips1Text

ViridianCityG1TrainerTips2:
	jumptext ViridianCityG1TrainerTips2Text

ViridianCityG1Youngster1Text:
	text "こしのベルトに"
	line "モンスターボール！"
	para "きみもポケモンを"
	line "もってるんだな！"
	para "いつでもどこでも"
	line "いっしょにいられる"
	cont "のは"
	done

ViridianCityG1GymClosedText:
	text "いいことだな！"
	line "このジムはずっと"
	para "しまっているんだ。"
	line "リーダーはだれ"
	done

ViridianCityG1LeaderReturnedText:
	text "なんだろうね？トキ"
	line "ワジムのリーダーが"
	done

ViridianCityG1CaterpillarQuestionText:
	text "もどってきたぞ！2"
	line "種類のむしのちがい"
	cont "をしりたいかい？"
	done

ViridianCityG1OkThenText:
	text "そうか、ならいい"
	line "よ！"
	done

ViridianCityG1CaterpillarAnswerText:
	text "キャタピーはどくな"
	line "し、ビードルはどく"
	cont "もちだ。"
	para "どくばりに"
	line "きをつけろよ！"
	done

ViridianCityG1GirlCoffeeText:
	text "ちょっとおじいちゃ"
	line "ん！そんなにおこら"
	cont "ないでよ！"
	para "あさのコーヒーをま"
	line "だのんでないのよ。"
	done

ViridianCityG1GirlForestText:
	text "ニビシティにかいも"
	line "のにいくときはいつ"
	cont "も"
	para "トキワのもりを"
	line "とおるのよ。"
	done

ViridianCityG1PrivatePropertyText:
	text "ここはとおれない"
	line "ぞ！"
	para "しゆうちだ！"
	done

ViridianCityG1HadMyCoffeeText:
	text "ああ、コーヒーをの"
	line "んですっきりした"
	cont "よ！"
	para "とおっていいぞ！"
	line "さっきはごめんな。"
	para "ずかんをもってるの"
	line "か。たくさんつかま"
	cont "えてうめるんだぞ！"
	done

ViridianCityG1GymLockedText:
	text "ジムのとびらはかぎ"
	line "がかかっている……"
	done

ViridianCityG1TrainerTips1Text:
	text "おとくなけいじばん"
	para "たくさんつかまえて"
	line "コレクションしよ"
	cont "う！"
	para "おおいほどたたかい"
	line "がらくになる！"
	done

ViridianCityG1TrainerTips2Text:
	text "おとくなけいじばん"
	para "ポケモンのワザは"
	line "ピーピーできまって"
	cont "いる。制限があるん"
	cont "だ。"
	para "ピーピーを回復する"
	line "にはセンターで"
	cont "やすませよう！"
	done

ViridianCityGen1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	; indices 1-5 match the vanilla interiors' return warps
	warp_event 32,  7, VIRIDIAN_GYM, 1
	warp_event 21,  9, VIRIDIAN_NICKNAME_SPEECH_HOUSE, 1
	warp_event 21, 15, VIRIDIAN_SCHOOL_HOUSE, 1
	warp_event 29, 19, VIRIDIAN_MART, 2
	warp_event 23, 25, VIRIDIAN_POKECENTER_1F, 1

	def_coord_events
	coord_event 19,  9, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityG1OldManBlocksScript
	coord_event 32,  8, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityG1GymDoorScript
	coord_event 32,  8, SCENE_VIRIDIANCITY_NOOP, ViridianCityG1GymDoorScript

	def_bg_events
	bg_event 17, 17, BGEVENT_READ, ViridianCitySign
	bg_event 19,  1, BGEVENT_READ, ViridianCityG1TrainerTips1
	bg_event 21, 29, BGEVENT_READ, ViridianCityG1TrainerTips2
	bg_event 30, 19, BGEVENT_READ, ViridianCityMartSign
	bg_event 24, 25, BGEVENT_READ, ViridianCityPokecenterSign
	bg_event 27,  7, BGEVENT_READ, ViridianGymSign

	def_object_events
	object_event 13, 20, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianCityG1Youngster1Script, -1
	object_event 30,  8, SPRITE_GRAMPS, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianCityG1GamblerScript, -1
	object_event 30, 25, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityG1Youngster2Script, -1
	object_event 17,  9, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ViridianCityG1GirlScript, -1
	object_event 18,  9, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ViridianCityG1OldManSleepyScript, EVENT_DELIVERED_OAKS_PARCEL
	object_event  6, 23, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ViridianCityDreamEaterFisher, -1
	object_event 17,  5, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ViridianCityG1OldManScript, EVENT_HIDE_VIRIDIAN_OLD_MAN_AWAKE
	object_event 23, 26, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
