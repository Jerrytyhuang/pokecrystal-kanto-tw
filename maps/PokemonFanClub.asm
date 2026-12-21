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
	text "わしはファンクラブ"
	line "の"
	cont "会長じゃ！"

	para "150ひき以上"
	line "育てたことがあるぞ"
	cont "。"

	para "ポケモンには"
	line "うるさいぞ！"
	cont "ポケモンが大好きだ"
	cont "。"

	para "わしのポケモンじま"
	line "んを"
	cont "聞きに来たのか？"
	cont "そうなのか？"
	done

PokemonFanClubChairmanRapidashText:
	text "よし！よく聞け！"

	para "一番好きなギャロッ"
	line "プ"
	cont "かわいくてかしこく"
	cont "て…"
	cont "最高にカッコいい！"

	para "ねるときいだくと暖"
	line "かく"
	cont "気持ちよくて…"
	cont "もうかんぺきじゃ！"

	para "おお、こんな時間！"
	line "話しすぎたな！"
	done

PokemonFanClubChairmanIWantYouToHaveThisText:
	text "聞いてくれたお礼に"
	line "これをやるぞ！"
	done

PokemonFanClubChairmanItsARareCandyText:
	text "ポケモンが強くなる"
	line "不思議なアメじゃ。"

	para "わしは戦って育てる"
	line "派"
	cont "だからやるぞ。"
	done

PokemonFanClubChairmanMoreTalesToTellText:
	text "やあ、<PLAY_G>！"

	para "またわしの話を"
	line "聞きに来たのか？"

	para "ちがうのか？"
	line "まだまだ"
	cont "話はあるのになあ…"
	done

PokemonFanClubChairmanHowDisappointingText:
	text "残念じゃ…"

	para "聞きたくなったら来"
	line "い"
	done

PokemonFanClubReceptionistText:
	text "会長のポケモン話は"
	line "止まらないのよ…"
	done

PokemonFanClubClefairyGuyClefairyIsSoAdorableText:
	text "ピッピがゆびをふる"
	line "で"
	cont "指をゆらす仕草が"
	cont "ちょうかわいいの！"
	done

PokemonFanClubClefairyGuyMakingDoWithADollIFoundText:
	text "ピッピが好きだけど"
	line "つかまえられないか"
	cont "ら"
	cont "拾った人形をいだい"
	cont "てる"
	done

PokemonFanClubClefairyGuyTakeThisDollBackToGirlText:
	text "あら、無くした子が"
	line "悲しんでるのね…"

	para "わかったわ、これを"
	line "返してあげてね。"

	para "いつか本物のピッピ"
	line "と"
	cont "友達になるから"
	cont "心配しないで！"
	done

PokemonFanClubPlayerReceivedDollText:
	text "<PLAYER>は"
	line "ピッピ人形を受け取"
	cont "る"
	done

PokemonFanClubClefairyGuyGoingToGetARealClefairyText:
	text "見ててね、"
	line "必ず本物の"
	cont "ピッピと友達になる"
	cont "！"
	done

PokemonFanClubClefairyGuyPackIsJammedFullText:
	text "荷物がいっぱいだよ"
	line "。"
	done

PokemonFanClubTeacherText:
	text "見て、かわいい"
	line "ベイリーフよ！"

	para "頭の葉っぱかわいい"
	line "！"
	done

PokemonFanClubClefairyDollText:
	text "ピッピだ！…あれ？"

	para "そうか、人形だね。"
	done

PokemonFanClubBayleefText:
	text "ベイリーフ:リリー"
	line "フ！"
	done

PokemonFanClubListenSignText:
	text "人の話はれいぎ正し"
	line "く"
	cont "聞きましょうね。"
	done

PokemonFanClubBraggingSignText:
	text "だれかがじまんした"
	line "ら"
	cont "じまんし返せばいい"
	cont "の！"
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
