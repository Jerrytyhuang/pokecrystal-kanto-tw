DEF ROUTE39FARMHOUSE_MILK_PRICE EQU 500

	object_const_def
	const ROUTE39FARMHOUSE_POKEFAN_M
	const ROUTE39FARMHOUSE_POKEFAN_F

Route39Farmhouse_MapScripts:
	def_scene_scripts

	def_callbacks

PokefanM_DairyFarmer:
	faceplayer
	opentext
	checkevent EVENT_HEALED_MOOMOO
	iftrue FarmerMScript_SellMilk
	writetext FarmerMText_SickCow
	waitbutton
	closetext
	setevent EVENT_TALKED_TO_FARMER_ABOUT_MOOMOO
	end

FarmerMScript_SellMilk:
	checkitem MOOMOO_MILK
	iftrue FarmerMScript_Milking
	writetext FarmerMText_BuyMilk
	special PlaceMoneyTopRight
	yesorno
	iffalse FarmerMScript_NoSale
	checkmoney YOUR_MONEY, ROUTE39FARMHOUSE_MILK_PRICE
	ifequal HAVE_LESS, FarmerMScript_NoMoney
	giveitem MOOMOO_MILK
	iffalse FarmerMScript_NoRoom
	takemoney YOUR_MONEY, ROUTE39FARMHOUSE_MILK_PRICE
	special PlaceMoneyTopRight
	waitsfx
	playsound SFX_TRANSACTION
	writetext FarmerMText_GotMilk
	promptbutton
	itemnotify
	closetext
	end

FarmerMScript_NoMoney:
	writetext FarmerMText_NoMoney
	waitbutton
	closetext
	end

FarmerMScript_NoRoom:
	writetext FarmerMText_NoRoom
	waitbutton
	closetext
	end

FarmerMScript_NoSale:
	writetext FarmerMText_NoSale
	waitbutton
	closetext
	end

FarmerMScript_Milking:
	writetext FarmerMText_Milking
	waitbutton
	closetext
	end

PokefanF_SnoreFarmer:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM13_SNORE_FROM_MOOMOO_FARM
	iftrue FarmerFScript_GotSnore
	checkevent EVENT_HEALED_MOOMOO
	iftrue FarmerFScript_GiveSnore
	writetext FarmerFText_InTrouble
	waitbutton
	closetext
	end

FarmerFScript_GiveSnore:
	writetext FarmerFText_HealedMiltank
	promptbutton
	verbosegiveitem TM_SNORE
	iffalse FarmerFScript_NoRoomForSnore
	setevent EVENT_GOT_TM13_SNORE_FROM_MOOMOO_FARM
FarmerFScript_GotSnore:
	writetext FarmerFText_SnoreSpeech
	waitbutton
FarmerFScript_NoRoomForSnore:
	closetext
	end

FarmhouseBookshelf:
	jumpstd PictureBookshelfScript

FarmerMText_SickCow:
	text "我家的大奶罐"
	line "擠不出牛奶來了。"

	para "咱們牧場的鮮奶"
	line "可是很出名的，"
	cont "大家都搶著喝呢。"

	para "我想只要多餵牠吃"
	line "樹果，應該就能"
	cont "產出滿滿的鮮奶。"
	done

FarmerMText_BuyMilk:
	text "要不要來一瓶"
	line "哞哞鮮奶啊？"

	para "這可是我最自豪的"
	line "招牌鮮奶喔。"

	para "給寶可夢喝了就能"
	line "回復ＨＰ！"

	para "一瓶只要"
	line "¥{d:ROUTE39FARMHOUSE_MILK_PRICE}喔。"
	done

FarmerMText_GotMilk:
	text "來，給你！"
	line "好好享用吧！"
	done

FarmerMText_NoMoney:
	text "抱歉啦，"
	line "錢不夠可不能賣喔！"
	done

FarmerMText_NoRoom:
	text "你的背包好像"
	line "裝滿了呢。"
	done

FarmerMText_NoSale:
	text "不買嗎？"
	line "歡迎下次再來喔！"
	done

FarmerMText_Milking:
	text "我也該去擠牛奶"
	line "囉。"
	done

FarmerFText_InTrouble:
	text "我們家的鮮奶連"
	line "關都地區都有出貨。"

	para "要是大奶罐擠不出"
	line "鮮奶，我們可就"
	cont "傷腦筋了。"
	done

FarmerFText_HealedMiltank:
	text "你治好了我們家的"
	line "大奶罐呢！現在又"
	cont "能擠出哞哞鮮奶了。"

	para "這點心意就請你"
	line "收下吧。"
	done

Text_ReceivedTM13: ; unreferenced
	text "<PLAYER>得到了"
	line "招式學習器13。"
	done

FarmerFText_SnoreSpeech:
	text "這裡面裝的是"
	line "打鼾喔。"

	para "那是在寶可夢睡著"
	line "時才能使出的"
	cont "稀有招式。"

	para "好好想想該怎麼"
	line "運用它吧。"
	done

Route39Farmhouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, ROUTE_39, 2
	warp_event  3,  7, ROUTE_39, 2

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, FarmhouseBookshelf
	bg_event  1,  1, BGEVENT_READ, FarmhouseBookshelf

	def_object_events
	object_event  3,  2, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PokefanM_DairyFarmer, -1
	object_event  5,  4, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, PokefanF_SnoreFarmer, -1
