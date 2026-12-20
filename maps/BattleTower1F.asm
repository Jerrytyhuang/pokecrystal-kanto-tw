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
	text "歡迎來到對戰塔！"

	para "我可以為您引導至"
	line "對戰室。"
	done

Text_WantToGoIntoABattleRoom:
	text "您要進入對戰室"
	line "挑戰嗎？"
	done

Text_RightThisWayToYourBattleRoom:
	text "請往這邊走，前往"
	line "您的對戰室。"
	done

Text_BattleTowerIntroduction_1: ; unreferenced
	text "對戰塔是專為"
	line "寶可夢對戰而設的"
	cont "設施。"

	para "來自各地的無數"
	line "寶可夢訓練家齊聚"
	cont "於此，在特製的"
	cont "對戰室中展開對決"
	cont "。"

	para "對戰塔內設有多間"
	line "對戰室。"

	para "每間對戰室都有"
	line "七位訓練家。"

	para "若擊敗對戰室中的"
	line "七位對手且戰績"
	cont "優異，您就能成為"
	cont "該對戰室的室長。"

	para "歷代室長都會記載"
	line "於榮譽榜上留名。"

	para "您每天最多可以"
	line "挑戰五間對戰室。"

	para "不過同一間對戰室"
	line "每天只能挑戰一次"
	cont "。"

	para "若想中斷挑戰，"
	line "請務必先記錄。"

	para "否則將無法繼續"
	line "該對戰室的挑戰。"

	para ""
	done

Text_BattleTowerIntroduction_2:
	text "對戰塔是專為"
	line "寶可夢對戰而設的"
	cont "設施。"

	para "來自各地的無數"
	line "寶可夢訓練家齊聚"
	cont "於此，在特製的"
	cont "對戰室中展開對決"
	cont "。"

	para "對戰塔內設有多間"
	line "對戰室。"

	para "每間對戰室都有"
	line "七位訓練家。"

	para "將他們全數擊敗，"
	line "就能贏得獎品。"

	para "若想中斷挑戰，"
	line "請務必先記錄。"

	para "否則將無法繼續"
	line "該對戰室的挑戰。"

	para ""
	done

Text_ReceivedAListOfLeadersOnTheHonorRoll:
	text "收到了榮譽榜上的"
	line "室長名單。"

	para ""
	done

Text_PleaseConfirmOnThisMonitor:
	text "請在這個螢幕上"
	line "確認。"
	done

Text_ThankYou: ; unreferenced
	text "非常感謝！"

	para ""
	done

Text_ThanksForVisiting:
	text "感謝您的光臨！"
	done

Text_BeatenAllTheTrainers_Mobile: ; unreferenced
	text "恭喜您！"

	para "您已擊敗所有"
	line "訓練家！"

	para "<PLAYER>的這份"
	line "佳績值得登錄，"

	para "您或許會被選為"
	line "對戰室室長喔。"

	para ""
	done

Text_CongratulationsYouveBeatenAllTheTrainers:
	text "恭喜您！"

	para "您已擊敗所有"
	line "訓練家！"

	para "這份豐厚的獎品"
	line "就頒發給您！"

	para ""
	done

Text_AskRegisterRecord_Mobile: ; unreferenced
	text "您想將這份紀錄"
	line "登錄至中心嗎？"
	done

Text_PlayerGotFive:
	text "<PLAYER>獲得了5個"
	line "@"
	text_ram wStringBuffer4
	text "！@"
	sound_item
	text_promptbutton
	text_end

Text_YourPackIsStuffedFull:
	text "哎呀，您的包包"
	line "已經塞滿了。"

	para "請騰出空間後"
	line "再回來領取。"
	done

Text_YourRegistrationIsComplete: ; unreferenced
	text "您的登錄已完成。"

	para "歡迎下次再來！"
	done

Text_WeHopeToServeYouAgain:
	text "期待再次為您服務。"
	done

Text_PleaseStepThisWay:
	text "請往這邊走。"
	done

Text_WouldYouLikeToHearAboutTheBattleTower:
	text "您需要聽取關於"
	line "對戰塔的說明嗎？"
	done

Text_CantBeRegistered:
	text "上一間對戰室的"
	line "紀錄將無法登錄，"
	cont "可以嗎？"
	done

