	object_const_def
	const VIRIDIANGYM_BLUE
	const VIRIDIANGYM_GYM_GUIDE

ViridianGym_MapScripts:
	def_scene_scripts

	def_callbacks

ViridianGymBlueScript:
	faceplayer
	opentext
	checkflag ENGINE_EARTHBADGE
	iftrue .FightDone
	writetext LeaderBlueBeforeText
	waitbutton
	closetext
	winlosstext LeaderBlueWinText, 0
	loadtrainer BLUE, BLUE1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BLUE
	opentext
	writetext Text_ReceivedEarthBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_EARTHBADGE
	writetext LeaderBlueAfterText
	waitbutton
	closetext
	end

.FightDone:
	writetext LeaderBlueEpilogueText
	waitbutton
	closetext
	end

ViridianGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_BLUE
	iftrue .ViridianGymGuideWinScript
	writetext ViridianGymGuideText
	waitbutton
	closetext
	end

.ViridianGymGuideWinScript:
	writetext ViridianGymGuideWinText
	waitbutton
	closetext
	end

ViridianGymStatue:
	checkflag ENGINE_EARTHBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script

.Beaten:
	gettrainername STRING_BUFFER_4, BLUE, BLUE1
	jumpstd GymStatue2Script

LeaderBlueBeforeText:
	text "グリーン：よう！"
	line "ついにここまできたか"

	para "グレンしまでは"
	line "きのりがしなかったが"

	para "いまはたたかうじゅんびが"
	line "バッチリできてるぜ！"

	para "……"

	para "ジョウトのジムを"
	line "ぜんぶせいはしたって？"

	para "ふん！ジョウトの"
	line "ジムもたいした"
	cont "ことないな。"

	para "あくくおもうなよ "

	para "じつりょくがあるか"
	line "しょうぶでたしかめて"
	cont "やるぜ！"

	para "かくごはいいか "
	line "ジョウトのおうじゃよ？"
	done

LeaderBlueWinText:
	text "グリーン：なんだと？"

	para "このおれが"
	line "まけるなんて…"

	para "……"

	para "ちっ しかたない…"
	line "もってけーー"
	cont "グリーンバッジだ。"
	done

Text_ReceivedEarthBadge:
	text "<PLAYER>は"
	line "グリーンバッジいるて！"
	done

LeaderBlueAfterText:
	text "グリーン：……"

	para "おれのみこみちがいだ。"
	line "たしかにうでのある"
	cont "トレーナーだな。"

	para "だがいつかかならず"
	line "おまえをたおしてやる！"

	para "わすれるなよ！"
	done

LeaderBlueEpilogueText:
	text "グリーン：いいか。"

	para "おれがたおすまで"
	line "ほかのやつにまけんじゃ"
	cont "ねえぞ！わかったな？"
	done

ViridianGymGuideText:
	text "ようみらいのおうじゃ！"

	para "ちょうしはどうだ？"
	line "ぜっこうちょうみたいだな。"

	para "ここのリーダーは"
	line "3ねんまえおうじゃと"
	cont "げきせんをくりひろげたおとこだ"

	para "てつよいあいてだぞ。"

	para "ぜんりょくで"
	line "いどんでこい！"
	done

ViridianGymGuideWinText:
	text "すごいな おまえ…"

	para "なみだがでそうなほど"
	line "あついしょうぶだったぜ。"
	cont "かんどうしたぞ。"
	done

ViridianGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, VIRIDIAN_CITY, 1
	warp_event  5, 17, VIRIDIAN_CITY, 1

	def_coord_events

	def_bg_events
	bg_event  3, 13, BGEVENT_READ, ViridianGymStatue
	bg_event  6, 13, BGEVENT_READ, ViridianGymStatue

	def_object_events
	object_event  5,  3, SPRITE_BLUE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianGymBlueScript, EVENT_VIRIDIAN_GYM_BLUE
	object_event  7, 13, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianGymGuideScript, EVENT_VIRIDIAN_GYM_BLUE
