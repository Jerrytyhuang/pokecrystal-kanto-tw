	object_const_def
	const VICTORYROADGATE_OFFICER
	const VICTORYROADGATE_BLACK_BELT1
	const VICTORYROADGATE_BLACK_BELT2

VictoryRoadGate_MapScripts:
	def_scene_scripts
	scene_script VictoryRoadGateNoop1Scene, SCENE_VICTORYROADGATE_BADGE_CHECK
	scene_script VictoryRoadGateNoop2Scene, SCENE_VICTORYROADGATE_NOOP

	def_callbacks

VictoryRoadGateNoop1Scene:
	end

VictoryRoadGateNoop2Scene:
	end

VictoryRoadGateBadgeCheckScript:
	turnobject PLAYER, LEFT
	sjump _VictoryRoadGateBadgeCheckScript

VictoryRoadGateOfficerScript:
	faceplayer
_VictoryRoadGateBadgeCheckScript:
	opentext
	writetext VictoryRoadGateOfficerText
	promptbutton
	readvar VAR_BADGES
	ifgreater NUM_JOHTO_BADGES - 1, .AllEightBadges
	writetext VictoryRoadGateNotEnoughBadgesText
	waitbutton
	closetext
	applymovement PLAYER, VictoryRoadGateStepDownMovement
	end

.AllEightBadges:
	writetext VictoryRoadGateEightBadgesText
	waitbutton
	closetext
	setscene SCENE_VICTORYROADGATE_NOOP
	end

VictoryRoadGateLeftBlackBeltScript:
	jumptextfaceplayer VictoryRoadGateLeftBlackBeltText

VictoryRoadGateRightBlackBeltScript:
	jumptextfaceplayer VictoryRoadGateRightBlackBeltText

VictoryRoadGateStepDownMovement:
	step DOWN
	step_end

VictoryRoadGateOfficerText:
	text "ここからさきは"
	line "本当に強い"
	cont "<POKEMON><TRAINER>"
	cont "だけとおれます"
	done

VictoryRoadGateNotEnoughBadgesText:
	text "あなたはまだ"
	line "ジョウトのバッジを"
	cont "すべて持<TM>ませ"
	cont "んね！"

	para "きまりですからと"
	line "おすわけにはいき"
	cont "ません！"
	done

VictoryRoadGateEightBadgesText:
	text "おおーッ！それは"
	line "ジョウトの8つの"
	cont "バッジ！どうぞおと"
	cont "おりください！"

	para "どうぞ"
	line "とお<TM>くれ！"
	done

VictoryRoadGateLeftBlackBeltText:
	text "このさきは<……>"
	line "シロガネやま！"
	cont "こわいほど強い"
	cont "<POKEMON>がせいそく"
	cont "してるぞ！"

	para "すごく強い"
	line "<POKEMON>がいるぞ。"
	done

VictoryRoadGateRightBlackBeltText:
	text "<POKEMON>りーグ"
	line "ちょうせんか？"
	cont "こわいほど強い"
	cont "四天王がちょうせん"
	cont "をまっ<WATASHI>ぞ！"

	para "四天王は"
	line "おそろしく強いぞ。"

	para "まちかまえて"
	line "いるからな！"
	done

VictoryRoadGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 17,  7, ROUTE_22, 1
	warp_event 18,  7, ROUTE_22, 1
	warp_event  9, 17, ROUTE_26, 1
	warp_event 10, 17, ROUTE_26, 1
	; Kanto TW round 2: north = the round-1 (Gen 1) Route 23 / Victory Road / Indigo Plateau
	warp_event  9,  0, ROUTE_23_G1, 1
	warp_event 10,  0, ROUTE_23_G1, 2
	warp_event  1,  7, ROUTE_28, 2
	warp_event  2,  7, ROUTE_28, 2

	def_coord_events
	coord_event 10, 11, SCENE_VICTORYROADGATE_BADGE_CHECK, VictoryRoadGateBadgeCheckScript

	def_bg_events

	def_object_events
	object_event  8, 11, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VictoryRoadGateOfficerScript, -1
	object_event  7,  5, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VictoryRoadGateLeftBlackBeltScript, EVENT_OPENED_MT_SILVER
	object_event 12,  5, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VictoryRoadGateRightBlackBeltScript, EVENT_GOT_HM07_FROM_OAK_TW ; Kanto TW: Route 22 is open (Snorlax is a round-3 event)
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
