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
	text "在我高貴的寶可夢"
	line "面前臣服吧！"
	done

PokefanmAlexBeatenText:
	text "竟、竟敢嘲笑王室！"
	done

PokefanmAlexAfterBattleText:
	text "誰不想有朝一日"
	line "成為國王呢？"
	done

PokefanmJoshuaSeenText:
	text "嘻嘻！要跟我可愛的"
	line "皮卡丘軍團對戰嗎？"
	done

PokefanmJoshuaBeatenText:
	text "皮、皮卡丘！"
	done

PokefanmJoshuaAfterBattleText:
	text "你好像有好多寶可夢"
	line "但皮卡丘還是最棒！"
	done

BirdKeeperPerrySeenText:
	text "敏捷是鳥寶可夢"
	line "最重要的特色。"
	done

BirdKeeperPerryBeatenText:
	text "你用速度贏了我…"
	done

BirdKeeperPerryAfterBattleText:
	text "你的寶可夢訓練得"
	line "非常出色呢。"
	done

BirdKeeperBretSeenText:
	text "快看我的寶可夢！"
	line "瞧這色澤和羽毛。"
	done

BirdKeeperBretBeatenText:
	text "可惡！還不夠強！"
	done

BirdKeeperBretAfterBattleText:
	text "替寶可夢整理儀容，"
	line "牠們會很開心喔。"
	done

HikerKennySeenText:
	text "我該去岩山隧道"
	line "抓一隻大岩蛇了。"
	done

HikerKennyBeatenText:
	text "我輸了…"
	done

HikerKennyAfterBattleText:
	text "地形看似一成不變，"
	line "但其實正一點一點地"
	cont "悄悄改變。"
	done

Route13TrainerTipsText:
	text "訓練家秘訣"

	para "看！就在這柱子"
	line "的左邊！"
	done

Route13SignText:
	text "１３號道路"

	para "北通沉默之橋"
	done

Route13DirectionsSignText:
	text "北往紫苑鎮"
	line "西往淺紅市"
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
