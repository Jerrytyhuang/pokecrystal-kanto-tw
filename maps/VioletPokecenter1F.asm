	object_const_def
	const VIOLETPOKECENTER1F_NURSE
	const VIOLETPOKECENTER1F_GAMEBOY_KID
	const VIOLETPOKECENTER1F_GENTLEMAN
	const VIOLETPOKECENTER1F_YOUNGSTER
	const VIOLETPOKECENTER1F_ELMS_AIDE

VioletPokecenter1F_MapScripts:
	def_scene_scripts

	def_callbacks

VioletPokecenterNurse:
	jumpstd PokecenterNurseScript

VioletPokecenter1F_ElmsAideScript:
	faceplayer
	opentext
	checkevent EVENT_REFUSED_TO_TAKE_EGG_FROM_ELMS_AIDE
	iftrue .SecondTimeAsking
	writetext VioletPokecenterElmsAideFavorText
.AskTakeEgg:
	yesorno
	iffalse .RefusedEgg
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .PartyFull
	giveegg TOGEPI, EGG_LEVEL
	getstring STRING_BUFFER_4, .eggname
	scall .AideGivesEgg
	setevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE
	clearevent EVENT_ELMS_AIDE_IN_LAB
	clearevent EVENT_TOGEPI_HATCHED
	; Kanto TW (milestone 3 boundary): Route 32 stays blocked (Union Cave is not translated yet)
	; setmapscene ROUTE_32, SCENE_ROUTE32_OFFER_SLOWPOKETAIL
	writetext VioletPokecenterElmsAideGiveEggText
	waitbutton
	closetext
	readvar VAR_FACING
	ifequal UP, .AideWalksAroundPlayer
	turnobject PLAYER, DOWN
	applymovement VIOLETPOKECENTER1F_ELMS_AIDE, MovementData_AideWalksStraightOutOfPokecenter
	playsound SFX_EXIT_BUILDING
	disappear VIOLETPOKECENTER1F_ELMS_AIDE
	waitsfx
	end

.AideWalksAroundPlayer:
	applymovement VIOLETPOKECENTER1F_ELMS_AIDE, MovementData_AideWalksLeftToExitPokecenter
	turnobject PLAYER, DOWN
	applymovement VIOLETPOKECENTER1F_ELMS_AIDE, MovementData_AideFinishesLeavingPokecenter
	playsound SFX_EXIT_BUILDING
	disappear VIOLETPOKECENTER1F_ELMS_AIDE
	waitsfx
	end

.eggname
	db "蛋@"

.AideGivesEgg:
	jumpstd ReceiveTogepiEggScript
	end

.PartyFull:
	writetext VioletCityElmsAideFullPartyText
	waitbutton
	closetext
	end

.RefusedEgg:
	writetext VioletPokecenterElmsAideRefuseText
	waitbutton
	closetext
	setevent EVENT_REFUSED_TO_TAKE_EGG_FROM_ELMS_AIDE
	end

.SecondTimeAsking:
	writetext VioletPokecenterElmsAideAskEggText
	sjump .AskTakeEgg

VioletPokecenter1FGameboyKidScript:
	jumptextfaceplayer VioletPokecenter1FGameboyKidText

VioletPokecenter1FGentlemanScript:
	jumptextfaceplayer VioletPokecenter1FGentlemanText

VioletPokecenter1FYoungsterScript:
	jumptextfaceplayer VioletPokecenter1FYoungsterText

MovementData_AideWalksStraightOutOfPokecenter:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

MovementData_AideWalksLeftToExitPokecenter:
	step LEFT
	step DOWN
	step_end

MovementData_AideFinishesLeavingPokecenter:
	step DOWN
	step DOWN
	step DOWN
	step_end

VioletPokecenterElmsAideFavorText:
	text "<PLAY_G>，"
	line "好久不見。"
	para "空木博士要我"
	line "來找你。"
	para "他還有一件事"
	line "想拜託你。"
	para "你願意帶著這顆"
	line "寶可夢的蛋嗎？"
	done

VioletPokecenterElmsAideGiveEggText:
	text "我們發現寶可夢"
	line "要在蛋裡長大"
	cont "才會孵化。"
	para "而且還要跟其他"
	line "活潑的寶可夢"
	cont "在一起才行。"
	para "<PLAY_G>，"
	line "我們能依靠的"
	cont "只有你了。"
	para "蛋孵化的時候，"
	line "請打電話給"
	cont "空木博士！"
	done

VioletCityElmsAideFullPartyText:
	text "糟糕，"
	line "你已經帶不了"
	cont "更多寶可夢了。"
	para "我在這裡等你"
	line "騰出位置"
	cont "來放這顆蛋。"
	done

VioletPokecenterElmsAideRefuseText:
	text "可、可是……"
	line "空木博士"
	cont "拜託的是你……"
	done

VioletPokecenterElmsAideAskEggText:
	text "<PLAY_G>，"
	line "你願意帶著"
	cont "這顆蛋嗎？"
	done

VioletPokecenterFarawayLinkText: ; unreferenced
	text "我一直在想，"
	line "如果能跟住得很遠"
	cont "的朋友連線對戰"
	cont "就好了。"
	done

VioletPokecenterMobileAdapterText: ; unreferenced
	text "我剛剛跟湛藍市的"
	line "朋友連線對戰。"
	para "只要接上"
	line "行動通訊轉接器，"
	cont "就能跟遠方的"
	cont "朋友連線喔。"
	done

VioletPokecenter1FGameboyKidText:
	text "寶可夢的電腦"
	line "寄放系統，"
	cont "是一個叫正輝的人"
	cont "做出來的。"
	done

VioletPokecenter1FGentlemanText:
	text "不久之前，"
	line "火箭隊在關都"
	cont "利用寶可夢"
	cont "做盡壞事。"
	para "不過正義獲勝了，"
	line "有個年輕人"
	cont "擊潰了他們。"
	done

VioletPokecenter1FYoungsterText:
	text "寶可夢很聰明。"
	line "牠們不會聽從"
	cont "自己不尊敬的"
	cont "訓練家。"
	para "沒有合適的道館"
	line "徽章，牠們就會"
	cont "為所欲為。"
	done

VioletPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, VIOLET_CITY, 5
	warp_event  4,  7, VIOLET_CITY, 5
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VioletPokecenterNurse, -1
	object_event  7,  6, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1FGameboyKidScript, -1
	object_event  1,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1FGentlemanScript, -1
	object_event  8,  1, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1FYoungsterScript, -1
	object_event  4,  3, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1F_ElmsAideScript, EVENT_ELMS_AIDE_IN_VIOLET_POKEMON_CENTER
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
