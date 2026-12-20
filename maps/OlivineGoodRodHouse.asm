	object_const_def
	const OLIVINEGOODRODHOUSE_FISHING_GURU

OlivineGoodRodHouse_MapScripts:
	def_scene_scripts

	def_callbacks

GoodRodGuru:
	faceplayer
	opentext
	checkevent EVENT_GOT_GOOD_ROD
	iftrue .AlreadyGotItem
	writetext OfferGoodRodText
	yesorno
	iffalse .DontWantIt
	writetext GiveGoodRodText
	promptbutton
	verbosegiveitem GOOD_ROD
	writetext GaveGoodRodText
	waitbutton
	closetext
	setevent EVENT_GOT_GOOD_ROD
	end

.DontWantIt:
	writetext DontWantGoodRodText
	waitbutton
	closetext
	end

.AlreadyGotItem:
	writetext HaveGoodRodText
	waitbutton
	closetext
	end

GoodRodHouseBookshelf: ; unreferenced
	jumpstd PictureBookshelfScript

OfferGoodRodText:
	text "淺蔥市靠著大海！"

	para "既然靠海，海裡"
	line "一定有魚！"

	para "我在這裡已經釣了"
	line "３０年的魚了。"

	para "你也想面向大海"
	line "享受釣魚嗎？"
	done

GiveGoodRodText:
	text "啊哈哈！"
	line "又多了一位新的"
	cont "釣魚同好啦！"
	done

GaveGoodRodText:
	text "魚可不只是在"
	line "海裡才有喔。"

	para "只要有水的地方，"
	line "就會有魚的蹤影。"
	done

DontWantGoodRodText:
	text "什——麼？你不喜歡"
	line "釣魚！？"
	cont "真令人難以理解！"
	done

HaveGoodRodText:
	text "近況如何呀？"
	line "有釣到大魚嗎？"
	done

OlivineGoodRodHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, OLIVINE_CITY, 6
	warp_event  3,  7, OLIVINE_CITY, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoodRodGuru, -1
