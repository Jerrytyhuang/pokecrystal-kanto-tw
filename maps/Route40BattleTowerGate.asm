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
	text "きみもバトルタワー"
	line "をみにきたのかい？"

	para "今はまだいれないみ"
	line "たいだ。"
	done

Route40BattleTowerGateUnusedText2: ; unreferenced
	text "バトルタワーが"
	line "ひらいた！"

	para "いどんでみたい"
	line "けどか<KOUGEKI>ときの"
	cont "きめぜりふまだうか"
	cont "ばないんだ。"
	done

Route40BattleTowerGateRockerText:
	text "バトルタワーへ？"

	para "こっそり教えるけ"
	line "どれんしょうすると"
	cont "特別なけいひんがも"
	cont "らえるらしい。"
	done

Route40BattleTowerGateUnusedText3: ; unreferenced
	text "タワーにいどむため"
	line "<POKEMON>をきたえて"
	cont "いるんだ。"
	done

Route40BattleTowerGateTwinText:
	text "だしたい<POKEMON>の"
	line "レベルがみんな"
	cont "バラバラなんだ。"

	para "これからしっかり"
	line "特訓しないと！"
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
