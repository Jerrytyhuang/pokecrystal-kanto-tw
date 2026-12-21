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
	text "けだかいポケモンの"
	line "まえにひざまずけ！"
	done

PokefanmAlexBeatenText:
	text "おうけをわらうのか！"
	done

PokefanmAlexAfterBattleText:
	text "いつかおうさまに"
	line "なりたいとおもわない？"
	done

PokefanmJoshuaSeenText:
	text "うふふ！かわいい"
	line "ピカチュウぐんだんと？"
	done

PokefanmJoshuaBeatenText:
	text "ピ、ピカチュウ！"
	done

PokefanmJoshuaAfterBattleText:
	text "いろいろもってるけど"
	line "ピカチュウがいちばん！"
	done

BirdKeeperPerrySeenText:
	text "すばやさはとりポケモン"
	line "のいちばんのとくちょう"
	done

BirdKeeperPerryBeatenText:
	text "スピードでまけた……"
	done

BirdKeeperPerryAfterBattleText:
	text "きみのポケモン"
	line "よくそだってるね。"
	done

BirdKeeperBretSeenText:
	text "ぼくのポケモンみてよ！"
	line "このつやとはねをさ。"
	done

BirdKeeperBretBeatenText:
	text "くそっ！まだたりない！"
	done

BirdKeeperBretAfterBattleText:
	text "ていれをしてあげると"
	line "ポケモンはよろこぶよ。"
	done

HikerKennySeenText:
	text "イワヤマトンネルで"
	line "イワークをつかまえるぞ"
	done

HikerKennyBeatenText:
	text "まけちゃった……"
	done

HikerKennyAfterBattleText:
	text "ちけいはかわらないよう"
	line "にみえてすこしずつ"
	cont "かわっていくのさ。"
	done

Route13TrainerTipsText:
	text "おとくなじょうほう"

	para "ほら！このはしらの"
	line "ひだりがわをみて！"
	done

Route13SignText:
	text "13ばんどうろ"

	para "きた ちんもくのはし"
	done

Route13DirectionsSignText:
	text "きた シオンタウン"
	line "にし セキチクシティ"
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
