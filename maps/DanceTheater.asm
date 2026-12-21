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
	text "かわいいポケモンどすな"
	line "しょうぶでそのすがたを"
	cont "みせておくれやす？"
	done

KimonoGirlNaokoBeatenText:
	text "まあ おつよいのね。"
	done

KimonoGirlNaokoAfterBattleText:
	text "たのしいしょうぶどした。"
	line "またおあいできたら"
	cont "うれしいわ。"
	done

KimonoGirlSayoSeenText:
	text "いつもポケモンと"
	line "いっしょにおどるの。"

	para "もちろんしっかり"
	line "きたえてるんよ。"
	done

KimonoGirlSayoBeatenText:
	text "あら おしい！"
	line "あとすこしやったのに。"
	done

KimonoGirlSayoAfterBattleText:
	text "おどりも"
	line "ポケモンしょうぶも"

	para "リズムかんがとっても"
	line "たいせつどすえ。"
	done

KimonoGirlZukiSeenText:
	text "わたしのかんざし"
	line "きれいやろ？"

	para "あら わたしと"
	line "しょうぶしてくださるの？"
	done

KimonoGirlZukiBeatenText:
	text "たたかえるポケモンが"
	line "もうおりまへん……"
	done

KimonoGirlZukiAfterBattleText:
	text "まいつきかんざしのはなを"
	line "かえているんよ。"
	done

KimonoGirlKuniSeenText:
	text "あら かわいいおかた。"
	line "わたしとひとしょうぶ"
	cont "してみまへんか？"
	done

KimonoGirlKuniBeatenText:
	text "みためよりずっと"
	line "おつよいのね。"
	done

KimonoGirlKuniAfterBattleText:
	text "まいにちれんしゅうして"
	line "つよいとおもってたけど"

	para "まだまだどすな。"
	done

KimonoGirlMikiSeenText:
	text "おどりはきにはいった？"
	line "ポケモンしょうぶも"
	cont "とくいどすえ。"
	done

KimonoGirlMikiBeatenText:
	text "まあ しょうぶでも"
	line "おつよいのどすな！"
	done

KimonoGirlMikiAfterBattleText:
	text "おどりをみてくれる"
	line "おきゃくさんがいるから"
	cont "つづけていけるんよ。"

	para "ポケモンもいつも"
	line "はげましてくれるの。"
	done

SurfGuyNeverLeftAScratchText:
	text "まいこさんはおどりだけ"
	line "やなくポケモンしょうぶ"

	para "もすごいんよ。"

	para "まいかいいどんでるのに"
	line "まったくはが"
	cont "たたへんのや……"
	done

SurfGuyLadGiftText:
	text "ボウズ！まいこさんを"
	line "ぜんいんやっつけたら"

	para "わしから"
	line "プレゼントやるぞ。"
	done

SurfGuyLassieGiftText:
	text "おじょうちゃん！まいこを"
	line "ぜんいんやっつけたら"

	para "わしから"
	line "プレゼントやるぞ。"
	done

SurfGuyLikeADanceText:
	text "さっきのたたかいかたは"
	line "まるでおどりのようだ！"

	para "めったにみられん"
	line "すばらしいぶたいじゃ！"

	para "これをきみにやるよ。"
	line "えんりょせずうけとれ！"
	done

SurfGuySurfExplanationText:
	text "それは「なみのり」。"

	para "ポケモンがみずじょうを"
	line "およいですすめるわざじゃ。"
	done

SurfGuyElegantKimonoGirlsText:
	text "わたしのポケモンも"
	line "まいこさんみたいに"
	cont "ゆうがだといいな……"
	done

RhydonText:
	text "サイドン:ゴォーン"
	line "ゴォオオオン！"
	done

DanceTheaterCooltrainerMText:
	text "あのだんなさんいつも"
	line "サイドンをつれてるの"

	para "なみのりもおどりも"
	line "できるポケモンが"
	cont "ほしいんだって。"

	para "シンクロナイズドでも"
	line "させるつもりかしら？"
	done

DanceTheaterGrannyText:
	text "まいこさんってほんとうに"
	line "きれいよね……"

	para "でもすごくきびしい"
	line "けいこをしてる"
	cont "らしいわ。"

	para "いろんなれいぎさほうも"
	line "みにつけてぶたいにたつの"

	para "こころからすきなら"
	line "なんでもできるもの"
	cont "なのよね。"
	done

DanceTheaterFancyPanelText:
	text "はなのえがきれいに"
	line "えがかれたはなやかな"
	cont "びょうぶだ。"
	done

DanceTheaterAlreadyHaveHMText:
	text "おお もうもっとるか"
	line "ならほかのひとにやるわ。"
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
