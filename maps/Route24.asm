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
	line "ロケットだんいんだぜ！"

	para "がいこくからきた"
	line "せかいいちのトレーナー！"

	para "はつでんしょをとめれば"
	line "ここはだいこんらんだ！"

	para "ひみつはおしえんぞ！"
	line "だがオレにかったら"
	cont "おしえてやろう！"

	para "いくぞ こぞう！"
	done

Route24RocketBeatenText:
	text "うわ！まさか "
	line "しんじられない！"

	para "おまえつよいな！まるで"
	line "はがたたないぜ！"
	done

Route24RocketAfterBattleText:
	text "よしひみつをおしえよう。"

	para "はつでんきのぶひんは"
	line "ハナダジムにかくした。"

	para "プールにほうりこんだ。"
	line "まんなかをさがしな。"

	para "だがわすれるなよ！"
	line "ジョウトのなかまが"
	cont "かならずふくしゅうするぜ！"
	done

Route24RocketDisappearsText:
	text "…"

	para "え？ロケットだんは"
	line "もうかいさんしたのか？"

	para "うわ！これからオレ"
	line "どうすればいいんだ？"
	done

Route24_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events

	def_bg_events

	def_object_events
	object_event  8,  7, SPRITE_ROCKET, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route24RocketScript, EVENT_ROUTE_24_ROCKET
