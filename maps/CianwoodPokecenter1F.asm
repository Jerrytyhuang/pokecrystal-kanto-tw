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
	text "ポケモンじまんの"
	line "マニアにはあったか"
	cont "い？"

	para "めずらしいポケモン"
	line "を"
	cont "いつもみんなに"
	cont "みせびらかしてるぜ"
	cont "。"
	done

CianwoodGymGuideText:
	text "ここのジムトレーナ"
	line "ーは"
	cont "みんなムキムキだぜ"
	cont "。"

	para "ぼくがはいったら"
	line "ねらわれちゃうかも"
	cont "しれないなあ。"

	para "アドバイスをしてや"
	line "る。"
	cont "ここのジムリーダー"
	cont "は"
	cont "かくとうタイプつか"
	cont "い。"

	para "エスパータイプで"
	line "ほんろうするのが"

	para "一番効果てきだ。"
	line "力まかせにくるまえ"

	para "にかたづけよう。"
	line "ジムのおおきないわ"
	cont "は"

	para "じゅんばんに"
	line "おさないとリーダー"
	cont "の"
	cont "まえにすすめないぞ"
	cont "。"

	para "つまったらいったん"
	line "そとにでてやりなお"
	cont "せ。"
	done

CianwoodGymGuideWinText:
	text "<PLAYER>！かったね"
	line "！"
	cont "かおをみればすぐに"
	cont "わかるよ！"
	done

CianwoodPokecenter1FUnusedText1: ; unreferenced
	text "友達にじまんの"
	line "ポケモンをみせたく"
	cont "ならない？"

	para "そだてたポケモンを"
	line "キキョウの友達に"
	cont "みせてあげたいんだ"
	cont "。"
	done

CianwoodPokecenter1FUnusedText2: ; unreferenced
	text "キキョウの友達と"
	line "通信対戦してる"

	para "いまは5しょう7はい"
	line "。"
	cont "もっとがんばらなき"
	cont "ゃ！"
	done

CianwoodPokecenter1FSuperNerdText:
	text "そだてたポケモンを"
	line "みせるのがだいすき"
	cont "！"
	cont "きみもそうだろ？"

	para "もっと勝負して"
	line "ぼくのポケモンを"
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
