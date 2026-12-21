	object_const_def
	const BATTLETOWER1F_RECEPTIONIST
	const BATTLETOWER1F_YOUNGSTER
	const BATTLETOWER1F_COOLTRAINER_F
	const BATTLETOWER1F_BUG_CATCHER
	const BATTLETOWER1F_GRANNY

BattleTower1F_MapScripts:
	def_scene_scripts
	scene_script BattleTower1FCheckStateScene, SCENE_BATTLETOWER1F_CHECKSTATE
	scene_script BattleTower1FNoopScene,       SCENE_BATTLETOWER1F_NOOP

	def_callbacks

BattleTower1FCheckStateScene:
	setval BATTLETOWERACTION_CHECKSAVEFILEISYOURS
	special BattleTowerAction
	iffalse .SkipEverything
	setval BATTLETOWERACTION_GET_CHALLENGE_STATE ; readmem sBattleTowerChallengeState
	special BattleTowerAction
	ifequal $0, .SkipEverything
	ifequal $2, .LeftWithoutSaving
	ifequal $3, .SkipEverything
	ifequal $4, .SkipEverything
	opentext
	writetext Text_WeveBeenWaitingForYou
	waitbutton
	closetext
	sdefer Script_ResumeBattleTowerChallenge
	end

.LeftWithoutSaving
	sdefer BattleTower_LeftWithoutSaving
	setval BATTLETOWERACTION_CHALLENGECANCELED
	special BattleTowerAction
	setval BATTLETOWERACTION_06
	special BattleTowerAction
.SkipEverything:
	setscene SCENE_BATTLETOWER1F_NOOP
	; fallthrough
BattleTower1FNoopScene:
	end

BattleTower1FRulesSign:
	opentext
	writetext Text_ReadBattleTowerRules
	yesorno
	iffalse .skip
	writetext Text_BattleTowerRules
	waitbutton
.skip:
	closetext
	end

BattleTower1FReceptionistScript:
	setval BATTLETOWERACTION_GET_CHALLENGE_STATE ; readmem sBattleTowerChallengeState
	special BattleTowerAction
	ifequal $3, Script_BeatenAllTrainers2 ; maps/BattleTowerBattleRoom.asm
	opentext
	writetext Text_BattleTowerWelcomesYou
	promptbutton
	setval BATTLETOWERACTION_CHECK_EXPLANATION_READ ; if new save file: bit 1, [sBattleTowerSaveFileFlags]
	special BattleTowerAction
	ifnotequal $0, Script_Menu_ChallengeExplanationCancel
	sjump Script_BattleTowerIntroductionYesNo

Script_Menu_ChallengeExplanationCancel:
	writetext Text_WantToGoIntoABattleRoom
	setval TRUE
	special Menu_ChallengeExplanationCancel
	ifequal 1, Script_ChooseChallenge
	ifequal 2, Script_BattleTowerExplanation
	sjump Script_BattleTowerHopeToServeYouAgain

Script_ChooseChallenge:
	setval BATTLETOWERACTION_RESETDATA ; ResetBattleTowerTrainerSRAM
	special BattleTowerAction
	special CheckForBattleTowerRules
	ifnotequal FALSE, Script_WaitButton
	writetext Text_SaveBeforeEnteringBattleRoom
	yesorno
	iffalse Script_Menu_ChallengeExplanationCancel
	setscene SCENE_BATTLETOWER1F_CHECKSTATE
	special TryQuickSave
	iffalse Script_Menu_ChallengeExplanationCancel
	setscene SCENE_BATTLETOWER1F_NOOP
	setval BATTLETOWERACTION_SET_EXPLANATION_READ ; set 1, [sBattleTowerSaveFileFlags]
	special BattleTowerAction
	special BattleTowerRoomMenu
	ifequal $a, Script_Menu_ChallengeExplanationCancel
	ifnotequal $0, Script_MobileError
	setval BATTLETOWERACTION_11
	special BattleTowerAction
	writetext Text_RightThisWayToYourBattleRoom
	waitbutton
	closetext
	setval BATTLETOWERACTION_CHOOSEREWARD
	special BattleTowerAction
	sjump Script_WalkToBattleTowerElevator

Script_ResumeBattleTowerChallenge:
	closetext
	setval BATTLETOWERACTION_LOADLEVELGROUP ; load choice of level group
	special BattleTowerAction
