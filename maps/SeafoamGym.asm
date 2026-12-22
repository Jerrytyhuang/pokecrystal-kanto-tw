	object_const_def
	const SEAFOAMGYM_BLAINE
	const SEAFOAMGYM_GYM_GUIDE

SeafoamGym_MapScripts:
	def_scene_scripts
	scene_script SeafoamGymNoopScene ; unusable

	def_callbacks

SeafoamGymNoopScene:
	end

SeafoamGymBlaineScript:
	faceplayer
	opentext
	checkflag ENGINE_VOLCANOBADGE
	iftrue .FightDone
	writetext BlaineIntroText
	waitbutton
	closetext
	winlosstext BlaineWinLossText, 0
	loadtrainer BLAINE, BLAINE1
	startbattle
	iftrue .ReturnAfterBattle
	appear SEAFOAMGYM_GYM_GUIDE
.ReturnAfterBattle:
	reloadmapafterbattle
	setevent EVENT_BEAT_BLAINE
	opentext
	writetext ReceivedVolcanoBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_VOLCANOBADGE
	writetext BlaineAfterBattleText
	waitbutton
	closetext
	end

.FightDone:
	writetext BlaineFightDoneText
	waitbutton
	closetext
	end

SeafoamGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_TALKED_TO_SEAFOAM_GYM_GUIDE_ONCE
	iftrue .TalkedToSeafoamGymGuideScript
	writetext SeafoamGymGuideWinText
	waitbutton
	closetext
	setevent EVENT_TALKED_TO_SEAFOAM_GYM_GUIDE_ONCE
	end

.TalkedToSeafoamGymGuideScript:
	writetext SeafoamGymGuideWinText2
	waitbutton
	closetext
	end

BlaineIntroText:
	text "カツラ「うおおー"
	line "いっ！"

	para "グレンにあ<KOUGEKI>わし"
	line "のジムがきえてなく"
	cont "な<KOUGEKI>！"

	para "ほのお<POKEMON>を"
	line "あやつるわしの"
	cont "ジムがかざんにやか"
	cont "れてしま<KOUGEKI>！"

	para "うおおーいっ！"

	para "だがわしはこの"
	line "どうくつでりーダー"
	cont "のつとめをはたして"
	cont "いる！"
	done

BlaineWinLossText:
	text "カツラ「み<……>"
	line "みごと！わしはも"
	cont "えつきた<……>！"

	para "クりムゾンバッジを"
	line "うけと<TM>くれ！"
	done

ReceivedVolcanoBadgeText:
	text "<PLAYER>は"
	line "カツラからクり"
	cont "ムゾンバッジをも"
	cont "ら<KOUGEKI>！"
	done

BlaineAfterBattleText:
	text "カツラ「今回は"
	line "わしのまけだが"
	cont "グレンジムをつくり"
	cont "なおしてつぎこそは"
	cont "勝つ！いつかまたた"
	cont "たかおう！"

	para "グレンジムが再建で"
	line "きたらまた勝負し"
	cont "よう！"
	done

BlaineFightDoneText:
	text "カツラ「わしの"
	line "ほのお<POKEMON>を"
	cont "パワーアップさせ"
	cont "るぞ！"
	done

SeafoamGymGuideWinText:
	text "おーす！"

	para "<……>あれ？"
	line "おわっちゃ<KOUGEKI>みた"
	cont "いだなあ"

	para "スマンスマン！"
	line "グレンにジムがな"
	cont "く<TM>さあ探したよ"
	cont "オレっち！"

	para "まあオレの"
	line "アドバイスなくても"
	cont "あんたつよそうだか"
	cont "らねえーかてる<TM>"
	cont "しんじてたよ！"
	done

SeafoamGymGuideWinText2:
	text "ジムりーダーが"
	line "いればそこが"
	cont "<POKEMON>ジム！"
	cont "たてものなんかか"
	cont "んけいないさ"

	para "建物など要らぬ"
	line "わい。"
	done

SeafoamGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  5, ROUTE_20, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_BLAINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SeafoamGymBlaineScript, -1
	object_event  6,  5, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SeafoamGymGuideScript, EVENT_SEAFOAM_GYM_GYM_GUIDE
