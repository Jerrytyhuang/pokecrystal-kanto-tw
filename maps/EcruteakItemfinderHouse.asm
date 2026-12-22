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
	text "ほう！<POKEMON>と"
	line "いっしょに探検の"
	cont "たびをし<WATASHI>のか"

	para "探検といえば"
	line "宝探し！そう思う"
	cont "だろ？"

	para "そう思うだろ？"
	done

EcruteakItemfinderTrueSpiritText:
	text "おお！おと"
	line "このロマンが"
	cont "わか<TM>るな"

	para "きにい<KOUGEKI>！これを"
	line "持<TM>いきな！"
	done

ItemfinderExplanationText:
	text "みえなくても"
	line "あちこちに道具が"
	cont "おち<WATASHI>"

	para "ダウジングマシンを"
	line "使うときみの近くに"
	cont "道具がおち<WATASHI>か"
	cont "どうかしらべること"
	cont "ができる"

	para "ただしどこにおち"
	line "<WATASHI>かまではわか"
	cont "らないから自分で"
	cont "さがせよ"

	para "そうだ！エンジュの"
	line "やけたとうにも"
	cont "たからがあるという"
	cont "ウワサだな"
	done

EcruteakItemfinderToEachHisOwnText:
	text "<……>そうかまあ"
	line "人それぞれだ"
	done

EcruteakHistoryBookText:
	text "エンジュのれき"
	line "し<……>"

	para "よんでみますか？"
	done

EcruteakTwoTowersText:
	text "エンジュには2つの"
	line "とうがありそれぞれ"
	cont "<POKEMON>がまいおり"
	cont "る場所でした"

	para "ですがとうがもえて"
	line "いらい<POKEMON>をみ"
	cont "かけなくな<KOUGEKI><……>"
	cont "そうつたえられて"
	cont "います"

	para "つづきをよみ"
	line "ますか？"

	para "それ以来 2ひきの"
	line "<POKEMON>は姿を"
	cont "見せなくな<KOUGEKI><……>"

	para "続きを読むかい？"
	done

EcruteakThreeMonText:
	text "またエンジュには"
	line "まちのまわりをか"
	cont "けめぐる<POKEMON>"
	cont "たちがいました"

	para "それぞれかみなりほ"
	line "のお水のうまれかわ"
	cont "りといわれてました"

	para "ですが自分たちの"
	line "つよすぎる力をも"
	cont "てあましあちこちの"
	cont "草むらをかぜの"
	cont "ようにかけぬけてい"
	cont "た<……>そうつたえら"
	cont "れています"

	para "そして3ひきは"
	line "風のように遠くの"
	cont "草原へ走り去<KOUGEKI>。"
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
