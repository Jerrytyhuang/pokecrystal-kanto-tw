	object_const_def
	const POKECOMCENTERADMINOFFICEMOBILE_SCIENTIST1
	const POKECOMCENTERADMINOFFICEMOBILE_SCIENTIST2
	const POKECOMCENTERADMINOFFICEMOBILE_SCIENTIST3

PokecomCenterAdminOfficeMobile_MapScripts:
	def_scene_scripts

	def_callbacks

PokecomCenterAdminOfficeMobileScientist1Script:
	jumptextfaceplayer PokecomCenterAdminOfficeMobileScientist1Text

PokecomCenterAdminOfficeMobileScientist2Script:
	jumptextfaceplayer PokecomCenterAdminOfficeMobileScientist2Text

PokecomCenterAdminOfficeMobileScientist3Script:
	jumptextfaceplayer PokecomCenterAdminOfficeMobileScientist3Text

PokecomCenterAdminOfficeMobileComputer1:
	opentext
	writetext PokecomCenterAdminOfficeMobileComputer1Text
	waitbutton
.loop:
	refreshmap
	loadmenu .Computer1MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .PokeComClub
	ifequal 2, .MobileCenter
	sjump .Quit

.PokeComClub:
	opentext
	writetext PokecomCenterAdminOfficeMobileComputer1Text_PokeComClub
	waitbutton
	sjump .loop

.MobileCenter:
	opentext
	writetext PokecomCenterAdminOfficeMobileComputer1Text_MobileCenter
	waitbutton
	sjump .loop

.Quit:
	closetext
	end

.Computer1MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 15, 8
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 3 ; items
	db "<POKEMON> 通信 クラブ@" ; # COM CLUB
	db "モバイルセンター@" ; MOBILE CENTER
	db "やめる@" ; QUIT

PokecomCenterAdminOfficeMobileComputer2:
	opentext
	writetext PokecomCenterAdminOfficeMobileComputer2Text
	waitbutton
.loop:
	refreshmap
	loadmenu .Computer2MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .UsePhone
	ifequal 2, .DontUsePhone
	sjump .Quit

.UsePhone:
	opentext
	writetext PokecomCenterAdminOfficeMobileComputer2Text_UsePhone
	waitbutton
	sjump .loop

.DontUsePhone:
	opentext
	writetext PokecomCenterAdminOfficeMobileComputer2Text_DontUsePhone
	waitbutton
	sjump .loop

.Quit:
	closetext
	end

.Computer2MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 15, 8
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 3 ; items
	db "電話<WO>使うとき@" ; Use phone
	db "電話<GA>つながらないとき@" ; Don't use phone
	db "やめる@" ; QUIT

PokecomCenterAdminOfficeMobileComputer3:
	jumptext PokecomCenterAdminOfficeMobileComputer3Text

PokecomCenterAdminOfficeMobileScientist1Text:
	text "ポケセンとモバイル"
	line "は"
	cont "とおくのひとや"
	cont "しらない人とも"

	para "効果んや対戦が"
	line "できるように"
	cont "つくられたんだ。"
	done

PokecomCenterAdminOfficeMobileScientist2Text:
	text "はじめてケータイで"
	line "つないだとき"
	cont "かんどうしたかい？"

	para "初めてつないだとき"
	line "うれしくて"
	cont "ふるえちゃったよ！"
	done

PokecomCenterAdminOfficeMobileScientist3Text:
	text "むせん通信の"
	line "しんぽのおかげで"
	cont "こんなに大きな"
	cont "しせつができたんだ"
	cont "。"
	done

PokecomCenterAdminOfficeMobileComputer1Text:
	text "モバイルアダプタを"
	line "使うときの"
	cont "注意がいっぱい……"
	done

PokecomCenterAdminOfficeMobileComputer1Text_PokeComClub:
	text "ポケモンセンターの"
	line "2かいには"
	cont "クラブがあるよ。"

	para "そこでは"
	line "モバイルアダプタで"
	cont "とおくの友達と"
	cont "あそべるんだ。"

	para "相手とおなじ"
	line "種類のアダプタが"
	cont "ひつようだぞ。"
	done

PokecomCenterAdminOfficeMobileComputer1Text_MobileCenter:
	text "トレードコーナーや"
	line "ポケモンニュースは"
	cont "モバイルに電話だ。"

	para "つなぐまえに"
	line "とうろくをすませて"
	cont "おくんだよ。"
	done

PokecomCenterAdminOfficeMobileComputer2Text:
	text "電話せつぞくの"
	line "注意がかいてある…"
	done

PokecomCenterAdminOfficeMobileComputer2Text_UsePhone:
	text "ケータイとアダプタ"
	line "を"
	cont "しっかりつないでね"
	cont "。"
	cont "。"

	para "でんぱのいい場所で"
	line "使ってね。"

	para "通信中に"
	line "きらないでね。"
	done

PokecomCenterAdminOfficeMobileComputer2Text_DontUsePhone:
	text "こみあっているとき"
	line "は"
	cont "つながりにくいかも"
	cont "。"

	para "少しおいてかけなお"
	line "して"

	para "つながらないときは"
	line "サポートへ"
	cont "おといあわせいただ"
	cont "くか"
	cont "説明しょをみてね。"
	done

PokecomCenterAdminOfficeMobileComputer3Text:
	text "かんりしつに"
	line "メールがきている。"
	cont "なかにかいてあるの"
	cont "は…"

	para "<……> <……> <……>"

	para "ポケセンのスタッフ"
	line "みなさんへ……"

	para "むせんでぜんこくの"
	line "トレーナーが"
	cont "つながりました。"

	para "これからもがんばり"
	line "世界じゅうのみんな"
	cont "が"
	cont "つながるひを"
	cont "めざしましょう！"

	para "<……> <……> <……>"
	done

PokecomCenterAdminOfficeMobile_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0, 31, GOLDENROD_POKECENTER_1F, 3
	warp_event  1, 31, GOLDENROD_POKECENTER_1F, 3

	def_coord_events

	def_bg_events
	bg_event  6, 26, BGEVENT_UP, PokecomCenterAdminOfficeMobileComputer1
	bg_event  6, 28, BGEVENT_UP, PokecomCenterAdminOfficeMobileComputer2
	bg_event  3, 26, BGEVENT_UP, PokecomCenterAdminOfficeMobileComputer3

	def_object_events
	object_event  4, 28, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PokecomCenterAdminOfficeMobileScientist1Script, -1
	object_event  7, 27, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, PokecomCenterAdminOfficeMobileScientist2Script, -1
	object_event  7, 29, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PokecomCenterAdminOfficeMobileScientist3Script, -1