Script_WalkToBattleTowerElevator:
	musicfadeout MUSIC_NONE, 8
	setmapscene BATTLE_TOWER_BATTLE_ROOM, SCENE_BATTLETOWERBATTLEROOM_ENTER
	setmapscene BATTLE_TOWER_ELEVATOR, SCENE_BATTLETOWERELEVATOR_ENTER
	setmapscene BATTLE_TOWER_HALLWAY, SCENE_BATTLETOWERHALLWAY_ENTER
	follow BATTLETOWER1F_RECEPTIONIST, PLAYER
	applymovement BATTLETOWER1F_RECEPTIONIST, MovementData_BattleTower1FWalkToElevator
	setval BATTLETOWERACTION_0A
	special BattleTowerAction
	warpsound
	disappear BATTLETOWER1F_RECEPTIONIST
	stopfollow
	applymovement PLAYER, MovementData_BattleTowerHallwayPlayerEntersBattleRoom
	warpcheck
	end

Script_GivePlayerHisPrize:
	setval BATTLETOWERACTION_1C
	special BattleTowerAction
	setval BATTLETOWERACTION_GIVEREWARD
	special BattleTowerAction
	ifequal POTION, Script_YourPackIsStuffedFull
	getitemname STRING_BUFFER_4, USE_SCRIPT_VAR
	giveitem ITEM_FROM_MEM, BATTLETOWER_REWARD_QUANTITY
	writetext Text_PlayerGotFive
	setval BATTLETOWERACTION_1D
	special BattleTowerAction
	closetext
	end

Script_YourPackIsStuffedFull:
	writetext Text_YourPackIsStuffedFull
	waitbutton
	closetext
	end

Script_BattleTowerIntroductionYesNo:
	writetext Text_WouldYouLikeToHearAboutTheBattleTower
	yesorno
	iffalse Script_BattleTowerSkipExplanation
Script_BattleTowerExplanation:
	writetext Text_BattleTowerIntroduction_2
Script_BattleTowerSkipExplanation:
	setval BATTLETOWERACTION_SET_EXPLANATION_READ
	special BattleTowerAction
	sjump Script_Menu_ChallengeExplanationCancel

Script_BattleTowerHopeToServeYouAgain:
	writetext Text_WeHopeToServeYouAgain
	waitbutton
	closetext
	end

Script_MobileError2: ; unreferenced
	special BattleTowerMobileError
	closetext
	end

Script_WaitButton:
	waitbutton
	closetext
	end

Script_ChooseChallenge2: ; unreferenced
	writetext Text_SaveBeforeEnteringBattleRoom
	yesorno
	iffalse Script_Menu_ChallengeExplanationCancel
	special TryQuickSave
	iffalse Script_Menu_ChallengeExplanationCancel
	setval BATTLETOWERACTION_SET_EXPLANATION_READ
	special BattleTowerAction
	special Function1700ba
	ifequal $a, Script_Menu_ChallengeExplanationCancel
	ifnotequal $0, Script_MobileError
	writetext Text_ReceivedAListOfLeadersOnTheHonorRoll
	turnobject BATTLETOWER1F_RECEPTIONIST, LEFT
	writetext Text_PleaseConfirmOnThisMonitor
	waitbutton
	turnobject BATTLETOWER1F_RECEPTIONIST, DOWN
	closetext
	end

Script_StartChallenge: ; unreferenced
	setval BATTLETOWERACTION_LEVEL_CHECK
	special BattleTowerAction
	ifnotequal $0, Script_AMonLevelExceeds
	setval BATTLETOWERACTION_UBERS_CHECK
	special BattleTowerAction
	ifnotequal $0, Script_MayNotEnterABattleRoomUnderL70
	special CheckForBattleTowerRules
	ifnotequal FALSE, Script_WaitButton
	setval BATTLETOWERACTION_05
	special BattleTowerAction
	ifequal $0, .zero
	writetext Text_CantBeRegistered_PreviousRecordDeleted
	sjump .continue

.zero
	writetext Text_CantBeRegistered
.continue
	yesorno
	iffalse Script_Menu_ChallengeExplanationCancel
	writetext Text_SaveBeforeReentry
	yesorno
	iffalse Script_Menu_ChallengeExplanationCancel
	setscene SCENE_BATTLETOWER1F_CHECKSTATE
	special TryQuickSave
	iffalse Script_Menu_ChallengeExplanationCancel
	setscene SCENE_BATTLETOWER1F_NOOP
	setval BATTLETOWERACTION_06
	special BattleTowerAction
	setval BATTLETOWERACTION_12
	special BattleTowerAction
	writetext Text_RightThisWayToYourBattleRoom
	waitbutton
	sjump Script_ResumeBattleTowerChallenge

