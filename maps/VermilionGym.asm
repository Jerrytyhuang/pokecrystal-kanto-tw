	object_const_def
	const VERMILIONGYM_SURGE
	const VERMILIONGYM_GENTLEMAN
	const VERMILIONGYM_ROCKER
	const VERMILIONGYM_SUPER_NERD
	const VERMILIONGYM_GYM_GUIDE

VermilionGym_MapScripts:
	def_scene_scripts

	def_callbacks

VermilionGymSurgeScript:
	faceplayer
	opentext
	checkflag ENGINE_THUNDERBADGE
	iftrue .FightDone
	writetext LtSurgeIntroText
	waitbutton
	closetext
	winlosstext LtSurgeWinLossText, 0
	loadtrainer LT_SURGE, LT_SURGE1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_LTSURGE
	setevent EVENT_BEAT_GENTLEMAN_GREGORY
	setevent EVENT_BEAT_GUITARIST_VINCENT
	setevent EVENT_BEAT_JUGGLER_HORTON
	opentext
	writetext ReceivedThunderBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_THUNDERBADGE
	writetext LtSurgeThunderBadgeText
	waitbutton
	closetext
	end

.FightDone:
	writetext LtSurgeFightDoneText
	waitbutton
	closetext
	end

TrainerGentlemanGregory:
	trainer GENTLEMAN, GREGORY, EVENT_BEAT_GENTLEMAN_GREGORY, GentlemanGregorySeenText, GentlemanGregoryBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GentlemanGregoryAfterBattleText
	waitbutton
	closetext
	end

TrainerGuitaristVincent:
	trainer GUITARIST, VINCENT, EVENT_BEAT_GUITARIST_VINCENT, GuitaristVincentSeenText, GuitaristVincentBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GuitaristVincentAfterBattleText
	waitbutton
	closetext
	end

TrainerJugglerHorton:
	trainer JUGGLER, HORTON, EVENT_BEAT_JUGGLER_HORTON, JugglerHortonSeenText, JugglerHortonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext JugglerHortonAfterBattleText
	waitbutton
	closetext
	end

VermilionGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_LTSURGE
	iftrue .VermilionGymGuideWinScript
	writetext VermilionGymGuideText
	waitbutton
	closetext
	end

.VermilionGymGuideWinScript:
	writetext VermilionGymGuideWinText
	waitbutton
	closetext
	end

VermilionGymTrashCan:
	jumptext VermilionGymTrashCanText

VermilionGymStatue:
	checkflag ENGINE_THUNDERBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, LT_SURGE, LT_SURGE1
	jumpstd GymStatue2Script

LtSurgeIntroText:
	text "マチス「ヘイ！"
	line "ベイビー！"

	para "おれに いどむとは"
	line "いい ど今日じゃ"
	cont "ねえか！"

	para "電気 ポケモンなら"
	line "おれが ナンバー1"
	cont "だ！"

	para "せんじょうでも"
	line "まけたこと"
	cont "ねえぜ！"

	para "てきと おなじに"
	line "シビれさせて"
	cont "やる！"
	done

LtSurgeWinLossText:
	text "マチス「うおーー！"
	line "強いじゃ ねえか！"

	para "よし！ オレンジバ"
	line "ッジ"
	cont "おまえの ものだ！"
	done

ReceivedThunderBadgeText:
	text "<PLAYER>は"
	line "オレンジバッジジー"
	cont "イーティー！"
	done

LtSurgeThunderBadgeText:
	text "マチス「オレンジバ"
	line "ッジ"
	cont "は ポケモンの"
	cont "すばやさが"
	cont "あがるぞ。"

	para "おれに かったあか"
	line "しだ"
	cont "ほこりを もって"
	cont "もってろよ！"
	done

LtSurgeFightDoneText:
	text "マチス「ヘイ、"
	line "ぼうず！"
	cont "がんばってる か？"

	para "おれたちも"
	line "まだまだ"
	cont "たたかい"
	cont "つづけるぜ！"
	done

