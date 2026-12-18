	object_const_def
	const WISETRIOSROOM_SAGE1
	const WISETRIOSROOM_SAGE2
	const WISETRIOSROOM_SAGE3
	const WISETRIOSROOM_SAGE4
	const WISETRIOSROOM_SAGE5
	const WISETRIOSROOM_SAGE6

WiseTriosRoom_MapScripts:
	def_scene_scripts
	scene_script WiseTriosRoomNoop1Scene, SCENE_WISETRIOSROOM_SAGE_BLOCKS
	scene_script WiseTriosRoomNoop2Scene, SCENE_WISETRIOSROOM_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, WiseTriosRoomWiseTrioCallback

WiseTriosRoomNoop1Scene:
	end

WiseTriosRoomNoop2Scene:
	end

WiseTriosRoomWiseTrioCallback:
	checkevent EVENT_FOUGHT_SUICUNE
	iftrue .NoWiseTrio
	checkevent EVENT_KOJI_ALLOWS_YOU_PASSAGE_TO_TIN_TOWER
	iftrue .WiseTrio2
	checkitem CLEAR_BELL
	iftrue .WiseTrio2
	clearevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	setevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
	endcallback

.WiseTrio2:
	setevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	clearevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
	endcallback

.NoWiseTrio:
	setevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	setevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
	endcallback

WiseTriosRoomSage1Script:
	jumptextfaceplayer WiseTriosRoomSage1Text

WiseTriosRoomSage2Script:
	jumptextfaceplayer WiseTriosRoomSage2Text

WiseTriosRoomSage3Script:
	jumptextfaceplayer WiseTriosRoomSage3Text

WiseTriosRoom_CannotEnterTinTowerScript:
	turnobject WISETRIOSROOM_SAGE3, UP
	turnobject PLAYER, DOWN
	showemote EMOTE_SHOCK, WISETRIOSROOM_SAGE3, 20
	follow PLAYER, WISETRIOSROOM_SAGE3
	applymovement PLAYER, WiseTriosRoomSageBlocksPlayerMovement
	stopfollow
	turnobject PLAYER, RIGHT
	opentext
	writetext WiseTriosRoomSage3BlocksExitText
	waitbutton
	closetext
	applymovement WISETRIOSROOM_SAGE3, WiseTriosRoomSageReturnsMovement
	turnobject WISETRIOSROOM_SAGE3, LEFT
	end

TrainerSageGaku:
	trainer SAGE, GAKU, EVENT_BEAT_SAGE_GAKU, SageGakuSeenText, SageGakuBeatenText, 0, .Script

.Script:
	opentext
	writetext SageGakuAfterBattleText
	waitbutton
	closetext
	end

TrainerSageMasa:
	trainer SAGE, MASA, EVENT_BEAT_SAGE_MASA, SageMasaSeenText, SageMasaBeatenText, 0, .Script

.Script:
	opentext
	writetext SageMasaAfterBattleText
	waitbutton
	closetext
	end

TrainerSageKoji:
	trainer SAGE, KOJI, EVENT_BEAT_SAGE_KOJI, SageKojiSeenText, SageKojiBeatenText, 0, .Script

.Script:
	checkevent EVENT_KOJI_ALLOWS_YOU_PASSAGE_TO_TIN_TOWER
	iftrue .KojiAllowsPassage
	pause 10
	showemote EMOTE_SHOCK, WISETRIOSROOM_SAGE6, 20
	opentext
	writetext SageKojiAfterBattleQuestionText
	promptbutton
	writetext SageKojiAfterBattleSpeechText
	waitbutton
	closetext
	applymovement WISETRIOSROOM_SAGE6, WiseTriosRoomSageAllowsPassageMovement
	turnobject WISETRIOSROOM_SAGE6, UP
	setevent EVENT_KOJI_ALLOWS_YOU_PASSAGE_TO_TIN_TOWER
	setscene SCENE_WISETRIOSROOM_NOOP
	end

.KojiAllowsPassage:
	opentext
	writetext SageKojiAfterBattleFinalText
	waitbutton
	closetext
	end

WiseTriosRoomSageBlocksPlayerMovement:
	step LEFT
	step LEFT
	step_end

WiseTriosRoomSageReturnsMovement:
	step RIGHT
	step DOWN
	step_end

WiseTriosRoomSageAllowsPassageMovement:
	step RIGHT
	step DOWN
	step_end

