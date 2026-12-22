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
	text "<KOKO_WA>"
	line "<TRAINER>ハウ"
	cont "ストキワシティの"
	cont "しんめいしょ！"
	cont "<TRAINER>のしゃこ"
	cont "うのばです！"

	para "ちかの練習じょうで"
	line "対戦もできますよ！"

	para "地下でうでききの相"
	line "手と"
	cont "練習試合ができます"
	cont "よ。"
	done

TrainerHouse1FCooltrainerMText:
	text "トキワはセキエイ"
	line "こうげんに"
	cont "一番近いまち"

	para "セキエイこうげんを"
	line "めざす<TRAINER>が"
	cont "たくさんたちよるか"
	cont "らこのしせつがで"
	cont "きたのさ"
	done

TrainerHouse1FCooltrainerFText:
	text "ちかのへやで練習じ"
	line "あいをしてるの"

	para "ジョウトの"
	line "<TRAINER>の実力見"
	cont "せてほしいわ！"
	done

TrainerHouse1FYoungsterText:
	text "いろんな町へ"
	line "い<TM>いろんなひと"
	cont "とたたかわないと"
	cont "チャンピオンに"
	cont "なれないかなあ"

	para "マサラの"
	line "チャンピオンも"
	cont "カントー全部の町を"
	cont "たびしてあるいたん"
	cont "だ<TM>！"
	done

TrainerHouse1FGentlemanText:
	text "ふー<……><POKEMON>"
	line "勝負につかれたか"
	cont "らひとやすみ<……>"
	done

TrainerHouseSign1Text:
	text "ちかトレーニング"
	line "じょう練習じあいを"
	cont "かいさい！うで"
	cont "じまんの<TRAINER>"
	cont "はふる<TM>ごさんか"
	cont "ください！"

	para "うでに自信のある者"
	line "は"
	cont "ぜひ参加してくれ。"
	done

TrainerHouseSign2Text:
	text "ルールきせいは"
	line "ありません！道路で"
	cont "のフりーバトルと"
	cont "おなじです！"

	para "野生の戦いのごとく"
	line "何でもありだぜ！"
	done

TrainerHouseIllegibleText:
	text "<……>なになに対戦こ"
	line "うりゃくメモ<……>？"

	para "イワークがあるいた"
	line "あとみたいなもじで"
	cont "よめない<……>！"

	para "さっぱり読めや"
	line "しないな<……>"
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
