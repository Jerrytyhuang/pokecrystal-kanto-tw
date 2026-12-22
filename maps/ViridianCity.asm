	object_const_def
	const VIRIDIANCITY_GRAMPS1
	const VIRIDIANCITY_GRAMPS2
	const VIRIDIANCITY_FISHER
	const VIRIDIANCITY_YOUNGSTER
	const VIRIDIANCITY_PIKACHU

ViridianCity_MapScripts:
	def_scene_scripts
	scene_script ViridianCityNoopScene, SCENE_VIRIDIANCITY_NORTH_BLOCKED
	scene_script ViridianCityNoopScene, SCENE_VIRIDIANCITY_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, ViridianCityFlypointCallback
	callback MAPCALLBACK_OBJECTS, ViridianCityFollowPikachuCallback

ViridianCityNoopScene:
	end

ViridianCityFlypointCallback:
	setflag ENGINE_FLYPOINT_VIRIDIAN
	endcallback

ViridianCityFollowPikachuCallback:
	special InitFollowerPikachu
	endcallback

ViridianCityNorthBlockedScript:
	checkevent EVENT_DELIVERED_OAKS_PARCEL
	iftrue .Open
	opentext
	writetext ViridianCityNorthBlockedText
	waitbutton
	closetext
	applymovement PLAYER, ViridianCityBlockedStepDownMovement
	end
.Open:
	setscene SCENE_VIRIDIANCITY_NOOP
	end

ViridianCityBlockedStepDownMovement:
	step DOWN
	step_end

ViridianCityCoffeeGramps:
	faceplayer
	opentext
	writetext ViridianCityCoffeeGrampsQuestionText
	yesorno
	iffalse .no
	writetext ViridianCityCoffeeGrampsBelievedText
	waitbutton
	closetext
	end

.no:
	writetext ViridianCityCoffeeGrampsDoubtedText
	waitbutton
	closetext
	end

ViridianCityGrampsNearGym:
	faceplayer
	opentext
	checkevent EVENT_BLUE_IN_CINNABAR
	iftrue .BlueReturned
	writetext ViridianCityGrampsNearGymText
	waitbutton
	closetext
	end

.BlueReturned:
	writetext ViridianCityGrampsNearGymBlueReturnedText
	waitbutton
	closetext
	end

ViridianCityDreamEaterFisher:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM42_DREAM_EATER
	iftrue .GotDreamEater
	writetext ViridianCityDreamEaterFisherText
	promptbutton
	verbosegiveitem TM_DREAM_EATER
	iffalse .NoRoomForDreamEater
	setevent EVENT_GOT_TM42_DREAM_EATER
.GotDreamEater:
	writetext ViridianCityDreamEaterFisherGotDreamEaterText
	waitbutton
.NoRoomForDreamEater:
	closetext
	end

ViridianCityYoungsterScript:
	jumptextfaceplayer ViridianCityYoungsterText

ViridianCitySign:
	jumptext ViridianCitySignText

ViridianGymSign:
	jumptext ViridianGymSignText

ViridianCityWelcomeSign:
	jumptext ViridianCityWelcomeSignText

TrainerHouseSign:
	jumptext TrainerHouseSignText

ViridianCityPokecenterSign:
	jumpstd PokecenterSignScript

ViridianCityMartSign:
	jumpstd MartSignScript

ViridianCityCoffeeGrampsQuestionText:
	text "ういーっ！ひっ"
	line "く<……>まちやがれ！"
	cont "わしのはなしを"
	cont "きけ！"

	para "こうみえても昔は"
	line "<POKEMON>をつかまえ"
	cont "るのがうまか<KOUGEKI>ん"
	cont "じゃ！"

	para "しんじてくれる"
	line "かの？"

	para "こう見えてわしは"
	line "昔<POKEMON>つかまえ"
	cont "の"
	cont "名人だ<KOUGEKI>のだ。"

	para "信じるかね？"
	done

ViridianCityCoffeeGrampsBelievedText:
	text "そうじゃろそうじゃ"
	line "ろうんうん"
	para "ただ者ではないぞ！"
	done

ViridianCityCoffeeGrampsDoubtedText:
	text "なにをこわっぱが！"

	para "わしがもうすこしわ"
	line "かけりゃおてほんを"
	cont "見せてや<KOUGEKI>のにな"
	done

