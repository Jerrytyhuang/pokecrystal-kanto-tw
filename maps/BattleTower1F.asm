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
	text "バトルタワーよう"
	line "こそ！"

	para "バトルルームへご"
	line "案内します。"
	done

Text_WantToGoIntoABattleRoom:
	text "バトルルームにちょ"
	line "うせんしますか？"
	done

Text_RightThisWayToYourBattleRoom:
	text "こちらがあなたの"
	line "バトルルームです。"
	done

Text_BattleTowerIntroduction_1: ; unreferenced
	text "バトルタワーは"
	line "<POKEMON>勝負の"
	cont "ためのしせつです。"

	para "か口からたくさんの"
	line "<TRAINER>が"
	cont "あつまり特別な"
	cont "バトルルームでうで"
	cont "をきそ<TM>います。"

	para "タワーのなかにはお"
	line "おくのルームがある"

	para "それぞれの"
	line "ルームには7にんの"
	cont "<TRAINER>がいる"

	para "7にんぜんいんにか"
	line "ちすぐれた成績を"
	cont "のこすとその"
	cont "ルームのリーダーに"
	cont "なれます。"

	para "れきだいのリーダー"
	line "はでんどういりし"
	cont "ます。"

	para "1か5つのルームまで"
	line "ちょうせんで"
	cont "きます。"

	para "正しいちど入<KOUGEKI>"
	line "ルームは1か1か"
	cont "いです。"

	para "とちゅうでや"
	line "めるならかならず"
	cont "レポートをかいて"

	para "かかないとその"
	line "ルームのちょうせん"
	cont "は向こうです。"

	para ""
	done

Text_BattleTowerIntroduction_2:
	text "バトルタワーは"
	line "<POKEMON>勝負の"
	cont "ためのしせつです。"

	para "か口からたくさんの"
	line "<TRAINER>が"
	cont "あつまり特別な"
	cont "バトルルームでうで"
	cont "をきそ<TM>います。"

	para "タワーのなかにはお"
	line "おくのルームがある"

	para "それぞれの"
	line "ルームには7にんの"
	cont "<TRAINER>がいる"

	para "ぜんいんにか"
	line "てばけいひんがも"
	cont "らえます。"

	para "とちゅうでや"
	line "めるならかならず"
	cont "レポートをかいて"

	para "かかないとその"
	line "ルームのちょうせん"
	cont "は向こうです。"

	para ""
	done

Text_ReceivedAListOfLeadersOnTheHonorRoll:
	text "れきだいリーダーの"
	line "リストをうけ"
	cont "と<KOUGEKI>。"

	para ""
	done

Text_PleaseConfirmOnThisMonitor:
	text "こちらのモニターで"
	line "かくにんしてくだ"
	cont "さい。"
	done

Text_ThankYou: ; unreferenced
	text "ありがとう！"

	para ""
	done

Text_ThanksForVisiting:
	text "ごりようありが"
	line "とう！"
	done

Text_BeatenAllTheTrainers_Mobile: ; unreferenced
	text "おめでとうござい"
	line "ます！"

	para "ぜんいんにしょうり"
	line "しました！"

	para "<PLAYER>の成績は"
	line "とうろくにふさわし"
	cont "いです"

	para "次のリーダーに"
	line "えらばれるかも"
	cont "しれません"

	para ""
	done

Text_CongratulationsYouveBeatenAllTheTrainers:
	text "おめでとうござい"
	line "ます！"

	para "ぜんいんにしょうり"
	line "しました！"

	para "ごうかけいひんを"
	line "おわたしします！"

	para ""
	done

Text_AskRegisterRecord_Mobile: ; unreferenced
	text "この記録をセンター"
	line "にとうろくし"
	cont "ますか？"
	done

Text_PlayerGotFive:
	text "<PLAYER>は5こも@"
	text_ram wStringBuffer4
	text "！@"
	sound_item
	text_promptbutton
	text_end

Text_YourPackIsStuffedFull:
	text "おや持ち物がいっぱ"
	line "いのようですね。"

	para "持ち物をせいりして"
	line "からまたきてくだ"
	cont "さい。"
	done

Text_YourRegistrationIsComplete: ; unreferenced
	text "とうろくが終わり"
	line "ました。"

	para "またきてください！"
	done

Text_WeHopeToServeYouAgain:
	text "またおまちして"
	line "ます。"
	done

Text_PleaseStepThisWay:
	text "どうぞこちらへ。"
	done

Text_WouldYouLikeToHearAboutTheBattleTower:
	text "バトルタワーの"
	line "説明をききますか？"
	done

Text_CantBeRegistered:
	text "前のルームの記録は"
	line "とうろくできません"
	cont "がよろしいですか？"
	done

