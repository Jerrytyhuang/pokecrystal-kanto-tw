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
	text "わしはファンクラブの"
	line "かいちょうじゃ！"

	para "150ひきいじょう"
	line "そだてたことがあるぞ。"

	para "ポケモンには"
	line "うるさいぞ！"
	cont "ポケモンがだいすきだ。"

	para "わしのポケモンじまんを"
	line "ききにきたのか？"
	cont "そうなのか？"
	done

PokemonFanClubChairmanRapidashText:
	text "よし！よくきけ！"

	para "いちばんすきなギャロップ"
	line "かわいくてかしこくて…"
	cont "さいこうにカッコいい！"

	para "ねるときいだくとあたたかく"
	line "きもちよくて…"
	cont "もうかんぺきじゃ！"

	para "おお こんなじかん！"
	line "はなしすぎたな！"
	done

PokemonFanClubChairmanIWantYouToHaveThisText:
	text "きいてくれたおれいに"
	line "これをやるぞ！"
	done

PokemonFanClubChairmanItsARareCandyText:
	text "ポケモンがつよくなる"
	line "ふしぎなアメじゃ。"

	para "わしはたたかってそだてるは"
	line "だからやるぞ。"
	done

PokemonFanClubChairmanMoreTalesToTellText:
	text "やあ <PLAY_G>！"

	para "またわしのはなしを"
	line "ききにきたのか？"

	para "ちがうのか？まだまだ"
	line "はなしはあるのになあ…"
	done

PokemonFanClubChairmanHowDisappointingText:
	text "ざんねんじゃ…"

	para "ききたくなったらこい"
	done

PokemonFanClubReceptionistText:
	text "かいちょうのポケモンはなしは"
	line "とまらないのよ…"
	done

PokemonFanClubClefairyGuyClefairyIsSoAdorableText:
	text "ピッピがゆびをふるで"
	line "ゆびをゆらすしくさが"
	cont "ちょうかわいいの！"
	done

PokemonFanClubClefairyGuyMakingDoWithADollIFoundText:
	text "ピッピがすきだけど"
	line "つかまえられないから"
	cont "ひろったにんぎょうをいだいてる"
	done

PokemonFanClubClefairyGuyTakeThisDollBackToGirlText:
	text "あら なくしたこが"
	line "かなしんでるのね…"

	para "わかったわ これを"
	line "かえしてあげてね。"

	para "いつかほんもののピッピと"
	line "ともだちになるから"
	cont "こころはいしないで！"
	done

PokemonFanClubPlayerReceivedDollText:
	text "<PLAYER>は"
	line "ピッピにんぎょうをうけとる"
	done

PokemonFanClubClefairyGuyGoingToGetARealClefairyText:
	text "みててね かならずほんものの"
	line "ピッピとともだちになる！"
	done

PokemonFanClubClefairyGuyPackIsJammedFullText:
	text "にもつがいっぱいだよ。"
	done

PokemonFanClubTeacherText:
	text "みて かわいい"
	line "ベイリーフよ！"

	para "あたまのはっぱかわいい！"
	done

PokemonFanClubClefairyDollText:
	text "ピッピだ！…あれ？"

	para "そうか にんぎょうだね。"
	done

PokemonFanClubBayleefText:
	text "ベイリーフ：リリーフ！"
	done

PokemonFanClubListenSignText:
	text "ひとのはなしはれいぎただしく"
	line "ききましょうね。"
	done

PokemonFanClubBraggingSignText:
	text "だれかがじまんしたら"
	line "じまんしかえせばいいの！"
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
