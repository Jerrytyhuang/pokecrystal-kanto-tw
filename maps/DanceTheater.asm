	object_const_def
	const DANCETHEATER_KIMONO_GIRL1
	const DANCETHEATER_KIMONO_GIRL2
	const DANCETHEATER_KIMONO_GIRL3
	const DANCETHEATER_KIMONO_GIRL4
	const DANCETHEATER_KIMONO_GIRL5
	const DANCETHEATER_GENTLEMAN
	const DANCETHEATER_RHYDON
	const DANCETHEATER_COOLTRAINER_M
	const DANCETHEATER_GRANNY

DanceTheater_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerKimonoGirlNaoko:
	trainer KIMONO_GIRL, NAOKO, EVENT_BEAT_KIMONO_GIRL_NAOKO, KimonoGirlNaokoSeenText, KimonoGirlNaokoBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext KimonoGirlNaokoAfterBattleText
	waitbutton
	closetext
	end

TrainerKimonoGirlSayo:
	trainer KIMONO_GIRL, SAYO, EVENT_BEAT_KIMONO_GIRL_SAYO, KimonoGirlSayoSeenText, KimonoGirlSayoBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext KimonoGirlSayoAfterBattleText
	waitbutton
	closetext
	end

TrainerKimonoGirlZuki:
	trainer KIMONO_GIRL, ZUKI, EVENT_BEAT_KIMONO_GIRL_ZUKI, KimonoGirlZukiSeenText, KimonoGirlZukiBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext KimonoGirlZukiAfterBattleText
	waitbutton
	closetext
	end

TrainerKimonoGirlKuni:
	trainer KIMONO_GIRL, KUNI, EVENT_BEAT_KIMONO_GIRL_KUNI, KimonoGirlKuniSeenText, KimonoGirlKuniBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext KimonoGirlKuniAfterBattleText
	waitbutton
	closetext
	end

TrainerKimonoGirlMiki:
	trainer KIMONO_GIRL, MIKI, EVENT_BEAT_KIMONO_GIRL_MIKI, KimonoGirlMikiSeenText, KimonoGirlMikiBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext KimonoGirlMikiAfterBattleText
	waitbutton
	closetext
	end

DanceTheaterSurfGuy:
	faceplayer
	opentext
	writetext SurfGuyNeverLeftAScratchText
	promptbutton
	checkevent EVENT_GOT_HM03_SURF
	iftrue SurfGuyAlreadyGaveSurf
	checkevent EVENT_BEAT_KIMONO_GIRL_NAOKO
	iffalse .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_SAYO
	iffalse .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_ZUKI
	iffalse .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_KUNI
	iffalse .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_MIKI
	iffalse .KimonoGirlsUndefeated
	sjump .GetSurf

.KimonoGirlsUndefeated:
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .PlayerIsFemale
	writetext SurfGuyLadGiftText
	waitbutton
	closetext
	end

.PlayerIsFemale:
	writetext SurfGuyLassieGiftText
	waitbutton
	closetext
	end

.GetSurf:
	checkitem HM_SURF
	iftrue .AlreadyHaveSurfHM
	writetext SurfGuyLikeADanceText
	promptbutton
	verbosegiveitem HM_SURF
	setevent EVENT_GOT_HM03_SURF
	writetext SurfGuySurfExplanationText
	waitbutton
	closetext
	end

.AlreadyHaveSurfHM:
	writetext DanceTheaterAlreadyHaveHMText
	setevent EVENT_GOT_HM03_SURF
	waitbutton
	closetext
	end

SurfGuyAlreadyGaveSurf:
	writetext SurfGuyElegantKimonoGirlsText
	waitbutton
	closetext
	end

DanceTheaterRhydon:
	opentext
	writetext RhydonText
	cry RHYDON
	waitbutton
	closetext
	end

DanceTheaterCooltrainerMScript:
	jumptextfaceplayer DanceTheaterCooltrainerMText

DanceTheaterGrannyScript:
	jumptextfaceplayer DanceTheaterGrannyText

DanceTheaterFancyPanel:
	jumptext DanceTheaterFancyPanelText

KimonoGirlNaokoSeenText:
	text "かわいい<POKEMON>"
	line "どすな勝負でその"
	cont "すがたを見せておく"
	cont "れやす？"
	done

KimonoGirlNaokoBeatenText:
	text "まあお強いのね。"
	done

KimonoGirlNaokoAfterBattleText:
	text "楽しい勝負どした。"
	line "またおあいできたら"
	cont "うれしいわ。"
	done

KimonoGirlSayoSeenText:
	text "いつも<POKEMON>と"
	line "いっしょにおど"
	cont "るの。"

	para "もちろんしっか"
	line "りきたえてるんよ。"
	done

KimonoGirlSayoBeatenText:
	text "あらおしい！あと"
	line "すこしや<KOUGEKI>のに。"
	done

KimonoGirlSayoAfterBattleText:
	text "おどりも<POKEMON>"
	line "勝負も"

	para "リズムかんがと<TM>"
	line "も大切どすえ。"
	done

