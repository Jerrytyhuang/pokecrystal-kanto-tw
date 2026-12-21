	object_const_def
	const DAYCARE_GRAMPS
	const DAYCARE_GRANNY

DayCare_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, DayCareEggCheckCallback

DayCareEggCheckCallback:
	checkflag ENGINE_DAY_CARE_MAN_HAS_EGG
	iftrue .PutDayCareManOutside
	clearevent EVENT_DAY_CARE_MAN_IN_DAY_CARE
	setevent EVENT_DAY_CARE_MAN_ON_ROUTE_34
	endcallback

.PutDayCareManOutside:
	setevent EVENT_DAY_CARE_MAN_IN_DAY_CARE
	clearevent EVENT_DAY_CARE_MAN_ON_ROUTE_34
	endcallback

DayCareManScript_Inside:
	faceplayer
	opentext
	checkevent EVENT_GOT_ODD_EGG
	iftrue .AlreadyHaveOddEgg
	writetext DayCareManText_GiveOddEgg
	promptbutton
	closetext
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFull
	special GiveOddEgg
	opentext
	writetext DayCareText_GotOddEgg
	playsound SFX_KEY_ITEM
	waitsfx
	writetext DayCareText_DescribeOddEgg
	waitbutton
	closetext
	setevent EVENT_GOT_ODD_EGG
	end

.PartyFull:
	opentext
	writetext DayCareText_PartyFull
	waitbutton
	closetext
	end

.AlreadyHaveOddEgg:
	special DayCareMan
	waitbutton
	closetext
	end

DayCareLadyScript:
	faceplayer
	opentext
	checkflag ENGINE_DAY_CARE_MAN_HAS_EGG
	iftrue .HusbandWasLookingForYou
	special DayCareLady
	waitbutton
	closetext
	end

.HusbandWasLookingForYou:
	writetext Text_GrampsLookingForYou
	waitbutton
	closetext
	end

DayCareBookshelf:
	jumpstd DifficultBookshelfScript

Text_GrampsLookingForYou:
	text "おじいさんが"
	line "。"
	done

Text_DayCareManTalksAboutEggTicket: ; unreferenced
	text "きみを探してたよ。"
	para "育て屋のじいさんじ"
	line "ゃ。"
	cont "コガネシティに「効"
	cont "果ん」"
	para "の場所ができたんじ"
	line "ゃ。"
	cont "「不思議なたまご」"
	cont "が"
	para "もらえる券があるん"
	line "じゃ"
	cont "わしらは育て屋じゃ"
	cont "から"
	cont "おまえさんにやるよ"
	cont "！"
	done

DayCareManText_GiveOddEgg:
	text "育て屋のじいさんじ"
	line "ゃ。"
	para "「タマゴ」"
	line "知ってるか？"
	para "ばあさんとポケモン"
	line "の"
	cont "せわをしていたら"
	cont "タマゴを見つけたん"
	cont "だ！"
	para "不思議じゃろう？"
	para "どうじゃ、"
	line "このタマゴを"
	cont "うけとって見るか？"
	para "よし、きまりじゃ！"
	line "このタマゴをやるよ"
	cont "！"
	done

DayCareText_ComeAgain: ; unreferenced
	text "またきてくれよ。"
	done

DayCareText_GotOddEgg:
	text "<PLAYER>は不思議な"
	line "タマゴをもらった！"
	done

DayCareText_DescribeOddEgg:
	text "前に他のトレーナー"
	line "の"
	cont "ポケモンを預かった"
	cont "とき"
	cont "に見つけたんじゃ。"
	para "でもそのトレーナー"
	line "は"
	cont "いらないといったん"
	cont "で"
	cont "もっていたんじゃよ"
	cont "。"
	done

DayCareText_PartyFull:
	text "これいじょうポケモ"
	line "ンを"
	cont "もてないようじゃな"
	cont "。"
	done

DayCare_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  5, ROUTE_34, 3
	warp_event  0,  6, ROUTE_34, 4
	warp_event  2,  7, ROUTE_34, 5
	warp_event  3,  7, ROUTE_34, 5

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, DayCareBookshelf
	bg_event  1,  1, BGEVENT_READ, DayCareBookshelf

	def_object_events
	object_event  2,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DayCareManScript_Inside, EVENT_DAY_CARE_MAN_IN_DAY_CARE
	object_event  5,  3, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, DayCareLadyScript, -1
