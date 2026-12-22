	object_const_def
	const ROUTE13_YOUNGSTER1
	const ROUTE13_YOUNGSTER2
	const ROUTE13_POKEFAN_M1
	const ROUTE13_POKEFAN_M2
	const ROUTE13_POKEFAN_M3

Route13_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerPokefanmAlex:
	trainer POKEFANM, ALEX, EVENT_BEAT_POKEFANM_ALEX, PokefanmAlexSeenText, PokefanmAlexBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokefanmAlexAfterBattleText
	waitbutton
	closetext
	end

TrainerPokefanmJoshua:
	trainer POKEFANM, JOSHUA, EVENT_BEAT_POKEFANM_JOSHUA, PokefanmJoshuaSeenText, PokefanmJoshuaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokefanmJoshuaAfterBattleText
	waitbutton
	closetext
	end

TrainerBirdKeeperPerry:
	trainer BIRD_KEEPER, PERRY, EVENT_BEAT_BIRD_KEEPER_PERRY, BirdKeeperPerrySeenText, BirdKeeperPerryBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperPerryAfterBattleText
	waitbutton
	closetext
	end

TrainerBirdKeeperBret:
	trainer BIRD_KEEPER, BRET, EVENT_BEAT_BIRD_KEEPER_BRET, BirdKeeperBretSeenText, BirdKeeperBretBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperBretAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerKenny:
	trainer HIKER, KENNY, EVENT_BEAT_HIKER_KENNY, HikerKennySeenText, HikerKennyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerKennyAfterBattleText
	waitbutton
	closetext
	end

Route13TrainerTips:
	jumptext Route13TrainerTipsText

Route13Sign:
	jumptext Route13SignText

Route13DirectionsSign:
	jumptext Route13DirectionsSignText

Route13HiddenCalcium:
	hiddenitem CALCIUM, EVENT_ROUTE_13_HIDDEN_CALCIUM

PokefanmAlexSeenText:
	text "わがはいのいげん"
	line "たっぷりの<POKEMON>"
	cont "たちにひれふすが"
	cont "よい！"
	done

PokefanmAlexBeatenText:
	text "むっむねん<……>"
	done

PokefanmAlexAfterBattleText:
	text "おとことしてうまれ"
	line "たからにはおうさま"
	cont "にな<TM>みたいだろ"
	done

PokefanmJoshuaSeenText:
	text "うふふふふっ！"
	line "ピカチュウたちと"
	cont "勝負しない？"
	done

PokefanmJoshuaBeatenText:
	text "ピッピカチュウ"
	line "がっ！"
	done

PokefanmJoshuaAfterBattleText:
	text "キミはたくさん"
	line "<POKEMON>を持<TM>"
	cont "いるみたいだけど"
	cont "やっぱりピカチュウ"
	cont "が最高！"
	done

BirdKeeperPerrySeenText:
	text "すばやいうごきが"
	line "とり<POKEMON>のと"
	cont "くちょうさ！"
	done

BirdKeeperPerryBeatenText:
	text "素早さで負けて"
	line "いる！？このオレ"
	cont "がっ！？"
	done

BirdKeeperPerryAfterBattleText:
	text "すばらしくきたえ"
	line "られてるねキミの"
	cont "<POKEMON>たちは！"
	done

BirdKeeperBretSeenText:
	text "みろよボクの"
	line "<POKEMON>！"
	cont "素晴らしいいろと"
	cont "ツヤだろう！"
	done

BirdKeeperBretBeatenText:
	text "くそーっ！かなわな"
	line "いのかっ！"
	done

BirdKeeperBretAfterBattleText:
	text "ていれをしてキレイ"
	line "にすると<POKEMON>も"
	cont "よろこぶよね！"
	done

HikerKennySeenText:
	text "イワヤマトンネルへ"
	line "いこうかなイワーク"
	cont "をつかまえにね！"
	done

HikerKennyBeatenText:
	text "負けたっ！"
	done

HikerKennyAfterBattleText:
	text "自然のちけい<TM>"
	line "いつもおなじみたい"
	cont "だけど"
	done

Route13TrainerTipsText:
	text "<……>おとくなけいじ"
	line "ばん！"

	para "そこそこ！くいをは"
	line "さんで左がわ"
	done

Route13SignText:
	text "<KOKO_WA>13ばん道路き"
	line "た<……>サイレンズブ"
	cont "りッジ"

	para "きた ちんもくのは"
	line "し"
	done

Route13DirectionsSignText:
	text "きた<……>"
	line "シオンタウン"
	cont "にし<……>"
	cont "セキチクシティ"
	done

Route13_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events

	def_bg_events
	bg_event 29, 13, BGEVENT_READ, Route13TrainerTips
	bg_event 41, 11, BGEVENT_READ, Route13Sign
	bg_event 17, 13, BGEVENT_READ, Route13DirectionsSign
	bg_event 30, 13, BGEVENT_ITEM, Route13HiddenCalcium

	def_object_events
	object_event 42,  6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerBirdKeeperPerry, -1
	object_event 43,  6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerBirdKeeperBret, -1
	object_event 32,  8, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerPokefanmJoshua, -1
	object_event 14, 10, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 4, TrainerHikerKenny, -1
	object_event 25,  6, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 4, TrainerPokefanmAlex, -1
