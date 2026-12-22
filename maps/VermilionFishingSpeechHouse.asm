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
	text "オレはつり兄弟の"

	para "一番うえのあにさ。"
	line "いかりのみずうみの"

	para "つりめいじんに"
	line "あ<KOUGEKI>かせかいいち"
	cont "大きな"

	para "コイキングをみるの"
	line "がかれのゆめな"
	cont "んだ。"

	para "つりあげたら見せて"
	line "あげるといいぞ。"
	done

FishingDudesHousePhotoText:
	text "つりをし<WATASHI>ひと"
	line "の写真だ<……>"

	para "たのしそうに"
	line "みえる。"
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