Text_CantBeRegistered_PreviousRecordDeleted:
	text "上一間對戰室的"
	line "紀錄將無法登錄。"

	para "此外，現有的紀錄"
	line "也會被刪除，可以"
	cont "嗎？"
	done

Text_CheckTheLeaderHonorRoll: ; unreferenced
	text "要查看室長榮譽榜"
	line "嗎？"
	done

Text_ReadBattleTowerRules:
	text "上面寫著對戰塔的"
	line "規則。"

	para "要閱讀規則嗎？"
	done

Text_BattleTowerRules:
	text "可派出三隻寶可夢"
	line "參加對戰。"

	para "三隻寶可夢必須"
	line "各不相同。"

	para "牠們攜帶的道具"
	line "也必須各不相同。"

	para "部分寶可夢可能"
	line "還會有等級限制。"
	done

Text_BattleTower_LeftWithoutSaving:
	text "不好意思！"
	line "您在離開對戰室前"
	cont "沒有記錄。"

	para "非常抱歉，您本次"
	line "的挑戰將被判定為"
	cont "無效。"
	done

Text_YourMonWillBeHealedToFullHealth:
	text "將為您的寶可夢"
	line "完全恢復體力。"
	done

Text_NextUpOpponentNo:
	text "接下來是第@"
	text_ram wStringBuffer3
	text "位"
	line "對手。準備好了嗎？"
	done

Text_SaveBeforeConnecting_Mobile: ; unreferenced
	text "連線至中心之前，"
	line "將會先記錄進度。"
	done

Text_SaveBeforeEnteringBattleRoom:
	text "進入對戰室之前，"
	line "將會先記錄您的"
	cont "進度。"
	done

Text_SaveAndEndTheSession:
	text "要記錄並結束本次"
	line "挑戰嗎？"
	done

Text_SaveBeforeReentry:
	text "重新進入上一間"
	line "對戰室前，將會先"
	cont "記錄您的進度。"
	done

Text_CancelYourBattleRoomChallenge:
	text "要放棄本次對戰室"
	line "的挑戰嗎？"
	done

Text_RegisterRecordOnFile_Mobile: ; unreferenced
	text "我們留有您先前的"
	line "紀錄，要將它登錄"
	cont "至中心嗎？"
	done

Text_WeveBeenWaitingForYou:
	text "恭候您多時了。"
	line "請往這邊前往對戰"
	cont "室。"
	done

Text_FiveDayBattleLimit_Mobile:
	text "每天最多只能進入"
	line "五間對戰室。"

	para "請明天再來挑戰。"
	done

Text_TooMuchTimeElapsedNoRegister:
	text "非常抱歉，距離您"
	line "開始挑戰已過了"
	cont "太長時間，"

	para "因此無法將本次"
	line "紀錄登錄至中心。"
	done

Text_RegisterRecordTimedOut_Mobile: ; unreferenced
	text "非常抱歉，距離您"
	line "開始挑戰已過了"
	cont "太長時間，"

	para "因此無法將最近的"
	line "紀錄登錄至中心。"
	done

Text_AMonLevelExceeds:
	text "你的寶可夢中有"
	line "等級超過@"
	text_decimal wScriptVar, 1, 3
	text "的。"
	done

Text_MayNotEnterABattleRoomUnderL70:
	text_ram wcd49
	text "無法"
	line "進入等級70以下的"
	cont "對戰室。"

	para "這間對戰室是"
	line "等級@"
	text_decimal wScriptVar, 1, 3
	text "專用。"
	done

Text_BattleTowerYoungster:
	text "才剛遇上第一位"
	line "對手就瞬間慘敗……"
	cont "我真沒用……"
	done

Text_BattleTowerCooltrainerF:
	text "雖然這裡有好多間"
	line "對戰室，但我打算"
	cont "全部稱霸！"
	done

Text_BattleTowerGranny:
	text "對戰中不能使用"
	line "道具，真是嚴苛的"
	cont "考驗呢。"

	para "讓寶可夢攜帶道具"
	line "正是克敵制勝的"
	cont "關鍵喔。"
	done

Text_BattleTowerBugCatcher:
	text "我想試試看只靠蟲"
	line "寶可夢能走到多遠"
	cont "。"

	para "千萬別遇上火屬性"
	line "寶可夢啊……"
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
