	object_const_def
	const PEWTERCITY_COOLTRAINER_F
	const PEWTERCITY_BUG_CATCHER
	const PEWTERCITY_GRAMPS
	const PEWTERCITY_FRUIT_TREE1
	const PEWTERCITY_FRUIT_TREE2

PewterCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PewterCityFlypointCallback

PewterCityFlypointCallback:
	setflag ENGINE_FLYPOINT_PEWTER
	endcallback

PewterCityCooltrainerFScript:
	jumptextfaceplayer PewterCityCooltrainerFText

PewterCityBugCatcherScript:
	jumptextfaceplayer PewterCityBugCatcherText

PewterCityGrampsScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SILVER_WING
	iftrue .GotSilverWing
	writetext PewterCityGrampsText
	promptbutton
	verbosegiveitem SILVER_WING
	setevent EVENT_GOT_SILVER_WING
	closetext
	end

.GotSilverWing:
	writetext PewterCityGrampsText_GotSilverWing
	waitbutton
	closetext
	end

PewterCitySign:
	jumptext PewterCitySignText

PewterGymSign:
	jumptext PewterGymSignText

PewterMuseumSign:
	jumptext PewterMuseumSignText

PewterCityMtMoonGiftShopSign:
	jumptext PewterCityMtMoonGiftShopSignText

PewterCityWelcomeSign:
	jumptext PewterCityWelcomeSignText

PewterCityPokecenterSign:
	jumpstd PokecenterSignScript

PewterCityMartSign:
	jumpstd MartSignScript

PewterCityFruitTree1:
	fruittree FRUITTREE_PEWTER_CITY_1

PewterCityFruitTree2:
	fruittree FRUITTREE_PEWTER_CITY_2

PewterCityCooltrainerFText:
	text "ニビのジムには"
	line "い<KOUGEKI>？"

	para "いわタイプの"
	line "<POKEMON>をつか"
	cont "うジムりーダーが"
	cont "いるわよ！"
	done

PewterCityBugCatcherText:
	text "夜になるとおつき"
	line "みやまにピッピが"
	cont "や<TM>くるらしいよ"

	para "毎日じゃないみたい"
	line "だけど"
	done

PewterCityGrampsText:
	text "ほう！ジョウトから"
	line "はるばるきたのか！"

	para "うむなつか"
	line "しいのわしもわか"
	cont "いころジョウトで"
	cont "<TRAINER>修行を"
	cont "してたのだ"

	para "きみにはしたしみが"
	line "わくよジョウトで"
	cont "見つけたこのは"
	cont "ねきみにおゆずりし"
	cont "ようぞ！"

	para "ほれ、昔ジョウトで"
	line "見つけたものじゃ。"
	cont "も<TM>いきなさい。"
	done

PewterCityGrampsText_GotSilverWing:
	text "いろんなところへ"
	line "いきいろんな発見を"
	cont "するそれがたびの"
	cont "だいごみなんだ"

	para "であうのがたび"
	line "だね。"
	done

PewterCitySignText:
	text "<KOKO_WA>"
	line "ニビシティニビはは"
	cont "いいろいしのいろ"
	done

PewterGymSignText:
	text "ニビシティ"
	line "<POKEMON>ジム"
	cont "りーダータケシ"
	cont "強くてかたいいしの"
	cont "おとこ"

	para "いしのようにかたい"
	line "<TRAINER>"
	done

PewterMuseumSignText:
	text "<……>チラシがは<TM>"
	line "ある！"

	para "ニビかがく博物館は"
	line "かいそうこうじの"
	cont "ためへいさちゅう"
	done

PewterCityMtMoonGiftShopSignText:
	text "<……>チラシがは<TM>"
	line "ある！"

	para "おつきみやまみや"
	line "げものやがオープン"
	cont "しました！"
	done

PewterCityWelcomeSignText:
	text "ようこそ"
	line "ニビシティへ！"
	done

PewterCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 29, 13, PEWTER_NIDORAN_SPEECH_HOUSE, 1
	warp_event 16, 17, PEWTER_GYM, 1
	warp_event 23, 17, PEWTER_MART, 2
	warp_event 13, 25, PEWTER_POKECENTER_1F, 1
	warp_event  7, 29, PEWTER_SNOOZE_SPEECH_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 25, 23, BGEVENT_READ, PewterCitySign
	bg_event 11, 17, BGEVENT_READ, PewterGymSign
	bg_event 15,  9, BGEVENT_READ, PewterMuseumSign
	bg_event 33, 19, BGEVENT_READ, PewterCityMtMoonGiftShopSign
	bg_event 19, 29, BGEVENT_READ, PewterCityWelcomeSign
	bg_event 14, 25, BGEVENT_READ, PewterCityPokecenterSign
	bg_event 24, 17, BGEVENT_READ, PewterCityMartSign

	def_object_events
	object_event 19, 11, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterCityCooltrainerFScript, -1
	object_event 14, 29, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PewterCityBugCatcherScript, -1
	object_event 29, 17, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PewterCityGrampsScript, -1
	object_event 32,  3, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterCityFruitTree1, -1
	object_event 30,  3, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterCityFruitTree2, -1
