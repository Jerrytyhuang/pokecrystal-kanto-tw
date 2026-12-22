	object_const_def
	const BATTLETOWEROUTSIDE_STANDING_YOUNGSTER
	const BATTLETOWEROUTSIDE_BEAUTY
	const BATTLETOWEROUTSIDE_SAILOR
	const BATTLETOWEROUTSIDE_LASS

BattleTowerOutside_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, BattleTowerOutsideNoopCallback
	callback MAPCALLBACK_OBJECTS, BattleTowerOutsideShowCiviliansCallback

BattleTowerOutsideNoopCallback:
	endcallback

BattleTowerOutsideShowCiviliansCallback:
	clearevent EVENT_BATTLE_TOWER_OPEN_CIVILIANS
	endcallback

BattleTowerOutsideYoungsterScript:
	jumptextfaceplayer BattleTowerOutsideYoungsterText

BattleTowerOutsideBeautyScript:
	jumptextfaceplayer BattleTowerOutsideBeautyText

BattleTowerOutsideSailorScript:
	jumptextfaceplayer BattleTowerOutsideSailorText

BattleTowerOutsideSign:
	jumptext BattleTowerOutsideSignText

BattleTowerOutsideYoungsterText_NotYetOpen: ; unreferenced
	text "哇，對戰塔好高大"
	line "啊！抬頭看到脖子"
	cont "都痠了。"
	done

BattleTowerOutsideYoungsterText_Mobile: ; unreferenced
	text "哇，對戰塔好高大"
	line "啊！"

	para "裡面聚集了那麼多"
	line "訓練家，肯定也有"
	cont "各式各樣的寶可夢"
	cont "吧。"
	done

BattleTowerOutsideYoungsterText:
	text "哇，對戰塔好高大"
	line "啊！"

	para "裡面一定有好多種"
	line "寶可夢吧！"
	done

BattleTowerOutsideBeautyText_NotYetOpen: ; unreferenced
	text "這裡到底是做什麼"
	line "的地方呢？"

	para "聽名字的話，應該"
	line "是進行寶可夢對戰"
	cont "的地方吧。"
	done

BattleTowerOutsideBeautyText:
	text "只能派三隻寶可夢"
	line "出場。"

	para "要決定派哪三隻"
	line "上場對戰，真是"
	cont "傷腦筋呢……"
	done

BattleTowerOutsideSailorText_Mobile: ; unreferenced
	text "嘿嘿嘿……"
	line "我是偷偷蹺班跑到"
	cont "這裡來的。"

	para "在當上室長之前，"
	line "我絕對不會放棄！"
	done

BattleTowerOutsideSailorText:
	text "嘿嘿嘿，我是偷偷"
	line "蹺班溜出來的。"

	para "在贏得勝利之前，"
	line "我絕不罷休！"

	para "我一定要全勝奪冠！"
	line "非贏不可！"
	done

BattleTowerOutsideSignText_NotYetOpen: ; unreferenced
	text "對戰塔"
	done

BattleTowerOutsideSignText:
	text "對戰塔"

	para "迎接終極訓練家"
	line "挑戰！"
	done

BattleTowerOutsideText_DoorsClosed: ; unreferenced
	text "對戰塔的大門"
	line "緊閉著……"
	done

BattleTowerOutsideText_DoorsOpen: ; unreferenced
	text "大門開著！"
	done

BattleTowerOutside_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  8, 21, ROUTE_40_BATTLE_TOWER_GATE, 3
	warp_event  9, 21, ROUTE_40_BATTLE_TOWER_GATE, 4
	warp_event  8,  9, BATTLE_TOWER_1F, 1
	warp_event  9,  9, BATTLE_TOWER_1F, 2

	def_coord_events

	def_bg_events
	bg_event 10, 10, BGEVENT_READ, BattleTowerOutsideSign

	def_object_events
	object_event  6, 12, SPRITE_STANDING_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BattleTowerOutsideYoungsterScript, -1
	object_event 13, 11, SPRITE_BEAUTY, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, BattleTowerOutsideBeautyScript, -1
	object_event 12, 18, SPRITE_SAILOR, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTowerOutsideSailorScript, EVENT_BATTLE_TOWER_OPEN_CIVILIANS
	object_event 12, 24, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
