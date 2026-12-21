	object_const_def
	const ECRUTEAKITEMFINDERHOUSE_COOLTRAINER_M
	const ECRUTEAKITEMFINDERHOUSE_POKEDEX

EcruteakItemfinderHouse_MapScripts:
	def_scene_scripts

	def_callbacks

EcruteakItemfinderGuy:
	faceplayer
	opentext
	checkevent EVENT_GOT_ITEMFINDER
	iftrue .itemfinder
	writetext EcruteakItemfinderAdventureText
	yesorno
	iffalse .no
	writetext EcruteakItemfinderTrueSpiritText
	promptbutton
	verbosegiveitem ITEMFINDER
	setevent EVENT_GOT_ITEMFINDER
.itemfinder:
	writetext ItemfinderExplanationText
	waitbutton
	closetext
	end

.no:
	writetext EcruteakItemfinderToEachHisOwnText
	waitbutton
	closetext
	end

EcruteakHistoryBook:
	opentext
	writetext EcruteakHistoryBookText
	yesorno
	iftrue .ReadBook
	closetext
	end

.ReadBook:
	writetext EcruteakTwoTowersText
	yesorno
	iftrue .KeepReading
	closetext
	end

.KeepReading:
	writetext EcruteakThreeMonText
	waitbutton
	closetext
	end

ItemFinderHouseRadio:
	jumpstd Radio2Script

EcruteakItemfinderAdventureText:
	text "おお ポケモンと"
	line "ぼうけん中なのかい"
	cont "？"

	para "ぼうけんといったら"
	line "宝探しは欠かせない"
	cont "よ"

	para "そう思うだろ？"
	done

EcruteakItemfinderTrueSpiritText:
	text "よし！ぼうけんの"
	line "だいご味を知ってる"
	cont "な。"

	para "気に入った！これを"
	line "きみにあげよう。"
	done

ItemfinderExplanationText:
	text "世の中には目に見え"
	line "ん"
	cont "道具がたくさん"
	cont "地面に落ちている。"

	para "ダウジングマシンな"
	line "ら"
	cont "近くの地面に道具が"
	cont "あるか調べられるぞ"
	cont "。"

	para "ただ正確な場所まで"
	line "教えてはくれないか"
	cont "ら"
	cont "自分で探してね。"

	para "そうそう"
	line "エンジュの"
	cont "焼けたとうにも道具"
	cont "が"
	cont "あるらしいよ。"
	done

EcruteakItemfinderToEachHisOwnText:
	text "ふむ……人それぞれ"
	line "しかたないね……"
	done

EcruteakHistoryBookText:
	text "「エンジュの歴史」"

	para "読んで見るかい？"
	done

EcruteakTwoTowersText:
	text "昔 エンジュには"
	line "2つのとうがあった"
	cont "。"

	para "それぞれのとうに強"
	line "い"
	cont "とりポケモンがいた"
	cont "。"

	para "だが片方のとうが"
	line "火事で焼けてしまっ"
	cont "た"

	para "それ以来 2ひきの"
	line "ポケモンは姿を"
	cont "見せなくなった……"

	para "続きを読むかい？"
	done

EcruteakThreeMonText:
	text "エンジュには街を"
	line "かけめぐる3ひきの"
	cont "ポケモンもいた。"

	para "水とかみなりとほの"
	line "おから"
	cont "生まれたと伝わる。"

	para "だが強すぎる力を"
	line "おさえきれず"
	cont "苦しんでいた。"

	para "そして3ひきは"
	line "風のように遠くの"
	cont "草原へ走り去った。"
	done

EcruteakItemfinderHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, ECRUTEAK_CITY, 11
	warp_event  4,  7, ECRUTEAK_CITY, 11

	def_coord_events

	def_bg_events
	bg_event  2,  1, BGEVENT_READ, ItemFinderHouseRadio

	def_object_events
	object_event  2,  3, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EcruteakItemfinderGuy, -1
	object_event  3,  3, SPRITE_POKEDEX, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakHistoryBook, -1