Text_CantBeRegistered_PreviousRecordDeleted:
	text "前のルームの"
	line "記録はとうろくで"
	cont "きません。"

	para "今の記録もきえます"
	line "がよろしいですか？"
	done

Text_CheckTheLeaderHonorRoll: ; unreferenced
	text "リーダーのリストを"
	line "みますか？"
	done

Text_ReadBattleTowerRules:
	text "バトルタワーの"
	line "ルールがかか"
	cont "れ<WATASHI>。ルールを"
	cont "みますか？"

	para "3ひきの<POKEMON>を"
	done

Text_BattleTowerRules:
	text "3ひきの<POKEMON>を"
	line "えらんで戦い"
	cont "ます。"

	para "3ひきはべつべつの"
	line "種類にしてくだ"
	cont "さい。"

	para "もたせる道具も"
	line "べつべつにします。"

	para "レベルせいげんの"
	line "あるルームもあり"
	cont "ます。"
	done

Text_BattleTower_LeftWithoutSaving:
	text "申し訳ありません！"
	line "ルームをでるまえに"
	cont "記録がかかれて"
	cont "ません。"

	para "残念ですが今回の"
	line "ちょうせんは向こう"
	cont "となります。"
	done

Text_YourMonWillBeHealedToFullHealth:
	text "<POKEMON>をぜん"
	line "回復いたします。"
	done

Text_NextUpOpponentNo:
	text "次は@"
	text_ram wStringBuffer3
	text "にんめです。準備は"
	line "いいですか"
	done

Text_SaveBeforeConnecting_Mobile: ; unreferenced
	text "センターにつなぐ"
	line "まえにレポートをか"
	cont "きます。"
	done

Text_SaveBeforeEnteringBattleRoom:
	text "ルームに入るまえに"
	line "レポートをかいてお"
	cont "きます。"
	done

Text_SaveAndEndTheSession:
	text "レポートをか"
	line "いてしゅうりょうし"
	cont "ますか？"
	done

Text_SaveBeforeReentry:
	text "前のルームにもどる"
	line "まえにレポートをか"
	cont "きます。"
	done

Text_CancelYourBattleRoomChallenge:
	text "今回のルームへ"
	line "のちょうせんをや"
	cont "めますか？"
	done

Text_RegisterRecordOnFile_Mobile: ; unreferenced
	text "前の記録がの"
	line "こ<TM>いますがと"
	cont "うろくしますか？"
	done

Text_WeveBeenWaitingForYou:
	text "おまちしており"
	line "ました。こちらが"
	cont "バトルルームで"
	cont "ございます。"
	done

Text_FiveDayBattleLimit_Mobile:
	text "1にちにいれる"
	line "ルームは5つまで"
	cont "です。"

	para "またあしたきてくだ"
	line "さい。"
	done

Text_TooMuchTimeElapsedNoRegister:
	text "申し訳ありません。"
	line "ちょうせんから"
	cont "時間がたちすぎ"
	cont "たため"

	para "今回の記録はと"
	line "うろくできません。"
	done

Text_RegisterRecordTimedOut_Mobile: ; unreferenced
	text "申し訳ありません。"
	line "ちょうせんから"
	cont "時間がたちすぎ"
	cont "たため"

	para "最近の記録はと"
	line "うろくできません。"
	done

Text_AMonLevelExceeds:
	text "レベル@"
	text_decimal wScriptVar, 1, 3
	text "より上の<POKEMON>が"
	line "います。"
	done

Text_MayNotEnterABattleRoomUnderL70:
	text_ram wcd49
	text "はレベル70いかの"
	line "バトルルームには"
	cont "いれません。"

	para "このバトルルームは"
	line "レベル@"
	text_decimal wScriptVar, 1, 3
	text "せんようです。"
	done

Text_BattleTowerYoungster:
	text "一人めにあっさり"
	line "負けてしま<KOUGEKI><……>"
	cont "ダメだなあ<……>"
	done

Text_BattleTowerCooltrainerF:
	text "ルームはおおくあ"
	line "るけど全部せいは"
	cont "してやるぜ！"
	done

Text_BattleTowerGranny:
	text "道具をつかえないの"
	line "は厳しいルール"
	cont "だな。"

	para "<POKEMON>に道具を"
	line "もたせるのが勝負の"
	cont "カギだぞ。"
	done

Text_BattleTowerBugCatcher:
	text "むし<POKEMON>だけで"
	line "どこまでいけるか"
	cont "ためしてみるぜ！"

	para "ほのおタイプに"
	line "だけはあたりたくな"
	cont "いなあ<……>"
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
