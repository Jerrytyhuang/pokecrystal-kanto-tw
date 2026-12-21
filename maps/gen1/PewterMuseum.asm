; Pewter Museum of Science 1F/2F (Gen 1 layout, round 1).
; OLD AMBER is an event-flag key item (EVENT_GOT_OLD_AMBER_G1), revived in Cinnabar Lab.
	object_const_def
	const PEWTERMUSEUM1F_SCIENTIST1
	const PEWTERMUSEUM1F_GENTLEMAN
	const PEWTERMUSEUM1F_SCIENTIST2
	const PEWTERMUSEUM1F_SCIENTIST3

PewterMuseum1F_MapScripts:
	def_scene_scripts

	def_callbacks

PewterMuseum1FTicketScript:
	checkevent EVENT_PEWTER_MUSEUM_PAID
	iftrue .Done
	turnobject PEWTERMUSEUM1F_SCIENTIST1, LEFT
	opentext
	writetext PewterMuseum1FTicketText
	yesorno
	iffalse .Refused
	checkmoney YOUR_MONEY, 50
	ifequal HAVE_LESS, .NoMoney
	takemoney YOUR_MONEY, 50
	playsound SFX_TRANSACTION
	setevent EVENT_PEWTER_MUSEUM_PAID
	writetext PewterMuseum1FThankYouText
	waitbutton
	closetext
.Done:
	end
.NoMoney:
	writetext PewterMuseum1FNoMoneyText
	waitbutton
.Refused:
	writetext PewterMuseum1FComeAgainText
	waitbutton
	closetext
	applymovement PLAYER, PewterMuseum1FStepDownMovement
	end

PewterMuseum1FStepDownMovement:
	step DOWN
	step_end

PewterMuseum1FScientist1Script:
	faceplayer
	opentext
	checkevent EVENT_PEWTER_MUSEUM_PAID
	iftrue .Paid
	writetext PewterMuseum1FBackWayText
	waitbutton
	closetext
	end
.Paid:
	writetext PewterMuseum1FTakeYourTimeText
	waitbutton
	closetext
	end

PewterMuseum1FGentlemanScript:
	jumptextfaceplayer PewterMuseum1FGentlemanText

PewterMuseum1FScientist2Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_OLD_AMBER_G1
	iftrue .GotAmber
	writetext PewterMuseum1FAmberScientistText
	promptbutton
	setevent EVENT_GOT_OLD_AMBER_G1
	writetext PewterMuseum1FGotOldAmberText
	playsound SFX_KEY_ITEM
	waitsfx
	waitbutton
	closetext
	end
.GotAmber:
	writetext PewterMuseum1FAmberScientistAfterText
	waitbutton
	closetext
	end

PewterMuseum1FScientist3Script:
	jumptextfaceplayer PewterMuseum1FScientist3Text

PewterMuseum1FFossil1:
	jumptext PewterMuseum1FFossil1Text

PewterMuseum1FFossil2:
	jumptext PewterMuseum1FFossil2Text

PewterMuseum1FAmber:
	checkevent EVENT_GOT_OLD_AMBER_G1
	iftrue .Taken
	jumptext PewterMuseum1FAmberText
.Taken:
	jumptext PewterMuseum1FAmberTakenText

PewterMuseum1FTicketText:
	text "子どもは50円です。"
	para "見学しますか？"
	done

PewterMuseum1FThankYouText:
	text "はい50円ですね！あ"
	line "りがとうございま"
	cont "す！"
	done

PewterMuseum1FNoMoneyText:
	text "お金が足りません"
	line "よ。"
	done

PewterMuseum1FComeAgainText:
	text "またどうぞ！"
	done

PewterMuseum1FBackWayText:
	text "裏口からこっそり"
	line "入っちゃダメだよ！"
	para "まあいいか！"
	line "コハクって"
	cont "知ってるかな？"
	para "木の樹液が化石に"
	line "なったものさ。"
	para "どこかの研究所で"
	line "コハクから古代の"
	cont "ポケモンを復活する"
	done

PewterMuseum1FTakeYourTimeText:
	text "ゆっくり見ていっ"
	line "て！"
	done

PewterMuseum1FGentlemanText:
	text "立派な"
	line "化石だなあ！"
	done

PewterMuseum1FAmberScientistText:
	text "シーッ！このコハク"
	line "ポケモンのディーエ"
	cont "ヌエーが入ってると"
	cont "思うんだ！"
	para "でもどうりょうはだ"
	line "れも相手にしないん"
	cont "だ……"
	para "よし！これを持って"
	line "いきな！"
	para "ポケモン研究所へ"
	line "持って調べてくれ！"
	done

