Route7_MapScripts:
	def_scene_scripts

	def_callbacks

Route7UndergroundPathSign:
	jumptext Route7UndergroundPathSignText

Route7LockedDoor:
	jumptext Route7LockedDoorText

Route7UndergroundPathSignText:
	text "<……>おしらせの"
	line "チラシだ！"

	para "最近地下通路で"
	line "マナーの悪い"
	cont "<TRAINER>たちが"
	cont "<POKEMON>勝負を"
	cont "しています"

	para "ふきんじゅうみんか"
	line "らくじょうがあ<KOUGEKI>"
	cont "ので地下通路をへ"
	cont "いさしました！"

	para "<……>タマムシけいさ"
	line "つより"

	para "むきげんで"
	line "ふうさする。"

	para "タマムシけいさつ"
	done

Route7LockedDoorText:
	text "カギがかか<TM>い"
	line "る！<……>あけられ"
	cont "ない！"
	done

Route7_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 15,  6, ROUTE_7_SAFFRON_GATE, 1
	warp_event 15,  7, ROUTE_7_SAFFRON_GATE, 2

	def_coord_events

	def_bg_events
	bg_event  5, 11, BGEVENT_READ, Route7UndergroundPathSign
	bg_event  6,  9, BGEVENT_READ, Route7LockedDoor

	def_object_events
