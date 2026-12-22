	object_const_def
	const BLACKTHORNGYM1F_CLAIR
	const BLACKTHORNGYM1F_COOLTRAINER_M1
	const BLACKTHORNGYM1F_COOLTRAINER_M2
	const BLACKTHORNGYM1F_COOLTRAINER_F
	const BLACKTHORNGYM1F_GYM_GUIDE

BlackthornGym1F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, BlackthornGym1FBouldersCallback

BlackthornGym1FBouldersCallback:
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_1
	iffalse .skip1
	changeblock 8, 2, $3b ; fallen boulder 2
.skip1
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_2
	iffalse .skip2
	changeblock 2, 4, $3a ; fallen boulder 1
.skip2
	checkevent EVENT_BOULDER_IN_BLACKTHORN_GYM_3
	iffalse .skip3
	changeblock 8, 6, $3b ; fallen boulder 2
.skip3
	endcallback

BlackthornGymClairScript:
	faceplayer
	opentext
	checkflag ENGINE_RISINGBADGE
	iftrue .AlreadyGotBadge
	checkevent EVENT_BEAT_CLAIR
	iftrue .FightDone
	writetext ClairIntroText
	waitbutton
	closetext
	winlosstext ClairWinText, 0
	loadtrainer CLAIR, CLAIR1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_CLAIR
	opentext
	writetext ClairText_GoToDragonsDen
	waitbutton
	closetext
	setevent EVENT_BEAT_COOLTRAINERM_PAUL
	setevent EVENT_BEAT_COOLTRAINERM_CODY
	setevent EVENT_BEAT_COOLTRAINERM_MIKE
	setevent EVENT_BEAT_COOLTRAINERF_FRAN
	setevent EVENT_BEAT_COOLTRAINERF_LOLA
	clearevent EVENT_MAHOGANY_MART_OWNERS
	setevent EVENT_BLACKTHORN_CITY_GRAMPS_BLOCKS_DRAGONS_DEN
	clearevent EVENT_BLACKTHORN_CITY_GRAMPS_NOT_BLOCKING_DRAGONS_DEN
	end

.FightDone:
	writetext ClairText_TooMuchToExpect
	waitbutton
	closetext
	end

.AlreadyGotBadge:
	checkevent EVENT_GOT_TM24_DRAGONBREATH
	iftrue .GotTM24
	writetext BlackthornGymClairText_YouKeptMeWaiting
	promptbutton
	giveitem TM_DRAGONBREATH
	iffalse .BagFull
	getitemname STRING_BUFFER_3, TM_DRAGONBREATH
	writetext BlackthornGymText_ReceivedTM24
	playsound SFX_ITEM
	waitsfx
	itemnotify
	setevent EVENT_GOT_TM24_DRAGONBREATH
	writetext BlackthornGymClairText_DescribeTM24
	promptbutton
	sjump .GotTM24

.BagFull:
	writetext BlackthornGymClairText_BagFull
	waitbutton
	closetext
	end

.GotTM24:
	writetext BlackthornGymClairText_League
	waitbutton
	closetext
	end

TrainerCooltrainermPaul:
	trainer COOLTRAINERM, PAUL, EVENT_BEAT_COOLTRAINERM_PAUL, CooltrainermPaulSeenText, CooltrainermPaulBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermPaulAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainermMike:
	trainer COOLTRAINERM, MIKE, EVENT_BEAT_COOLTRAINERM_MIKE, CooltrainermMikeSeenText, CooltrainermMikeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainermMikeAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerfLola:
	trainer COOLTRAINERF, LOLA, EVENT_BEAT_COOLTRAINERF_LOLA, CooltrainerfLolaSeenText, CooltrainerfLolaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CooltrainerfLolaAfterBattleText
	waitbutton
	closetext
	end

BlackthornGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_CLAIR
	iftrue .BlackthornGymGuideWinScript
	writetext BlackthornGymGuideText
	waitbutton
	closetext
	end

.BlackthornGymGuideWinScript:
	writetext BlackthornGymGuideWinText
	waitbutton
	closetext
	end

BlackthornGymStatue:
	checkflag ENGINE_RISINGBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, CLAIR, CLAIR1
	jumpstd GymStatue2Script

ClairIntroText:
	text "私はイブキ！"

	para "世界で一番の"
	line "ドラゴンつかいよ"

	para "実力も<POKEMON>"
	line "りーグ四天王に"
	cont "だ<TM>負けてなんか"
	cont "ないわよ！どうそれ"
	cont "でも戦うの？"

	para "<……>そうわか<KOUGEKI>"
	line "わじゃはじめ"
	cont "ましょう！"

	para "私もジムりーダーと"
	line "して全力で相手して"
	cont "あげる！"

	para "ジムリーダーとして"
	line "相手がだれだろうと"
	cont "全力でいくわ！"
	done

ClairWinText:
	text "この私が負けるなん"
	line "て<……>"

	para "しんじられないなに"
	line "かのまちがいよ<……>"
	done

ClairText_GoToDragonsDen:
	text "私はみとめないわ"

	para "負けていうのも"
	line "なんだけどあなたの"
	cont "かんがえかたじゃ"
	cont "<POKEMON>りーグに"
	cont "ちょうせんなんて"
	cont "むりよ"

	para "<……>そうだわ！"

	para "この<POKEMON>ジムの"
	line "うらにりゅうのあ"
	cont "なとよばれる場所が"
	cont "あるの"

	para "ちゅうおうにほこ"
	line "らがあるからそこへ"
	cont "いきなさい"

	para "もしそこであなたが"
	line "あまいかんがえをか"
	cont "えられたなら"

	para "ジムバッジを"
	line "わたすにふさわしい"
	cont "<TRAINER>としてみ"
	cont "とめてあげるわ！"
	done

