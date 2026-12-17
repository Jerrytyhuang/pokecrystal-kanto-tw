	object_const_def
	const VERMILIONFISHINGSPEECHHOUSE_FISHING_GURU

VermilionFishingSpeechHouse_MapScripts:
	def_scene_scripts

	def_callbacks

FishingDude:
	jumptextfaceplayer FishingDudeText

FishingDudesHousePhoto:
	jumptext FishingDudesHousePhotoText

FishingDudesHouseBookshelf: ; unreferenced
	jumpstd PictureBookshelfScript

FishingDudeText:
	text "我是釣魚兄弟大哥。"

	para "你有見過憤怒之湖的"
	line "釣魚名人嗎？"

	para "他的夢想是親眼看到"
	line "世界最大的鯉魚王。"

	para "你有釣到鯉魚王時，"
	line "可以拿給他看看喔。"

	para "說不定你真的能釣到"
	line "他夢寐以求的大魚！"
	done

FishingDudesHousePhotoText:
	text "這是人們在釣魚的"
	line "照片……"

	para "大家玩得非常開心。"
	done

VermilionFishingSpeechHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, VERMILION_CITY, 1
	warp_event  3,  7, VERMILION_CITY, 1

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, FishingDudesHousePhoto

	def_object_events
	object_event  2,  4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, FishingDude, -1