PewterMuseum1FGotOldAmberText:
	text "<PLAYER>は"
	line "秘密のコハクを得た"
	done

PewterMuseum1FAmberScientistAfterText:
	text "シーッ！コハクのこ"
	line "とないしょだぞ！"
	done

PewterMuseum1FScientist3Text:
	text "当館じまんの貴重な"
	line "古代ポケモン化石が"
	cont "2つあります！"
	done

PewterMuseum1FFossil1Text:
	text "プテラの化石"
	para "古代のポケモン"
	done

PewterMuseum1FFossil2Text:
	text "カブトの化石"
	para "古代のポケモン"
	done

PewterMuseum1FAmberText:
	text "コハクはすきとおっ"
	line "て金色にかがやいて"
	cont "いる！"
	done

PewterMuseum1FAmberTakenText:
	text "秘密のコハクは"
	line "もう手に入れた。"
	done

PewterMuseum1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 10,  7, PEWTER_CITY, 6
	warp_event 11,  7, PEWTER_CITY, 6
	warp_event 16,  7, PEWTER_CITY, 7
	warp_event 17,  7, PEWTER_CITY, 7
	warp_event  7,  7, PEWTER_MUSEUM_2F, 1

	def_coord_events
	coord_event  9,  4, -1, PewterMuseum1FTicketScript
	coord_event 10,  4, -1, PewterMuseum1FTicketScript

	def_bg_events
	bg_event  2,  3, BGEVENT_READ, PewterMuseum1FFossil1
	bg_event  2,  6, BGEVENT_READ, PewterMuseum1FFossil2
	bg_event 16,  2, BGEVENT_READ, PewterMuseum1FAmber

	def_object_events
	object_event 12,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FScientist1Script, -1
	object_event  1,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FGentlemanScript, -1
	object_event 15,  2, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FScientist2Script, -1
	object_event 17,  4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum1FScientist3Script, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU

	object_const_def
	const PEWTERMUSEUM2F_YOUNGSTER
	const PEWTERMUSEUM2F_GRAMPS
	const PEWTERMUSEUM2F_SCIENTIST
	const PEWTERMUSEUM2F_TEACHER
	const PEWTERMUSEUM2F_POKEFAN_M

PewterMuseum2F_MapScripts:
	def_scene_scripts

	def_callbacks

PewterMuseum2FYoungsterScript:
	jumptextfaceplayer PewterMuseum2FYoungsterText

PewterMuseum2FGrampsScript:
	jumptextfaceplayer PewterMuseum2FGrampsText

PewterMuseum2FScientistScript:
	jumptextfaceplayer PewterMuseum2FScientistText

PewterMuseum2FTeacherScript:
	jumptextfaceplayer PewterMuseum2FTeacherText

PewterMuseum2FPokefanMScript:
	jumptextfaceplayer PewterMuseum2FPokefanMText

PewterMuseum2FShuttleSign:
	jumptext PewterMuseum2FShuttleText

PewterMuseum2FMoonStoneSign:
	jumptext PewterMuseum2FMoonStoneText

PewterMuseum2FYoungsterText:
	text "月の石？"
	para "それがどうした"
	line "っていうんだ？"
	done

PewterMuseum2FGrampsText:
	text "人類がはじめて月に"
	line "降り立った日"
	para "わたしはわざわざカ"
	line "ラーテレビを買った"
	done

PewterMuseum2FScientistText:
	text "ただいま宇宙展を"
	line "かいさい中だよ。"
	done

PewterMuseum2FTeacherText:
	text "ピカチュウほしい！"
	line "かわいいもん！"
	para "パパにお願いしてつ"
	line "かまえてもらうの！"
	done

PewterMuseum2FPokefanMText:
	text "わかった、そのうち"
	line "ピカチュウを"
	cont "つかまえてやるよ！"
	done

PewterMuseum2FShuttleText:
	text "スペースシャトル"
	done

PewterMuseum2FMoonStoneText:
	text "お月見山に落ちた"
	line "いんせき。"
	para "「月の石？」"
	done

PewterMuseum2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  7, PEWTER_MUSEUM_1F, 5

	def_coord_events

	def_bg_events
	bg_event 11,  2, BGEVENT_READ, PewterMuseum2FShuttleSign
	bg_event  2,  5, BGEVENT_READ, PewterMuseum2FMoonStoneSign

	def_object_events
	object_event  1,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FYoungsterScript, -1
	object_event  0,  5, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FGrampsScript, -1
	object_event  7,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FScientistScript, -1
	object_event 11,  5, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FTeacherScript, -1
	object_event 12,  5, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PewterMuseum2FPokefanMScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
