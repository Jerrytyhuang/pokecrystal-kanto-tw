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
	text "私がイブキよ。"

	para "世界最強の"
	line "ドラゴン使いね。"

	para "ポケモンリーグの"
	line "四天王とも"
	cont "ごかくに戦えるわ。"

	para "それでも私に"
	line "ちょうせんする気？"

	para "……いいでしょう。"
	line "来なさい！"

	para "ジムリーダーとして"
	line "相手がだれだろうと"
	cont "全力でいくわ！"
	done

ClairWinText:
	text "私が負けたの？"

	para "信じられない。"
	line "何かの間ちがいよ…"
	done

ClairText_GoToDragonsDen:
	text "まだ認めないわよ。"

	para "負けたとはいえ、"
	line "ポケモンリーグに"
	cont "いどむ資格はないわ"
	cont "。"

	para "そう、りゅうつかい"
	line "の"
	cont "試練を受けなさい。"

	para "このジムの裏にある"
	line "りゅうの穴へ行くの"
	cont "よ。"

	para "そこの真ん中に"
	line "小さなほこらがある"
	cont "わ。"
	cont "そこへ行きなさい。"

	para "気をゆるめてないっ"
	line "て"
	cont "証明できたら、"
	cont "あなたを認めて"

	para "このジムバッジに"
	line "ふさわしいと認める"
	cont "！"
	done

ClairText_TooMuchToExpect:
	text "どうしたの？"

	para "あなたには少し"
	line "難しかったかしら？"
	done

BlackthornGymClairText_YouKeptMeWaiting:
	text "待たせたわね！"

	para "ほら！受け取りなさ"
	line "い"
	done

BlackthornGymText_ReceivedTM24:
	text "<PLAYER>は"
	line "わざマシン24を得た"
	cont "！"
	done

BlackthornGymClairText_DescribeTM24:
	text "中身は"
	line "りゅうのいぶきよ。"

	para "べ、別に私の息とは"
	line "関係ないんだから！"

	para "いらないなら"
	line "持たなくてもいいの"
	cont "よ"
	done

BlackthornGymClairText_BagFull:
	text "なんだ、バッグが"
	line "いっぱいなの？"
	done

BlackthornGymClairText_League:
	text "どうしたの？"

	para "ポケモンリーグに"
	line "ちょうせんするんで"
	cont "しょ？"

	para "場所を知らない"
	line "わけじゃないわよね"
	cont "？"

	para "ここからまず"
	line "ワカバタウンへもど"
	cont "って"

	para "東へなみのりしなさ"
	line "い"
	cont "険しい道よ。"

	para "ポケモンリーグで"
	line "負けないでよね！"

	para "負けるくらいなら"
	line "負けた私がもっと"
	cont "くやしいんだから！"

	para "全力でいきなさい。"
	done

CooltrainermPaulSeenText:
	text "ドラゴンと戦うのは"
	line "初めてかしら？"

	para "どれほど強いか"
	line "見せてあげるわ！"
	done

CooltrainermPaulBeatenText:
	text "私のドラゴンが"
	line "負けたの？"
	done

CooltrainermPaulAfterBattleText:
	text "ワタル様がまた"
	line "あなたに会いたいっ"
	cont "て"
	cont "ありえないわ！"
	done

CooltrainermMikeSeenText:
	text "私が負ける確率？"
	line "1%もないわね！"
	done

CooltrainermMikeBeatenText:
	text "おかしいわ。"
	done

CooltrainermMikeAfterBattleText:
	text "自分に足りないもの"
	line "が"
	cont "分かった気がするわ"
	cont "。"

	para "教えてくれて感謝ね"
	line "！"
	done

CooltrainerfLolaSeenText:
	text "ドラゴンは神聖な"
	line "ポケモンなのだ。"

	para "生命のエネルギーに"
	line "満ちあふれている。"

	para "本気でいどまないと"
	line "勝つことはできぬぞ"
	cont "。"
	done

CooltrainerfLolaBeatenText:
	text "よくやった！"
	done

CooltrainerfLolaAfterBattleText:
	text "ドラゴンポケモンは"
	line "ドラゴン技がにがて"
	cont "だ。"
	done

BlackthornGymGuideText:
	text "よう！未来の王者！"

	para "長い旅もようやく"
	line "ゴールが見えたな！"
	cont "任せとけ！"

	para "イブキが使うのは"
	line "神秘的で神聖な"
	cont "ドラゴンポケモンだ"
	cont "。"

	para "ダメージをあたえる"
	line "のも"
	cont "一苦労だぞ。"

	para "でも知ってるか？"
	line "氷タイプの技が"
	cont "弱点だそうだな。"
	done

BlackthornGymGuideWinText:
	text "イブキに勝つとは"
	line "さすがだな！"

	para "あとはポケモンリー"
	line "グ"
	cont "にいどむだけだ。"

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
