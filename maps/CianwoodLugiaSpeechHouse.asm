	object_const_def
	const CIANWOODLUGIASPEECHHOUSE_TEACHER
	const CIANWOODLUGIASPEECHHOUSE_LASS
	const CIANWOODLUGIASPEECHHOUSE_TWIN

CianwoodLugiaSpeechHouse_MapScripts:
	def_scene_scripts

	def_callbacks

CianwoodLugiaSpeechHouseTeacherScript:
	jumptextfaceplayer CianwoodLugiaSpeechHouseTeacherText

CianwoodLugiaSpeechHouseLassScript:
	jumptextfaceplayer CianwoodLugiaSpeechHouseLassText

CianwoodLugiaSpeechHouseTwinScript:
	jumptextfaceplayer CianwoodLugiaSpeechHouseTwinText

CianwoodLugiaSpeechHouseBookshelf:
	jumpstd PictureBookshelfScript

CianwoodLugiaSpeechHouseTeacherText:
	text "アサギからきたの？"
	line "とちゅう4つのしま"
	cont "があ<KOUGEKI>でしょなか"
	cont "に海のかみさまが"
	cont "いるそうよ"

	para "とちゅうにあ<KOUGEKI>"
	line "4つのしまをおぼえ"
	cont "てる"

	para "あのしまには伝説の"
	line "うみの生き物がひそ"
	cont "んでるらしいぜ。"
	done

CianwoodLugiaSpeechHouseLassText:
	text "ぎんいろのはねを"
	line "持っ<WATASHI>とあえ"
	cont "る<TM>いいつたえき"
	cont "いたわ"

	para "きっと自分とおなじ"
	line "かおりがするからね"
	done

CianwoodLugiaSpeechHouseTwinText:
	text "しまのまわりのうず"
	line "はうみのかみさまが"
	cont "つくりだしてる<TM>"
	cont "いいつたえきいたこ"
	cont "とあるよ"

	para "特別なわざでも"
	line "覚えてないとさきに"
	cont "すすめないんじゃな"
	cont "いかなぁ"
	done

CianwoodLugiaSpeechHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, CIANWOOD_CITY, 6
	warp_event  3,  7, CIANWOOD_CITY, 6

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, CianwoodLugiaSpeechHouseBookshelf
	bg_event  1,  1, BGEVENT_READ, CianwoodLugiaSpeechHouseBookshelf

	def_object_events
	object_event  2,  4, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodLugiaSpeechHouseTeacherScript, -1
	object_event  6,  5, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CianwoodLugiaSpeechHouseLassScript, -1
	object_event  0,  2, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CianwoodLugiaSpeechHouseTwinScript, -1
