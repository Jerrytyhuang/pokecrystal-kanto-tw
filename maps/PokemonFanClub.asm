	object_const_def
	const POKEMONFANCLUB_CHAIRMAN
	const POKEMONFANCLUB_RECEPTIONIST
	const POKEMONFANCLUB_CLEFAIRY_GUY
	const POKEMONFANCLUB_TEACHER
	const POKEMONFANCLUB_FAIRY
	const POKEMONFANCLUB_ODDISH

PokemonFanClub_MapScripts:
	def_scene_scripts

	def_callbacks

PokemonFanClubChairmanScript:
	faceplayer
	opentext
	checkevent EVENT_LISTENED_TO_FAN_CLUB_PRESIDENT
	iftrue .HeardSpeech
	checkevent EVENT_LISTENED_TO_FAN_CLUB_PRESIDENT_BUT_BAG_WAS_FULL
	iftrue .HeardSpeechButBagFull
	writetext PokemonFanClubChairmanDidYouVisitToHearAboutMyMonText
	yesorno
	iffalse .NotListening
	writetext PokemonFanClubChairmanRapidashText
	promptbutton
.HeardSpeechButBagFull:
	writetext PokemonFanClubChairmanIWantYouToHaveThisText
	promptbutton
	verbosegiveitem RARE_CANDY
	iffalse .BagFull
	setevent EVENT_LISTENED_TO_FAN_CLUB_PRESIDENT
	writetext PokemonFanClubChairmanItsARareCandyText
	waitbutton
	closetext
	end

.HeardSpeech:
	writetext PokemonFanClubChairmanMoreTalesToTellText
	waitbutton
	closetext
	end

.NotListening:
	writetext PokemonFanClubChairmanHowDisappointingText
	waitbutton
.BagFull:
	closetext
	end

PokemonFanClubReceptionistScript:
	jumptextfaceplayer PokemonFanClubReceptionistText

PokemonFanClubClefairyGuyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_LOST_ITEM_FROM_FAN_CLUB
	iftrue .GotLostItem
	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue .FoundClefairyDoll
	writetext PokemonFanClubClefairyGuyClefairyIsSoAdorableText
	waitbutton
	closetext
	end

.FoundClefairyDoll:
	writetext PokemonFanClubClefairyGuyMakingDoWithADollIFoundText
	checkevent EVENT_MET_COPYCAT_FOUND_OUT_ABOUT_LOST_ITEM
	iftrue .MetCopycat
	waitbutton
	closetext
	end

.MetCopycat:
	promptbutton
	writetext PokemonFanClubClefairyGuyTakeThisDollBackToGirlText
	promptbutton
	waitsfx
	giveitem LOST_ITEM
	iffalse .NoRoom
	disappear POKEMONFANCLUB_FAIRY
	writetext PokemonFanClubPlayerReceivedDollText
	playsound SFX_KEY_ITEM
	waitsfx
	itemnotify
	setevent EVENT_GOT_LOST_ITEM_FROM_FAN_CLUB
	closetext
	end

.GotLostItem:
	writetext PokemonFanClubClefairyGuyGoingToGetARealClefairyText
	waitbutton
	closetext
	end

.NoRoom:
	writetext PokemonFanClubClefairyGuyPackIsJammedFullText
	waitbutton
	closetext
	end

PokemonFanClubTeacherScript:
	jumptextfaceplayer PokemonFanClubTeacherText

PokemonFanClubClefairyDollScript:
	jumptext PokemonFanClubClefairyDollText

PokemonFanClubBayleefScript:
	opentext
	writetext PokemonFanClubBayleefText
	cry BAYLEEF
	waitbutton
	closetext
	end

PokemonFanClubListenSign:
	jumptext PokemonFanClubListenSignText

PokemonFanClubBraggingSign:
	jumptext PokemonFanClubBraggingSignText

PokemonFanClubChairmanDidYouVisitToHearAboutMyMonText:
	text "<POKEMON>だいすき"
	line "クラブの会長は"
	cont "わしじゃ！"

	para "育てた<POKEMON>は"
	line "150ぴきをこえ"
	cont "とる！"

	para "<POKEMON>にかんして"
	line "はホントうるさい"
	cont "ですぞ！"

	para "きみはわしの"
	line "<POKEMON>じまんを"
	cont "ききにきたのかね？"
	done

