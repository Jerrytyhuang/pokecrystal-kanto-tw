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
	text "わたくしがイブキよ。"

	para "せかいさいきょうの"
	line "ドラゴンつかいね。"

	para "ポケモンリーグの"
	line "してんのうとも"
	cont "ごかくにたたかえるわ。"

	para "それでもわたくしに"
	line "ちょうせんするき？"

	para "……いいでしょう。"
	line "きなさい！"

	para "ジムリーダーとして"
	line "あいてがだれだろうと"
	cont "ぜんちからでいくわ！"
	done

ClairWinText:
	text "わたくしがまけたの？"

	para "しんじられない。"
	line "なんかのまちがいよ…"
	done

ClairText_GoToDragonsDen:
	text "まだみとめないわよ。"

	para "まけたとはいえ "
	line "ポケモンリーグに"
	cont "いどむしかくはないわ。"

	para "そう りゅうつかいの"
	line "しれんをうけなさい。"

	para "このジムのうらにある"
	line "りゅうのあなへいくのよ。"

	para "そこのまんなかに"
	line "ちいさなほこらがあるわ。"
	cont "そこへいきなさい。"

	para "きをゆるめてないって"
	line "しょうめいできたら "
	cont "あなたをみとめて"

	para "このジムバッジに"
	line "ふさわしいとみとめる！"
	done

ClairText_TooMuchToExpect:
	text "どうしたの？"

	para "あなたにはすこし"
	line "むずかしかったかしら？"
	done

BlackthornGymClairText_YouKeptMeWaiting:
	text "またせたわね！"

	para "ほら！うけとりなさい"
	done

BlackthornGymText_ReceivedTM24:
	text "<PLAYER>は"
	line "わざマシン24をえた！"
	done

BlackthornGymClairText_DescribeTM24:
	text "なかみは"
	line "りゅうのいぶきよ。"

	para "べ べつにわたくしのいきとは"
	line "かんけいないんだから！"

	para "いらないなら"
	line "もたなくてもいいのよ"
	done

BlackthornGymClairText_BagFull:
	text "なんだ バッグが"
	line "いっぱいなの？"
	done

BlackthornGymClairText_League:
	text "どうしたの？"

	para "ポケモンリーグに"
	line "ちょうせんするんでしょ？"

	para "ばしょをしらない"
	line "わけじゃないわよね？"

	para "ここからまず"
	line "ワカバタウンへもどって"

	para "ひがしへなみのりしなさい"
	line "けわしいみちよ。"

	para "ポケモンリーグで"
	line "まけないでよね！"

	para "まけるくらいなら"
	line "まけたわたくしがもっと"
	cont "くやしいんだから！"

	para "ぜんちからでいきなさい。"
	done

CooltrainermPaulSeenText:
	text "ドラゴンとたたかうのは"
	line "はじめてかしら？"

	para "どれほどつよいか"
	line "みせてあげるわ！"
	done

CooltrainermPaulBeatenText:
	text "わたくしのドラゴンが"
	line "まけたの？"
	done

CooltrainermPaulAfterBattleText:
	text "ワタルさまがまた"
	line "あなたにあいたいって"
	cont "ありえないわ！"
	done

CooltrainermMikeSeenText:
	text "わたくしがまけるかくりつ？"
	line "1もないわね！"
	done

CooltrainermMikeBeatenText:
	text "おかしいわ。"
	done

CooltrainermMikeAfterBattleText:
	text "じぶんにあしりないものが"
	line "わかったきがするわ。"

	para "おしえてくれてかんしゃね！"
	done

CooltrainerfLolaSeenText:
	text "ドラゴンはしんせいな"
	line "ポケモンなのだ。"

	para "せいめいのエネルギーに"
	line "みちあふれている。"

	para "ほんきでいどまないと"
	line "かつことはできぬぞ。"
	done

CooltrainerfLolaBeatenText:
	text "よくやった！"
	done

CooltrainerfLolaAfterBattleText:
	text "ドラゴンポケモンは"
	line "ドラゴンわざがにがてだ。"
	done

BlackthornGymGuideText:
	text "よう！みらいのおうじゃ！"

	para "ながいたびもようやく"
	line "ゴールがみえたな！"
	cont "まかせとけ！"

	para "イブキがつかうのは"
	line "しんぴてきでしんせいな"
	cont "ドラゴンポケモンだ。"

	para "ダメージをあたえるのも"
	line "いちくろうだぞ。"

	para "でもしってるか？"
	line "こおりタイプのわざが"
	cont "じゃくてんだそうだな。"
	done

BlackthornGymGuideWinText:
	text "イブキにかつとは"
	line "さすがだな！"

	para "あとはポケモンリーグ"
	line "にいどむだけだ。"

	para "チャンピオンまで"
	line "あといちほだぞ！"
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