Script_ReachedBattleLimit: ; unreferenced
	writetext Text_FiveDayBattleLimit_Mobile
	waitbutton
	sjump Script_BattleTowerHopeToServeYouAgain

Script_AMonLevelExceeds:
	writetext Text_AMonLevelExceeds
	waitbutton
	sjump Script_Menu_ChallengeExplanationCancel

Script_MayNotEnterABattleRoomUnderL70:
	writetext Text_MayNotEnterABattleRoomUnderL70
	waitbutton
	sjump Script_Menu_ChallengeExplanationCancel

Script_MobileError:
	special BattleTowerMobileError
	closetext
	end

BattleTower_LeftWithoutSaving:
	opentext
	writetext Text_BattleTower_LeftWithoutSaving
	waitbutton
	sjump Script_BattleTowerHopeToServeYouAgain

BattleTower1FYoungsterScript:
	faceplayer
	opentext
	writetext Text_BattleTowerYoungster
	waitbutton
	closetext
	turnobject BATTLETOWER1F_YOUNGSTER, RIGHT
	end

BattleTower1FCooltrainerFScript:
	jumptextfaceplayer Text_BattleTowerCooltrainerF

BattleTower1FBugCatcherScript:
	jumptextfaceplayer Text_BattleTowerBugCatcher

BattleTower1FGrannyScript:
	jumptextfaceplayer Text_BattleTowerGranny

MovementData_BattleTower1FWalkToElevator:
	step UP
	step UP
	step UP
	step UP
	step UP
MovementData_BattleTowerHallwayPlayerEntersBattleRoom:
	step UP
	step_end

MovementData_BattleTowerElevatorExitElevator:
	step DOWN
	step_end

MovementData_BattleTowerHallwayWalkTo1020Room:
	step RIGHT
	step RIGHT
MovementData_BattleTowerHallwayWalkTo3040Room:
	step RIGHT
	step RIGHT
	step UP
	step RIGHT
	turn_head LEFT
	step_end

MovementData_BattleTowerHallwayWalkTo90100Room:
	step LEFT
	step LEFT
MovementData_BattleTowerHallwayWalkTo7080Room:
	step LEFT
	step LEFT
MovementData_BattleTowerHallwayWalkTo5060Room:
	step LEFT
	step LEFT
	step UP
	step LEFT
	turn_head RIGHT
	step_end

MovementData_BattleTowerBattleRoomPlayerWalksIn:
	step UP
	step UP
	step UP
	step UP
	turn_head RIGHT
	step_end

MovementData_BattleTowerBattleRoomOpponentWalksIn:
	slow_step DOWN
	slow_step DOWN
	slow_step DOWN
	turn_head LEFT
	step_end

MovementData_BattleTowerBattleRoomOpponentWalksOut:
	turn_head UP
	slow_step UP
	slow_step UP
	slow_step UP
	step_end

MovementData_BattleTowerBattleRoomReceptionistWalksToPlayer:
	slow_step RIGHT
	slow_step RIGHT
	slow_step UP
	slow_step UP
	step_end

MovementData_BattleTowerBattleRoomReceptionistWalksAway:
	slow_step DOWN
	slow_step DOWN
	slow_step LEFT
	slow_step LEFT
	turn_head RIGHT
	step_end

MovementData_BattleTowerBattleRoomPlayerTurnsToFaceReceptionist:
	turn_head DOWN
	step_end

MovementData_BattleTowerBattleRoomPlayerTurnsToFaceNextOpponent:
	turn_head RIGHT
	step_end

Text_BattleTowerWelcomesYou:
	text "バトルタワーようこそ！"

	para "バトルルームへ"
	line "ごあんないします。"
	done

Text_WantToGoIntoABattleRoom:
	text "バトルルームに"
	line "ちょうせんしますか？"
	done

Text_RightThisWayToYourBattleRoom:
	text "こちらがあなたの"
	line "バトルルームです。"
	done

