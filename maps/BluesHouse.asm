	object_const_def
	const BLUESHOUSE_DAISY
	const BLUESHOUSE_PIKACHU

BluesHouse_MapScripts:
	def_scene_scripts

	def_callbacks

DaisyScript:
	faceplayer
	opentext
	readvar VAR_HOUR
	ifequal 15, .ThreePM
	checkevent EVENT_KANTO_ERA_GSC_BIT
	iftrue .GSC
	writetext DaisyHelloEra1Text
	waitbutton
	closetext
	end
.GSC:
	writetext DaisyHelloText
	waitbutton
	closetext
	end

.ThreePM:
	checkflag ENGINE_DAISYS_GROOMING
	iftrue .AlreadyGroomedMon
	writetext DaisyOfferGroomingText
	yesorno
	iffalse .Refused
	writetext DaisyWhichMonText
	waitbutton
	special DaisysGrooming
	ifequal $0, .Refused
	ifequal $1, .CantGroomEgg
	setflag ENGINE_DAISYS_GROOMING
	writetext DaisyAlrightText
	waitbutton
	closetext
	special FadeOutToWhite
	playmusic MUSIC_HEAL
	pause 60
	special FadeInFromWhite
	special RestartMapMusic
	opentext
	writetext GroomedMonLooksContentText
	special PlayCurMonCry
	promptbutton
	writetext DaisyAllDoneText
	waitbutton
	closetext
	end

.AlreadyGroomedMon:
	writetext DaisyAlreadyGroomedText
	waitbutton
	closetext
	end

.Refused:
	writetext DaisyRefusedText
	waitbutton
	closetext
	end

.CantGroomEgg:
	writetext DaisyCantGroomEggText
	waitbutton
	closetext
	end

DaisyHelloEra1Text:
	text "ナナミ「<POKEMON>も"
	line "いき<WATASHI>のよ！"

	para "つかれたときは"
	line "ちゃんとやすませて"
	cont "あげてね。"
	done

DaisyHelloText:
	text "ナナミ「やあ！"
	line "おとうとはトキワの"

	para "ジムリーダーなの。"

	para "でもよくでかけるか"
	line "ら<TRAINER>の"
	cont "みんなが"
	para "こま<TM>るみたい。"
	done

DaisyOfferGroomingText:
	text "ナナミ「ちょうどい"
	line "いところにきたわ！"
	para "いまおちゃをいれ"
	line "るの。"

	para "いっしょにどう？"

	para "あら<POKEMON>がすこ"
	line "しよごれてるわ。"

	para "1ぴきブラッシング"
	line "してあげようか？"
	done

DaisyWhichMonText:
	text "ナナミ「どのこを"
	line "ブラッシングする？"
	done

DaisyAlrightText:
	text "ナナミ「よしすぐに"
	line "きれいにするわ"
	done

GroomedMonLooksContentText:
	text_ram wStringBuffer3
	text "と<TM>も気持ちよさ"
	line "そう。"
	done

DaisyAllDoneText:
	text "ナナミ「はいで"
	line "きあがり！"

	para "見てみてきれいに"
	line "な<KOUGEKI>でしょ"

	para "と<TM>もかわいい"
	line "<POKEMON>ね。"
	done

DaisyAlreadyGroomedText:
	text "ナナミ「毎日この"
	line "時間におちゃなの"

	para "いっしょにどうぞ。"
	done

DaisyRefusedText:
	text "ナナミ「しないの？"
	line "じゃあおちゃに"

	para "しましょう。"
	done

DaisyCantGroomEggText:
	text "ナナミ「ごめんね"
	line "タマゴはできな"
	cont "いの。"
	done

BluesHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, PALLET_TOWN, 2
	warp_event  3,  7, PALLET_TOWN, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_DAISY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DaisyScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
