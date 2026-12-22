	object_const_def
	const ECRUTEAKCITY_GRAMPS1
	const ECRUTEAKCITY_GRAMPS2
	const ECRUTEAKCITY_LASS1
	const ECRUTEAKCITY_LASS2
	const ECRUTEAKCITY_FISHER
	const ECRUTEAKCITY_YOUNGSTER
	const ECRUTEAKCITY_GRAMPS3

EcruteakCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, EcruteakCityFlypointCallback

EcruteakCityFlypointCallback:
	setflag ENGINE_FLYPOINT_ECRUTEAK
	endcallback

EcruteakCityGramps1Script:
	jumptextfaceplayer EcruteakCityGramps1Text

EcruteakCityGramps2Script:
	jumptextfaceplayer EcruteakCityGramps2Text

EcruteakCityGramps3Script:
	jumptextfaceplayer EcruteakCityGramps3Text

EcruteakCityLass1Script:
	jumptextfaceplayer EcruteakCityLass1Text

EcruteakCityLass2Script:
	faceplayer
	opentext
	checkevent EVENT_RELEASED_THE_BEASTS
	iftrue .ReleasedBeasts
	writetext EcruteakCityLass2Text
	waitbutton
	closetext
	end

.ReleasedBeasts:
	writetext EcruteakCityLass2Text_ReleasedBeasts
	waitbutton
	closetext
	end

EcruteakCityFisherScript:
	faceplayer
	opentext
	checkevent EVENT_JASMINE_RETURNED_TO_GYM
	iftrue .JasmineReturned
	writetext EcruteakCityFisherText
	waitbutton
	closetext
	end

.JasmineReturned:
	writetext EcruteakCityFisherText_JasmineReturned
	waitbutton
	closetext
	end

EcruteakCityYoungsterScript:
	jumptextfaceplayer EcruteakCityYoungsterText

EcruteakCitySign:
	jumptext EcruteakCitySignText

TinTowerSign:
	jumptext TinTowerSignText

EcruteakGymSign:
	jumptext EcruteakGymSignText

EcruteakDanceTheaterSign:
	jumptext EcruteakDanceTheaterSignText

BurnedTowerSign:
	jumptext BurnedTowerSignText

EcruteakCityPokecenterSign:
	jumpstd PokecenterSignScript

EcruteakCityMartSign:
	jumpstd MartSignScript

EcruteakCityHiddenHyperPotion:
	hiddenitem HYPER_POTION, EVENT_ECRUTEAK_CITY_HIDDEN_HYPER_POTION

UnusedMissingDaughterText: ; unreferenced
	text "どうしようどう"
	line "しよう"

	para "むすめがいなく"
	line "な<KOUGEKI>。"

	para "まさか…やけたとう"
	line "へい<TM>ないよな？"

	para "あそこにはちか"
	line "づくなとい<TM>おい"
	cont "たのに…"

	para "人がきえた<TM>うわ"
	line "さがあるんだ…"

	para "どうすればいい"
	line "んだ？"
	done

EcruteakCityGramps1Text:
	text "エンジュには昔ふた"
	line "つのとうがあ<KOUGEKI>："

	para "東と西に1ぽんずつ"
	line "た<TM>た。"
	done

EcruteakCityGramps2Text:
	text "おやぼうや。まいこ"
	line "さんのまねしておど"
	cont "れるように？"

	para "おどりばへいくとへ"
	line "んなおじいさんが"

	para "いいものをくれ"
	line "る<TM>うわさだよ。"
	done

EcruteakCityLass1Text:
	text "これからおどりばで"
	line "練習なの。いっしょ"
	cont "にくる？"
	done

EcruteakCityLass2Text:
	text "昔ここにあ<KOUGEKI>と"
	line "うのことだけど…"

	para "おばあちゃんのは"
	line "なしでもっとたか"
	cont "か<KOUGEKI>そうよ"
	done

EcruteakCityLass2Text_ReleasedBeasts:
	text "3びきの大きな"
	line "<POKEMON>がべつべ"
	cont "つのほうこうへは"
	cont "知<KOUGEKI>ぞ。"

	para "なにものだ<KOUGEKI>"
	line "んだ？"
	done

EcruteakCityFisherText:
	text "アサギのとうだいの"
	line "うわさをきいたよ。"

	para "あかりをてらす"
	line "<POKEMON>がびょうき"
	cont "で大変らしいな。"
	done

