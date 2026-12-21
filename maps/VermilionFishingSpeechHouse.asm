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
	text "オレはつり今日だい"
	line "の"

	para "一番うえのあにさ。"
	line "いかりのみずうみの"

	para "つりめいじんにあっ"
	line "たか"
	cont "世界いちおおきな"

	para "コイキングを見るの"
	line "が"
	cont "かれのゆめなんだ。"

	para "つりあげたら"
	line "みせてあげるといい"
	cont "ぞ。"
	done

FishingDudesHousePhotoText:
	text "つりをしている人の"
	line "写真だ……"

	para "たのしそうにみえる"
	line "。"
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
