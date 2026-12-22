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
	text "アサギといえば海！"
	line "うみといえばつり！"

	para "わしはここで30ねん"
	line "つりをしとるんだ"

	para "きみも海にむか<TM>"
	line "つりでちょうせん"
	cont "してみるかね？"

	para "きみも海に向か<TM>"
	line "つりをしないかね？"
	done

GiveGoodRodText:
	text "おっほっほう！つり"
	line "びとたんじょうだ！"
	done

GaveGoodRodText:
	text "海だけじゃなくみ"
	line "ずのあるところな"
	cont "らどこでもつりざお"
	cont "使うといいぞ"

	para "水のあるところなら"
	line "どこにでもおる。"
	done

DontWantGoodRodText:
	text "なんじゃと！"
	line "つりがきらい！"
	cont "しんじられんのお"
	done

HaveGoodRodText:
	text "どう？おおもの"
	line "つれたかね？"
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
