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
	text "わあバトルタワー"
	line "すごい高いねえ！く"
	cont "びがいたくなるよ。"
	done

BattleTowerOutsideYoungsterText_Mobile: ; unreferenced
	text "わあバトルタワー"
	line "大きいなあ！"

	para "あそこにたくさん"
	line "<TRAINER>が"
	cont "あつま<TM>いろんな"
	cont "<POKEMON>もいるんだ"
	cont "ろうね。"
	done

BattleTowerOutsideYoungsterText:
	text "わあバトルタワー"
	line "大きいなあ！"

	para "きっとたくさんの"
	line "<POKEMON>がいる"
	cont "よね！"
	done

BattleTowerOutsideBeautyText_NotYetOpen: ; unreferenced
	text "ここ<TM>い<KOUGEKI>いな"
	line "んをする場所なの？"

	para "なまえからすると"
	line "<POKEMON>勝負をする"
	cont "場所っぽいよね。"
	done

BattleTowerOutsideBeautyText:
	text "でられる<POKEMON>は"
	line "3ひきだけなんだ。"

	para "どの3ひきを勝負に"
	line "だすかなやんじゃう"
	cont "な<……>"
	done

BattleTowerOutsideSailorText_Mobile: ; unreferenced
	text "ふふふ<……>"
	line "仕事をさぼ<TM>き"
	cont "ちゃ<KOUGEKI>よ。"

	para "リーダーになるまで"
	line "あきらめないぞ！"
	done

BattleTowerOutsideSailorText:
	text "ふふふ仕事をぬけだ"
	line "してきたよ。"

	para "勝つまでは絶対にや"
	line "められないぞ！"

	para "ぜんしょうして"
	line "優勝するぞ！絶対に"
	cont "かつんだ！"
	done

BattleTowerOutsideSignText_NotYetOpen: ; unreferenced
	text "バトルタワー"
	done

BattleTowerOutsideSignText:
	text "バトルタワー"

	para "最強の<TRAINER>"
	line "ちょうせんをまつ！"
	done

BattleTowerOutsideText_DoorsClosed: ; unreferenced
	text "バトルタワーの"
	line "とびらはかたくと"
	cont "ざされてる…"
	done

BattleTowerOutsideText_DoorsOpen: ; unreferenced
	text "とびらがひらいて"
	line "いる！"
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
