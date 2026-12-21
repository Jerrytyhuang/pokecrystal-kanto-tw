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
	text "ああ！相変わらず"
	line "いい天気だね。"
	done

FirebreatherOtisBeatenText:
	text "晴れなのに"
	line "びしょぬれだよ…"
	done

FirebreatherOtisAfterBattleText:
	text "雨の日は"
	line "火が点き"
	cont "にくいんだ…"
	done

YoungsterWarrenSeenText:
	text "うーん…どうしよう"
	line "分からないよ…"
	done

YoungsterWarrenBeatenText:
	text "負けると思ったよ…"
	done

YoungsterWarrenAfterBattleText:
	text "強そうだな。"

	para "戦うのは"
	line "やめておくよ…"
	done

YoungsterJimmySeenText:
	text "風のように"
	line "速く走るぜ！"
	done

YoungsterJimmyBeatenText:
	text "ふきとばされた！"
	done

YoungsterJimmyAfterBattleText:
	text "一年中"
	line "短パンさ。"

	para "これがオレの"
	line "ポリシーだ。"
	done

FirebreatherBurtSeenText:
	text "寄ってらっしゃい"
	line "見てらっしゃい！"
	done

FirebreatherBurtBeatenText:
	text "あつっ！"
	done

FirebreatherBurtAfterBattleText:
	text "カントー一の"
	line "火ふき男"
	cont "それがオレだ。"

	para "トレーナーでは"
	line "一番じゃないけど…"
	done

Route3MtMoonSquareSignText:
	text "おつきみやま広場"

	para "階段を上るだけ"
	line "だぞ。"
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
