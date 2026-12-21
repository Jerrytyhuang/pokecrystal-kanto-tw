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
	text "ほう！ ポケモンと いっしょに"
	line "たんけんの たびを しているのか"

	para "たんけんと いえば たからさがし！"
	line "そう おもうだろ？"
	done

EcruteakItemfinderTrueSpiritText:
	text "おお！"
	line "おとこの ロマンが わかってるな"

	para "きにいった！"
	line "これを もっていきな！"
	done

ItemfinderExplanationText:
	text "みえなくても あちこちに"
	line "どうぐが おちている"

	para "ダウジングマシンを つかうと"
	line "きみの ちかくに"
	cont "どうぐが おちているか どうか"
	cont "しらべることが できる"

	para "ただし どこに おちているかまでは"
	line "わからないから じぶんで さがせよ"

	para "そうだ！"
	line "エンジュの やけた とう にも"
	cont "たからが あるという ウワサだな"
	done

EcruteakItemfinderToEachHisOwnText:
	text "<……> そうか"
	line "まあ ひと それぞれだ"
	done

EcruteakHistoryBookText:
	text "エンジュの れきし<……>"

	para "よんでみますか？"
	done

EcruteakTwoTowersText:
	text "エンジュには ２つの とうが あり"
	line "それぞれ ポケモンが"
	cont "まいおりる ばしょ でした"

	para "ですが とうが もえていらい"
	line "ポケモンを みかけなくなった<……>"
	cont "そう つたえられています"

	para "つづきを よみますか？"
	done

EcruteakThreeMonText:
	text "また エンジュには"
	line "まちの まわりを かけめぐる"
	cont "ポケモンたちが いました"

	para "それぞれ"
	line "かみなり ほのお みず の"
	cont "うまれかわり と いわれてました"

	para "ですが じぶんたちの"
	line "つよすぎる ちからを もてあまし"
	cont "あちこちの くさむらを"
	cont "かぜのように かけぬけていた<……>"
	cont "そう つたえられています"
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
