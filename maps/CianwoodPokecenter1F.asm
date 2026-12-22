	object_const_def
	const CIANWOODPOKECENTER1F_NURSE
	const CIANWOODPOKECENTER1F_LASS
	const CIANWOODPOKECENTER1F_GYM_GUIDE
	const CIANWOODPOKECENTER1F_SUPER_NERD

CianwoodPokecenter1F_MapScripts:
	def_scene_scripts

	def_callbacks

CianwoodPokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

CianwoodPokecenter1FLassScript:
	jumptextfaceplayer CianwoodPokecenter1FLassText

CianwoodGymGuideScript:
	faceplayer
	checkevent EVENT_BEAT_CHUCK
	iftrue .CianwoodGymGuideWinScript
	opentext
	writetext CianwoodGymGuideText
	waitbutton
	closetext
	end

.CianwoodGymGuideWinScript:
	opentext
	writetext CianwoodGymGuideWinText
	waitbutton
	closetext
	end

CianwoodPokecenter1FSuperNerdScript:
	jumptextfaceplayer CianwoodPokecenter1FSuperNerdText

CianwoodPokecenter1FLassText:
	text "<POKEMON>じまんの"
	line "マニアにはあっ"
	cont "たかい？"

	para "めずらしい<POKEMON>"
	line "をいつもみんなにみ"
	cont "せびらかしてるぜ。"
	done

CianwoodGymGuideText:
	text "ここの"
	line "ジム<TRAINER>はみ"
	cont "んなムキムキだぜ。"

	para "ぼくが入<KOUGEKI>らね"
	line "らわれちゃうかも"
	cont "しれないなあ。"

	para "アドバイスを"
	line "してやる。ここの"
	cont "ジムリーダーはかく"
	cont "とうタイプつかい。"

	para "エスパータイプで"
	line "ほんろうするのが"

	para "一番こうかてきだ。"
	line "ちからまかせに車え"

	para "にかたづけよう。"
	line "ジムの大きないわは"

	para "じゅんばんにおさな"
	line "いとリーダーのまえ"
	cont "にすすめないぞ。"

	para "つま<KOUGEKI>らい<KOUGEKI>"
	line "んそとにでてや"
	cont "りなおせ。"
	done

CianwoodGymGuideWinText:
	text "<PLAYER>！か<KOUGEKI>"
	line "ね！かおをみればす"
	cont "ぐにわかるよ！"
	done

CianwoodPokecenter1FUnusedText1: ; unreferenced
	text "友達にじまんの"
	line "<POKEMON>を見せたく"
	cont "ならない？"

	para "育てた<POKEMON>を"
	line "キキョウの友達に見"
	cont "せてあげたいんだ。"
	done

CianwoodPokecenter1FUnusedText2: ; unreferenced
	text "キキョウの友達と"
	line "通信対戦してる"

	para "今は5しょう7はい。"
	line "もっとがんばらな"
	cont "きゃ！"
	done

CianwoodPokecenter1FSuperNerdText:
	text "育てた<POKEMON>を見"
	line "せるのがだいすき！"
	cont "きみもそうだろ？"

	para "もっと勝負して"
	line "ぼくの<POKEMON>を"
	cont "みせびらかすぞ！"
	done

CianwoodPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, CIANWOOD_CITY, 3
	warp_event  4,  7, CIANWOOD_CITY, 3
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodPokecenter1FNurseScript, -1
	object_event  1,  5, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CianwoodPokecenter1FLassScript, -1
	object_event  5,  3, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CianwoodGymGuideScript, -1
	object_event  8,  6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CianwoodPokecenter1FSuperNerdScript, -1
