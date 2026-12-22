	object_const_def
	const ROUTE11_YOUNGSTER1
	const ROUTE11_YOUNGSTER2
	const ROUTE11_YOUNGSTER3
	const ROUTE11_YOUNGSTER4
	const ROUTE11_FRUIT_TREE

Route11_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerYoungsterOwen:
	trainer YOUNGSTER, OWEN, EVENT_BEAT_YOUNGSTER_OWEN, YoungsterOwenSeenText, YoungsterOwenBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext YoungsterOwenAfterBattleText
	waitbutton
	closetext
	end

TrainerYoungsterJason:
	trainer YOUNGSTER, JASON, EVENT_BEAT_YOUNGSTER_JASON, YoungsterJasonSeenText, YoungsterJasonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext YoungsterJasonAfterBattleText
	waitbutton
	closetext
	end

TrainerPsychicHerman:
	trainer PSYCHIC_T, HERMAN, EVENT_BEAT_PSYCHIC_HERMAN, PsychicHermanSeenText, PsychicHermanBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PsychicHermanAfterBattleText
	waitbutton
	closetext
	end

TrainerPsychicFidel:
	trainer PSYCHIC_T, FIDEL, EVENT_BEAT_PSYCHIC_FIDEL, PsychicFidelSeenText, PsychicFidelBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PsychicFidelAfterBattleText
	waitbutton
	closetext
	end

Route11Sign:
	jumptext Route11SignText

Route11FruitTree:
	fruittree FRUITTREE_ROUTE_11

Route11HiddenRevive:
	hiddenitem REVIVE, EVENT_ROUTE_11_HIDDEN_REVIVE

YoungsterOwenSeenText:
	text "<POKEMON>にずるは"
	line "なしだよ！せいせい"
	cont "どうどうやろう！"

	para "どうどうと"
	line "勝負 しようぜ！"
	done

YoungsterOwenBeatenText:
	text "ありゃ？こんなは"
	line "ずじゃ<……>"
	done

YoungsterOwenAfterBattleText:
	text "せいせいどうどう"
	line "戦<KOUGEKI>！だからぼく"
	cont "こうかいしないよ！"

	para "くいは ないぜ！"
	done

YoungsterJasonSeenText:
	text "たんパンで草むら"
	line "歩くとはっぱがちく"
	cont "ちくくすぐ<KOUGEKI>い！"
	done

YoungsterJasonBeatenText:
	text "うひゃーっ負け"
	line "たーっ！"
	done

YoungsterJasonAfterBattleText:
	text "草むらでもっと"
	line "<POKEMON>つかまえよ"
	cont "うっと！"
	done

PsychicHermanSeenText:
	text "<……><……><……>"
	done

PsychicHermanBeatenText:
	text "<……><……><……>"
	done

PsychicHermanAfterBattleText:
	text "<……><……><……>"

	para "めをとじてるあいだ"
	line "にまけちゃ<KOUGEKI><……>"
	done

PsychicFidelSeenText:
	text "ボクにはみえる<……>"
	line "キミのすべてが<……>"

	para "きみの ことが"
	line "すべて みえた…"
	done

PsychicFidelBeatenText:
	text "キミの強さはよちで"
	line "きなか<KOUGEKI><……>"
	done

PsychicFidelAfterBattleText:
	text "しんじる力<……>"

	para "<POKEMON>たちをし"
	line "んじてるからキミは"
	cont "強いんだね<……>"
	done

Route11SignText:
	text "<KOKO_WA>11ばん道路"
	done

Route11_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event  3,  7, BGEVENT_READ, Route11Sign
	bg_event 32,  5, BGEVENT_ITEM, Route11HiddenRevive

	def_object_events
	object_event 22, 14, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerYoungsterOwen, -1
	object_event 20,  4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerYoungsterJason, -1
	object_event 28,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerPsychicHerman, -1
	object_event  8,  6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerPsychicFidel, -1
	object_event 32,  2, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route11FruitTree, -1
