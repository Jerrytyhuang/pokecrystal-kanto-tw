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
	line "ぼうけんちゅうなのかい？"

	para "ぼうけんといったら"
	line "たからさがしはかかせないよ"

	para "そうおもうだろ？"
	done

EcruteakItemfinderTrueSpiritText:
	text "よし！ぼうけんの"
	line "だいごみをしってるな。"

	para "きにはいった！これを"
	line "きみにあげよう。"
	done

ItemfinderExplanationText:
	text "よのなかにはめにみえん"
	line "どうぐがたくさん"
	cont "じめんにおちている。"

	para "ダウジングマシンなら"
	line "ちかくのじめんにどうぐが"
	cont "あるかしらべられるぞ。"

	para "ただせいかくなばしょまで"
	line "おしえてはくれないから"
	cont "じぶんでさがしてね。"

	para "そうそう エンジュの"
	line "やけたとうにもどうぐが"
	cont "あるらしいよ。"
	done

EcruteakItemfinderToEachHisOwnText:
	text "ふむ……ひとそれぞれ"
	line "しかたないね……"
	done

EcruteakHistoryBookText:
	text "「エンジュのれきし」"

	para "よんでみるかい？"
	done

EcruteakTwoTowersText:
	text "むかし エンジュには"
	line "2つのとうがあった。"

	para "それぞれのとうにつよい"
	line "とりポケモンがいた。"

	para "だがかたほうのとうが"
	line "かじでやけてしまった"

	para "それいらい 2ひきの"
	line "ポケモンはすがたを"
	cont "みせなくなった……"

	para "つづきをよむかい？"
	done

EcruteakThreeMonText:
	text "エンジュにはまちを"
	line "かけめぐる3ひきの"
	cont "ポケモンもいた。"

	para "みずとかみなりとほのおから"
	line "うまれたとつたわる。"

	para "だがつよすぎるちからを"
	line "おさえきれず"
	cont "くるしんでいた。"

	para "そして3ひきは"
	line "かぜのようにとおくの"
	cont "くさはらへはしりさった。"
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