PokemonFanClubChairmanRapidashText:
	text "そうか！ではさっそ"
	line "く始めるか！"

	para "あのな<……>わしの"
	line "おきにいりの"
	cont "ギャロップが"
	cont "な<……><……>"

	para "<……>でな<……>"
	line "が<……><……><……>かわ"
	cont "いくてな<……>たまら"
	cont "ん<……>くう<……><……>"
	cont "さらに<……>もう<……>"
	cont "すごすぎ<……><……>"
	cont "で<……><……>そう思う"
	cont "か<……><……>はー！"

	para "<……><……>だきし"
	line "めて<……>ねると"
	cont "きも<……>おフロの"
	cont "ときも<……><……>じゃ"
	cont "ろ<……><……><……><……>"
	cont "すばらし<……>！<……>"
	cont "うつく"
	cont "し<……><……><……>"
	cont "ありゃ！もうこんな"
	cont "時間か！ちょっと"
	cont "しゃべりすぎた"
	cont "わい！"
	done

PokemonFanClubChairmanIWantYouToHaveThisText:
	text "わしの<POKEMON>"
	line "じまんを大人しくき"
	cont "いてたおれいに<……>"
	cont "これは気持ちじゃ！"
	done

PokemonFanClubChairmanItsARareCandyText:
	text "<POKEMON>が強くなる"
	line "不思議なアメじゃ！"

	para "いっしょに戦<TM>"
	line "強くなるほうが"
	cont "わしはすきなのでな"
	done

PokemonFanClubChairmanMoreTalesToTellText:
	text "やーやー"
	line "<PLAY_G>！"

	para "またわしの<POKEMON>"
	line "じまんをききに"
	cont "きたのかね！"

	para "<……>え？ちがう？な"
	line "んじゃ<……>つまらん"
	done

PokemonFanClubChairmanHowDisappointingText:
	text "なんじゃつまら"
	line "ん<……>きくきに"
	cont "な<KOUGEKI>らきてく"
	cont "れい！"

	para "聞きたくな<KOUGEKI>ら来"
	line "い"
	done

PokemonFanClubReceptionistText:
	text "うちの会長は"
	line "ホント<POKEMON>に"
	cont "うるさいの！"
	done

PokemonFanClubClefairyGuyClefairyIsSoAdorableText:
	text "ゆびをふ<TM>るし"
	line "ぐさとい<KOUGEKI>ら<……>"
	cont "むふー！ピッピたま"
	cont "らーん！"
	done

PokemonFanClubClefairyGuyMakingDoWithADollIFoundText:
	text "ピッピがだいすきだ"
	line "けどどうしてもつか"
	cont "まえられなくて"
	done

PokemonFanClubClefairyGuyTakeThisDollBackToGirlText:
	text "そうかこのに"
	line "んぎょうをおとした"
	cont "女の子がかなしんで"
	cont "いるんだ<……>"

	para "わか<KOUGEKI>よ！ピッピ"
	line "にんぎょうをそのこ"
	cont "にかえしてあげて！"

	para "ぼくは自分の力で"
	line "ピッピと友達に"
	cont "なるよ！"
	done

PokemonFanClubPlayerReceivedDollText:
	text "<PLAYER>は"
	line "ピッピにんぎょうを"
	cont "あずか<KOUGEKI>！"
	done

PokemonFanClubClefairyGuyGoingToGetARealClefairyText:
	text "ほんもののピッピと"
	line "絶対に友達に"
	cont "なるぞ！"
	done

PokemonFanClubClefairyGuyPackIsJammedFullText:
	text "きみのりュック"
	line "いっぱいだよ！"
	done

PokemonFanClubTeacherText:
	text "見て見て！私のべ"
	line "イりーフ！"

	para "頭のはっぱがすっご"
	line "くキュート！"
	done

PokemonFanClubClefairyDollText:
	text "ピッピだ！<……>？"

	para "なんだピッピに"
	line "んぎょうだ！"
	done

PokemonFanClubBayleefText:
	text "べイりーフ「り"
	line "りーふ！"
	done

PokemonFanClubListenSignText:
	text "かいぬしのじまんば"
	line "なしにはしずかにみ"
	cont "みをかたむけよう！"
	done

PokemonFanClubBraggingSignText:
	text "人のじまんばなしは"
	line "10ばいにしてか"
	cont "えそう！"
	done

PokemonFanClub_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, VERMILION_CITY, 3
	warp_event  3,  7, VERMILION_CITY, 3

	def_coord_events

	def_bg_events
	bg_event  7,  0, BGEVENT_READ, PokemonFanClubListenSign
	bg_event  9,  0, BGEVENT_READ, PokemonFanClubBraggingSign

	def_object_events
	object_event  3,  1, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubChairmanScript, -1
	object_event  4,  1, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PokemonFanClubReceptionistScript, -1
	object_event  2,  3, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubClefairyGuyScript, -1
	object_event  7,  2, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubTeacherScript, -1
	object_event  2,  4, SPRITE_FAIRY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PokemonFanClubClefairyDollScript, EVENT_VERMILION_FAN_CLUB_DOLL
	object_event  7,  3, SPRITE_ODDISH, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PokemonFanClubBayleefScript, -1
