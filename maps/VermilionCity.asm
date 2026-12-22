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
	text "ここクチバの港は"
	line "カントーの海の"
	cont "げんかんなの"

	para "がいこくからごうか"
	line "きゃくせんもきて"
	cont "たのよ"
	done

VermilionMachopOwnerText:
	text "<POKEMON>にじなら"
	line "しさせとるがビルを"
	cont "たてるおかねが"
	cont "ないのじゃ"

	para "でもおかねがなくて"
	line "まだたてられない…"
	cont "…"
	done

VermilionMachopText1:
	text "ワンりキー「ご"
	line "おーっごごごー"
	done

VermilionMachopText2:
	text "ワンりキーは"
	line "うなりながら地面を"
	cont "ならしてる！"
	done

VermilionCitySuperNerdText:
	text "カントーにも8つの"
	line "ジムがあるんだ"

	para "ほらそこの大きな"
	line "たてものがクチバの"
	cont "<POKEMON>ジムさ！"
	done

VermilionCitySnorlaxSleepingText:
	text "カビゴンは気持ちよ"
	line "さそうにいびきをか"
	cont "い<WATASHI><……>"
	done

VermilionCityRadioNearSnorlaxText:
	text "カビゴンにポケギア"
	line "をちかづけた<……>"

	para "<……><……><……><……>…"
	line "<……><……><……><……>…"
	cont "<……>"

	para "カビゴンがめを"
	line "さました！"
	done

VermilionCityBadgeGuyTrainerText:
	text "カントーのジムに"
	line "は強い<TRAINER>が"
	cont "あつま<TM>る"

	para "とくにジムりーダー"
	line "はきょうてき簡単に"
	cont "はかてないと思うよ"

	para "勝つのは"
	line "かんたんじゃない。"
	done

VermilionCityBadgeGuySomeBadgesText:
	text "カントーの"
	line "ジムバッジをあつめ"
	cont "始めたんだね！"

	para "てごわい<TRAINER>"
	line "がいっぱいいるだ"
	cont "ろう！"
	done

VermilionCityBadgeGuyMostBadgesText:
	text "あとひといきで"
	line "カントージムも"
	cont "せいはだね！"

	para "8こ全部あつめたら"
	line "ぼくに教えてくれ！"
	done

VermilionCityBadgeGuyAllBadgesText:
	text "おめでとう！"
	line "カントーのバッジを"
	cont "全部あつめたね！"

	para "がんば<KOUGEKI>きみには"
	line "これをあげよう！"

	para "どりょくをたたえて"
	line "ごほうびをやろう！"
	done

VermilionCityBadgeGuyBattleEdgeText:
	text "友達と戦うときは"
	line "いろんなタイプを"
	cont "持<TM>るとゆうりだ"
	cont "からね"

	para "きっとカントーの"
	line "バッジがやくに"
	cont "たつと思うよ！"
	done

VermilionCitySignText:
	text "<KOKO_WA>"
	line "クチバシティクチバ"
	cont "はオレンジゆうや"
	cont "けのいろ"

	para "ゆうやけのみえるみ"
	line "なと"
	done

VermilionGymSignText:
	text "クチバシティ"
	line "<POKEMON>ジム"
	cont "りーダーマチス"
	cont "イナズマアメり"
	cont "カン！"

	para "イナズマアメリカン"
	line "！"
	done

PokemonFanClubSignText:
	text "こちら<POKEMON>だい"
	line "すきクラブ<POKEMON>"
	cont "ずきだれでもか"
	cont "んげい！"

	para "<POKEMON>ずきなら"
	line "だれでもかんげい！"
	done

VermilionCityDiglettsCaveSignText:
	text "ディグダのあな"
	done

VermilionCityPortSignText:
	text "クチバ港入口"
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
