	object_const_def
	const TRAINERHOUSE1F_RECEPTIONIST
	const TRAINERHOUSE1F_COOLTRAINER_M
	const TRAINERHOUSE1F_COOLTRAINER_F
	const TRAINERHOUSE1F_YOUNGSTER
	const TRAINERHOUSE1F_GENTLEMAN

TrainerHouse1F_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerHouse1FReceptionistScript:
	jumptextfaceplayer TrainerHouse1FReceptionistText

TrainerHouse1FCooltrainerMScript:
	jumptextfaceplayer TrainerHouse1FCooltrainerMText

TrainerHouse1FCooltrainerFScript:
	jumptextfaceplayer TrainerHouse1FCooltrainerFText

TrainerHouse1FYoungsterScript:
	jumptextfaceplayer TrainerHouse1FYoungsterText

TrainerHouse1FGentlemanScript:
	jumptextfaceplayer TrainerHouse1FGentlemanText

TrainerHouseSign1:
	jumptext TrainerHouseSign1Text

TrainerHouseSign2:
	jumptext TrainerHouseSign2Text

TrainerHouseIllegibleBook:
	jumptext TrainerHouseIllegibleText

TrainerHouse1FReceptionistText:
	text "ここは トレーナー ハウス"
	line "トキワ シティの しん めいしょ！"
	cont "トレーナーの しゃこうのば です！"

	para "ちかの れんしゅうじょうで"
	line "たいせんも できますよ！"
	done

TrainerHouse1FCooltrainerMText:
	text "トキワは セキエイこうげんに"
	line "いちばん ちかい まち"

	para "セキエイこうげんを めざす"
	line "トレーナーが たくさん たちよるから"
	cont "この しせつが できたのさ"
	done

TrainerHouse1FCooltrainerFText:
	text "ちかの へやで"
	line "れんしゅう じあいを してるの"

	para "ジョウトの トレーナーの じつりょく"
	line "みせて ほしいわ！"
	done

TrainerHouse1FYoungsterText:
	text "いろんな まちへ いって"
	line "いろんな ひとと たたかわないと"
	cont "チャンピオンに なれない かなあ"

	para "マサラの チャンピオンも"
	line "カントー ぜんぶの まちを"
	cont "たびして あるいたんだって！"
	done

TrainerHouse1FGentlemanText:
	text "ふー<……>"
	line "ポケモン しょうぶに つかれたから"
	cont "ひとやすみ<……>"
	done

TrainerHouseSign1Text:
	text "ちか トレーニングじょう"
	line "れんしゅう じあいを かいさい！"
	cont "うでじまんの トレーナーは"
	cont "ふるって ごさんか ください！"
	done

TrainerHouseSign2Text:
	text "ルール きせいは ありません！"
	line "どうろ での フりーバトルと"
	cont "おなじ です！"
	done

TrainerHouseIllegibleText:
	text "<……> なに なに"
	line "たいせん こうりゃく メモ<……>？"

	para "イワークが あるいた あと"
	line "みたいな もじで よめない<……>！"
	done

TrainerHouse1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2, 13, VIRIDIAN_CITY, 3
	warp_event  3, 13, VIRIDIAN_CITY, 3
	warp_event  8,  2, TRAINER_HOUSE_B1F, 1

	def_coord_events

	def_bg_events
	bg_event  5,  0, BGEVENT_READ, TrainerHouseSign1
	bg_event  7,  0, BGEVENT_READ, TrainerHouseSign2
	bg_event  7, 10, BGEVENT_READ, TrainerHouseIllegibleBook

	def_object_events
	object_event  0, 11, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, TrainerHouse1FReceptionistScript, -1
	object_event  7, 11, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TrainerHouse1FCooltrainerMScript, -1
	object_event  6,  2, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 2, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, TrainerHouse1FCooltrainerFScript, -1
	object_event  4,  8, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, TrainerHouse1FYoungsterScript, -1
	object_event  2,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TrainerHouse1FGentlemanScript, -1
