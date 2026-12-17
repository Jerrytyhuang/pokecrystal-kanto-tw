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
	text "你是誰？"

	para "嗯，一看就知道"
	line "你是個訓練家……"

	para "我叫青綠。"

	para "雖然時間很短，"
	line "但我曾經是冠軍……"

	para "都是那個多管閒事的"
	line "赤紅害的……"

	para "總之，你找我幹嘛？"
	line "你想挑戰我嗎？"

	para "……真不想承認，"
	line "但我現在沒興致打。"

	para "你好好看看四周吧…"

	para "火山一噴發，"
	line "整座城鎮就這樣"
	cont "消失了。"

	para "我們平常在寶可夢"
	line "對戰中輸贏，"

	para "只要大自然一發怒，"
	line "轉眼就會失去一切。"

	para "……"

	para "就是這麼回事……"

	para "不過，我終究還是個"
	line "訓練家。"

	para "看到強大的對手，"
	line "還是會想對戰啊。"

	para "如果你想跟我對戰，"
	line "就來常磐道館吧。"

	para "到時候我再奉陪。"
	done

CinnabarIslandGymSignText:
	text "這裡貼著一張公告…"

	para "紅蓮道館已經搬遷到"
	line "雙子島去了。"

	para "夏伯 留"
	done

CinnabarIslandSignText:
	text "紅蓮島"

	para "燃燒熱情的"
	line "火焰之島"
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
