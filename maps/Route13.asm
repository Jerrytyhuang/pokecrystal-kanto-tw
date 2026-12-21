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
	text "わがはいの いげん たっぷりの"
	line "ポケモンたちに ひれふすが よい！"
	done

PokefanmAlexBeatenText:
	text "むっ むねん <……>"
	done

PokefanmAlexAfterBattleText:
	text "おとこ として うまれたからには"
	line "おうさまに なってみたいだろ"
	done

PokefanmJoshuaSeenText:
	text "うふふふふっ！"
	line "ピカチュウたちと しょうぶ しない？"
	done

PokefanmJoshuaBeatenText:
	text "ピッ ピカチュウがっ！"
	done

PokefanmJoshuaAfterBattleText:
	text "キミは たくさん ポケモンを"
	line "もっている みたいだけど"
	cont "やっぱり ピカチュウが さいこう！"
	done

BirdKeeperPerrySeenText:
	text "すばやい うごきが"
	line "とりポケモンの とくちょうさ！"
	done

BirdKeeperPerryBeatenText:
	text "すばやさで まけている！？"
	line "この オレがっ！？"
	done

BirdKeeperPerryAfterBattleText:
	text "すばらしく きたえられてるね"
	line "キミの ポケモンたちは！"
	done

BirdKeeperBretSeenText:
	text "みろよ ボクの ポケモン！"
	line "すばらしい いろと ツヤだろう！"
	done

BirdKeeperBretBeatenText:
	text "くそーっ！"
	line "かなわないのかっ！"
	done

BirdKeeperBretAfterBattleText:
	text "ていれをして キレイに すると"
	line "ポケモンも よろこぶよね！"
	done

HikerKennySeenText:
	text "イワヤマトンネルへ いこう かな"
	line "イワークを つかまえにね！"
	done

HikerKennyBeatenText:
	text "まけたっ！"
	done

HikerKennyAfterBattleText:
	text "しぜんの ちけい って いつも"
	line "おなじ みたいだけど"

	para "じつは すこしずつ"
	line "かたちが かわってるんだよ"
	done

Route13TrainerTipsText:
	text "<……> おとくな けいじばん！"

	para "そこ そこ！"
	line "くいを はさんで ひだり がわ"
	done

Route13SignText:
	text "ここは １３ばん どうろ"
	line "きた <……> サイレンズ ブりッジ"
	done

Route13DirectionsSignText:
	text "きた <……> シオンタウン"
	line "にし <……> セキチクシティ"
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
