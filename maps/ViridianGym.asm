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
	text "グりーン「よお きたな"

	para "グレンじゃ ちょっと"
	line "ナーバスに なった けど"
	cont "いまは むしょうに"
	cont "たたかいたい きぶん だぜ！"

	para "<……> <……> <……>"

	para "おまえが ジョウトのジムを"
	line "ぜんぶ せいは したって？"

	para "ジョウトの レべルが"
	line "ひくいんじゃ ねえのか？"

	para "まあ いいさ"
	line "たたかえば わかることだ"
	cont "おまえの じつりょくが"
	cont "ホンモノか どうかはな！"

	para "いくぜ！"
	line "ジョウトの チャンピオン！"
	done

LeaderBlueWinText:
	text "グりーン「バカなっ！"

	para "オレが こんな ヤツに"
	line "まける なんてっ！！"

	para "<……> <……> <……>"
	line "<……> ちっ しょうがねえ"
	cont "ほら グりーンバッジだ"
	cont "おまえに やるよ！"
	done

Text_ReceivedEarthBadge:
	text "<PLAYER>は グりーンから"
	line "グりーンバッジを もらった！"
	done

LeaderBlueAfterText:
	text "グりーン「<……> <……> <……>"

	para "オレが まちがってたよ"
	line "おまえは ほんもの だよ"
	cont "つよい トレーナーだ！"
	cont "すなおに みとめるぜ！"

	para "だがな！"
	line "わすれるな！"

	para "いつか オレが おまえを"
	line "たおすからなっ！"
	done

LeaderBlueEpilogueText:
	text "グりーン「いいか！"

	para "オレが たおすまで"
	line "まけるんじゃねーぞ！"
	done

ViridianGymGuideText:
	text "おーす！"
	line "みらいの チャンピオン！"
	cont "ちょうしは どうだい？"
	cont "こうちょう そうだな！"

	para "３ねんまえ チャンピオンと"
	line "たたかった おとこが"
	cont "この ジムの りーダーだ"

	para "てごわいぜ！"
	line "がんばれよ！"
	done

ViridianGymGuideWinText:
	text "さすが つよいねっ！"
	line "オレ なみだが でてきたよ"
	cont "かんどうてきな しょうぶ だったぜ！"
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
