	object_const_def
	const GOLDENRODDEPTSTOREROOF_CLERK
	const GOLDENRODDEPTSTOREROOF_POKEFAN_F
	const GOLDENRODDEPTSTOREROOF_FISHER
	const GOLDENRODDEPTSTOREROOF_TWIN
	const GOLDENRODDEPTSTOREROOF_SUPER_NERD
	const GOLDENRODDEPTSTOREROOF_POKEFAN_M
	const GOLDENRODDEPTSTOREROOF_TEACHER
	const GOLDENRODDEPTSTOREROOF_BUG_CATCHER

GoldenrodDeptStoreRoof_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, GoldenrodDeptStoreRoofCheckSaleChangeBlockCallback
	callback MAPCALLBACK_OBJECTS, GoldenrodDeptStoreRoofCheckSaleChangeClerkCallback

GoldenrodDeptStoreRoofCheckSaleChangeBlockCallback:
	checkflag ENGINE_GOLDENROD_DEPT_STORE_SALE_IS_ON
	iftrue .SaleIsOn
	endcallback

.SaleIsOn:
	changeblock 0, 2, $3f ; cardboard boxes
	changeblock 0, 4, $0f ; vendor booth
	endcallback

GoldenrodDeptStoreRoofCheckSaleChangeClerkCallback:
	checkflag ENGINE_GOLDENROD_DEPT_STORE_SALE_IS_ON
	iftrue .ChangeClerk
	setevent EVENT_GOLDENROD_SALE_OFF
	clearevent EVENT_GOLDENROD_SALE_ON
	endcallback

.ChangeClerk:
	clearevent EVENT_GOLDENROD_SALE_OFF
	setevent EVENT_GOLDENROD_SALE_ON
	endcallback

GoldenrodDeptStoreRoofClerkScript:
	opentext
	pokemart MARTTYPE_ROOFTOP, 0
	closetext
	end

GoldenrodDeptStoreRoofPokefanFScript:
	jumptextfaceplayer GoldenrodDeptStoreRoofPokefanFText

GoldenrodDeptStoreRoofFisherScript:
	faceplayer
	opentext
	writetext GoldenrodDeptStoreRoofFisherText
	waitbutton
	closetext
	turnobject GOLDENRODDEPTSTOREROOF_FISHER, UP
	end

GoldenrodDeptStoreRoofTwinScript:
	jumptextfaceplayer GoldenrodDeptStoreRoofTwinText

GoldenrodDeptStoreRoofSuperNerdScript:
	opentext
	writetext GoldenrodDeptStoreRoofSuperNerdOhWowText
	waitbutton
	closetext
	turnobject GOLDENRODDEPTSTOREROOF_SUPER_NERD, UP
	opentext
	writetext GoldenrodDeptStoreRoofSuperNerdQuitBotheringMeText
	waitbutton
	closetext
	turnobject GOLDENRODDEPTSTOREROOF_SUPER_NERD, RIGHT
	end

GoldenrodDeptStoreRoofPokefanMScript:
	jumptextfaceplayer GoldenrodDeptStoreRoofPokefanMText

GoldenrodDeptStoreRoofTeacherScript:
	jumptextfaceplayer GoldenrodDeptStoreRoofTeacherText

GoldenrodDeptStoreRoofBugCatcherScript:
	jumptextfaceplayer GoldenrodDeptStoreRoofBugCatcherText

Binoculars1:
	jumptext Binoculars1Text

Binoculars2:
	jumptext Binoculars2Text

Binoculars3:
	jumptext Binoculars3Text

PokeDollVendingMachine:
	jumptext PokeDollVendingMachineText

GoldenrodDeptStoreRoofPokefanFText:
	text "ふう！つかれた！"
	para "たまにショッピング"
	line "のいきぬきにおく"
	cont "じょうにあが<TM>く"
	cont "るのよ"
	done

GoldenrodDeptStoreRoofFisherText:
	text "なに？べつに大人が"
	line "むちゅうにな<TM>も"
	cont "いいでしょ！"
	para "おれは毎日か"
	line "よ<TM>にんぎょう"
	cont "全部あつめるぞー！"
	done

