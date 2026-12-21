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
	line "ついにここまで来たか"

	para "グレン島では"
	line "気乗りがしなかったが"

	para "今は戦う準備が"
	line "バッチリできてるぜ！"

	para "……"

	para "ジョウトのジムを"
	line "全部制覇したって？"

	para "ふん！ジョウトの"
	line "ジムもたいした"
	cont "ことないな。"

	para "悪く思うなよ、"

	para "実力があるか"
	line "勝負で確かめて"
	cont "やるぜ！"

	para "覚悟はいいか、"
	line "ジョウトの王者よ？"
	done

LeaderBlueWinText:
	text "グリーン：なんだと？"

	para "この俺が"
	line "負けるなんて…"

	para "……"

	para "ちっ、仕方ない…"
	line "持ってけ——"
	cont "グリーンバッジだ。"
	done

Text_ReceivedEarthBadge:
	text "<PLAYER>は"
	line "グリーンバッジ入手！"
	done

LeaderBlueAfterText:
	text "グリーン：……"

	para "俺の見込み違いだ。"
	line "確かに腕のある"
	cont "トレーナーだな。"

	para "だがいつか必ず"
	line "お前を倒してやる！"

	para "忘れるなよ！"
	done

LeaderBlueEpilogueText:
	text "グリーン：いいか。"

	para "俺が倒すまで"
	line "他の奴に負けんじゃ"
	cont "ねえぞ！わかったな？"
	done

ViridianGymGuideText:
	text "よう未来の王者！"

	para "調子はどうだ？"
	line "絶好調みたいだな。"

	para "ここのリーダーは"
	line "3年前王者と"
	cont "激戦を繰り広げた男だ"

	para "手強い相手だぞ。"

	para "全力で"
	line "挑んでこい！"
	done

ViridianGymGuideWinText:
	text "すごいな、お前…"

	para "涙が出そうなほど"
	line "熱い勝負だったぜ。"
	cont "感動したぞ。"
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
