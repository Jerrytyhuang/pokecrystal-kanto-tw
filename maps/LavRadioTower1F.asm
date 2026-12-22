	object_const_def
	const LAVRADIOTOWER1F_RECEPTIONIST
	const LAVRADIOTOWER1F_OFFICER
	const LAVRADIOTOWER1F_SUPER_NERD1
	const LAVRADIOTOWER1F_GENTLEMAN
	const LAVRADIOTOWER1F_SUPER_NERD2

LavRadioTower1F_MapScripts:
	def_scene_scripts

	def_callbacks

LavRadioTower1FReceptionistScript:
	jumptextfaceplayer LavRadioTower1FReceptionistText

LavRadioTower1FOfficerScript:
	jumptextfaceplayer LavRadioTower1FOfficerText

LavRadioTower1FSuperNerd1Script:
	jumptextfaceplayer LavRadioTower1FSuperNerd1Text

LavRadioTower1FGentlemanScript:
	faceplayer
	opentext
	checkflag ENGINE_EXPN_CARD
	iftrue .GotExpnCard
	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue .ReturnedMachinePart
	writetext LavRadioTower1FGentlemanText
	waitbutton
	closetext
	end

.ReturnedMachinePart:
	writetext LavRadioTower1FGentlemanText_ReturnedMachinePart
	promptbutton
	getstring STRING_BUFFER_4, .expncardname
	scall .receiveitem
	setflag ENGINE_EXPN_CARD
.GotExpnCard:
	writetext LavRadioTower1FGentlemanText_GotExpnCard
	waitbutton
	closetext
	end

.receiveitem:
	jumpstd ReceiveItemScript
	end

.expncardname
	db "かくちょうカード@"

LavRadioTower1FSuperNerd2Script:
	faceplayer
	opentext
	checkflag ENGINE_EXPN_CARD
	iftrue .GotExpnCard
	writetext LavRadioTower1FSuperNerd2Text
	waitbutton
	closetext
	end

.GotExpnCard:
	writetext LavRadioTower1FSuperNerd2Text_GotExpnCard
	waitbutton
	closetext
	end

LavRadioTower1FDirectory:
	jumptext LavRadioTower1FDirectoryText

LavRadioTower1FPokeFluteSign:
	jumptext LavRadioTower1FPokeFluteSignText

LavRadioTower1FReferenceLibrary: ; unreferenced
	jumptext LavRadioTower1FReferenceLibraryText

LavRadioTower1FReceptionistText:
	text "ようこそ！"
	done

LavRadioTower1FOfficerText:
	text "けんがくは1かい"
	line "フロアだけです"

	para "ジョウトのラジオと"
	line "うがあくにんに"
	cont "せんりょうされたの"
	cont "でけいびをきょうか"
	cont "下のです！"
	done

LavRadioTower1FSuperNerd1Text:
	text "たくさんの人が"
	line "ラジオとうではたら"
	cont "いてるんだ<TM>！"

	para "面白いばんぐみを"
	line "作るためにみんなが"
	cont "んば<TM>るんだね！"
	done

LavRadioTower1FGentlemanText:
	text "ああエライこっ"
	line "ちゃー！"

	para "発電所がうごかない"
	line "とラジオほうそうも"
	cont "できなくなる！"

	para "せっかくラジオを"
	line "始めたのにほうそ"
	cont "うできなくな<KOUGEKI>ら"
	cont "ワシゃあはめつじゃ"
	cont "あー！"
	done

LavRadioTower1FGentlemanText_ReturnedMachinePart:
	text "おお！キミが発電所"
	line "じけんをかいけつ"
	cont "した<PLAY_G>か！"

	para "キミのおかげで"
	line "ワシゃあクビにな"
	cont "らずにすんだわい！"
	cont "ほんとにたすか<KOUGEKI>"
	cont "よっ！"

	para "ワシの気持ちだ！"
	line "これをうけと<TM>く"
	cont "れたまえ！"
	done

LavRadioTower1FGentlemanText_GotExpnCard:
	text "それがあれば新しい"
	line "ラジオばんぐみをき"
	cont "くことができるよう"
	cont "になるぞ！がっはっ"
	cont "はっはっはっはっ！"

	para "ガハハハハ！"
	done

LavRadioTower1FSuperNerd2Text:
	text "はあーい！ボクは"
	line "音楽ばんぐみの"
	cont "スーパーディ"
	cont "レクター！"

	para "<……>おやキミの"
	line "ポケギアじゃ"
	cont "残念だけどボクのば"
	cont "んぐみをじゅしんで"
	cont "きないね！"

	para "グレードアップした"
	line "ラジオカードをつ"
	cont "ければきけるように"
	cont "なるよ！"
	done

LavRadioTower1FSuperNerd2Text_GotExpnCard:
	text "はあーい！ボクは"
	line "音楽ばんぐみの"
	cont "スーパーディ"
	cont "レクター！"

	para "美しいメロディを"
	line "ながしてるのよ！"
	cont "ヨロシクねっ！"

	para "ラジオをつけて"
	line "楽しんでね！"
	done

LavRadioTower1FDirectoryText:
	text "1かい<……>うけつけ"
	line "2かい<……>えいぎょ"
	cont "うぶ3かい<……>そう"
	cont "むぶ4かい<……>せい"
	cont "さくしつ5かい<……>"
	cont "きょくちょうしつ"

	para "3階:総務部"
	line "4階:制作部"

	para "5階:局長室"
	done

LavRadioTower1FPokeFluteSignText:
	text "きよらかなふえの"
	line "ねいろで<POKEMON>"
	cont "もうきうき！"
	cont "チャンネル20！"

	para "<POKEMON>も元気に！"
	done

LavRadioTower1FReferenceLibraryText:
	text "<POKEMON>の"
	line "シーディーとビデオ"
	cont "がたくさんならんで"
	cont "る！ばんぐみの"
	cont "しりょうかな？"

	para "<KOKO_WA>資料室"
	line "みたいだ。"
	done

LavRadioTower1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, LAVENDER_TOWN, 7
	warp_event  3,  7, LAVENDER_TOWN, 7

	def_coord_events

	def_bg_events
	bg_event 11,  0, BGEVENT_READ, LavRadioTower1FDirectory
	bg_event  5,  0, BGEVENT_READ, LavRadioTower1FPokeFluteSign

	def_object_events
	object_event  6,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FReceptionistScript, -1
	object_event 15,  1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FOfficerScript, -1
	object_event  1,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FSuperNerd1Script, -1
	object_event  9,  1, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FGentlemanScript, -1
	object_event 14,  6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, LavRadioTower1FSuperNerd2Script, -1
