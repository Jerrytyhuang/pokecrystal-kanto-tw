	object_const_def
	const CELADONMANSION3F_COOLTRAINER_M
	const CELADONMANSION3F_GYM_GUIDE
	const CELADONMANSION3F_SUPER_NERD
	const CELADONMANSION3F_FISHER

CeladonMansion3F_MapScripts:
	def_scene_scripts

	def_callbacks

GameFreakGameDesignerScript:
	faceplayer
	opentext
	writetext GameFreakGameDesignerText
	readvar VAR_DEXCAUGHT
	ifgreater NUM_POKEMON - 2 - 1, .CompletedPokedex ; ignore Mew and Celebi
	waitbutton
	closetext
	end

.CompletedPokedex:
	promptbutton
	writetext GameFreakGameDesignerCompletedPokedexText
	playsound SFX_DEX_FANFARE_230_PLUS
	waitsfx
	writetext GameFreakGameDesignerPauseForDiplomaText
	promptbutton
	special Diploma
	writetext GameFreakGameDesignerAfterDiplomaText
	waitbutton
	closetext
	setevent EVENT_ENABLE_DIPLOMA_PRINTING
	end

GameFreakGraphicArtistScript:
	faceplayer
	opentext
	checkevent EVENT_ENABLE_DIPLOMA_PRINTING
	iftrue .CanPrintDiploma
	writetext GameFreakGraphicArtistText
	waitbutton
	closetext
	end

.CanPrintDiploma:
	writetext GameFreakGraphicArtistPrintDiplomaText
	yesorno
	iffalse .Refused
	special PrintDiploma
	closetext
	end

.Refused:
	writetext GameFreakGraphicArtistRefusedText
	waitbutton
	closetext
	end

.CancelPrinting: ; unreferenced
	writetext GameFreakGraphicArtistErrorText
	waitbutton
	closetext
	end

GameFreakProgrammerScript:
	jumptextfaceplayer GameFreakProgrammerText

GameFreakCharacterDesignerScript:
	jumptextfaceplayer GameFreakCharacterDesignerText

CeladonMansion3FDevRoomSign:
	jumptext CeladonMansion3FDevRoomSignText

CeladonMansion3FDrawing:
	jumptext CeladonMansion3FDrawingText

CeladonMansion3FGameProgram:
	jumptext CeladonMansion3FGameProgramText

CeladonMansion3FReferenceMaterial:
	jumptext CeladonMansion3FReferenceMaterialText

GameFreakGameDesignerText:
	text "這樣啊！"

	para "我是遊戲企劃！"

	para "要收齊圖鑑"
	line "雖然不容易，"
	cont "但請別放棄喔！"
	done

GameFreakGameDesignerCompletedPokedexText:
	text "哇！太厲害了！"
	line "你完成了圖鑑！"

	para "恭喜你！"
	done

GameFreakGameDesignerPauseForDiplomaText:
	text "……"
	done

GameFreakGameDesignerAfterDiplomaText:
	text "美術設計師會為你"
	line "印製表揚狀喔。"

	para "快去向大家"
	line "炫耀一下吧！"
	done

GameFreakGraphicArtistText:
	text "我是美術設計師。"

	para "主角就是我畫的！"
	done

GameFreakGraphicArtistPrintDiplomaText:
	text "我是美術設計師。"

	para "喔，你已經完成"
	line "寶可夢圖鑑了嗎？"

	para "要我幫你印出"
	line "表揚狀嗎？"
	done

GameFreakGraphicArtistRefusedText:
	text "如果想印表揚狀，"
	line "隨時告訴我一聲。"
	done

GameFreakGraphicArtistErrorText:
	text "好像出了點問題，"
	line "只好取消列印了。"
	done

GameFreakProgrammerText:
	text "我嗎？我是"
	line "程式設計師。"

	para "去玩玩看"
	line "拉霸機吧！"
	done

GameFreakCharacterDesignerText:
	text "雙胞胎是不是"
	line "很可愛呢？"

	para "阿蜜也很漂亮呢。"

	para "啊，我好喜歡！"
	done

CeladonMansion3FDevRoomSignText:
	text "GAME FREAK"
	line "開發室"
	done

CeladonMansion3FDrawingText:
	text "這是一幅畫得非常"
	line "細緻的美少女插畫。"
	done

CeladonMansion3FGameProgramText:
	text "這是遊戲程式。"
	line "亂動的話說不定會"
	cont "出現程式錯誤喔！"
	done

CeladonMansion3FReferenceMaterialText:
	text "塞滿了各種"
	line "參考資料。"
	cont "甚至還有皮皮玩偶。"
	done

CeladonMansion3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  0, CELADON_MANSION_ROOF, 1
	warp_event  1,  0, CELADON_MANSION_2F, 2
	warp_event  6,  0, CELADON_MANSION_2F, 3
	warp_event  7,  0, CELADON_MANSION_ROOF, 2

	def_coord_events

	def_bg_events
	bg_event  5,  8, BGEVENT_UP, CeladonMansion3FDevRoomSign
	bg_event  4,  3, BGEVENT_UP, CeladonMansion3FDrawing
	bg_event  1,  6, BGEVENT_UP, CeladonMansion3FGameProgram
	bg_event  1,  3, BGEVENT_UP, CeladonMansion3FReferenceMaterial

	def_object_events
	object_event  3,  6, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GameFreakGameDesignerScript, -1
	object_event  3,  4, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, GameFreakGraphicArtistScript, -1
	object_event  0,  7, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, GameFreakProgrammerScript, -1
	object_event  0,  4, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 2, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GameFreakCharacterDesignerScript, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
