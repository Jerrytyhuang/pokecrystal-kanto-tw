Route7_MapScripts:
	def_scene_scripts

	def_callbacks

Route7UndergroundPathSign:
	jumptext Route7UndergroundPathSignText

Route7LockedDoor:
	jumptext Route7LockedDoorText

Route7UndergroundPathSignText:
	text "這張傳單寫什麼？"

	para "…有些沒禮貌的"
	line "訓練家一直在"

	para "地下通道裡舉行"
	line "寶可夢對戰。"

	para "由於當地居民投訴"
	line "不斷，地下通道"

	para "即日起無限期"
	line "封閉。"

	para "玉蟲市警局"
	done

Route7LockedDoorText:
	text "門鎖上了…"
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
