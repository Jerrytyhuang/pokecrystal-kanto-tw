	object_const_def
	const ROUTE15_YOUNGSTER1
	const ROUTE15_YOUNGSTER2
	const ROUTE15_YOUNGSTER3
	const ROUTE15_YOUNGSTER4
	const ROUTE15_TEACHER1
	const ROUTE15_TEACHER2
	const ROUTE15_POKE_BALL

Route15_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerTeacherColette:
	trainer TEACHER, COLETTE, EVENT_BEAT_TEACHER_COLETTE, TeacherColetteSeenText, TeacherColetteBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TeacherColetteAfterBattleText
	waitbutton
	closetext
	end

TrainerTeacherHillary:
	trainer TEACHER, HILLARY, EVENT_BEAT_TEACHER_HILLARY, TeacherHillarySeenText, TeacherHillaryBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext TeacherHillaryAfterBattleText
	waitbutton
	closetext
	end

TrainerSchoolboyKipp:
	trainer SCHOOLBOY, KIPP, EVENT_BEAT_SCHOOLBOY_KIP, SchoolboyKippSeenText, SchoolboyKippBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SchoolboyKippAfterBattleText
	waitbutton
	closetext
	end

TrainerSchoolboyTommy:
	trainer SCHOOLBOY, TOMMY, EVENT_BEAT_SCHOOLBOY_TOMMY, SchoolboyTommySeenText, SchoolboyTommyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SchoolboyTommyAfterBattleText
	waitbutton
	closetext
	end

TrainerSchoolboyJohnny:
	trainer SCHOOLBOY, JOHNNY, EVENT_BEAT_SCHOOLBOY_JOHNNY, SchoolboyJohnnySeenText, SchoolboyJohnnyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SchoolboyJohnnyAfterBattleText
	waitbutton
	closetext
	end

TrainerSchoolboyBilly:
	trainer SCHOOLBOY, BILLY, EVENT_BEAT_SCHOOLBOY_BILLY, SchoolboyBillySeenText, SchoolboyBillyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SchoolboyBillyAfterBattleText
	waitbutton
	closetext
	end

Route15Sign:
	jumptext Route15SignText

Route15PPUp:
	itemball PP_UP

TeacherColetteSeenText:
	text "わすれものはないか"
	line "しら？"
	done

TeacherColetteBeatenText:
	text "きゃーっ！"
	done

TeacherColetteAfterBattleText:
	text "先生も子供の"
	line "ころよくわすれもの"
	cont "しちゃ<KOUGEKI>わ"
	done

TeacherHillarySeenText:
	text "お天気のいいひは"
	line "きょうしつで勉強す"
	cont "るよりこうていでう"
	cont "んどうしたいわね！"
	done

TeacherHillaryBeatenText:
	text "まけちゃ<KOUGEKI><……>"
	done

TeacherHillaryAfterBattleText:
	text "勉強はだいじだけ"
	line "どうんどうも大切な"
	cont "のよ！"
	done

SchoolboyKippSeenText:
	text "ちょっとま<TM>お"
	line "母さんに電話す"
	cont "るから"
	done

SchoolboyKippBeatenText:
	text "ごめんねお母さん！"
	line "ボクまけちゃ<KOUGEKI>！"
	done

SchoolboyKippAfterBattleText:
	text "すごく心配するか"
	line "らねよくお母さんに"
	cont "電話するよ"
	done

SchoolboyTommySeenText:
	text "対戦しようよ！"
	line "ぼくまけないよ！"
	done

SchoolboyTommyBeatenText:
	text "じゅくのしゅくだい"
	line "忘れてたー！"
	done

SchoolboyTommyAfterBattleText:
	text "ハウドゥー"
	line "ユードゥー！昨日な"
	cont "ら<KOUGEKI>ばっかり！"
	done

SchoolboyJohnnySeenText:
	text "シオンタウンの"
	line "ラジオとうにしゃか"
	cont "いかけんがくに"
	cont "いくんだ！"
	done

SchoolboyJohnnyBeatenText:
	text "すごく強いなあ！"
	done

SchoolboyJohnnyAfterBattleText:
	text "歩くのつか"
	line "れちゃ<KOUGEKI><……>"
	cont "やすみたいよ"
	done

SchoolboyBillySeenText:
	text "ボクのとくいかも"
	line "くはたいいくだよ！"
	done

SchoolboyBillyBeatenText:
	text "やべーっ！"
	line "負けたーっ！"
	done

SchoolboyBillyAfterBattleText:
	text "じゅぎょうに"
	line "<POKEMON>があ<KOUGEKI>ら"
	cont "ボクが一番なのに！"
	done

Route15SignText:
	text "<KOKO_WA>15ばん道路"
	line "セキチクシティ<……>"
	cont "シオンタウン"

	para "セキチクーシオン"
	done

Route15_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  4, ROUTE_15_FUCHSIA_GATE, 3
	warp_event  2,  5, ROUTE_15_FUCHSIA_GATE, 4

	def_coord_events

	def_bg_events
	bg_event 19,  9, BGEVENT_READ, Route15Sign

	def_object_events
	object_event 10, 10, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerSchoolboyKipp, -1
	object_event 15, 13, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSchoolboyTommy, -1
	object_event 33, 10, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSchoolboyJohnny, -1
	object_event 27, 10, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSchoolboyBilly, -1
	object_event 30, 12, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 4, TrainerTeacherColette, -1
	object_event 20, 10, SPRITE_TEACHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerTeacherHillary, -1
	object_event 12,  5, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route15PPUp, EVENT_ROUTE_15_PP_UP
