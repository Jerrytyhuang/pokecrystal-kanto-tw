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
	text "グりーン「よお"
	line "きたな"

	para "グレンじゃちょっと"
	line "ナーバスにな<KOUGEKI>け"
	cont "どいまはむしょうに"
	cont "た高いたいきぶん"
	cont "だぜ！"

	para "<……><……><……>"

	para "おまえがジョウトの"
	line "ジムを全部せいは"
	cont "した<TM>？"

	para "ジョウトのレべルが"
	line "ひくいんじゃねえ"
	cont "のか？"

	para "まあいいさたたかえ"
	line "ばわかることだおま"
	cont "えの実力がホンモノ"
	cont "かどうかはな！"

	para "いくぜ！ジョウトの"
	line "チャンピオン！"

	para "実力があるか"
	line "勝負で確かめて"
	cont "やるぜ！"

	para "かくごはいいか、"
	line "ジョウトの王者よ？"
	done

LeaderBlueWinText:
	text "グりーン「バカ"
	line "なっ！"

	para "オレがこんなヤツに"
	line "負けるなんてっ！！"

	para "<……><……><……><……>"
	line "ちっしょうがねえ"
	cont "ほらグりーンバッジ"
	cont "だおまえにやるよ！"

	para "ちっ、仕方ない…"
	line "持<TM>けーー"
	cont "グリーンバッジだ。"
	done

Text_ReceivedEarthBadge:
	text "<PLAYER>は"
	line "グりーンからグ"
	cont "りーンバッジをも"
	cont "ら<KOUGEKI>！"
	done

LeaderBlueAfterText:
	text "グりーン"
	line "「<……><……><……>"

	para "オレが町が<TM>た"
	line "よおまえはほんもの"
	cont "だよ強い<TRAINER>"
	cont "だ！すなおにみと"
	cont "めるぜ！"

	para "だがな！忘れるな！"

	para "いつかオレがおまえ"
	line "をたおすからなっ！"
	done

LeaderBlueEpilogueText:
	text "グりーン「いいか！"

	para "オレがたおすまで負"
	line "けるんじゃねーぞ！"
	done

ViridianGymGuideText:
	text "おーす！みらいの"
	line "チャンピオン！ちょ"
	cont "うしはどうだい？こ"
	cont "うちょうそうだな！"

	para "3ねんまえ"
	line "チャンピオンと"
	cont "戦<KOUGEKI>おとこがこの"
	cont "ジムのりーダーだ"

	para "てごわいぜ！"
	line "がんばれよ！"

	para "手強い相手だぞ。"

	para "全力で"
	line "いどんでこい！"
	done

ViridianGymGuideWinText:
	text "さすが強いねっ！"
	line "オレなみだがでてき"
	cont "たよかんどうてきな"
	cont "勝負だ<KOUGEKI>ぜ！"

	para "なみだが出そうなほ"
	line "ど"
	cont "熱い勝負だ<KOUGEKI>ぜ。"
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
