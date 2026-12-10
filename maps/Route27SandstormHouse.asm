	object_const_def
	const ROUTE27SANDSTORMHOUSE_GRANNY

Route27SandstormHouse_MapScripts:
	def_scene_scripts

	def_callbacks

SandstormHouseWoman:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM37_SANDSTORM
	iftrue .AlreadyGotItem
	special GetFirstPokemonHappiness
	writetext SandstormHouseWomanText1
	promptbutton
	ifgreater 150 - 1, .Loyal
	sjump .Disloyal

.Loyal:
	writetext SandstormHouseWomanLoyalText
	promptbutton
	verbosegiveitem TM_SANDSTORM
	iffalse .Done
	setevent EVENT_GOT_TM37_SANDSTORM
.AlreadyGotItem:
	writetext SandstormHouseSandstormDescription
	waitbutton
.Done:
	closetext
	end

.Disloyal:
	writetext SandstormHouseWomanDisloyalText
	waitbutton
	closetext
	end

SandstormHouseBookshelf:
	jumpstd MagazineBookshelfScript

SandstormHouseWomanText1:
	text "你帶著寶可夢"
	line "要去哪裡呢？"
	para "寶可夢聯盟？"
	para "你的寶可夢"
	line "對你夠忠心，"
	cont "足以讓你獲勝嗎？"
	para "讓我看看……"
	done

SandstormHouseWomanLoyalText:
	text "啊！"
	line "你的寶可夢"
	cont "非常信任你。"
	para "能看到好的"
	line "訓練家真開心。"
	para "來，這個送你，"
	line "祝你旅途順利。"
	done

SandstormHouseSandstormDescription:
	text "招式學習器37"
	line "是沙暴。"
	para "這是會讓對戰雙方"
	line "都受到傷害的招式。"
	para "只適合高手使用。"
	para "有膽量就試試看吧。"
	line "祝你好運！"
	done

SandstormHouseWomanDisloyalText:
	text "如果牠不更加"
	line "信任你的話，"
	cont "接下來可能會"
	cont "很辛苦喔。"
	para "信任是連結"
	line "寶可夢與訓練家"
	cont "的羈絆。"
	done

Route27SandstormHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, ROUTE_27, 1
	warp_event  3,  7, ROUTE_27, 1

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, SandstormHouseBookshelf
	bg_event  1,  1, BGEVENT_READ, SandstormHouseBookshelf

	def_object_events
	object_event  2,  4, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SandstormHouseWoman, -1
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
