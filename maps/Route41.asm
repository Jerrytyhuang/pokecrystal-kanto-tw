	object_const_def
	const ROUTE41_OLIVINE_RIVAL1
	const ROUTE41_OLIVINE_RIVAL2
	const ROUTE41_OLIVINE_RIVAL3
	const ROUTE41_OLIVINE_RIVAL4
	const ROUTE41_OLIVINE_RIVAL5
	const ROUTE41_SWIMMER_GIRL1
	const ROUTE41_SWIMMER_GIRL2
	const ROUTE41_SWIMMER_GIRL3
	const ROUTE41_SWIMMER_GIRL4
	const ROUTE41_SWIMMER_GIRL5

Route41_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerSwimmerfKaylee:
	trainer SWIMMERF, KAYLEE, EVENT_BEAT_SWIMMERF_KAYLEE, SwimmerfKayleeSeenText, SwimmerfKayleeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfKayleeAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfSusie:
	trainer SWIMMERF, SUSIE, EVENT_BEAT_SWIMMERF_SUSIE, SwimmerfSusieSeenText, SwimmerfSusieBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfSusieAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfDenise:
	trainer SWIMMERF, DENISE, EVENT_BEAT_SWIMMERF_DENISE, SwimmerfDeniseSeenText, SwimmerfDeniseBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfDeniseAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfKara:
	trainer SWIMMERF, KARA, EVENT_BEAT_SWIMMERF_KARA, SwimmerfKaraSeenText, SwimmerfKaraBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfKaraAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerfWendy:
	trainer SWIMMERF, WENDY, EVENT_BEAT_SWIMMERF_WENDY, SwimmerfWendySeenText, SwimmerfWendyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfWendyAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermCharlie:
	trainer SWIMMERM, CHARLIE, EVENT_BEAT_SWIMMERM_CHARLIE, SwimmermCharlieSeenText, SwimmermCharlieBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermCharlieAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermGeorge:
	trainer SWIMMERM, GEORGE, EVENT_BEAT_SWIMMERM_GEORGE, SwimmermGeorgeSeenText, SwimmermGeorgeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermGeorgeAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermBerke:
	trainer SWIMMERM, BERKE, EVENT_BEAT_SWIMMERM_BERKE, SwimmermBerkeSeenText, SwimmermBerkeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermBerkeAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermKirk:
	trainer SWIMMERM, KIRK, EVENT_BEAT_SWIMMERM_KIRK, SwimmermKirkSeenText, SwimmermKirkBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermKirkAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermMathew:
	trainer SWIMMERM, MATHEW, EVENT_BEAT_SWIMMERM_MATHEW, SwimmermMathewSeenText, SwimmermMathewBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermMathewAfterBattleText
	waitbutton
	closetext
	end

Route41Rock: ; unreferenced
	jumpstd SmashRockScript

Route41HiddenMaxEther:
	hiddenitem MAX_ETHER, EVENT_ROUTE_41_HIDDEN_MAX_ETHER

SwimmermCharlieSeenText:
	text "這裡的水好溫暖，"
	line "身體都放鬆下來了"
	cont "。"

	para "好啊，我來當你的"
	line "對手！"
	done

SwimmermCharlieBeatenText:
	text "哎呀！我泡水泡到"
	line "皮膚都起皺了！"
	done

SwimmermCharlieAfterBattleText:
	text "像這樣漂在海面上"
	line "是不是很放鬆呢？"
	done

SwimmermGeorgeSeenText:
	text "我有點累了。"
	line "如果我贏了，把"
	cont "寶可夢借我騎吧。"
	done

SwimmermGeorgeBeatenText:
	text "呼、呼……"
	done

SwimmermGeorgeAfterBattleText:
	text "去湛藍市還好遠啊"
	line "。"

	para "但游回淺蔥市也"
	line "不容易。"

	para "我該怎麼辦才好？"
	done

SwimmermBerkeSeenText:
	text "看到那些被漩渦"
	line "包圍的島嶼了嗎？"

	para "那裡肯定藏著什麼"
	line "秘密！"
	done

SwimmermBerkeBeatenText:
	text "你這麼強的秘密"
	line "到底是什麼？"
	done