ClairText_TooMuchToExpect:
	text "どうしたの？"

	para "やっぱりあなたじゃ"
	line "むりかしら？"
	done

BlackthornGymClairText_YouKeptMeWaiting:
	text "おそいわよ！さっさ"
	line "とうけとりなさい！"

	para "ほら！受け取り"
	line "なさい"
	done

BlackthornGymText_ReceivedTM24:
	text "<PLAYER>はイブキ"
	line "からわざマシン24を"
	cont "もら<KOUGEKI>！"
	done

BlackthornGymClairText_DescribeTM24:
	text "中に入っ<WATASHI>のは"
	line "りゅうのいぶき"

	para "<……>べつにシャレ"
	line "じゃないわよいら"
	cont "ないならむりして"
	cont "持<TM>いかなくても"
	cont "いいのよ"

	para "いらないなら持たな"
	line "くてもいいのよ"
	done

BlackthornGymClairText_BagFull:
	text "なによ！せいりされ"
	line "てないじゃないの！"
	done

BlackthornGymClairText_League:
	text "どうしたの？"
	line "<POKEMON>りーグに"
	cont "むかうんでしょう？"

	para "場所は知<TM>るの？"

	para "ここからだと"
	line "そうね…まずは"
	cont "ワカバタウンに"
	cont "いくといいわ"

	para "そこからなみのりで"
	line "ずっと東にすすんで"
	cont "いけば<POKEMON>"
	cont "りーグにとうちゃ"
	cont "くするわでも厳しい"
	cont "道のりになるわよ"

	para "それと…<POKEMON>"
	line "りーグでも負ける"
	cont "ことはゆるさないか"
	cont "らね！"

	para "そうでないと負けた"
	line "私がみじめになる"
	cont "でしょ！"

	para "…がんばりなさい"

	para "全力でいきなさい。"
	done

CooltrainermPaulSeenText:
	text "はじめて戦う"
	line "ドラゴンつかいの"
	cont "強さおもいしるが"
	cont "いい！"

	para "どれほど強いか"
	line "見せてあげるわ！"
	done

CooltrainermPaulBeatenText:
	text "ボクのドラゴンが"
	line "負けるなんて！"
	done

CooltrainermPaulAfterBattleText:
	text "えっ！ワタルさまに"
	line "またあおう<TM>"
	cont "いわれたのかい？"
	cont "まさか…そんなは"
	cont "ずないよ！"
	done

CooltrainermMikeSeenText:
	text "ぼくが負けるようそ"
	line "なんて1パーセント"
	cont "もないね！"
	done

CooltrainermMikeBeatenText:
	text "おかしいなあ"
	done

CooltrainermMikeAfterBattleText:
	text "自分のみじゅくさを"
	line "おもい知<KOUGEKI>それを"
	cont "教えてくれたきみに"
	cont "かんしゃするぜ！"

	para "教えてくれて"
	line "感謝ね！"
	done

CooltrainerfLolaSeenText:
	text "ドラゴンはせいなる"
	line "生き物せいめいりょ"
	cont "くあふれた<POKEMON>"
	cont "ほんきでこないと"
	cont "たおせないわよ！"

	para "生命のエネルギーに"
	line "満ちあふれ<WATASHI>。"

	para "本気でいどまないと"
	line "勝つことはで"
	cont "きぬぞ。"
	done

CooltrainerfLolaBeatenText:
	text "なかなかやる"
	line "じゃない"
	done

CooltrainerfLolaAfterBattleText:
	text "そうねドラゴンが"
	line "にがてなのは"
	cont "ドラゴンタイプの"
	cont "わざなの"
	done

BlackthornGymGuideText:
	text "おーす！みらいの"
	line "チャンピオン！"

	para "ようやくここまで"
	line "きたなもうひと"
	cont "いきだ！おれも"
	cont "協力するぜ！"

	para "イブキが使う"
	line "<POKEMON>は伝説の"
	cont "生き物せいなる"
	cont "ドラゴン<POKEMON>！"

	para "ちょっとやそっと"
	line "じゃダメージを"
	cont "あたえられない！"

	para "<……>だがなこおり"
	line "タイプのわざに"
	cont "は弱い<TM>はなし"
	cont "だぜ！"
	done

BlackthornGymGuideWinText:
	text "イブキにかつなんて"
	line "たいしたもんだぜ！"

	para "あとは<POKEMON>"
	line "りーグにちょ"
	cont "うせん！めざせ"
	cont "チャンピオン！だな"

	para "チャンピオンまで"
	line "あと一歩だぞ！"
	done

BlackthornGym1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, BLACKTHORN_CITY, 1
	warp_event  5, 17, BLACKTHORN_CITY, 1
	warp_event  1,  7, BLACKTHORN_GYM_2F, 1
	warp_event  7,  9, BLACKTHORN_GYM_2F, 2
	warp_event  2,  6, BLACKTHORN_GYM_2F, 3
	warp_event  7,  7, BLACKTHORN_GYM_2F, 4
	warp_event  7,  6, BLACKTHORN_GYM_2F, 5

	def_coord_events

	def_bg_events
	bg_event  3, 15, BGEVENT_READ, BlackthornGymStatue
	bg_event  6, 15, BGEVENT_READ, BlackthornGymStatue

	def_object_events
	object_event  5,  3, SPRITE_CLAIR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, BlackthornGymClairScript, -1
	object_event  6,  6, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerCooltrainermMike, -1
	object_event  1, 14, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerCooltrainermPaul, -1
	object_event  9,  2, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerCooltrainerfLola, -1
	object_event  7, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BlackthornGymGuideScript, -1
