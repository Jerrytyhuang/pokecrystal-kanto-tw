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
	text "あー！今日もいい"
	line "天気だーっ！"
	done

FirebreatherOtisBeatenText:
	text "天気ははれでも"
	line "オレの心は雨<……>"
	done

FirebreatherOtisAfterBattleText:
	text "雨ふるとひがつきに"
	line "くいんだよねボッ！"
	done

YoungsterWarrenSeenText:
	text "うーん<……>どうしよ"
	line "うかなあ<……>"
	done

YoungsterWarrenBeatenText:
	text "やっぱり負けた<……>"
	done

YoungsterWarrenAfterBattleText:
	text "きみつよそうだか"
	line "ら戦うのこわか<KOUGEKI>"
	cont "んだぼく<……>"

	para "戦うのは"
	line "やめておくよ…"
	done

YoungsterJimmySeenText:
	text "ぼくは風のこ"
	line "元気なこ！"
	done

YoungsterJimmyBeatenText:
	text "ぴゅー！"
	done

YoungsterJimmyAfterBattleText:
	text "いちねんじゅうたん"
	line "パン！これがおいら"
	cont "のポりシーさ！"

	para "これがオレの"
	line "ポリシーだ。"
	done

FirebreatherBurtSeenText:
	text "よ<TM>らっしゃいみ"
	line "てらっしゃい！"
	done

FirebreatherBurtBeatenText:
	text "アチーッ！"
	done

FirebreatherBurtAfterBattleText:
	text "カントー一番の"
	line "ひふきげいにんと"
	cont "はおれのこと！<……>"
	cont "<POKEMON>勝負は"
	cont "負けたけど"

	para "<TRAINER>では"
	line "一番じゃないけど…"
	done

Route3MtMoonSquareSignText:
	text "おつきみやまひ"
	line "ろば<……>階段をの"
	cont "ぼ<TM>すぐ！"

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