Text_BattleTowerIntroduction_1: ; unreferenced
	text "バトルタワーは"
	line "ポケモンしょうぶのための"
	cont "しせつです。"

	para "かくちからたくさんの"
	line "トレーナーがあつまり"
	cont "とくべつなバトルルームで"
	cont "うでをきそっています。"
	cont "。"

	para "タワーのなかには"
	line "おおくのルームがある"

	para "それぞれのルームには"
	line "7にんのトレーナーがいる"

	para "7にんぜんいんにかち"
	line "すぐれたせいせきを"
	cont "のこすとそのルームの"
	cont "リーダーになれます。"

	para "れきだいのリーダーは"
	line "でんどういりします。"

	para "1か5つのルームまで"
	line "ちょうせんできます。"

	para "ただしいちどはいった"
	line "ルームは1か1かいです"
	cont "。"

	para "とちゅうでやめるなら"
	line "かならずレポートをかいて"

	para "かかないとそのルームの"
	line "ちょうせんはむこうです。"

	para ""
	done

Text_BattleTowerIntroduction_2:
	text "バトルタワーは"
	line "ポケモンしょうぶのための"
	cont "しせつです。"

	para "かくちからたくさんの"
	line "トレーナーがあつまり"
	cont "とくべつなバトルルームで"
	cont "うでをきそっています。"
	cont "。"

	para "タワーのなかには"
	line "おおくのルームがある"

	para "それぞれのルームには"
	line "7にんのトレーナーがいる"

	para "ぜんいんにかてば"
	line "けいひんがもらえます。"

	para "とちゅうでやめるなら"
	line "かならずレポートをかいて"

	para "かかないとそのルームの"
	line "ちょうせんはむこうです。"

	para ""
	done

Text_ReceivedAListOfLeadersOnTheHonorRoll:
	text "れきだいリーダーの"
	line "リストをうけとった。"

	para ""
	done

Text_PleaseConfirmOnThisMonitor:
	text "こちらのモニターで"
	line "かくにんしてください。"
	done

Text_ThankYou: ; unreferenced
	text "ありがとう！"

	para ""
	done

Text_ThanksForVisiting:
	text "ごりようありがとう！"
	done

Text_BeatenAllTheTrainers_Mobile: ; unreferenced
	text "おめでとうございます！"

	para "ぜんいんに"
	line "しょうりしました！"

	para "<PLAYER>のせいせきは"
	line "とうろくにふさわしいです"

	para "つぎのリーダーに"
	line "えらばれるかもしれません"

	para ""
	done

Text_CongratulationsYouveBeatenAllTheTrainers:
	text "おめでとうございます！"

	para "ぜんいんに"
	line "しょうりしました！"

	para "ごうかけいひんを"
	line "おわたしします！"

	para ""
	done

Text_AskRegisterRecord_Mobile: ; unreferenced
	text "このきろくをセンターに"
	line "とうろくしますか？"
	done

Text_PlayerGotFive:
	text "<PLAYER>は5こも"
	line "@"
	text_ram wStringBuffer4
	text "！@"
	sound_item
	text_promptbutton
	text_end

Text_YourPackIsStuffedFull:
	text "おや もちものが"
	line "いっぱいのようですね。"

	para "もちものをせいりしてから"
	line "またきてください。"
	done

Text_YourRegistrationIsComplete: ; unreferenced
	text "とうろくがおわりました。"

	para "またきてください！"
	done

Text_WeHopeToServeYouAgain:
	text "またおまちしてます。"
	done

Text_PleaseStepThisWay:
	text "どうぞこちらへ。"
	done

Text_WouldYouLikeToHearAboutTheBattleTower:
	text "バトルタワーのせつめいを"
	line "ききますか？"
	done

Text_CantBeRegistered:
	text "まえのルームのきろくは"
	line "とうろくできませんが"
	cont "よろしいですか？"
	done

Text_CantBeRegistered_PreviousRecordDeleted:
	text "まえのルームのきろくは"
	line "とうろくできません。"

	para "いまのきろくもきえますが"
	line "よろしいですか？"
	cont "リーダーのリストを"
	done

Text_CheckTheLeaderHonorRoll: ; unreferenced
	text "みますか？"
	line "バトルタワーのルールが"
	done

Text_ReadBattleTowerRules:
	text "かかれている。"
	line "ルールをみますか？"

	para "3ひきのポケモンを"
	done

