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
	text "カツラ「ウオーッ！"
	line "」"

	para "グレンのジムは"
	line "ふんかで焼失したわ"
	cont "い。"

	para "だが今はこのどうく"
	line "つで"
	cont "ジムを再開し取る。"

	para "わしに勝てたなら"
	line "バッジをやろう！"

	para "はっ！やけどなおし"
	line "を"
	cont "用意しておくんだな"
	cont "！"
	done

BlaineWinLossText:
	text "カツラ「お見事じゃ"
	line "。"
	cont "もえつきたわい……"
	cont "」"

	para "クリムゾンバッジだ"
	line "！"
	done

ReceivedVolcanoBadgeText:
	text "<PLAYER>はクリムゾ"
	line "ン"
	cont "バッジを手に入れた"
	cont "！"
	done

BlaineAfterBattleText:
	text "カツラ「今回は負け"
	line "た"
	cont "が次は負けぬぞ。」"

	para "グレンジムが再建で"
	line "き"
	cont "たらまた勝負しよう"
	cont "！"
	done

BlaineFightDoneText:
	text "カツラ「わしのほの"
	line "おは"
	cont "もっと強くなるぞ。"
	cont "覚えておれよ！」"
	done

SeafoamGymGuideWinText:
	text "よっ！"

	para "…えっ？もう終わっ"
	line "た"

	para "悪ぃ悪ぃ！"
	line "ジムがなく"
	cont "なってて探すのに"
	cont "苦労したぜ。"

	para "ま、おれの助言なし"
	line "でも"
	cont "お前は十分強いな！"
	done

SeafoamGymGuideWinText2:
	text "リーダーがいれば"
	line "どこでもジムなのさ"
	cont "。"

	para "建物など要らぬわい"
	line "。"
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