GentlemanGregorySeenText:
	text "マチスに かちたい"
	line "のか？"

	para "そうは させねえぜ"
	line "！"
	done

GentlemanGregoryBeatenText:
	text "たいちょう、"
	line "すみません！"
	done

GentlemanGregoryAfterBattleText:
	text "ぐんたいに"
	line "いたころ"
	cont "マチスに"
	cont "たすけられた"
	done

GuitaristVincentSeenText:
	text "マチスは おれの"
	line "電気 ポケモンの"
	cont "力を みとめたんだ"

	para "おれに かてると"
	line "おもってる のか？"
	done

GuitaristVincentBeatenText:
	text "うおお、しびれる"
	line "勝負 だったぜ！"
	done

GuitaristVincentAfterBattleText:
	text "ジムの しかけが"
	line "うごいてたら、もう"
	cont "丸やき だったぜ…"
	done

JugglerHortonSeenText:
	text "たおして やる！"
	line "しびれさせて"
	cont "やるぜ！"
	done

JugglerHortonBeatenText:
	text "うわぁぁ！"
	line "ぼろまけ だ…"
	done

JugglerHortonAfterBattleText:
	text "ゆだん するなよ…"
	line "マチスは 強いぜ。"
	done

VermilionGymGuideText:
	text "未来のチャンピオン"
	line "！"

	para "こんかいはラッキー"
	line "だな"

	para "マチスはようじんぶ"
	line "かく"
	cont "わなを しかけてる"
	cont "。"

	para "でも へへっ、"
	line "いまは"
	cont "うごいて ないぞ。"

	para "そのまま マチスに"
	line "いどめる ぞ！"
	done

VermilionGymGuideWinText:
	text "ふう！ あつい"
	line "勝負 だったな！"

	para "ドキドキ したぜ。"
	done

VermilionGymTrashCanText:
	text "ちがう！ ただの"
	line "ゴミ だけだ。"
	done

VermilionGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 17, VERMILION_CITY, 7
	warp_event  5, 17, VERMILION_CITY, 7

	def_coord_events

	def_bg_events
	bg_event  1,  7, BGEVENT_READ, VermilionGymTrashCan
	bg_event  3,  7, BGEVENT_READ, VermilionGymTrashCan
	bg_event  5,  7, BGEVENT_READ, VermilionGymTrashCan
	bg_event  7,  7, BGEVENT_READ, VermilionGymTrashCan
	bg_event  9,  7, BGEVENT_READ, VermilionGymTrashCan
	bg_event  1,  9, BGEVENT_READ, VermilionGymTrashCan
	bg_event  3,  9, BGEVENT_READ, VermilionGymTrashCan
	bg_event  5,  9, BGEVENT_READ, VermilionGymTrashCan
	bg_event  7,  9, BGEVENT_READ, VermilionGymTrashCan
	bg_event  9,  9, BGEVENT_READ, VermilionGymTrashCan
	bg_event  1, 11, BGEVENT_READ, VermilionGymTrashCan
	bg_event  3, 11, BGEVENT_READ, VermilionGymTrashCan
	bg_event  5, 11, BGEVENT_READ, VermilionGymTrashCan
	bg_event  7, 11, BGEVENT_READ, VermilionGymTrashCan
	bg_event  9, 11, BGEVENT_READ, VermilionGymTrashCan
	bg_event  3, 15, BGEVENT_READ, VermilionGymStatue
	bg_event  6, 15, BGEVENT_READ, VermilionGymStatue

	def_object_events
	object_event  5,  2, SPRITE_SURGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, VermilionGymSurgeScript, -1
	object_event  8,  8, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerGentlemanGregory, -1
	object_event  4,  7, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_DOWN, 3, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerGuitaristVincent, -1
	object_event  0, 10, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerJugglerHorton, -1
	object_event  7, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 1, VermilionGymGuideScript, -1
