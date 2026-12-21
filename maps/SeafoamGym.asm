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
	text "カツラ「うおおーいっ！"

	para "グレンに あった わしの ジムが"
	line "きえて なくなった！"

	para "ほのお ポケモンを あやつる"
	line "わしの ジムが"
	cont "かざんに やかれて しまった！"

	para "うおおーいっ！"

	para "だが わしは この どうくつで"
	line "りーダーの つとめを はたしている！"

	para "みごと わしに かてれば"
	line "バッジを わたそう！"

	para "うおおーす！"
	line "やけどなおしの よういは いいか！"
	done

BlaineWinLossText:
	text "カツラ「み <……> みごと！"
	line "わしは もえつきた<……>！"

	para "クりムゾンバッジを うけとってくれ！"
	done

ReceivedVolcanoBadgeText:
	text "<PLAYER>は カツラから"
	line "クりムゾンバッジを もらった！"
	done

BlaineAfterBattleText:
	text "カツラ「こんかいは わしの まけだが"
	line "グレン ジムを つくり なおして"
	cont "つぎこそは かつ！"
	cont "いつか また たたかおう！"
	done

BlaineFightDoneText:
	text "カツラ「わしの ほのお ポケモンを"
	line "パワーアップ させるぞ！"
	done

SeafoamGymGuideWinText:
	text "おーす！"

	para "<……> あれ？"
	line "おわっちゃった みたいだなあ"

	para "スマン スマン！"
	line "グレンに ジムが なくってさあ"
	cont "さがしたよ オレっち！"

	para "まあ オレの アドバイス なくても"
	line "あんた つよそう だからねえー"
	cont "かてるって しんじてたよ！"
	done

SeafoamGymGuideWinText2:
	text "ジムりーダーが いれば"
	line "そこが ポケモンジム！"
	cont "たてもの なんか かんけい ないさ"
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