EcruteakCityFisherText_JasmineReturned:
	text "アサギのとうだ"
	line "いの<POKEMON>が"
	cont "なお<KOUGEKI>ぞ。"

	para "また船が安心して"
	line "夜もすすめるな。"
	done

EcruteakCityYoungsterText:
	text "いかりのみずうみで"
	line "<POKEMON>があばれ"
	cont "てる。"

	para "見てみたいなあ。"
	done

EcruteakCityGramps3Text:
	text "遠い昔…"

	para "このとうがかじでも"
	line "えてなもない3びき"

	para "の<POKEMON>が"
	line "しんだ。"

	para "そこへにじいろの"
	line "<POKEMON>がおり"
	cont "てきて"

	para "いきかえらせた…"

	para "エンジュジムの"
	line "リーダーにつたわる"
	cont "伝説だ。"

	para "わしか？"

	para "わしも昔は"
	line "<TRAINER>じゃ。"
	cont "ホホホ"
	done

EcruteakCitySignText:
	text "エンジュシティれき"
	line "しのあるまち"

	para "かこと今がで"
	line "あうまち"
	done

TinTowerSignText:
	text "スズのとう"

	para "伝説の<POKEMON>が"
	line "すむといわれる。"
	done

EcruteakGymSignText:
	text "エンジュシティポケ"
	line "モンジムリーダー："
	cont "マツバ"

	para "せんりがんをもつ"
	line "修行そう"
	done

EcruteakDanceTheaterSignText:
	text "エンジュおどりば"
	done

BurnedTowerSignText:
	text "やけたとう"

	para "なぞのかじでや"
	line "けてしま<KOUGEKI>。"

	para "あぶないのでなかへ"
	line "はいらないで。"
	done

EcruteakCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 35, 26, ROUTE_42_ECRUTEAK_GATE, 1
	warp_event 35, 27, ROUTE_42_ECRUTEAK_GATE, 2
	warp_event 18, 11, ECRUTEAK_TIN_TOWER_ENTRANCE, 1
	warp_event 20,  2, WISE_TRIOS_ROOM, 1
	warp_event 20,  3, WISE_TRIOS_ROOM, 2
	warp_event 23, 27, ECRUTEAK_POKECENTER_1F, 1
	warp_event  5, 21, ECRUTEAK_LUGIA_SPEECH_HOUSE, 1
	warp_event 23, 21, DANCE_THEATER, 1
	warp_event 29, 21, ECRUTEAK_MART, 2
	warp_event  6, 27, ECRUTEAK_GYM, 1
	warp_event 13, 27, ECRUTEAK_ITEMFINDER_HOUSE, 1
	warp_event 37,  7, TIN_TOWER_1F, 1
	warp_event  5,  5, BURNED_TOWER_1F, 1
	warp_event  0, 18, ROUTE_38_ECRUTEAK_GATE, 3
	warp_event  0, 19, ROUTE_38_ECRUTEAK_GATE, 4

	def_coord_events

	def_bg_events
	bg_event 15, 21, BGEVENT_READ, EcruteakCitySign
	bg_event 38, 10, BGEVENT_READ, TinTowerSign
	bg_event  8, 28, BGEVENT_READ, EcruteakGymSign
	bg_event 21, 21, BGEVENT_READ, EcruteakDanceTheaterSign
	bg_event  2, 10, BGEVENT_READ, BurnedTowerSign
	bg_event 24, 27, BGEVENT_READ, EcruteakCityPokecenterSign
	bg_event 30, 21, BGEVENT_READ, EcruteakCityMartSign
	bg_event 23, 14, BGEVENT_ITEM, EcruteakCityHiddenHyperPotion

	def_object_events
	object_event 18, 15, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityGramps1Script, -1
	object_event 20, 21, SPRITE_GRAMPS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityGramps2Script, -1
	object_event 21, 29, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, EcruteakCityLass1Script, -1
	object_event  3,  9, SPRITE_LASS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityLass2Script, -1
	object_event  9, 22, SPRITE_FISHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, EcruteakCityFisherScript, -1
	object_event 10, 14, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EcruteakCityYoungsterScript, -1
	object_event  3,  7, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, EcruteakCityGramps3Script, EVENT_ECRUTEAK_CITY_GRAMPS
