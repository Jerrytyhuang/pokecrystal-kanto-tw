	object_const_def
	const GOLDENRODFLOWERSHOP_TEACHER
	const GOLDENRODFLOWERSHOP_FLORIA

GoldenrodFlowerShop_MapScripts:
	def_scene_scripts

	def_callbacks

FlowerShopTeacherScript:
	checkevent EVENT_FOUGHT_SUDOWOODO
	iftrue .Lalala
	checkevent EVENT_GOT_SQUIRTBOTTLE
	iftrue .GotSquirtbottle
	checkevent EVENT_MET_FLORIA
	iffalse .HaventMetFloria
	checkevent EVENT_TALKED_TO_FLORIA_AT_FLOWER_SHOP
	iffalse .Lalala
	checkflag ENGINE_PLAINBADGE
	iffalse .NoPlainBadge
	faceplayer
	opentext
	writetext GoldenrodFlowerShopTeacherHeresTheSquirtbottleText
	promptbutton
	verbosegiveitem SQUIRTBOTTLE
	setevent EVENT_GOT_SQUIRTBOTTLE
	closetext
	setevent EVENT_FLORIA_AT_SUDOWOODO
	clearevent EVENT_FLORIA_AT_FLOWER_SHOP
	end

.Lalala:
	turnobject GOLDENRODFLOWERSHOP_TEACHER, LEFT
	opentext
	writetext GoldenrodFlowerShopTeacherLalalaHavePlentyOfWaterText
	waitbutton
	closetext
	end

.GotSquirtbottle:
	jumptextfaceplayer GoldenrodFlowerShopTeacherDontDoAnythingDangerousText

.NoPlainBadge:
	jumptextfaceplayer GoldenrodFlowerShopTeacherAskWantToBorrowWaterBottleText

.HaventMetFloria:
	jumptextfaceplayer GoldenrodFlowerShopTeacherMySisterWentToSeeWigglyTreeRoute36Text

FlowerShopFloriaScript:
	faceplayer
	opentext
	checkevent EVENT_FOUGHT_SUDOWOODO
	iftrue .FoughtSudowoodo
	checkevent EVENT_GOT_SQUIRTBOTTLE
	iftrue .GotSquirtbottle
	writetext GoldenrodFlowerShopFloriaWonderIfSisWillLendWaterBottleText
	waitbutton
	closetext
	setevent EVENT_TALKED_TO_FLORIA_AT_FLOWER_SHOP
	setevent EVENT_FLORIA_AT_FLOWER_SHOP
	clearevent EVENT_FLORIA_AT_SUDOWOODO
	end

.GotSquirtbottle:
	writetext GoldenrodFlowerShopFloriaYouBeatWhitneyText
	waitbutton
	closetext
	end

.FoughtSudowoodo:
	writetext GoldenrodFlowerShopFloriaItReallyWasAMonText
	waitbutton
	closetext
	end

FlowerShopShelf1: ; unreferenced
	jumpstd PictureBookshelfScript

FlowerShopShelf2: ; unreferenced
	jumpstd MagazineBookshelfScript

FlowerShopRadio: ; unreferenced
	jumpstd Radio2Script

GoldenrodFlowerShopTeacherMySisterWentToSeeWigglyTreeRoute36Text:
	text "36<ROUTE>にはえたう"
	line "ごくき<TM>みたこと"
	cont "ある？"
	para "私のいもうとが"
	line "おもしろが<TM>みに"
	cont "いっちゃ<KOUGEKI>の…"
	cont "あぶなくないのか"
	cont "しら心配だわ…"
	para "心配だわ<……>危なく"
	line "ないのかしら？"
	done

GoldenrodFlowerShopTeacherAskWantToBorrowWaterBottleText:
	text "キミもじょうろを"
	line "かりたいの？"
	cont "あぶないことかんが"
	cont "えちゃダメよ"
	done

GoldenrodFlowerShopTeacherHeresTheSquirtbottleText:
	text "あらあなたアカネ"
	line "ちゃんより強いん"
	cont "だ<……>"
	para "それならだいじょ"
	line "うぶねこのゼニガメ"
	cont "じょうろをあげるわ"
	done

GoldenrodFlowerShopTeacherDontDoAnythingDangerousText:
	text "あまりあぶないこと"
	line "をしちゃダメよ"
	done

GoldenrodFlowerShopTeacherLalalaHavePlentyOfWaterText:
	text "ラララララララ"
	line "たーっぷりおみずを"
	cont "あげるわよ"
	done

GoldenrodFlowerShopFloriaWonderIfSisWillLendWaterBottleText:
	text "うちのおねえちゃ"
	line "んにうごくきのは"
	cont "なしをしたらあぶ"
	cont "ないからやめなさい"
	cont "だ<TM>！"
	para "アカネちゃんにかて"
	line "たらじょうろかして"
	cont "くれるかなぁ<……>"
	done

GoldenrodFlowerShopFloriaYouBeatWhitneyText:
	text "アカネちゃんにか"
	line "つなんてすごいね"
	done

GoldenrodFlowerShopFloriaItReallyWasAMonText:
	text "やっぱり<POKEMON>"
	line "だ<KOUGEKI>のね！"
	done

GoldenrodFlowerShop_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 6
	warp_event  3,  7, GOLDENROD_CITY, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, FlowerShopTeacherScript, -1
	object_event  5,  6, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, FlowerShopFloriaScript, EVENT_FLORIA_AT_FLOWER_SHOP