WiseTriosRoomSage1Text:
	text "令人驚嘆…"

	para "水君、炎帝和雷公"
	line "竟從沉睡中甦醒了…"

	para "傳說要成真了嗎？"
	done

WiseTriosRoomSage2Text:
	text "我們平常在燒焦塔"
	line "修行，但從沒聽說過"
	cont "那裡有出現洞。"

	para "一定是有人故意"
	line "弄出來的。"
	done

WiseTriosRoomSage3BlocksExitText:
	text "擁有圓朱道館"
	line "徽章的人可以進入"
	cont "鈴鐺塔。"

	para "不過，既然水君、"
	line "雷公和炎帝已經"
	cont "甦醒，請不要進去！"
	done

WiseTriosRoomSage3Text:
	text "我們三賢者"
	line "是傳說寶可夢的"
	cont "守護者。"
	done

SageGakuSeenText:
	text "傳說當能觸動"
	line "寶可夢心靈的訓練家"
	cont "出現時，"

	para "會有寶可夢現身"
	line "在鈴鐺塔考驗他。"

	para "傳說成真了！"

	para "傳說的寶可夢水君"
	line "已經降臨了！"

	para "我們三賢者將測試"
	line "你是否有資格進入！"
	done

SageGakuBeatenText:
	text "比我們想的還強？"
	line "或許吧…"
	done

SageGakuAfterBattleText:
	text "啊，說看到睡著的"
	line "水君、炎帝和雷公的"
	cont "人就是你嗎？"

	para "真令人難以置信！"

	para "傳說牠們在沉睡時"
	line "是不可能被看到的…"
	done

SageMasaSeenText:
	text "你能被託付"
	line "真相嗎？"

	para "我必須確認"
	line "你的資格。"
	done

SageMasaBeatenText:
	text "…我就告訴你"
	line "真相吧…"
	done

SageMasaAfterBattleText:
	text "過去，這裡有兩座"
	line "九層高塔。"

	para "據說能喚醒寶可夢的"
	line "鐘之塔，"

	para "以及據說讓寶可夢"
	line "棲息的鈴鐺塔。"

	para "從塔頂看出去的景色"
	line "一定非常壯麗吧。"

	para "當時有一隻巨大的"
	line "銀色寶可夢棲息在"
	cont "鐘之塔頂端。"

	para "然而…"

	para "約一百五十年前，"
	line "一道閃電擊中了"
	cont "其中一座塔。"

	para "熊熊烈火燃燒了"
	line "整整三天。"

	para "最後一場突如其來的"
	line "大雨才熄滅了火勢。"

	para "那就是燒焦塔的"
	line "由來。"
	done

SageKojiSeenText:
	text "讓我見識一下"
	line "你的力量吧！"
	done

SageKojiBeatenText:
	text "太強了！"
	line "為什麼？"
	done

SageKojiAfterBattleQuestionText:
	text "你…就是傳說寶可夢"
	line "等待的訓練家嗎？"
	done

SageKojiAfterBattleSpeechText:
	text "我明白了…"

	para "我們三賢者肩負著"
	line "守護傳說寶可夢的"
	cont "責任。"

	para "只有擁有真正力量與"
	line "真誠心靈的人，"
	cont "我們才會放行。"

	para "請往前走，"
	line "進入鈴鐺塔吧。"

	para "水君會在那裡"
	line "考驗你的。"
	done

SageKojiAfterBattleFinalText:
	text "請往前走吧。"

	para "水君會在那裡"
	line "考驗你的。"
	done

WiseTriosRoom_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  4, ECRUTEAK_CITY, 4
	warp_event  7,  5, ECRUTEAK_CITY, 5
	warp_event  1,  4, ECRUTEAK_TIN_TOWER_ENTRANCE, 5

	def_coord_events
	coord_event  7,  4, SCENE_WISETRIOSROOM_SAGE_BLOCKS, WiseTriosRoom_CannotEnterTinTowerScript

	def_bg_events

	def_object_events
	object_event  6,  2, SPRITE_SAGE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WiseTriosRoomSage1Script, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	object_event  6,  7, SPRITE_SAGE, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WiseTriosRoomSage2Script, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	object_event  7,  5, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, WiseTriosRoomSage3Script, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_1
	object_event  4,  2, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerSageGaku, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
	object_event  4,  6, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerSageMasa, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
	object_event  6,  4, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerSageKoji, EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
