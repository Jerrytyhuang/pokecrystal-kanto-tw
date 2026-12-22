	object_const_def
	const FUCHSIACITY_YOUNGSTER
	const FUCHSIACITY_POKEFAN_M
	const FUCHSIACITY_TEACHER
	const FUCHSIACITY_FRUIT_TREE

FuchsiaCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, FuchsiaCityFlypointCallback

FuchsiaCityFlypointCallback:
	setflag ENGINE_FLYPOINT_FUCHSIA
	endcallback

FuchsiaCityYoungster:
	jumptextfaceplayer FuchsiaCityYoungsterText

FuchsiaCityPokefanM:
	jumptextfaceplayer FuchsiaCityPokefanMText

FuchsiaCityTeacher:
	jumptextfaceplayer FuchsiaCityTeacherText

FuchsiaCitySign:
	jumptext FuchsiaCitySignText

FuchsiaGymSign:
	jumptext FuchsiaGymSignText

SafariZoneOfficeSign:
	jumptext SafariZoneOfficeSignText

WardensHomeSign:
	jumptext WardensHomeSignText

SafariZoneClosedSign:
	jumptext SafariZoneClosedSignText

NoLitteringSign:
	jumptext NoLitteringSignText

FuchsiaCityPokecenterSign:
	jumpstd PokecenterSignScript

FuchsiaCityMartSign:
	jumpstd MartSignScript

FuchsiaCityFruitTree:
	fruittree FRUITTREE_FUCHSIA_CITY

FuchsiaCityYoungsterText:
	text "今の四天王の一人は"
	line "セキチクジムの"
	cont "ジムりーダーだ<KOUGEKI>"
	cont "んだぜ！"
	done

FuchsiaCityPokefanMText:
	text "げんざいのジム"
	line "りーダーは四天王に"
	cont "な<KOUGEKI>キョウさんの"
	cont "むすめさんだよ！"
	done

FuchsiaCityTeacherText:
	text "サファりゾーンは"
	line "おやすみちゅう"
	cont "セキチクシティの"
	cont "めいしょだからすこ"
	cont "しさみしいわね<……>"
	done

FuchsiaCitySignText:
	text "<KOKO_WA>セキチクシ"
	line "ティセキチクは"
	cont "ピンクはなやか"
	cont "ないろ"

	para "みよ！これがじょう"
	line "ねつ"
	cont "のセキチクいろだ！"
	done

FuchsiaGymSignText:
	text "セキチクシティ"
	line "<POKEMON>ジム"
	cont "りーダーアンズどく"
	cont "のことならなんでも"
	cont "ござれ"

	para "どくをしこむにんじ"
	line "ゃ"
	done

SafariZoneOfficeSignText:
	text "<……>チラシが"
	line "は<TM>ある"

	para "サファりゾーンじむ"
	line "きょくはきゅうぎょ"
	cont "宇宙です"
	done

WardensHomeSignText:
	text "サファりゾーンえん"
	line "ちょうのいえ"
	done

SafariZoneClosedSignText:
	text "サファりゾーンの"
	line "えんちょうさんが"
	cont "遠いくにへたびに"
	cont "い<KOUGEKI>のでおや"
	cont "すみしています"

	para "がいこく旅行ちゅう"
	line "のためやすみです。"
	done

NoLitteringSignText:
	text "ゴミのポイすてき"
	line "んしゴミはもちか"
	cont "え<TM>ください"

	para "ゴミは自分でもちか"
	line "えりましょう。"
	done

FuchsiaCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5, 13, FUCHSIA_MART, 2
	warp_event 22, 13, SAFARI_ZONE_MAIN_OFFICE, 1
	warp_event  8, 27, FUCHSIA_GYM, 1
	warp_event 11, 27, BILLS_OLDER_SISTERS_HOUSE, 1
	warp_event 19, 27, FUCHSIA_POKECENTER_1F, 1
	warp_event 27, 27, SAFARI_ZONE_WARDENS_HOME, 1
	warp_event 18,  3, SAFARI_ZONE_FUCHSIA_GATE_BETA, 3 ; inaccessible
	warp_event 37, 22, ROUTE_15_FUCHSIA_GATE, 1
	warp_event 37, 23, ROUTE_15_FUCHSIA_GATE, 2
	warp_event  7, 35, ROUTE_19_FUCHSIA_GATE, 1
	warp_event  8, 35, ROUTE_19_FUCHSIA_GATE, 2

	def_coord_events

	def_bg_events
	bg_event 21, 15, BGEVENT_READ, FuchsiaCitySign
	bg_event  5, 29, BGEVENT_READ, FuchsiaGymSign
	bg_event 25, 15, BGEVENT_READ, SafariZoneOfficeSign
	bg_event 27, 29, BGEVENT_READ, WardensHomeSign
	bg_event 17,  5, BGEVENT_READ, SafariZoneClosedSign
	bg_event 13, 15, BGEVENT_READ, NoLitteringSign
	bg_event 20, 27, BGEVENT_READ, FuchsiaCityPokecenterSign
	bg_event  6, 13, BGEVENT_READ, FuchsiaCityMartSign

	def_object_events
	object_event 23, 18, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, FuchsiaCityYoungster, -1
	object_event 13,  8, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, FuchsiaCityPokefanM, -1
	object_event 16, 14, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FuchsiaCityTeacher, -1
	object_event  8,  1, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, FuchsiaCityFruitTree, -1
