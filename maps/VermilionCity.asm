	object_const_def
	const VERMILIONCITY_TEACHER
	const VERMILIONCITY_GRAMPS
	const VERMILIONCITY_MACHOP
	const VERMILIONCITY_SUPER_NERD
	const VERMILIONCITY_BIG_SNORLAX
	const VERMILIONCITY_POKEFAN_M

VermilionCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, VermilionCityFlypointCallback

VermilionCityFlypointCallback:
	setflag ENGINE_FLYPOINT_VERMILION
	endcallback

VermilionCityTeacherScript:
	jumptextfaceplayer VermilionCityTeacherText

VermilionMachopOwner:
	jumptextfaceplayer VermilionMachopOwnerText

VermilionMachop:
	opentext
	writetext VermilionMachopText1
	cry MACHOP
	waitbutton
	closetext
	earthquake 30
	opentext
	writetext VermilionMachopText2
	waitbutton
	closetext
	end

VermilionCitySuperNerdScript:
	jumptextfaceplayer VermilionCitySuperNerdText

VermilionSnorlax:
	opentext
	special SnorlaxAwake
	iftrue .Awake
	writetext VermilionCitySnorlaxSleepingText
	waitbutton
	closetext
	end

.Awake:
	writetext VermilionCityRadioNearSnorlaxText
	pause 15
	cry SNORLAX
	closetext
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCEITEM
	loadwildmon SNORLAX, 50
	startbattle
	disappear VERMILIONCITY_BIG_SNORLAX
	setevent EVENT_FOUGHT_SNORLAX
	reloadmapafterbattle
	end

VermilionGymBadgeGuy:
	faceplayer
	opentext
	checkevent EVENT_GOT_HP_UP_FROM_VERMILION_GUY
	iftrue .AlreadyGotItem
	readvar VAR_BADGES
	ifequal NUM_BADGES, .AllBadges
	ifgreater 13, .MostBadges
	ifgreater 9, .SomeBadges
	writetext VermilionCityBadgeGuyTrainerText
	waitbutton
	closetext
	end

.SomeBadges:
	writetext VermilionCityBadgeGuySomeBadgesText
	waitbutton
	closetext
	end

.MostBadges:
	writetext VermilionCityBadgeGuyMostBadgesText
	waitbutton
	closetext
	end

.AllBadges:
	writetext VermilionCityBadgeGuyAllBadgesText
	promptbutton
	verbosegiveitem HP_UP
	iffalse .Done
	setevent EVENT_GOT_HP_UP_FROM_VERMILION_GUY
.AlreadyGotItem:
	writetext VermilionCityBadgeGuyBattleEdgeText
	waitbutton
.Done:
	closetext
	end

VermilionCitySign:
	jumptext VermilionCitySignText

VermilionGymSign:
	jumptext VermilionGymSignText

PokemonFanClubSign:
	jumptext PokemonFanClubSignText

VermilionCityDiglettsCaveSign:
	jumptext VermilionCityDiglettsCaveSignText

VermilionCityPortSign:
	jumptext VermilionCityPortSignText

VermilionCityPokecenterSign:
	jumpstd PokecenterSignScript

VermilionCityMartSign:
	jumpstd MartSignScript

VermilionCityHiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_VERMILION_CITY_HIDDEN_FULL_HEAL

VermilionCityTeacherText:
	text "クチバみなとは"
	line "カントーのうみの入"
	cont "口。"

	para "世界じゅうから"
	line "ごうかなふねが"
	cont "よってくるんだ。"
	done

VermilionMachopOwnerText:
	text "ポケモンと"
	line "とちをならしてるん"
	cont "だ。"

	para "でもおかねがなくて"
	line "まだたてられない…"
	cont "…"
	done

VermilionMachopText1:
	text "ワンリキー:グオオ"
	line "ー！"
	done

VermilionMachopText2:
	text "ワンリキーがほえな"
	line "がら"
	cont "地面をふみならして"
	cont "いる。"
	done

VermilionCitySuperNerdText:
	text "カントーのジムは8"
	line "こ。"

	para "あの大きいたてもの"
	line "が"
	cont "クチバジムだよ。"
	done

