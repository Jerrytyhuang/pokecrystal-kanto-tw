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

	para "ふん みればわかる"
	line "トレーナーだな……"

	para "おれはグリーンだ。"

	para "ほんのすこしだが"
	line "チャンピオンだった…"

	para "おせっかいなレッドに"
	line "じゃまされたがな……"

	para "それで なんのようだ？"
	line "たたかいたいのか？"

	para "……みとめたくないが"
	line "いまはそんなきぶんじゃ"

	para "まわりをみてみろ……"

	para "ひやまがふんかして"
	line "まちがひとつまるごと"
	cont "きえてしまった。"

	para "ポケモンしょうぶで"
	line "かったまけたといっても"

	para "しぜんがおこれば"
	line "いっしゅんでぜんぶきえる。"

	para "……"

	para "そういうことだ……"

	para "でも おれだって"
	line "トレーナーのはしくれ。"

	para "つよいあいてをみれば"
	line "たたかいたくもなる。"

	para "しょうぶしたいなら"
	line "トキワのジムにこい。"

	para "そのときあいてするぜ。"
	done

CinnabarIslandGymSignText:
	text "はりがみがある……"

	para "グレンジムは"
	line "フタゴしまへいてんした。"

	para "カツラより"
	done

CinnabarIslandSignText:
	text "グレンしま"

	para "もえあがるじょうねつの"
	line "ほのおのしま"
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
