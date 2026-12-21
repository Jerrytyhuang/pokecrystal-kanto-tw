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
	text "どうしよう、どうしよう"

	para "むすめがいなくなった。"

	para "まさか… やけたとうへ"
	line "いって ないよな？"

	para "あそこにはちかづくなと"
	line "いって おいたのに…"

	para "ひとが きえたって"
	line "うわさが あるんだ…"

	para "どうすれば いいんだ？"
	done

EcruteakCityGramps1Text:
	text "エンジュには むかし"
	line "ふたつのとうがあった："

	para "ひがしと にしに"
	line "1ぽんずつ たってた。"
	done

EcruteakCityGramps2Text:
	text "おや、ぼうや。"
	line "まいこさんの まねして"
	cont "おどれる ように？"

	para "おどりばへ いくと"
	line "へんな おじいさんが"

	para "いいものを くれるって"
	line "うわさ だよ。"
	done

EcruteakCityLass1Text:
	text "これから おどりばで"
	line "れんしゅう なの。"
	cont "いっしょに くる？"
	done

EcruteakCityLass2Text:
	text "むかし ここに あった"
	line "とうの ことだけど…"

	para "おばあちゃんのはなしで"
	line "もっとたかかったそうよ"
	done

EcruteakCityLass2Text_ReleasedBeasts:
	text "3びきの おおきな"
	line "ポケモンが べつべつの"
	cont "ほうこうへはしったぞ。"

	para "なにもの だったんだ？"
	done

EcruteakCityFisherText:
	text "アサギの とうだいの"
	line "うわさを きいたよ。"

	para "あかりを てらす"
	line "ポケモンが びょうきで"
	cont "たいへん らしいな。"
	done

EcruteakCityFisherText_JasmineReturned:
	text "アサギの とうだいの"
	line "ポケモンがなおったぞ。"

	para "また ふねが あんしんし"
	line "て よるも すすめるな。"
	done

EcruteakCityYoungsterText:
	text "いかりのみずうみで"
	line "ポケモンがあばれてる。"

	para "みて みたいなあ。"
	done

EcruteakCityGramps3Text:
	text "とおい むかし…"

	para "この とうが かじで"
	line "もえて、なもない 3びき"

	para "のポケモンが 死んだ。"

	para "そこへ にじいろの"
	line "ポケモンが おりてきて"

	para "いきかえらせた…"

	para "エンジュジムの"
	line "リーダーに つたわる"
	cont "でんせつ だ。"

	para "わしか？"

	para "わしも むかしは"
	line "トレーナーじゃ。ホホホ"
	done

EcruteakCitySignText:
	text "エンジュシティ"
	line "れきしの ある まち"

	para "かこと いまが"
	line "であう まち"
	done

TinTowerSignText:
	text "スズのとう"

	para "でんせつの ポケモンが"
	line "すむと いわれる。"
	done

EcruteakGymSignText:
	text "エンジュシティ"
	line "ポケモンジム"
	cont "リーダー：マツバ"

	para "せんりがんを もつ"
	line "しゅぎょうそう"
	done

EcruteakDanceTheaterSignText:
	text "エンジュ おどりば"
	done

BurnedTowerSignText:
	text "やけたとう"

	para "なぞの かじで"
	line "やけて しまった。"

	para "あぶない ので"
	line "なかへ はいらないで。"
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
