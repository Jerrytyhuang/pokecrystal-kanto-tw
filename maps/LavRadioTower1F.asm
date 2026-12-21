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
	line "この階は自由に見学"
	cont "を"
	done

LavRadioTower1FOfficerText:
	text "すみません、今は"
	line "1階のみ公開中です"
	cont "。"

	para "ジョウトのラジオと"
	line "うが"
	cont "悪者にせんりょうさ"
	cont "れて"
	cont "警備を強化中です。"
	done

LavRadioTower1FSuperNerd1Text:
	text "ここで多くの人が"
	line "働いています。"

	para "いい番組を作ろうと"
	line "がんばってますよ。"
	done

LavRadioTower1FGentlemanText:
	text "ああ、大変なことに"
	line "！"

	para "発電所が止まって"
	line "放送できないんだ。"

	para "このままじゃ私の"
	line "努力がみずのあわだ"
	cont "！"
	done

LavRadioTower1FGentlemanText_ReturnedMachinePart:
	text "あ！発電所を直した"
	line "発電所を直した"
	cont "<PLAY_G>だね！"

	para "おかげでクビになら"
	line "ず"
	cont "に済んだ！"
	cont "大恩人だ！"

	para "お礼にこれを"
	line "受け取ってくれ。"
	done

LavRadioTower1FGentlemanText_GotExpnCard:
	text "これでカントーの"
	line "番組もきけるぞ。"

	para "ガハハハハ！"
	done

LavRadioTower1FSuperNerd2Text:
	text "やあ！ぼくは"
	line "音楽ディレクターさ"
	cont "！"

	para "おや？ポケギアで"
	line "番組がきけないのか"
	cont "？"

	para "拡張カードがあれば"
	line "きけるようになるよ"
	cont "！"
	done

LavRadioTower1FSuperNerd2Text_GotExpnCard:
	text "やあ！ぼくは"
	line "音楽ディレクターさ"
	cont "！"

	para "流れるすてきな音楽"
	line "は"
	cont "ぼくの担当なのさ！"

	para "ラジオをつけて"
	line "楽しんでね！"
	done

LavRadioTower1FDirectoryText:
	text "1階:受付"
	line "2階:営業部"

	para "3階:総務部"
	line "4階:制作部"

	para "5階:局長室"
	done

LavRadioTower1FPokeFluteSignText:
	text "20シーエイチ:ポケ"
	line "モン"
	cont "の笛の優しい音色"

	para "ポケモンも元気に！"
	done

LavRadioTower1FReferenceLibraryText:
	text "たなにたくさんの"
	line "シーディーとビデオ"
	cont "がある。"

	para "ここは資料室"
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
