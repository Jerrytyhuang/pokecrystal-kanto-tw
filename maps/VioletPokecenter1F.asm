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
	setmapscene ROUTE_32, SCENE_ROUTE32_OFFER_SLOWPOKETAIL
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
	db "タマゴ@"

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
	text "<PLAY_G>、"
	line "ひさしぶりです。"
	para "ウツギ博士にたのま"
	line "れ"
	cont "てきました。"
	para "もうひとつおねがい"
	line "があるそうです。"
	para "このタマゴをもって"
	line "いってくれませんか"
	cont "？"
	done

VioletPokecenterElmsAideGiveEggText:
	text "ポケモンはタマゴで"
	line "そだってから"
	cont "変えるらしいです。"
	para "元気なポケモンと"
	line "いっしょにいること"
	cont "が"
	cont "大事だそうで。"
	para "<PLAY_G>、"
	line "たよれるのは"
	cont "きみだけです。"
	para "かえったらウツギ博"
	line "士"
	cont "に電話してね！"
	cont "おっと、"
	done

VioletCityElmsAideFullPartyText:
	text "もうこれいじょう"
	line "もてないみたいです"
	cont "ね"
	cont "ここであけてくれる"
	cont "の"
	para "をまっていますから"
	line "。"
	cont "で、でも……"
	cont "ウツギ博士がたのむ"
	done

VioletPokecenterElmsAideRefuseText:
	text "のはきみだけで……"
	line "このタマゴを"
	cont "もっていきますか？"
	done

VioletPokecenterElmsAideAskEggText:
	text "<PLAY_G>、"
	line "とおくの友達と"
	cont "通信対戦"
	done

VioletPokecenterFarawayLinkText: ; unreferenced
	text "できたらいいのにと"
	line "おもっていたんだ。"
	cont "いまタンバの友達"
	cont "と対戦したよ。"
	done

VioletPokecenterMobileAdapterText: ; unreferenced
	text "モバイルアダプタが"
	line "あればとおくの"
	para "友達とも"
	line "つながるんだね。"
	cont "パソコンのあずかり"
	cont "システムは"
	done

VioletPokecenter1FGameboyKidText:
	text "マサキって人が"
	line "つくったんだって。"
	cont "ちょっとまえに"
	cont "ロケット団がカント"
	cont "ー"
	done

VioletPokecenter1FGentlemanText:
	text "で悪いことを"
	line "していたらしい。"
	cont "でもせいぎがかった"
	cont "。"
	cont "一人のしょうねんが"
	para "たおしたんだって。"
	line "ポケモンはかしこい"
	cont "。"
	cont "そんけいできない"
	done

VioletPokecenter1FYoungsterText:
	text "トレーナーには"
	line "したがわないんだ。"
	cont "ジムバッジがないと"
	cont "いうことを"
	para "きかないぞ。"
	line "ちゃんとあつめよう"
	cont "。"
	cont "がんばれよ！"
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