GoldenrodDeptStoreRoofTwinText:
	text "たまにこの場所でや"
	line "すうりしてるときが"
	cont "あるよ"
	done

GoldenrodDeptStoreRoofSuperNerdOhWowText:
	text "おおっすげー！"
	done

GoldenrodDeptStoreRoofSuperNerdQuitBotheringMeText:
	text "ちょっとじゃましな"
	line "いでよ！"
	done

GoldenrodDeptStoreRoofPokefanMText:
	text "どうしてもほしいも"
	line "んがあるがこづか"
	cont "いがたりない…"
	para "ひたすらためたきの"
	line "みをう<TM>しまおう"
	cont "かな…"
	done

GoldenrodDeptStoreRoofTeacherText:
	text "あれもこれも"
	line "安いわ！もうかいも"
	cont "のしすぎちゃ<TM>"
	cont "りュックがぎゅう"
	cont "ぎゅうよ"
	para "かいすぎて"
	line "リュックが"
	cont "いっぱい だよ！"
	done

GoldenrodDeptStoreRoofBugCatcherText:
	text "ボクの<POKEMON>"
	line "いざ<TM>ときにす"
	cont "ぐまひしたりどくに"
	cont "やられちゃうからな"
	cont "んでもなおしかいに"
	cont "きたんだけどまだの"
	cont "こっ<WATASHI>かな…"
	para "なんでもなおし を"
	line "かいきたが"
	cont "まだあるか？"
	done

Binoculars1Text:
	text "望遠鏡で遠くがみえ"
	line "る！自分のうちもみ"
	cont "えそう！あのみどり"
	cont "のやねのいえかな？"
	para "いえが みえるかも"
	line "…"
	cont "あの みどりの"
	cont "やねの"
	cont "いえ かな？"
	done

Binoculars2Text:
	text "あっ！だれかと"
	line "だれかが道路で"
	cont "勝負してる！"
	para "<POKEMON>が"
	line "はっぱをいっぱいと"
	cont "ばしてる！みてたら"
	cont "勝負したくな<TM>"
	cont "きた！"
	para "みてたら 勝負"
	line "したく な<KOUGEKI>よ！"
	done

Binoculars3Text:
	text "おじさんがつぎつ"
	line "ぎとつりあげたたい"
	cont "りょうのコイキング"
	cont "がいっせいには"
	cont "ねてる…"
	para "すごいみずしぶ"
	line "きだ！"
	para "しぶきが"
	line "すごいな！"
	done

PokeDollVendingMachineText:
	text "おかねをいれて"
	line "ハンドルをまわすと"
	cont "小さい<POKEMON>にん"
	cont "ぎょうがでてくるは"
	cont "んばいきだ！"
	para "でもほとんどか"
	line "らっぽ…"
	para "でも もう"
	line "からっぽ。"
	cont "<……>"
	done

GoldenrodDeptStoreRoof_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 13,  1, GOLDENROD_DEPT_STORE_6F, 3

	def_coord_events

	def_bg_events
	bg_event 15,  3, BGEVENT_RIGHT, Binoculars1
	bg_event 15,  5, BGEVENT_RIGHT, Binoculars2
	bg_event 15,  6, BGEVENT_RIGHT, Binoculars3
	bg_event  3,  0, BGEVENT_UP, PokeDollVendingMachine

	def_object_events
	object_event  1,  4, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStoreRoofClerkScript, EVENT_GOLDENROD_SALE_OFF
	object_event 10,  3, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStoreRoofPokefanFScript, -1
	object_event  2,  1, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStoreRoofFisherScript, -1
	object_event  3,  4, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStoreRoofTwinScript, EVENT_GOLDENROD_SALE_ON
	object_event 14,  6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStoreRoofSuperNerdScript, EVENT_GOLDENROD_SALE_ON
	object_event  7,  0, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStoreRoofPokefanMScript, EVENT_GOLDENROD_SALE_OFF
	object_event  5,  3, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStoreRoofTeacherScript, EVENT_GOLDENROD_SALE_OFF
	object_event  1,  6, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStoreRoofBugCatcherScript, EVENT_GOLDENROD_SALE_OFF
