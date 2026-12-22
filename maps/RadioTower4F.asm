	object_const_def
	const RADIOTOWER4F_FISHER
	const RADIOTOWER4F_TEACHER
	const RADIOTOWER4F_GROWLITHE
	const RADIOTOWER4F_ROCKET1
	const RADIOTOWER4F_ROCKET2
	const RADIOTOWER4F_ROCKET_GIRL
	const RADIOTOWER4F_SCIENTIST

RadioTower4F_MapScripts:
	def_scene_scripts

	def_callbacks

RadioTower4FFisherScript:
	jumptextfaceplayer RadioTower4FFisherText

RadioTower4FDJMaryScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_PINK_BOW_FROM_MARY
	iftrue .GotPinkBow
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue .ClearedRockets
	writetext RadioTower4FDJMaryText
	waitbutton
	closetext
	end

.ClearedRockets:
	writetext RadioTower4FDJMaryText_ClearedRockets
	promptbutton
	verbosegiveitem PINK_BOW
	iffalse .NoRoom
	writetext RadioTower4FDJMaryText_GivePinkBow
	waitbutton
	closetext
	setevent EVENT_GOT_PINK_BOW_FROM_MARY
	end

.GotPinkBow:
	writetext RadioTower4FDJMaryText_After
	waitbutton
.NoRoom:
	closetext
	end

RadioTowerMeowth:
	opentext
	writetext RadioTowerMeowthText
	cry MEOWTH
	waitbutton
	closetext
	end

TrainerGruntM10:
	trainer GRUNTM, GRUNTM_10, EVENT_BEAT_ROCKET_GRUNTM_10, GruntM10SeenText, GruntM10BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM10AfterBattleText
	waitbutton
	closetext
	end

TrainerExecutivem2:
	trainer EXECUTIVEM, EXECUTIVEM_2, EVENT_BEAT_ROCKET_EXECUTIVEM_2, Executivem2SeenText, Executivem2BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext Executivem2AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntF4:
	trainer GRUNTF, GRUNTF_4, EVENT_BEAT_ROCKET_GRUNTF_4, GruntF4SeenText, GruntF4BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntF4AfterBattleText
	waitbutton
	closetext
	end

TrainerScientistRich:
	trainer SCIENTIST, RICH, EVENT_BEAT_SCIENTIST_RICH, ScientistRichSeenText, ScientistRichBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext ScientistRichAfterBattleText
	waitbutton
	closetext
	end

RadioTower4FProductionSign:
	jumptext RadioTower4FProductionSignText

RadioTower4FStudio2Sign:
	jumptext RadioTower4FStudio2SignText

RadioTower4FFisherText:
	text "我在遺跡那裡聽廣播"
	line "的時候，收到了一段"
	cont "奇怪的廣播訊號。"
	done

RadioTower4FDJMaryText:
	text "胡桃：為什麼？為什"
	line "麼我得遭受這種對"
	cont "待？"
	para "喵喵，救救我！"
	done

RadioTower4FDJMaryText_ClearedRockets:
	text "胡桃：喔！你是我的"
	line "小小救星！"
	para "請收下這個作為我的"
	line "謝禮好嗎？"
	done

RadioTower4FDJMaryText_GivePinkBow:
	text "胡桃：這很適合會使"
	line "用一般屬性招式的寶"
	cont "可夢喔。"
	done

RadioTower4FDJMaryText_After:
	text "胡桃：記得在「大木"
	line "博士的寶可夢講座」"
	cont "收聽我的節目喔。"
	done

RadioTowerMeowthText:
	text "喵喵：喵……"
	done

GruntM10SeenText:
	text "你打算去救局長嗎？"
	para "那是不可能的，因為"
	line "我會打倒你！"
	done

GruntM10BeatenText:
	text "不！難以置信！"
	done

GruntM10AfterBattleText:
	text "我不敢相信！我居然"
	line "被打敗了！"
	done

Executivem2SeenText:
	text "站住！我可是人稱「"
	line "火箭隊的要塞」！"
	para "休想再往前走一步！"
	done

Executivem2BeatenText:
	text "要塞陷落了！"
	done

Executivem2AfterBattleText:
	text "你贏得了我的敬意，"
	line "所以我給你一個忠"
	cont "告。"
	para "現在還不算太遲，趁"
	line "早回頭吧。"
	done

GruntF4SeenText:
	text "我覺得寶可夢可不可"
	line "愛？"
	para "等我的寶可夢打贏你"
	line "的以後，我就會覺得"
	cont "牠們很可愛了！"
	done

GruntF4BeatenText:
	text "哎呀，真是太沒用"
	line "了！"
	done

GruntF4AfterBattleText:
	text "我最愛漂亮的自己"
	line "了！誰管寶可夢啊？"
	done

ScientistRichSeenText:
	text "真是太完美了，這座"
	line "廣播塔將實現我們的"
	cont "宏大計畫。"
	done

ScientistRichBeatenText:
	text "嗯……"
	para "再完美的計畫也總會"
	line "有阻礙呢。"
	done

ScientistRichAfterBattleText:
	text "你真的以為自己阻止"
	line "得了火箭隊嗎？"
	done

RadioTower4FProductionSignText:
	text "4樓 製作部"
	done

RadioTower4FStudio2SignText:
	text "4樓 第2攝影棚"
	done

RadioTower4F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  0, RADIO_TOWER_5F, 1
	warp_event  9,  0, RADIO_TOWER_3F, 2
	warp_event 12,  0, RADIO_TOWER_5F, 2
	warp_event 17,  0, RADIO_TOWER_3F, 3

	def_coord_events

	def_bg_events
	bg_event  7,  0, BGEVENT_READ, RadioTower4FProductionSign
	bg_event 15,  0, BGEVENT_READ, RadioTower4FStudio2Sign

	def_object_events
	object_event  6,  4, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower4FFisherScript, EVENT_RADIO_TOWER_CIVILIANS_AFTER
	object_event 14,  6, SPRITE_TEACHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTower4FDJMaryScript, -1
	object_event 12,  7, SPRITE_GROWLITHE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTowerMeowth, -1
	object_event  5,  6, SPRITE_ROCKET, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM10, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 14,  1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 2, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerExecutivem2, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 12,  4, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerGruntF4, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  4,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerScientistRich, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
