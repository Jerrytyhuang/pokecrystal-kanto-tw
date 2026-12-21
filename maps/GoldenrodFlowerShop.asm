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
	text "36番道路の"
	line "うごく不思議な木を"
	cont "見たことある？"
	para "妹ったら聞いてすぐ"
	line "見に行っちゃって…"
	cont "…"
	para "心配だわ……危なく"
	line "ないのかしら？"
	done

GoldenrodFlowerShopTeacherAskWantToBorrowWaterBottleText:
	text "じょうろ借りたいの"
	line "？"
	cont "危ないことには"
	cont "使ってほしくないな"
	cont "。"
	done

GoldenrodFlowerShopTeacherHeresTheSquirtbottleText:
	text "あら アカネちゃん"
	line "に"
	cont "勝ったのね……"
	para "それなら安心だわ。"
	line "ゼニガメじょうろを"
	cont "貸してあげるね！"
	done

GoldenrodFlowerShopTeacherDontDoAnythingDangerousText:
	text "危ないことは"
	line "しないでね！"
	done

GoldenrodFlowerShopTeacherLalalaHavePlentyOfWaterText:
	text "ラララ ララララ。"
	line "お水たくさん飲んで"
	cont "ね"
	cont "かわいいお花たち！"
	done

GoldenrodFlowerShopFloriaWonderIfSisWillLendWaterBottleText:
	text "お姉ちゃんに木のこ"
	line "と"
	cont "話したら危ないって"
	cont "言われたの。"
	para "アカネちゃんに勝て"
	line "ば"
	cont "じょうろを貸して"
	cont "くれるかな……"
	done

GoldenrodFlowerShopFloriaYouBeatWhitneyText:
	text "えっ アカネちゃん"
	line "に"
	cont "勝ったの？すごい！"
	done

GoldenrodFlowerShopFloriaItReallyWasAMonText:
	text "あれ本当に"
	line "ポケモンだったんだ"
	cont "！"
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
