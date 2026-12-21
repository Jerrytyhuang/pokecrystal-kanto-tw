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
	text "トレーナーハウスへ"
	line "ようこそ！トキワで"
	cont "一番人気のしせつで"
	cont "す。"

	para "トレーナーの方のみ"
	line "入場できます。"

	para "地下でうでききの相"
	line "手と"
	cont "練習試合ができます"
	cont "よ"
	cont "。"
	done

TrainerHouse1FCooltrainerMText:
	text "トキワはセキエイ高"
	line "原"
	cont "に一番近い街です。"

	para "多くのトレーナーが"
	line "高原へ行く前にここ"
	cont "を"
	cont "通るため、"
	cont "このしせつが"
	cont "建てられました。"
	done

TrainerHouse1FCooltrainerFText:
	text "地下で練習試合が"
	line "行われているのよ。"

	para "ジョウトのトレーナ"
	line "ー"
	cont "がどれほど強いか"
	cont "見てみたいわね。"
	done

TrainerHouse1FYoungsterText:
	text "いろんな場所を旅し"
	line "て"
	cont "戦わないと王者には"
	cont "なれないのかも"
	cont "しれないな。"

	para "マサラ出身の王者は"
	line "カントー中の街を"
	cont "回ったそうだよ。"
	done

TrainerHouse1FGentlemanText:
	text "ふう……バトルの"
	line "合間にちょっと"
	cont "きゅうけい中なんだ"
	cont "。"
	done

TrainerHouseSign1Text:
	text "地下のバトル場で"
	line "練習試合ができるぞ"
	cont "。"

	para "うでに自信のある者"
	line "は"
	cont "ぜひ参加してくれ。"
	done

TrainerHouseSign2Text:
	text "練習試合にルールは"
	line "一切なし。"

	para "野生の戦いのごとく"
	line "何でもありだぜ！"
	done

TrainerHouseIllegibleText:
	text "……なんだこれ？"
	line "戦術メモかな？"

	para "イワークがはった"
	line "みたいな字だな……"

	para "さっぱり読めや"
	line "しないな……"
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
