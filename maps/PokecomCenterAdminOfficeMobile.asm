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
	line "は遠くのひとや"
	cont "知らないひととも"

	para "交換や対戦がで"
	line "きるようにつくられ"
	cont "たんだ。"
	done

PokecomCenterAdminOfficeMobileScientist2Text:
	text "はじめてケータイで"
	line "つないだときか"
	cont "んどうし高い？"

	para "はじめてつないだと"
	line "きうれしくてふるえ"
	cont "ちゃ<KOUGEKI>よ！"
	done

PokecomCenterAdminOfficeMobileScientist3Text:
	text "むせん通信のしんぽ"
	line "のおかげでこんなに"
	cont "大きなしせつがで"
	cont "きたんだ。"
	done

PokecomCenterAdminOfficeMobileComputer1Text:
	text "モバイルアダプタを"
	line "つかうときの注意が"
	cont "いっぱい<……>"
	done

PokecomCenterAdminOfficeMobileComputer1Text_PokeComClub:
	text "<POKEMON>センターの"
	line "2かいにはクラブが"
	cont "あるよ。"

	para "そこでは"
	line "モバイルアダプタで"
	cont "遠くの友達とあそべ"
	cont "るんだ。"

	para "相手とおなじ"
	line "種類のアダプタが"
	cont "必要だぞ。"
	done

PokecomCenterAdminOfficeMobileComputer1Text_MobileCenter:
	text "トレードコーナーや"
	line "<POKEMON>ニュースは"
	cont "モバイルにで"
	cont "んわだ。"

	para "つなぐまえにと"
	line "うろくをすませてお"
	cont "くんだよ。"
	done

PokecomCenterAdminOfficeMobileComputer2Text:
	text "でんわせつぞくの"
	line "注意がかいてある…"
	done

PokecomCenterAdminOfficeMobileComputer2Text_UsePhone:
	text "ケータイとアダプタ"
	line "をしっかりつない"
	cont "でね。"

	para "でんぱのいい場所で"
	line "つか<TM>ね。"

	para "通信ちゅうにきらな"
	line "いでね。"
	done

PokecomCenterAdminOfficeMobileComputer2Text_DontUsePhone:
	text "こみあっ<WATASHI>と"
	line "きはつながりに"
	cont "くいかも。"

	para "すこしおいてか"
	line "けなおして"

	para "つながらないと"
	line "きはサポートへおと"
	cont "いあわせいただくか"
	cont "説明しょをみてね。"
	done

PokecomCenterAdminOfficeMobileComputer3Text:
	text "かんりしつにメール"
	line "がき<WATASHI>。中にか"
	cont "いてあるのは…"

	para "<……><……><……>"

	para "ポケセンのスタッフ"
	line "みなさんへ<……>"

	para "むせんでぜんこくの"
	line "<TRAINER>がつなが"
	cont "りました。"

	para "これからもがんば"
	line "りせかいじゅうのみ"
	cont "んながつながるひを"
	cont "めざしましょう！"

	para "<……><……><……>"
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
