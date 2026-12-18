	object_const_def
	const ROUTE24_ROCKET

Route24_MapScripts:
	def_scene_scripts

	def_callbacks

Route24RocketScript:
	faceplayer
	playmusic MUSIC_ROCKET_ENCOUNTER
	opentext
	writetext Route24RocketSeenText
	waitbutton
	closetext
	winlosstext Route24RocketBeatenText, -1
	loadtrainer GRUNTM, GRUNTM_31
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	playmusic MUSIC_ROCKET_ENCOUNTER
	opentext
	writetext Route24RocketAfterBattleText
	promptbutton
	special FadeOutMusic
	writetext Route24RocketDisappearsText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear ROUTE24_ROCKET
	pause 25
	special FadeInFromBlack
	playmapmusic
	end

Route24RocketSeenText:
	text "喂，小鬼！我可是"
	line "火箭隊的成員的說！"

	para "從別國來的，訓練家"
	line "世界第一，我的說！"

	para "只要讓發電廠停擺，"
	line "這裡就會大混亂！"

	para "秘密不能告訴你！"
	line "但你贏了我的話，"
	cont "就告訴你秘密！"

	para "喂，小鬼！開戰吧！"
	done

Route24RocketBeatenText:
	text "哎呀！不、不會吧，"
	line "真不敢相信！"

	para "你非常強！我完全"
	line "不是對手的說！"
	done

Route24RocketAfterBattleText:
	text "好吧，告訴你秘密。"

	para "發電機零件被我偷走"
	line "藏在華藍道館了。"

	para "我丟進水池裡了。"
	line "去水池中間找吧。"

	para "不過別忘了我！"
	line "城都的火箭隊夥伴"
	cont "一定會來復仇的！"
	done

Route24RocketDisappearsText:
	text "…"

	para "你說什麼？火箭隊"
	line "已經解散拜拜了？"

	para "喔不！那我今後"
	line "該怎麼辦才好的說？"
	done

Route24_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events

	def_bg_events

	def_object_events
	object_event  8,  7, SPRITE_ROCKET, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route24RocketScript, EVENT_ROUTE_24_ROCKET