VermilionCitySnorlaxSleepingText:
	text "カビゴンが気持ちよ"
	line "さ"
	cont "にいびきをかいてい"
	cont "る…"
	done

VermilionCityRadioNearSnorlaxText:
	text "ポケギアをねている"
	line "カビゴンにちかづけ"
	cont "た…"

	para "……"

	para "カビゴンが目を覚ま"
	line "した"
	done

VermilionCityBadgeGuyTrainerText:
	text "カントーには強い"
	line "トレーナーがたくさ"
	cont "ん。"

	para "リーダーたちは"
	line "とくに強いぞ。"

	para "勝つのは"
	line "かんたんじゃない。"
	done

VermilionCityBadgeGuySomeBadgesText:
	text "カントーのバッジは"
	line "もうあつめはじめた"
	cont "か"
	cont "い？"

	para "ここのトレーナーは"
	line "みんな強いだろ？"
	done

VermilionCityBadgeGuyMostBadgesText:
	text "すぐにぜんぶの"
	line "カントーのジムを"
	cont "せいはしそうだな。"

	para "8こあつめたら"
	line "また教えてくれよ。"
	done

VermilionCityBadgeGuyAllBadgesText:
	text "おめでとう！"

	para "カントーのバッジを"
	line "ぜんぶあつめたんだ"
	cont "な！"

	para "どりょくをたたえて"
	line "ごほうびをやろう！"
	done

VermilionCityBadgeGuyBattleEdgeText:
	text "いろんなタイプの"
	line "ポケモンを育てると"
	cont "ゆうりになるぞ。"

	para "カントーのバッジも"
	line "きっとやくだつさ。"
	done

VermilionCitySignText:
	text "クチバシティ"

	para "ゆうやけのみえるみ"
	line "なと"
	done

VermilionGymSignText:
	text "クチバシティジム"
	line "リーダー:マチス"

	para "イナズマアメリカン"
	line "！"
	done

PokemonFanClubSignText:
	text "ポケモンだいすきク"
	line "ラブ"

	para "ポケモンずきなら"
	line "だれでもかんげい！"
	done

VermilionCityDiglettsCaveSignText:
	text "ディグダのあな"
	done

VermilionCityPortSignText:
	text "クチバこういりぐち"
	done

VermilionCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  5, VERMILION_FISHING_SPEECH_HOUSE, 1
	warp_event  9,  5, VERMILION_POKECENTER_1F, 1
	warp_event  7, 13, POKEMON_FAN_CLUB, 1
	warp_event 13, 13, VERMILION_MAGNET_TRAIN_SPEECH_HOUSE, 1
	warp_event 21, 13, VERMILION_MART, 2
	warp_event 21, 17, VERMILION_DIGLETTS_CAVE_SPEECH_HOUSE, 1
	warp_event 10, 19, VERMILION_GYM, 1
	warp_event 19, 31, VERMILION_PORT_PASSAGE, 1
	warp_event 20, 31, VERMILION_PORT_PASSAGE, 2
	warp_event 34,  7, DIGLETTS_CAVE, 1

	def_coord_events

	def_bg_events
	bg_event 25,  3, BGEVENT_READ, VermilionCitySign
	bg_event  5, 19, BGEVENT_READ, VermilionGymSign
	bg_event  5, 13, BGEVENT_READ, PokemonFanClubSign
	bg_event 33,  9, BGEVENT_READ, VermilionCityDiglettsCaveSign
	bg_event 27, 15, BGEVENT_READ, VermilionCityPortSign
	bg_event 10,  5, BGEVENT_READ, VermilionCityPokecenterSign
	bg_event 22, 13, BGEVENT_READ, VermilionCityMartSign
	bg_event 12, 19, BGEVENT_ITEM, VermilionCityHiddenFullHeal

	def_object_events
	object_event 18,  9, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VermilionCityTeacherScript, -1
	object_event 23,  6, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VermilionMachopOwner, -1
	object_event 26,  7, SPRITE_MACHOP, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, VermilionMachop, -1
	object_event 14, 16, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, VermilionCitySuperNerdScript, -1
	object_event 34,  8, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_BIGDOLLSYM, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VermilionSnorlax, EVENT_VERMILION_CITY_SNORLAX
	object_event 31, 12, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, VermilionGymBadgeGuy, -1