SwimmermBerkeAfterBattleText:
	text "那是一個狂風暴雨"
	line "的夜晚……"

	para "我看見一隻巨大的"
	line "寶可夢從島嶼飛出"
	cont "。"

	para "牠那銀色的翅膀"
	line "一路飄落著羽毛。"
	done

SwimmermKirkSeenText:
	text "這裡的浪頭很大。"

	para "在這種地方游泳"
	line "很容易累喔。"
	done

SwimmermKirkBeatenText:
	text "我累壞了！"
	done

SwimmermKirkAfterBattleText:
	text "海流太強，讓我"
	line "沒辦法游到那座島"
	cont "上去。"
	done

SwimmermMathewSeenText:
	text "你也是來尋找"
	line "漩渦列島秘密的嗎"
	cont "？"
	done

SwimmermMathewBeatenText:
	text "喔，你的耐力真"
	line "驚人！"
	done

SwimmermMathewAfterBattleText:
	text "關於漩渦列島的"
	line "秘密……"

	para "裡面一片漆黑喔！"
	done

SwimmerfKayleeSeenText:
	text "我正在前往漩渦"
	line "列島的路上。"

	para "我要跟朋友一起去"
	line "探險。"
	done

SwimmerfKayleeBeatenText:
	text "原來是這樣對戰的"
	line "嗎？"
	done

SwimmerfKayleeAfterBattleText:
	text "聽說漩渦列島的"
	line "最深處棲息著一隻"
	cont "巨大的寶可夢。"

	para "真好奇那會是什麼"
	line "寶可夢呢？"
	done

SwimmerfSusieSeenText:
	text "你騎著寶可夢的"
	line "樣子看起來好優雅"
	cont "喔。"
	done

SwimmerfSusieBeatenText:
	text "我被打得落花流水"
	line "……"
	done

SwimmerfSusieAfterBattleText:
	text "以前不是有首熱門"
	line "歌曲，唱的是男孩"
	cont "騎著拉普拉斯嗎？"
	done

SwimmerfDeniseSeenText:
	text "天氣這麼好，我都"
	line "快曬得發呆了！"
	done

SwimmerfDeniseBeatenText:
	text "喔喔喔！"
	done

SwimmerfDeniseAfterBattleText:
	text "曬傷對皮膚最不好"
	line "了。"

	para "但我不會擦防曬乳"
	line "。"

	para "我不想汙染海洋。"
	done

SwimmerfKaraSeenText:
	text "想休息的時候，就"
	line "踩水浮著吧。"

	para "這樣就能喘口氣，"
	line "恢復體力繼續前進"
	cont "喔。"
	done

SwimmerfKaraBeatenText:
	text "喔！你的體力比我"
	line "還充沛呢。"
	done

SwimmerfKaraAfterBattleText:
	text "我聽到島嶼深處"
	line "傳來咆哮聲喔。"
	done

SwimmerfWendySeenText:
	text "到了晚上，海星星"
	line "會聚集在海面附近"
	cont "喔。"
	done

SwimmerfWendyBeatenText:
	text "哎呀呀……"
	done

SwimmerfWendyAfterBattleText:
	text "成群的海星星同時"
	line "閃閃發光的樣子，"

	para "美得甚至讓人有點"
	line "害怕呢。"
	done

Route41_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 12, 17, WHIRL_ISLAND_NW, 1
	warp_event 36, 19, WHIRL_ISLAND_NE, 1
	warp_event 12, 37, WHIRL_ISLAND_SW, 1
	warp_event 36, 45, WHIRL_ISLAND_SE, 1

	def_coord_events

	def_bg_events
	bg_event  9, 35, BGEVENT_ITEM, Route41HiddenMaxEther

	def_object_events
	object_event 32,  6, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermCharlie, -1
	object_event 46,  8, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermGeorge, -1
	object_event 20, 26, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermBerke, -1
	object_event 32, 30, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermKirk, -1
	object_event 19, 46, SPRITE_OLIVINE_RIVAL, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermMathew, -1
	object_event 17,  4, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfKaylee, -1
	object_event 23, 19, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfSusie, -1
	object_event 27, 34, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerSwimmerfDenise, -1
	object_event 44, 28, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 4, TrainerSwimmerfKara, -1
	object_event  9, 50, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 2, TrainerSwimmerfWendy, -1
