	object_const_def
	const ROUTE3_FISHER1
	const ROUTE3_YOUNGSTER1
	const ROUTE3_YOUNGSTER2
	const ROUTE3_FISHER2

Route3_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerFirebreatherOtis:
	trainer FIREBREATHER, OTIS, EVENT_BEAT_FIREBREATHER_OTIS, FirebreatherOtisSeenText, FirebreatherOtisBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FirebreatherOtisAfterBattleText
	waitbutton
	closetext
	end

TrainerYoungsterWarren:
	trainer YOUNGSTER, WARREN, EVENT_BEAT_YOUNGSTER_WARREN, YoungsterWarrenSeenText, YoungsterWarrenBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext YoungsterWarrenAfterBattleText
	waitbutton
	closetext
	end

TrainerYoungsterJimmy:
	trainer YOUNGSTER, JIMMY, EVENT_BEAT_YOUNGSTER_JIMMY, YoungsterJimmySeenText, YoungsterJimmyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext YoungsterJimmyAfterBattleText
	waitbutton
	closetext
	end

TrainerFirebreatherBurt:
	trainer FIREBREATHER, BURT, EVENT_BEAT_FIREBREATHER_BURT, FirebreatherBurtSeenText, FirebreatherBurtBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FirebreatherBurtAfterBattleText
	waitbutton
	closetext
	end

Route3MtMoonSquareSign:
	jumptext Route3MtMoonSquareSignText

FirebreatherOtisSeenText:
	text "啊！天氣還是"
	line "一樣好呢。"
	done

FirebreatherOtisBeatenText:
	text "明明是大晴天，"
	line "我卻全身濕透……"
	done

FirebreatherOtisAfterBattleText:
	text "下雨的時候，"
	line "很難點得著"
	cont "火……"
	done

YoungsterWarrenSeenText:
	text "嗯……我不知道"
	line "該怎麼辦……"
	done

YoungsterWarrenBeatenText:
	text "我就知道會輸……"
	done

YoungsterWarrenAfterBattleText:
	text "你看起來很強。"

	para "我不敢和你"
	line "對戰……"
	done

YoungsterJimmySeenText:
	text "我跑起來"
	line "像風一樣快！"
	done

YoungsterJimmyBeatenText:
	text "被吹跑了！"
	done

YoungsterJimmyAfterBattleText:
	text "我一年到頭"
	line "都穿短褲。"

	para "這是我的"
	line "時尚原則。"
	done

FirebreatherBurtSeenText:
	text "快來快來，"
	line "看一看喔！"
	done

FirebreatherBurtBeatenText:
	text "哇！好燙！"
	done

FirebreatherBurtAfterBattleText:
	text "關東最厲害的"
	line "噴火人，"
	cont "就是我。"

	para "但不是最強的"
	line "訓練家……"
	done

Route3MtMoonSquareSignText:
	text "月見山廣場"

	para "只要沿著"
	line "階梯往上走。"
	done

Route3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 52,  1, MOUNT_MOON, 1

	def_coord_events

	def_bg_events
	bg_event 49, 13, BGEVENT_READ, Route3MtMoonSquareSign

	def_object_events
	object_event 26, 12, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerFirebreatherOtis, -1
	object_event 10,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerYoungsterWarren, -1
	object_event 16,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerYoungsterJimmy, -1
	object_event 49,  5, SPRITE_FISHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerFirebreatherBurt, -1