Text_BattleTowerRules:
	text "えらんでたたかいます。"
	line "3ひきはべつべつの"

	para "しゅるいはべつべつにしてください"
	line "もたせるどうぐも"

	para "べつべつにします。"
	line "レベルせいげんのある"

	para "ルームもあります。"
	line "もうしわけありません！"
	done

Text_BattleTower_LeftWithoutSaving:
	text "ルームをでるまえに"
	line "きろくがかかれてません"
	cont "ざんねんですがこんかいの"

	para "もうしわけありません。"
	line "ちょうせんはむこうと"
	cont "なります。"
	done

Text_YourMonWillBeHealedToFullHealth:
	text "ポケモンをぜんかいふく"
	line "いたします。"
	done

Text_NextUpOpponentNo:
	text "つぎは@"
	text_ram wStringBuffer3
	text "にんめ"
	line "です。じゅんびはいいですか"
	done

Text_SaveBeforeConnecting_Mobile: ; unreferenced
	text "センターにつなぐまえに"
	line "レポートをかきます。"
	done

Text_SaveBeforeEnteringBattleRoom:
	text "ルームにはいるまえに"
	line "レポートをかいて"
	cont "おきます。"
	done

Text_SaveAndEndTheSession:
	text "レポートをかいて"
	line "しゅうりょうしますか？"
	done

Text_SaveBeforeReentry:
	text "まえのルームに"
	line "もどるまえに"
	cont "レポートをかきます。"
	done

Text_CancelYourBattleRoomChallenge:
	text "こんかいのルームへの"
	line "ちょうせんをやめますか？"
	done

Text_RegisterRecordOnFile_Mobile: ; unreferenced
	text "まえのきろくが"
	line "のこっていますが"
	cont "とうろくしますか？"
	done

Text_WeveBeenWaitingForYou:
	text "おまちしておりました。"
	line "こちらがバトルルーム"
	cont "でございます。"
	done

Text_FiveDayBattleLimit_Mobile:
	text "1にちにいれるルームは"
	line "5つまでです。"

	para "またあしたきてください。"
	done

Text_TooMuchTimeElapsedNoRegister:
	text "もうしわけありません。"
	line "ちょうせんからじかんが"
	cont "たちすぎたため "

	para "こんかいのきろくは"
	line "とうろくできません。"
	done

Text_RegisterRecordTimedOut_Mobile: ; unreferenced
	text "もうしわけありません。"
	line "ちょうせんからじかんが"
	cont "たちすぎたため "

	para "さいきんのきろくは"
	line "とうろくできません。"
	done

Text_AMonLevelExceeds:
	text "とうろくできません。"
	line "てもちにレベル@"
	text_decimal wScriptVar, 1, 3
	text "よりうえのポケモンが"
	done

Text_MayNotEnterABattleRoomUnderL70:
	text_ram wcd49
	text "います。"
	line "レベル70いかの"
	cont "ルームには"

	para "いれません。"
	line "このルームは@"
	text_decimal wScriptVar, 1, 3
	text "レベル"
	done

Text_BattleTowerYoungster:
	text "せんようです。"
	line "ひとりめにあっさり"
	cont "まけてしまった……"
	done

Text_BattleTowerCooltrainerF:
	text "ダメだなあ……"
	line "ルームはおおくあるけど"
	cont "ぜんぶせいはしてやるぜ！"
	done

Text_BattleTowerGranny:
	text "どうぐをつかえないのは"
	line "きびしいルールだな。"
	cont "ポケモンにどうぐを"

	para "もたせるのが"
	line "しょうぶのカギだぞ。"
	cont "むしポケモンだけで"
	done

Text_BattleTowerBugCatcher:
	text "どこまでいけるか"
	line "ためしてみるぜ！"
	cont "。"

	para "ほのおタイプにだけは"
	line "あたりたくないなあ……"
	done

BattleTower1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  9, BATTLE_TOWER_OUTSIDE, 3
	warp_event  8,  9, BATTLE_TOWER_OUTSIDE, 4
	warp_event  7,  0, BATTLE_TOWER_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event  6,  6, BGEVENT_READ, BattleTower1FRulesSign

	def_object_events
	object_event  7,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower1FReceptionistScript, -1
	object_event 14,  9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, BattleTower1FYoungsterScript, -1
	object_event  4,  9, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BattleTower1FCooltrainerFScript, -1
	object_event  1,  3, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, BattleTower1FBugCatcherScript, -1
	object_event 14,  3, SPRITE_GRANNY, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower1FGrannyScript, -1
