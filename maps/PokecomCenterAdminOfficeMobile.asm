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
	db "<POKEMON>　つうしん　クラブ@" ; # COM CLUB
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
	db "でんわ<WO>つかうとき@" ; Use phone
	db "でんわ<GA>つながらないとき@" ; Don't use phone
	db "やめる@" ; QUIT

PokecomCenterAdminOfficeMobileComputer3:
	jumptext PokecomCenterAdminOfficeMobileComputer3Text

PokecomCenterAdminOfficeMobileScientist1Text:
	text "寶可夢通訊中心與"
	line "行動中心是為了"
	cont "滿足大家和遠方、"

	para "甚至素昧平生的"
	line "訓練家交換與對戰"
	cont "的需求而建的。"
	done

PokecomCenterAdminOfficeMobileScientist2Text:
	text "你第一次透過手機"
	line "和別人連線時，"
	cont "是不是很感動呢？"

	para "我第一次連線成功"
	line "的時候，感動得"
	cont "全身都在發抖呢！"
	done

PokecomCenterAdminOfficeMobileScientist3Text:
	text "多虧了無線通訊"
	line "技術的進步，才能"
	cont "蓋出這麼龐大的"
	cont "設施呢。"
	done

PokecomCenterAdminOfficeMobileComputer1Text:
	text "上面寫著行動"
	line "適配器的使用場所"
	cont "注意事項……"
	done

PokecomCenterAdminOfficeMobileComputer1Text_PokeComClub:
	text "每間寶可夢中心的"
	line "樓上都有寶可夢"
	cont "通訊俱樂部。"

	para "在那裡可以透過"
	line "行動適配器，與"
	cont "遠方的朋友對戰或"
	cont "交換寶可夢。"

	para "連線時，對方必須"
	line "使用與您相同種類"
	cont "的行動適配器。"
	done

PokecomCenterAdminOfficeMobileComputer1Text_MobileCenter:
	text "若要使用交換角或"
	line "閱讀寶可夢新聞，"
	cont "需致電行動中心。"

	para "連線至行動中心前"
	line "，必須先完成註冊"
	cont "手續。"
	done

PokecomCenterAdminOfficeMobileComputer2Text:
	text "上面寫著電話連線"
	line "的使用注意事項……"
	done

PokecomCenterAdminOfficeMobileComputer2Text_UsePhone:
	text "請確認手機與行動"
	line "適配器已妥善連接"
	cont "。"

	para "請確認無線電話的"
	line "訊號強度良好。"

	para "連線過程中請勿"
	line "觸碰或掛斷電話。"
	done

PokecomCenterAdminOfficeMobileComputer2Text_DontUsePhone:
	text "伺服器忙碌時，"
	line "可能無法登入。"

	para "屆時請稍後再撥。"

	para "若無法登入或不明"
	line "白錯誤訊息的含義"
	cont "，請洽詢客服中心"
	cont "或參閱說明書。"
	done

PokecomCenterAdminOfficeMobileComputer3Text:
	text "管理室收到了一封"
	line "電子郵件，內容"
	cont "寫著……"

	para "<……> <……> <……>"

	para "致寶可夢通訊中心"
	line "全體工作人員……"

	para "無線通訊讓全國的"
	line "寶可夢訓練家得以"
	cont "彼此交流。"

	para "讓我們繼續努力，"
	line "朝向全世界訓練家"
	cont "無礙連線的那一天"
	cont "邁進吧！"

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
