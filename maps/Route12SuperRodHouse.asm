	object_const_def
	const ROUTE12SUPERRODHOUSE_FISHING_GURU

Route12SuperRodHouse_MapScripts:
	def_scene_scripts

	def_callbacks

Route12SuperRodHouseFishingGuruScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SUPER_ROD
	iftrue .GotSuperRod
	writetext OfferSuperRodText
	yesorno
	iffalse .Refused
	writetext GiveSuperRodText
	promptbutton
	verbosegiveitem SUPER_ROD
	iffalse .NoRoom
	setevent EVENT_GOT_SUPER_ROD
.GotSuperRod:
	writetext GaveSuperRodText
	waitbutton
	closetext
	end

.Refused:
	writetext DontWantSuperRodText
	waitbutton
.NoRoom:
	closetext
	end

SuperRodHouseBookshelf: ; unreferenced
	jumpstd PictureBookshelfScript

OfferSuperRodText:
	text "我是釣魚名人弟弟。"

	para "一看就知道你也很"
	line "喜歡釣魚！"

	para "怎麼樣？"
	line "我沒看錯吧？"
	done

GiveSuperRodText:
	text "對吧對吧！"
	line "果然跟我猜的一樣！"

	para "拿去吧，釣魚同好！"
	line "這是高級釣竿！"
	done

GaveSuperRodText:
	text "只要有水的地方，"
	line "都可以試試看釣魚。"

	para "記住，用不同的釣竿"
	line "能釣到不同寶可夢。"
	done

DontWantSuperRodText:
	text "咦？難道我的眼睛"
	line "看走了眼嗎？"
	done

Route12SuperRodHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, ROUTE_12, 1
	warp_event  3,  7, ROUTE_12, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Route12SuperRodHouseFishingGuruScript, -1
