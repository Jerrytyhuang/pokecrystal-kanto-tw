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
	text "おうけをわらうのか"
	line "！"
	done

PokefanmAlexAfterBattleText:
	text "いつかおうさまに"
	line "なりたいとおもわな"
	cont "い？"
	done

PokefanmJoshuaSeenText:
	text "うふふ！かわいい"
	line "ピカチュウぐんだん"
	cont "と？"
	done

PokefanmJoshuaBeatenText:
	text "ピ、ピカチュウ！"
	done

PokefanmJoshuaAfterBattleText:
	text "いろいろもってるけ"
	line "ど"
	cont "ピカチュウが一番！"
	done

BirdKeeperPerrySeenText:
	text "すばやさはとりポケ"
	line "モン"
	cont "の一番のとくちょう"
	done

BirdKeeperPerryBeatenText:
	text "スピードでまけた…"
	line "…"
	done

BirdKeeperPerryAfterBattleText:
	text "きみのポケモン"
	line "よくそだってるね。"
	done

BirdKeeperBretSeenText:
	text "ぼくのポケモンみて"
	line "よ！"
	cont "このつやとはねをさ"
	cont "。"
	done

BirdKeeperBretBeatenText:
	text "くそっ！まだたりな"
	line "い！"
	done

BirdKeeperBretAfterBattleText:
	text "ていれをしてあげる"
	line "と"
	cont "ポケモンはよろこぶ"
	cont "よ。"
	done

HikerKennySeenText:
	text "イワヤマトンネルで"
	line "イワークをつかまえ"
	cont "るぞ"
	done

HikerKennyBeatenText:
	text "まけちゃった……"
	done

HikerKennyAfterBattleText:
	text "ちけいはかわらない"
	line "よう"
	cont "にみえてすこしずつ"
	cont "かわっていくのさ。"
	done

Route13TrainerTipsText:
	text "おとくなじょうほう"

	para "ほら！このはしらの"
	line "ひだりがわをみて！"
	done

Route13SignText:
	text "13ばん道路"

	para "きた ちんもくのは"
	line "し"
	done

Route13DirectionsSignText:
	text "きた シオンタウン"
	line "にし セキチクシテ"
	cont "ィ"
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
