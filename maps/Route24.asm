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
	text "おいこぞう！オレは"
	line "ロケット団員だぜ！"

	para "外国から来た"
	line "世界一のトレーナー"
	cont "！"

	para "発電所を止めれば"
	line "ここは大混乱だ！"

	para "秘密は教えんぞ！"
	line "だがオレに勝ったら"
	cont "教えてやろう！"

	para "いくぞ、こぞう！"
	done

Route24RocketBeatenText:
	text "うわ！まさか、"
	line "信じられない！"

	para "お前強いな！まるで"
	line "歯が立たないぜ！"
	done

Route24RocketAfterBattleText:
	text "よし秘密を教えよう"
	line "。"

	para "発電機の部品は"
	line "ハナダジムにかくし"
	cont "た。"

	para "プールにほうりこん"
	line "だ。"
	cont "真ん中を探しな。"

	para "だが忘れるなよ！"
	line "ジョウトの仲間が"
	cont "必ずふくしゅうする"
	cont "ぜ！"
	done

Route24RocketDisappearsText:
	text "…"

	para "え？ロケット団は"
	line "もう解散したのか？"

	para "うわ！これからオレ"
	line "どうすればいいんだ"
	cont "？"
	done

Route24_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events

	def_bg_events

	def_object_events
	object_event  8,  7, SPRITE_ROCKET, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route24RocketScript, EVENT_ROUTE_24_ROCKET
