; Pewter City, Gen 1 layout (round 1).  Scripts: PewterCity_MapScripts.
	object_const_def
	const PEWTERCITYG1_COOLTRAINER_F
	const PEWTERCITYG1_COOLTRAINER_M
	const PEWTERCITYG1_SUPER_NERD1
	const PEWTERCITYG1_SUPER_NERD2
	const PEWTERCITYG1_YOUNGSTER

PewterCityG1EastGuardScript:
	checkflag ENGINE_BOULDERBADGE
	iftrue .Pass
	turnobject PEWTERCITYG1_YOUNGSTER, LEFT
	turnobject PLAYER, RIGHT
	opentext
	writetext PewterCityG1YoungsterFollowMeText
	waitbutton
	closetext
	applymovement PLAYER, PewterCityG1StepWestMovement
.Pass:
	end

PewterCityG1StepWestMovement:
	step LEFT
	step_end

PewterCityG1CooltrainerFScript:
	jumptextfaceplayer PewterCityG1CooltrainerFText

PewterCityG1CooltrainerMScript:
	jumptextfaceplayer PewterCityG1CooltrainerMText

PewterCityG1SuperNerd1Script:
	faceplayer
	opentext
	writetext PewterCityG1DidYouCheckMuseumText
	yesorno
	iffalse .No
	writetext PewterCityG1FossilsAmazingText
	waitbutton
	closetext
	end
.No:
	writetext PewterCityG1YouHaveToGoText
	waitbutton
	closetext
	end

PewterCityG1SuperNerd2Script:
	faceplayer
	opentext
	writetext PewterCityG1WhatAmIDoingText
	yesorno
	iffalse .No
	writetext PewterCityG1ThatsRightText
	waitbutton
	closetext
	end
.No:
	writetext PewterCityG1SprayingRepelText
	waitbutton
	closetext
	end

PewterCityG1YoungsterScript:
	faceplayer
	opentext
	checkflag ENGINE_BOULDERBADGE
	iftrue .Badge
	writetext PewterCityG1YoungsterFollowMeText
	waitbutton
	closetext
	end
.Badge:
	writetext PewterCityG1YoungsterTakeOnText
	waitbutton
	closetext
	end

PewterCityG1TrainerTips:
	jumptext PewterCityG1TrainerTipsText

PewterCityG1PoliceNotice:
	jumptext PewterCityG1PoliceNoticeText

PewterCityG1MuseumSign:
	jumptext PewterCityG1MuseumSignText

PewterCityG1GymSign:
	jumptext PewterCityG1GymSignText

PewterCityG1Sign:
	jumptext PewterCityG1SignText

PewterCityG1CooltrainerFText:
	text "ピッピはつきから"
	line "きたといううわさが"
	cont "あるの！"
	para "つきのいしがおつき"
	line "みやまにおちてから"
	cont "あらわれたそうよ。"
	done

PewterCityG1CooltrainerMText:
	text "ここにはほんきの"
	line "<TRAINER>はすく"
	cont "ないぜ"
	para "みんなむしとり"
	line "少年みたいなれん"
	cont "ちゅうだが"
	para "ニビジムのタケシは"
	line "かなりほんきのおと"
	cont "こだぜ！「ほんと"
	cont "だぞ！」"
	done

PewterCityG1DidYouCheckMuseumText:
	text "博物館にはもういっ"
	line "たかい？"
	done

PewterCityG1FossilsAmazingText:
	text "おつきみやまのかせ"
	line "きはすごいだろう？"
	done

PewterCityG1YouHaveToGoText:
	text "本当かい？ぜひ"
	line "い<TM>みるといい"
	para "すぐそこにあるぜ！"
	line "にゅうかんりょうは"
	cont "かかるけどみるか"
	cont "ちはあるさ！"
	done

PewterCityG1WhatAmIDoingText:
	text "しーっ！なんをして"
	line "いるかわかるかい？"
	done

PewterCityG1ThatsRightText:
	text "そうさ！大変なさ"
	line "ぎょうなんだぜ！"
	done

PewterCityG1SprayingRepelText:
	text "むしよけスプレーで"
	line "にわに<POKEMON>がこ"
	cont "ないようにしてるの"
	done

PewterCityG1YoungsterFollowMeText:
	text "きみ<TRAINER>"
	line "かい？"
	para "タケシが新しい"
	line "ちょうせんしゃを"
	cont "ま<TM>るぞ！"
	para "まずジムにちょうせ"
	line "んしてみなよ！"
	done

PewterCityG1YoungsterTakeOnText:
	text "うでにじしんが"
	line "あればつぎのジムへ"
	cont "ちょうせんすると"
	cont "いいさ！"
	done

PewterCityG1TrainerTipsText:
	text "<TRAINER>への"
	line "じょげん"
	para "ほんのすこしだけで"
	line "も勝負にでればその"
	cont "<POKEMON>も経験値を"
	cont "もらえるぞ！"
	done

PewterCityG1PoliceNoticeText:
	text "注意！"
	para "おつきみやまでか"
	line "せきをぬすむどろぼ"
	cont "うがでた！"
	para "じょうほうがあれば"
	line "ニビけいさつへ"
	cont "れんらくを！"
	done

PewterCityG1MuseumSignText:
	text "ニビかがく博物館"
	done

PewterCityG1GymSignText:
	text "ニビシティ<POKEMON>"
	line "ジムリーダータケシ"
	para "かたいいしのポケモ"
	line "ン<TRAINER>！"
	done

PewterCityG1SignText:
	text "ニビシティはいいろ"
	line "いいしのまち"
	done

PewterCityGen1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	; 1-5 match the vanilla interiors' return warps
	warp_event 29, 13, PEWTER_NIDORAN_SPEECH_HOUSE, 1
	warp_event 16, 17, PEWTER_GYM, 1
	warp_event 23, 17, PEWTER_MART, 2
	warp_event 13, 25, PEWTER_POKECENTER_1F, 1
	warp_event  7, 29, PEWTER_SNOOZE_SPEECH_HOUSE, 1
	warp_event 14,  7, PEWTER_MUSEUM_1F, 1
	warp_event 19,  5, PEWTER_MUSEUM_1F, 3

	def_coord_events
	coord_event 35, 17, -1, PewterCityG1EastGuardScript
	coord_event 36, 17, -1, PewterCityG1EastGuardScript
	coord_event 37, 18, -1, PewterCityG1EastGuardScript
	coord_event 37, 19, -1, PewterCityG1EastGuardScript

	def_bg_events
	bg_event 19, 29, BGEVENT_READ, PewterCityG1TrainerTips
	bg_event 33, 19, BGEVENT_READ, PewterCityG1PoliceNotice
	bg_event 24, 17, BGEVENT_READ, PewterCityMartSign
	bg_event 14, 25, BGEVENT_READ, PewterCityPokecenterSign
	bg_event 15,  9, BGEVENT_READ, PewterCityG1MuseumSign
	bg_event 11, 17, BGEVENT_READ, PewterCityG1GymSign
	bg_event 25, 23, BGEVENT_READ, PewterCityG1Sign

	def_object_events
	object_event  8, 15, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PewterCityG1CooltrainerFScript, -1
	object_event 17, 25, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterCityG1CooltrainerMScript, -1
	object_event 27, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterCityG1SuperNerd1Script, -1
	object_event 26, 25, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterCityG1SuperNerd2Script, -1
	object_event 35, 16, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterCityG1YoungsterScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
