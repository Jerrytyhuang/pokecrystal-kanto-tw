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
	text "<PLAY_G>ひさしぶ"
	line "りです。"
	para "ウツギ博士にたの"
	line "まれてきました。"
	para "もうひとつおねが"
	line "いがあるそうです。"
	para "このタマゴを"
	line "持<TM>い<TM>くれ"
	cont "ませんか？"
	done

VioletPokecenterElmsAideGiveEggText:
	text "<POKEMON>はタマゴで"
	line "そだ<TM>からか"
	cont "えるらしいです。"
	para "元気な<POKEMON>と"
	line "いっしょにいること"
	cont "がだいじだそうで。"
	para "<PLAY_G>たよれる"
	line "のはきみだけです。"
	para "かえ<KOUGEKI>らウツギ"
	line "博士にでんわ"
	cont "してね！"
	done

VioletCityElmsAideFullPartyText:
	text "おっともうこれ"
	line "以上もてないみた"
	cont "いですね。ここで"
	cont "あけてくれるのを"
	cont "ま<TM>いますから。"
	para "をま<TM>いますか"
	line "ら。で、でも<……>"
	cont "ウツギ博士がたのむ"
	done

VioletPokecenterElmsAideRefuseText:
	text "ででも<……>ウツギ"
	line "博士がたのむのは"
	cont "きみだけで<……>"
	done

VioletPokecenterElmsAideAskEggText:
	text "<PLAY_G>この"
	line "タマゴを持<TM>いき"
	cont "ますか？"
	done

VioletPokecenterFarawayLinkText: ; unreferenced
	text "遠くの友達と"
	line "通信対戦できたらい"
	cont "いのにと思<TM>いた"
	cont "んだ。"
	done

VioletPokecenterMobileAdapterText: ; unreferenced
	text "モバイルアダプタが"
	line "あれば遠くの友達と"
	cont "もつながるんだね。"
	para "友達とも"
	line "つながるんだね。"
	cont "<PC>のあずかり"
	cont "システムは"
	done

VioletPokecenter1FGameboyKidText:
	text "<PC>のあずか"
	line "りシステムは"
	cont "マサキ<TM>ひとが"
	cont "作<KOUGEKI>んだ<TM>。"
	done

VioletPokecenter1FGentlemanText:
	text "ちょっとまえに"
	line "<ROCKET>が"
	cont "カントーで悪いこと"
	cont "をしていたらしい。"
	para "でもせいぎが"
	line "か<KOUGEKI>。一人の"
	cont "少年がたおしたん"
	cont "だ<TM>。"
	done

VioletPokecenter1FYoungsterText:
	text "<POKEMON>はかしこ"
	line "い。そんけいでき"
	cont "ない<TRAINER>には"
	cont "したがわないんだ。"
	para "ジムバッジがないと"
	line "いうことをきか"
	cont "ないぞ。ちゃんと"
	cont "あつめよう。"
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