ViridianCityGrampsNearGymText:
	text "最近までこのジムに"
	line "はりーダーがいな"
	cont "か<KOUGEKI>のじゃ"

	para "最近マサラのわか"
	line "ものがりーダーに"
	cont "な<KOUGEKI>そうじゃ"
	cont "が<……>はて今るす"
	cont "じゃの"

	para "よく留守にして"
	line "るよ。"
	done

ViridianCityGrampsNearGymBlueReturnedText:
	text "りーダーと戦うの"
	line "かい？がんばりな"
	cont "さいよ"

	para "幸運をいのるよ。"
	line "必要だろうからな。"
	done

ViridianCityDreamEaterFisherText:
	text "ふあー！ひなたぼっ"
	line "こしててねむ<TM>し"
	cont "ま<KOUGEKI>！"

	para "<……>へんな夢を"
	line "みたスりープが夢を"
	cont "く<TM>いた！<……>"
	cont "およ？ぼくいつの"
	cont "まにわざマシン"
	cont "持<TM>るけど？"

	para "うーんきみが悪い！"
	line "これきみにあげる！"

	para "おや？"
	line "これは何だ？"

	para "このわざマシンは"
	line "どこから出たんだ？"

	para "うす気味悪いから"
	line "お前にやるよ。"
	done

ViridianCityDreamEaterFisherGotDreamEaterText:
	text "わざマシン42のなか"
	line "みは<……>ゆめくいだ"
	cont "よ<……><……>ぐー<……>"

	para "<……>ぐう<……>"
	done

ViridianCityYoungsterText:
	text "トキワのもりに"
	line "はみえない道具が"
	cont "いっぱいおちてい"
	cont "る<TM>はなしだよ！"
	done

ViridianCitySignText:
	text "<KOKO_WA>"
	line "トキワシティトキワ"
	cont "はみどりえいえん"
	cont "のいろ"

	para "緑が永遠に続く楽園"
	done

ViridianGymSignText:
	text "トキワシティ"
	line "<POKEMON>ジム"
	cont "りーダー<……>あとは"
	cont "もじがよめない！"

	para "この先の文字が"
	line "読めない<……>"
	done

ViridianCityWelcomeSignText:
	text "セキエイこうげん"
	line "入口のまち"
	cont "トキワシティへ"
	cont "ようこそ！"

	para "セキエイ高原へ"
	line "続くげんかん口"
	done

TrainerHouseSignText:
	text "<TRAINER>ハウスつ"
	line "わもののつどう場所"

	para "一流<TRAINER>の"
	line "対戦クラブ"
	done

ViridianCityNorthBlockedText:
	text "おじいさんがわざを"
	line "つかっ<WATASHI>…まだ"

	para "きたからはでられ"
	line "ない。"
	done

ViridianCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 32,  7, VIRIDIAN_GYM, 1
	warp_event 21,  9, VIRIDIAN_NICKNAME_SPEECH_HOUSE, 1
	warp_event 23, 15, TRAINER_HOUSE_1F, 1
	warp_event 29, 19, VIRIDIAN_MART, 2
	warp_event 23, 25, VIRIDIAN_POKECENTER_1F, 1

	def_coord_events
	coord_event 16,  0, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityNorthBlockedScript
	coord_event 17,  0, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityNorthBlockedScript
	coord_event 18,  0, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityNorthBlockedScript
	coord_event 19,  0, SCENE_VIRIDIANCITY_NORTH_BLOCKED, ViridianCityNorthBlockedScript

	def_bg_events
	bg_event 17, 17, BGEVENT_READ, ViridianCitySign
	bg_event 27,  7, BGEVENT_READ, ViridianGymSign
	bg_event 19,  1, BGEVENT_READ, ViridianCityWelcomeSign
	bg_event 21, 15, BGEVENT_READ, TrainerHouseSign
	bg_event 24, 25, BGEVENT_READ, ViridianCityPokecenterSign
	bg_event 30, 19, BGEVENT_READ, ViridianCityMartSign

	def_object_events
	object_event 18,  5, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianCityCoffeeGramps, -1
	object_event 30,  8, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianCityGrampsNearGym, -1
	object_event  6, 23, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ViridianCityDreamEaterFisher, -1
	object_event 17, 21, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 3, 3, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianCityYoungsterScript, -1
	object_event 23, 26, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
