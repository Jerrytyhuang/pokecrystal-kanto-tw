	object_const_def
	const ROUTE40BATTLETOWERGATE_ROCKER
	const ROUTE40BATTLETOWERGATE_TWIN

Route40BattleTowerGate_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, RouteBattleTowerGateShowSailorCallback

RouteBattleTowerGateShowSailorCallback:
	clearevent EVENT_BATTLE_TOWER_OPEN_CIVILIANS
	endcallback

Route40BattleTowerGateRockerScript:
	jumptextfaceplayer Route40BattleTowerGateRockerText

Route40BattleTowerGateTwinScript:
	jumptextfaceplayer Route40BattleTowerGateTwinText

Route40BattleTowerGateUnusedText1: ; unreferenced
	text "你也是來看對戰塔"
	line "的嗎？"

	para "不過現在好像還"
	line "進不去呢。"
	done

Route40BattleTowerGateUnusedText2: ; unreferenced
	text "對戰塔已經開放了"
	line "。"

	para "我也很想去挑戰，"
	line "可是還沒想好獲勝"
	cont "時的帥氣台詞呢。"
	done

Route40BattleTowerGateRockerText:
	text "你要去對戰塔嗎？"

	para "偷偷告訴你，如果"
	line "連贏很多場，就能"
	cont "獲得特別的獎品喔"
	cont "。"
	done

Route40BattleTowerGateUnusedText3: ; unreferenced
	text "我要好好鍛鍊我的"
	line "寶可夢，為挑戰"
	cont "對戰塔做好準備。"
	done

Route40BattleTowerGateTwinText:
	text "我想派上場的"
	line "寶可夢等級全都"
	cont "不一樣。"

	para "我現在得去好好"
	line "特訓牠們才行！"
	done

Route40BattleTowerGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  7, ROUTE_40, 1
	warp_event  5,  7, ROUTE_40, 1
	warp_event  4,  0, BATTLE_TOWER_OUTSIDE, 1
	warp_event  5,  0, BATTLE_TOWER_OUTSIDE, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  3, SPRITE_ROCKER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Route40BattleTowerGateRockerScript, EVENT_BATTLE_TOWER_OPEN_CIVILIANS
	object_event  7,  5, SPRITE_TWIN, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Route40BattleTowerGateTwinScript, -1
