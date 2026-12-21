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
	text "ういーっ！ ひっく<……> まちやがれ！"
	line "わしの はなしを きけ！"

	para "こうみえても むかしは"
	line "ポケモンを つかまえるのが"
	cont "うまかったんじゃ！"

	para "しんじて くれるかの？"
	done

ViridianCityCoffeeGrampsBelievedText:
	text "そうじゃろ そうじゃろ"
	line "うんうん"
	done

ViridianCityCoffeeGrampsDoubtedText:
	text "なにを こわっぱ が！"

	para "わしが もうすこし わかけりゃ"
	line "おてほんを みせて やったのにな"
	done

ViridianCityGrampsNearGymText:
	text "さいきんまで この ジムには"
	line "りーダーが いなかったのじゃ"

	para "さいきん マサラの わかものが"
	line "りーダーに なった そうじゃが"
	cont "<……>はて いま るす じゃの"
	done

ViridianCityGrampsNearGymBlueReturnedText:
	text "りーダーと たたかうのかい？"
	line "がんばりなさいよ"
	done

ViridianCityDreamEaterFisherText:
	text "ふあー！"
	line "ひなたぼっこ してて"
	cont "ねむって しまった！"

	para "<……> へんな ゆめを みた"
	line "スりープが ゆめを くっていた！"
	cont "<……>およ？ ぼく いつのまに"
	cont "わざマシン もってるけど？"

	para "うーん"
	line "きみが わるい！"
	cont "これ きみに あげる！"
	done

ViridianCityDreamEaterFisherGotDreamEaterText:
	text "わざマシン４２の なかみは<……>"
	line "ゆめくい だよ<……>"
	cont "<……> ぐー<……>"
	done

ViridianCityYoungsterText:
	text "トキワのもりには"
	line "みえない どうぐが いっぱい"
	cont "おちているって はなし だよ！"
	done

ViridianCitySignText:
	text "ここは トキワ シティ"
	line "トキワは みどり えいえんのいろ"
	done

ViridianGymSignText:
	text "トキワ シティ ポケモンジム"
	line "りーダー <……>"
	cont "あとは もじが よめない！"
	done

ViridianCityWelcomeSignText:
	text "セキエイこうげん いりぐち の まち"
	line "トキワ シティへ ようこそ！"
	done

TrainerHouseSignText:
	text "トレーナー ハウス"
	line "つわものの つどう ばしょ"
	done

ViridianCityNorthBlockedText:
	text "おじいさんがわざを"
	line "つかっている…まだ"

	para "きたからは"
	line "でられない。"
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
