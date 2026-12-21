	object_const_def
	const CINNABARISLAND_BLUE

CinnabarIsland_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CinnabarIslandFlypointCallback

CinnabarIslandFlypointCallback:
	setflag ENGINE_FLYPOINT_CINNABAR
	endcallback

CinnabarIslandBlue:
	faceplayer
	opentext
	writetext CinnabarIslandBlueText
	waitbutton
	closetext
	playsound SFX_WARP_TO
	applymovement CINNABARISLAND_BLUE, CinnabarIslandBlueTeleport
	disappear CINNABARISLAND_BLUE
	clearevent EVENT_VIRIDIAN_GYM_BLUE
	end

CinnabarIslandGymSign:
	jumptext CinnabarIslandGymSignText

CinnabarIslandSign:
	jumptext CinnabarIslandSignText

CinnabarIslandPokecenterSign:
	jumpstd PokecenterSignScript

CinnabarIslandHiddenRareCandy:
	hiddenitem RARE_CANDY, EVENT_CINNABAR_ISLAND_HIDDEN_RARE_CANDY

CinnabarIslandBlueTeleport:
	teleport_from
	step_end

CinnabarIslandBlueText:
	text "なんだ おまえは？"

	para "ふん 見ればわかる"
	line "トレーナーだな……"

	para "おれはグリーンだ。"

	para "ほんの少しだが"
	line "チャンピオンだった"
	cont "…"

	para "おせっかいなレッド"
	line "に"
	cont "じゃまされたがな…"
	cont "…"

	para "それで なんの用だ"
	line "？"
	cont "戦いたいのか？"

	para "……認めたくないが"
	line "いまはそんな気分じ"
	cont "ゃ"

	para "まわりを見てみろ…"
	line "…"

	para "火山がふんかして"
	line "街がひとつ丸ごと"
	cont "消えてしまった。"

	para "ポケモン勝負で"
	line "勝った負けたと言っ"
	cont "ても"

	para "自然がおこれば"
	line "いっしゅんで全部消"
	cont "える。"

	para "……"

	para "そういうことだ……"

	para "でも おれだって"
	line "トレーナーのはしく"
	cont "れ。"

	para "強い相手を見れば"
	line "戦いたくもなる。"

	para "勝負したいなら"
	line "トキワのジムに来い"
	cont "。"

	para "そのとき相手するぜ"
	line "。"
	done

CinnabarIslandGymSignText:
	text "はり紙がある……"

	para "グレンジムは"
	line "フタゴ島へ移転した"
	cont "。"

	para "カツラより"
	done

CinnabarIslandSignText:
	text "グレン島"

	para "燃え上がる情熱の"
	line "ほのおの島"
	done

CinnabarIsland_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 11, 11, CINNABAR_POKECENTER_1F, 1

	def_coord_events

	def_bg_events
	bg_event 12, 11, BGEVENT_READ, CinnabarIslandPokecenterSign
	bg_event  9, 11, BGEVENT_READ, CinnabarIslandGymSign
	bg_event  7,  7, BGEVENT_READ, CinnabarIslandSign
	bg_event  9,  1, BGEVENT_ITEM, CinnabarIslandHiddenRareCandy

	def_object_events
	object_event  9,  6, SPRITE_BLUE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarIslandBlue, EVENT_BLUE_IN_CINNABAR