KimonoGirlZukiSeenText:
	text "私のかんざしきれい"
	line "やろ？"

	para "あら私と勝負してく"
	line "ださるの？"
	done

KimonoGirlZukiBeatenText:
	text "たたかえる<POKEMON>"
	line "がもうおりまへ"
	cont "ん<……>"
	done

KimonoGirlZukiAfterBattleText:
	text "まいつきかんざしの"
	line "はなをかえ<WATASHI>"
	cont "んよ。"
	done

KimonoGirlKuniSeenText:
	text "あらかわいいおか"
	line "た。私とひと"
	cont "勝負してみまへ"
	cont "んか？"
	done

KimonoGirlKuniBeatenText:
	text "みためよりずっと"
	line "お強いのね。"
	done

KimonoGirlKuniAfterBattleText:
	text "毎日練習して強いと"
	line "思<TM>たけど"

	para "まだまだどすな。"
	done

KimonoGirlMikiSeenText:
	text "おどりはきに"
	line "入<KOUGEKI>？<POKEMON>"
	cont "勝負もとくいど"
	cont "すえ。"
	done

KimonoGirlMikiBeatenText:
	text "まあ勝負でもお"
	line "強いのどすな！"
	done

KimonoGirlMikiAfterBattleText:
	text "おどりをみてくれ"
	line "るおきゃくさんが"
	cont "いるからつづけてい"
	cont "けるんよ。"

	para "<POKEMON>もいつもは"
	line "げましてくれるの。"
	done

SurfGuyNeverLeftAScratchText:
	text "まいこさんは"
	line "おどりだけやなく"
	cont "<POKEMON>勝負"

	para "もすごいんよ。"

	para "まいかいいどんで"
	line "るのにま<KOUGEKI>くはが"
	cont "たたへんのや<……>"
	done

SurfGuyLadGiftText:
	text "ボウズ！まいこさ"
	line "んをぜんいんやっつ"
	cont "けたら"

	para "わしからプレゼント"
	line "やるぞ。"
	done

SurfGuyLassieGiftText:
	text "おじょうちゃん！"
	line "まいこをぜんいん"
	cont "やっつけたら"

	para "わしからプレゼント"
	line "やるぞ。"
	done

SurfGuyLikeADanceText:
	text "さっきのた高いか"
	line "たはまるでおどりの"
	cont "ようだ！"

	para "め<KOUGEKI>にみられん"
	line "素晴らしいぶたい"
	cont "じゃ！"

	para "これをきみにや"
	line "るよ。えんりょせず"
	cont "うけとれ！"
	done

SurfGuySurfExplanationText:
	text "それは「なみの"
	line "り」。"

	para "<POKEMON>がす以上を"
	line "泳いですすめるわざ"
	cont "じゃ。"
	done

SurfGuyElegantKimonoGirlsText:
	text "私の<POKEMON>もまい"
	line "こさんみたいにゆう"
	cont "がだといいな<……>"
	done

RhydonText:
	text "サイドン:"
	line "ゴォーンゴォ"
	cont "オオオン！"
	done

DanceTheaterCooltrainerMText:
	text "あのだんなさん"
	line "いつもサイドンを"
	cont "つれてるの"

	para "なみのりもおどりも"
	line "できる<POKEMON>が"
	cont "ほしいんだ<TM>。"

	para "シンクロナイズドで"
	line "もさせるつもりか"
	cont "しら？"
	done

DanceTheaterGrannyText:
	text "まいこさん<TM>"
	line "本当にきれいよ"
	cont "ね<……>"

	para "でもすごく厳しい"
	line "けいこをしてるらし"
	cont "いわ。"

	para "いろんなれいぎさほ"
	line "うもみにつけてぶた"
	cont "いにたつの"

	para "心からすきならなん"
	line "でもできるものなの"
	cont "よね。"
	done

DanceTheaterFancyPanelText:
	text "花のえがきれいに"
	line "えがかれたはなやか"
	cont "なびょうぶだ。"
	done

DanceTheaterAlreadyHaveHMText:
	text "おおもうもっとるか"
	line "ならほかのひとにや"
	cont "るわ。"
	done

DanceTheater_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5, 13, ECRUTEAK_CITY, 8
	warp_event  6, 13, ECRUTEAK_CITY, 8

	def_coord_events

	def_bg_events
	bg_event  5,  6, BGEVENT_UP, DanceTheaterFancyPanel
	bg_event  6,  6, BGEVENT_UP, DanceTheaterFancyPanel

	def_object_events
	object_event  0,  2, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 0, TrainerKimonoGirlNaoko, -1
	object_event  2,  1, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 0, TrainerKimonoGirlSayo, -1
	object_event  6,  2, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerKimonoGirlZuki, -1
	object_event  9,  1, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 0, TrainerKimonoGirlKuni, -1
	object_event 11,  2, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 0, TrainerKimonoGirlMiki, -1
	object_event  7, 10, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DanceTheaterSurfGuy, -1
	object_event  6,  8, SPRITE_RHYDON, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, DanceTheaterRhydon, -1
	object_event 10, 10, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, DanceTheaterCooltrainerMScript, -1
	object_event  3,  6, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DanceTheaterGrannyScript, -1
