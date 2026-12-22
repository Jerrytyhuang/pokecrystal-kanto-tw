	object_const_def
	const ELMSLAB_ELM
	const ELMSLAB_ELMS_AIDE
	const ELMSLAB_POKE_BALL1
	const ELMSLAB_POKE_BALL2
	const ELMSLAB_POKE_BALL3
	const ELMSLAB_OFFICER
	const ELMSLAB_ETHAN

ElmsLab_MapScripts:
	def_scene_scripts
	scene_script ElmsLabMeetElmScene, SCENE_ELMSLAB_MEET_ELM
	scene_script ElmsLabNoop1Scene,   SCENE_ELMSLAB_CANT_LEAVE
	scene_script ElmsLabNoop2Scene,   SCENE_ELMSLAB_NOOP
	scene_script ElmsLabNoop3Scene,   SCENE_ELMSLAB_MEET_OFFICER
	scene_script ElmsLabNoop4Scene,   SCENE_ELMSLAB_UNUSED
	scene_script ElmsLabNoop5Scene,   SCENE_ELMSLAB_AIDE_GIVES_POTION
	scene_const SCENE_ELMSLAB_AIDE_GIVES_POKE_BALLS

	def_callbacks
	callback MAPCALLBACK_OBJECTS, ElmsLabMoveElmCallback

ElmsLabMeetElmScene:
	sdefer ElmsLabWalkUpToElmScript
	end

ElmsLabNoop1Scene:
	end

ElmsLabNoop2Scene:
	end

ElmsLabNoop3Scene:
	end

ElmsLabNoop4Scene:
	end

ElmsLabNoop5Scene:
	end

ElmsLabMoveElmCallback:
	setevent EVENT_ELMSLAB_ETHAN_TW
	checkscene
	iftrue .Skip ; not SCENE_ELMSLAB_MEET_ELM
	moveobject ELMSLAB_ELM, 3, 4
.Skip:
	endcallback

ElmsLabWalkUpToElmScript:
	applymovement PLAYER, ElmsLab_WalkUpToElmMovement
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 15
	turnobject ELMSLAB_ELM, RIGHT
	opentext
	writetext ElmText_Intro
.MustSayYes:
	yesorno
	iftrue .ElmGetsEmail
	writetext ElmText_Refused
	sjump .MustSayYes

.ElmGetsEmail:
	writetext ElmText_Accepted
	promptbutton
	writetext ElmText_ResearchAmbitions
	waitbutton
	closetext
	playsound SFX_GLASS_TING
	pause 30
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 10
	turnobject ELMSLAB_ELM, DOWN
	opentext
	writetext ElmText_GotAnEmail
	waitbutton
	closetext
	opentext
	turnobject ELMSLAB_ELM, RIGHT
	writetext ElmText_MissionFromMrPokemon
	waitbutton
	closetext
	applymovement ELMSLAB_ELM, ElmsLab_ElmToDefaultPositionMovement1
	turnobject PLAYER, UP
	applymovement ELMSLAB_ELM, ElmsLab_ElmToDefaultPositionMovement2
	turnobject PLAYER, RIGHT
	opentext
	writetext ElmText_ChooseAPokemon
	waitbutton
	setscene SCENE_ELMSLAB_CANT_LEAVE
	closetext
	end

ProfElmScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SS_TICKET_FROM_ELM
	iftrue ElmCheckMasterBall
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue ElmGiveTicketScript
ElmCheckMasterBall:
	checkevent EVENT_GOT_MASTER_BALL_FROM_ELM
	iftrue ElmCheckEverstone
	checkflag ENGINE_RISINGBADGE
	iftrue ElmGiveMasterBallScript
ElmCheckEverstone:
	checkevent EVENT_GOT_EVERSTONE_FROM_ELM
	iftrue ElmScript_CallYou
	checkevent EVENT_SHOWED_TOGEPI_TO_ELM
	iftrue ElmGiveEverstoneScript
	checkevent EVENT_TOLD_ELM_ABOUT_TOGEPI_OVER_THE_PHONE
	iffalse ElmCheckTogepiEgg
	setval TOGEPI
	special FindPartyMonThatSpeciesYourTrainerID
	iftrue ShowElmTogepiScript
	setval TOGETIC
	special FindPartyMonThatSpeciesYourTrainerID
	iftrue ShowElmTogepiScript
	writetext ElmThoughtEggHatchedText
	waitbutton
	closetext
	end

ElmEggHatchedScript:
	setval TOGEPI
	special FindPartyMonThatSpeciesYourTrainerID
	iftrue ShowElmTogepiScript
	setval TOGETIC
	special FindPartyMonThatSpeciesYourTrainerID
	iftrue ShowElmTogepiScript
	sjump ElmCheckGotEggAgain

ElmCheckTogepiEgg:
	checkevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE
	iffalse ElmCheckGotEggAgain
	checkevent EVENT_TOGEPI_HATCHED
	iftrue ElmEggHatchedScript
ElmCheckGotEggAgain:
	checkevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE ; why are we checking it again?
	iftrue ElmWaitingEggHatchScript
	checkflag ENGINE_ZEPHYRBADGE
	iftrue ElmAideHasEggScript
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue ElmStudyingEggScript
	checkevent EVENT_GOT_MYSTERY_EGG_FROM_MR_POKEMON
	iftrue ElmAfterTheftScript
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue ElmDescribesMrPokemonScript
	writetext ElmText_LetYourMonBattleIt
	waitbutton
	closetext
	end

LabTryToLeaveScript:
	turnobject ELMSLAB_ELM, DOWN
	opentext
	writetext LabWhereGoingText
	waitbutton
	closetext
	applymovement PLAYER, ElmsLab_CantLeaveMovement
	end

CyndaquilPokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue LookAtElmPokeBallScript
	turnobject ELMSLAB_ELM, DOWN
	reanchormap
	pokepic CYNDAQUIL
	cry CYNDAQUIL
	waitbutton
	closepokepic
	opentext
	writetext TakeCyndaquilText
	yesorno
	iffalse DidntChooseStarterScript
	disappear ELMSLAB_POKE_BALL1
	setevent EVENT_GOT_CYNDAQUIL_FROM_ELM
	writetext ChoseStarterText
	promptbutton
	waitsfx
	getmonname STRING_BUFFER_3, CYNDAQUIL
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	givepoke CYNDAQUIL, 5, BERRY
	closetext
	readvar VAR_FACING
	ifequal RIGHT, EthanStarterBattleScript
	applymovement PLAYER, AfterCyndaquilMovement
	sjump EthanStarterBattleScript

TotodilePokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue LookAtElmPokeBallScript
	turnobject ELMSLAB_ELM, DOWN
	reanchormap
	pokepic TOTODILE
	cry TOTODILE
	waitbutton
	closepokepic
	opentext
	writetext TakeTotodileText
	yesorno
	iffalse DidntChooseStarterScript
	disappear ELMSLAB_POKE_BALL2
	setevent EVENT_GOT_TOTODILE_FROM_ELM
	writetext ChoseStarterText
	promptbutton
	waitsfx
	getmonname STRING_BUFFER_3, TOTODILE
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	givepoke TOTODILE, 5, BERRY
	closetext
	applymovement PLAYER, AfterTotodileMovement
	sjump EthanStarterBattleScript

ChikoritaPokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue LookAtElmPokeBallScript
	turnobject ELMSLAB_ELM, DOWN
	reanchormap
	pokepic CHIKORITA
	cry CHIKORITA
	waitbutton
	closepokepic
	opentext
	writetext TakeChikoritaText
	yesorno
	iffalse DidntChooseStarterScript
	disappear ELMSLAB_POKE_BALL3
	setevent EVENT_GOT_CHIKORITA_FROM_ELM
	writetext ChoseStarterText
	promptbutton
	waitsfx
	getmonname STRING_BUFFER_3, CHIKORITA
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	givepoke CHIKORITA, 5, BERRY
	closetext
	applymovement PLAYER, AfterChikoritaMovement
	sjump EthanStarterBattleScript

DidntChooseStarterScript:
	writetext DidntChooseStarterText
	waitbutton
	closetext
	end

EthanStarterBattleScript:
	turnobject PLAYER, DOWN
	playsound SFX_ENTER_DOOR
	appear ELMSLAB_ETHAN
	applymovement ELMSLAB_ETHAN, ElmsLab_EthanEntersMovement
	showemote EMOTE_SHOCK, ELMSLAB_ETHAN, 15
	opentext
	writetext EthanLabIntroText
	waitbutton
	closetext
	turnobject ELMSLAB_ELM, DOWN
	opentext
	writetext ElmWelcomeEthanText
	waitbutton
	closetext
	checkevent EVENT_GOT_CYNDAQUIL_FROM_ELM
	iftrue .EthanPicksTotodile
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .EthanPicksChikorita
	applymovement ELMSLAB_ETHAN, ElmsLab_EthanToCyndaquilMovement
	disappear ELMSLAB_POKE_BALL1
	setevent EVENT_CYNDAQUIL_POKEBALL_IN_ELMS_LAB
	opentext
	writetext EthanPicksCyndaquilText
	playsound SFX_CAUGHT_MON
	waitsfx
	waitbutton
	closetext
	applymovement ELMSLAB_ETHAN, ElmsLab_EthanFromCyndaquilMovement
	opentext
	writetext EthanChallengeText
	waitbutton
	closetext
	winlosstext EthanLabWinText, EthanLabLossText
	setlasttalked ELMSLAB_ETHAN
	loadtrainer CAL, ETHAN_CYNDAQUIL
	sjump .StartBattle

.EthanPicksTotodile:
	applymovement ELMSLAB_ETHAN, ElmsLab_EthanToTotodileMovement
	disappear ELMSLAB_POKE_BALL2
	setevent EVENT_TOTODILE_POKEBALL_IN_ELMS_LAB
	opentext
	writetext EthanPicksTotodileText
	playsound SFX_CAUGHT_MON
	waitsfx
	waitbutton
	closetext
	applymovement ELMSLAB_ETHAN, ElmsLab_EthanFromTotodileMovement
	opentext
	writetext EthanChallengeText
	waitbutton
	closetext
	winlosstext EthanLabWinText, EthanLabLossText
	setlasttalked ELMSLAB_ETHAN
	loadtrainer CAL, CAL1
	sjump .StartBattle

.EthanPicksChikorita:
	applymovement ELMSLAB_ETHAN, ElmsLab_EthanToChikoritaMovement
	disappear ELMSLAB_POKE_BALL3
	setevent EVENT_CHIKORITA_POKEBALL_IN_ELMS_LAB
	opentext
	writetext EthanPicksChikoritaText
	playsound SFX_CAUGHT_MON
	waitsfx
	waitbutton
	closetext
	applymovement ELMSLAB_ETHAN, ElmsLab_EthanFromChikoritaMovement
	opentext
	writetext EthanChallengeText
	waitbutton
	closetext
	winlosstext EthanLabWinText, EthanLabLossText
	setlasttalked ELMSLAB_ETHAN
	loadtrainer CAL, ETHAN_CHIKORITA

.StartBattle:
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	special HealParty
	opentext
	writetext EthanAfterBattleText
	waitbutton
	closetext
	applymovement ELMSLAB_ETHAN, ElmsLab_EthanLeavesMovement
	disappear ELMSLAB_ETHAN
	playsound SFX_ENTER_DOOR
	waitsfx
	playmapmusic
	sjump ElmDirectionsScript

ElmsLab_EthanEntersMovement:
	step UP
	step UP
	step_end

ElmsLab_EthanToCyndaquilMovement:
	step RIGHT
	step RIGHT
	step UP
	step_end

ElmsLab_EthanFromCyndaquilMovement:
	step DOWN
	step LEFT
	turn_head UP
	step_end

ElmsLab_EthanToTotodileMovement:
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step_end

ElmsLab_EthanFromTotodileMovement:
	step DOWN
	step LEFT
	step LEFT
	turn_head UP
	step_end

ElmsLab_EthanToChikoritaMovement:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step_end

ElmsLab_EthanFromChikoritaMovement:
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	turn_head UP
	step_end

ElmsLab_EthanLeavesMovement:
	step DOWN
	step DOWN
	step DOWN
	step_end

EthanLabIntroText:
	text "響：空木博士，"
	line "我來了！"
	para "喔！這位就是"
	line "從關都來的"
	cont "<PLAY_G>嗎？"
	para "我叫響，也是來"
	line "領取第一隻"
	cont "寶可夢的！"
	done

ElmWelcomeEthanText:
	text "空木：哦！響，"
	line "你來得正好！"
	para "桌上還有兩隻"
	line "寶可夢，"
	cont "你也選一隻吧！"
	done

EthanPicksCyndaquilText:
	text "響：那我就選"
	line "這隻火屬性的"
	cont "火球鼠了！"
	done

EthanPicksTotodileText:
	text "響：那我就選"
	line "這隻水屬性的"
	cont "小鋸鱷了！"
	done

EthanPicksChikoritaText:
	text "響：那我就選"
	line "這隻草屬性的"
	cont "菊草葉了！"
	done

EthanChallengeText:
	text "響：<PLAY_G>，"
	line "既然拿到了夥伴，"
	cont "就來一場對戰吧！"
	para "我想看看關都"
	line "冠軍的實力！"
	done

EthanLabWinText:
	text "響：哇！不愧是"
	line "關都的冠軍，"
	cont "果然好強啊！"
	done

EthanLabLossText:
	text "響：太好了！"
	line "我們的第一次對戰"
	cont "贏下來了！"
	done

EthanAfterBattleText:
	text "響：跟你對戰"
	line "真是太熱血了！"
	para "我也要帶著這隻"
	line "夥伴去挑戰城都的"
	cont "道館了！"
	para "我們在城都的"
	line "某處再見吧！"
	done

ElmDirectionsScript:
	turnobject PLAYER, UP
	opentext
	writetext ElmDirectionsText1
	waitbutton
	; Kanto TW (round 2): no mom in this story; Elm hands over the #GEAR that Oak asked for
	checkflag ENGINE_POKEGEAR
	iftrue .HasPokegear
	writetext ElmText_PokegearFromOak
	promptbutton
	getstring STRING_BUFFER_4, ElmsLabPokegearName
	scall ElmsLabReceiveItemStd
	setflag ENGINE_POKEGEAR
	setflag ENGINE_PHONE_CARD
	writetext ElmText_PokegearPhone
	waitbutton
.HasPokegear:
	closetext
	addcellnum PHONE_ELM
	opentext
	writetext GotElmsNumberText
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	waitbutton
	closetext
	turnobject ELMSLAB_ELM, LEFT
	opentext
	writetext ElmDirectionsText2
	waitbutton
	closetext
	turnobject ELMSLAB_ELM, DOWN
	opentext
	writetext ElmDirectionsText3
	waitbutton
	closetext
	setevent EVENT_GOT_A_POKEMON_FROM_ELM
	setevent EVENT_RIVAL_CHERRYGROVE_CITY
	setscene SCENE_ELMSLAB_AIDE_GIVES_POTION
	setmapscene NEW_BARK_TOWN, SCENE_NEWBARKTOWN_NOOP
	end

ElmsLabPokegearName:
	db "寶可夢裝置@"

ElmsLabReceiveItemStd:
	jumpstd ReceiveItemScript
	end

ElmDescribesMrPokemonScript:
	writetext ElmDescribesMrPokemonText
	waitbutton
	closetext
	end

LookAtElmPokeBallScript:
	opentext
	writetext ElmPokeBallText
	waitbutton
	closetext
	end

ElmsLabHealingMachine:
	opentext
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue .CanHeal
	writetext ElmsLabHealingMachineText1
	waitbutton
	closetext
	end

.CanHeal:
	writetext ElmsLabHealingMachineText2
	yesorno
	iftrue ElmsLabHealingMachine_HealParty
	closetext
	end

ElmsLabHealingMachine_HealParty:
	special StubbedTrainerRankings_Healings
	special HealParty
	playmusic MUSIC_NONE
	setval HEALMACHINE_ELMS_LAB
	special HealMachineAnim
	pause 30
	special RestartMapMusic
	closetext
	end

ElmAfterTheftDoneScript:
	waitbutton
	closetext
	end

ElmAfterTheftScript:
	writetext ElmAfterTheftText1
	checkitem MYSTERY_EGG
	iffalse ElmAfterTheftDoneScript
	promptbutton
	writetext ElmAfterTheftText2
	waitbutton
	takeitem MYSTERY_EGG
	scall ElmJumpBackScript1
	writetext ElmAfterTheftText3
	waitbutton
	scall ElmJumpBackScript2
	writetext ElmAfterTheftText4
	promptbutton
	writetext ElmAfterTheftText5
	promptbutton
	setevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	setflag ENGINE_MOBILE_SYSTEM
	setmapscene ROUTE_29, SCENE_ROUTE29_CATCH_TUTORIAL
	clearevent EVENT_ROUTE_30_YOUNGSTER_JOEY
	setevent EVENT_ROUTE_30_BATTLE
	writetext ElmAfterTheftText6
	waitbutton
	closetext
	setscene SCENE_ELMSLAB_AIDE_GIVES_POKE_BALLS
	end

ElmStudyingEggScript:
	writetext ElmStudyingEggText
	waitbutton
	closetext
	end

ElmAideHasEggScript:
	writetext ElmAideHasEggText
	waitbutton
	closetext
	end

ElmWaitingEggHatchScript:
	writetext ElmWaitingEggHatchText
	waitbutton
	closetext
	end

ShowElmTogepiScript:
	writetext ShowElmTogepiText1
	waitbutton
	closetext
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 15
	setevent EVENT_SHOWED_TOGEPI_TO_ELM
	opentext
	writetext ShowElmTogepiText2
	promptbutton
	writetext ShowElmTogepiText3
	promptbutton
ElmGiveEverstoneScript:
	writetext ElmGiveEverstoneText1
	promptbutton
	verbosegiveitem EVERSTONE
	iffalse ElmScript_NoRoomForEverstone
	writetext ElmGiveEverstoneText2
	waitbutton
	closetext
	setevent EVENT_GOT_EVERSTONE_FROM_ELM
	end

ElmScript_CallYou:
	writetext ElmText_CallYou
	waitbutton
ElmScript_NoRoomForEverstone:
	closetext
	end

ElmGiveMasterBallScript:
	writetext ElmGiveMasterBallText1
	promptbutton
	verbosegiveitem MASTER_BALL
	iffalse .notdone
	setevent EVENT_GOT_MASTER_BALL_FROM_ELM
	writetext ElmGiveMasterBallText2
	waitbutton
.notdone
	closetext
	end

ElmGiveTicketScript:
	writetext ElmGiveTicketText1
	promptbutton
	verbosegiveitem S_S_TICKET
	setevent EVENT_GOT_SS_TICKET_FROM_ELM
	writetext ElmGiveTicketText2
	waitbutton
	closetext
	end

ElmJumpBackScript1:
	closetext
	readvar VAR_FACING
	ifequal DOWN, ElmJumpDownScript
	ifequal UP, ElmJumpUpScript
	ifequal LEFT, ElmJumpLeftScript
	ifequal RIGHT, ElmJumpRightScript
	end

ElmJumpBackScript2:
	closetext
	readvar VAR_FACING
	ifequal DOWN, ElmJumpUpScript
	ifequal UP, ElmJumpDownScript
	ifequal LEFT, ElmJumpRightScript
	ifequal RIGHT, ElmJumpLeftScript
	end

ElmJumpUpScript:
	applymovement ELMSLAB_ELM, ElmJumpUpMovement
	opentext
	end

ElmJumpDownScript:
	applymovement ELMSLAB_ELM, ElmJumpDownMovement
	opentext
	end

ElmJumpLeftScript:
	applymovement ELMSLAB_ELM, ElmJumpLeftMovement
	opentext
	end

ElmJumpRightScript:
	applymovement ELMSLAB_ELM, ElmJumpRightMovement
	opentext
	end

AideScript_WalkPotion1:
	applymovement ELMSLAB_ELMS_AIDE, AideWalksRight1
	turnobject PLAYER, DOWN
	scall AideScript_GivePotion
	applymovement ELMSLAB_ELMS_AIDE, AideWalksLeft1
	end

AideScript_WalkPotion2:
	applymovement ELMSLAB_ELMS_AIDE, AideWalksRight2
	turnobject PLAYER, DOWN
	scall AideScript_GivePotion
	applymovement ELMSLAB_ELMS_AIDE, AideWalksLeft2
	end

AideScript_GivePotion:
	opentext
	writetext AideText_GiveYouPotion
	promptbutton
	verbosegiveitem POTION
	writetext AideText_AlwaysBusy
	waitbutton
	closetext
	setscene SCENE_ELMSLAB_NOOP
	end

AideScript_WalkBalls1:
	applymovement ELMSLAB_ELMS_AIDE, AideWalksRight1
	turnobject PLAYER, DOWN
	scall AideScript_GiveYouBalls
	applymovement ELMSLAB_ELMS_AIDE, AideWalksLeft1
	end

AideScript_WalkBalls2:
	applymovement ELMSLAB_ELMS_AIDE, AideWalksRight2
	turnobject PLAYER, DOWN
	scall AideScript_GiveYouBalls
	applymovement ELMSLAB_ELMS_AIDE, AideWalksLeft2
	end

AideScript_GiveYouBalls:
	opentext
	writetext AideText_GiveYouBalls
	promptbutton
	getitemname STRING_BUFFER_4, POKE_BALL
	scall AideScript_ReceiveTheBalls
	giveitem POKE_BALL, 5
	writetext AideText_ExplainBalls
	promptbutton
	itemnotify
	closetext
	setscene SCENE_ELMSLAB_NOOP
	end

AideScript_ReceiveTheBalls:
	jumpstd ReceiveItemScript
	end

ElmsAideScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE
	iftrue AideScript_AfterTheft
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue AideScript_ExplainBalls
	checkevent EVENT_GOT_MYSTERY_EGG_FROM_MR_POKEMON
	iftrue AideScript_TheftTestimony
	writetext AideText_AlwaysBusy
	waitbutton
	closetext
	end

AideScript_TheftTestimony:
	writetext AideText_TheftTestimony
	waitbutton
	closetext
	end

AideScript_ExplainBalls:
	writetext AideText_ExplainBalls
	waitbutton
	closetext
	end

AideScript_AfterTheft:
	writetext AideText_AfterTheft
	waitbutton
	closetext
	end

MeetCopScript2:
	applymovement PLAYER, MeetCopScript2_StepLeft

MeetCopScript:
	applymovement PLAYER, MeetCopScript_WalkUp
CopScript:
	turnobject ELMSLAB_OFFICER, LEFT
	opentext
	writetext ElmsLabOfficerText1
	promptbutton
	; Kanto TW: wRivalName stays the Kanto rival; the Johto rival is always 阿銀
	writetext ElmsLabOfficerText2
	waitbutton
	closetext
	applymovement ELMSLAB_OFFICER, OfficerLeavesMovement
	disappear ELMSLAB_OFFICER
	setscene SCENE_ELMSLAB_NOOP
	end

ElmsLabWindow:
	opentext
	checkflag ENGINE_FLYPOINT_VIOLET
	iftrue .Normal
	checkevent EVENT_ELM_CALLED_ABOUT_STOLEN_POKEMON
	iftrue .BreakIn
	sjump .Normal

.BreakIn:
	writetext ElmsLabWindowText2
	waitbutton
	closetext
	end

.Normal:
	writetext ElmsLabWindowText1
	waitbutton
	closetext
	end

ElmsLabTravelTip1:
	jumptext ElmsLabTravelTip1Text

ElmsLabTravelTip2:
	jumptext ElmsLabTravelTip2Text

ElmsLabTravelTip3:
	jumptext ElmsLabTravelTip3Text

ElmsLabTravelTip4:
	jumptext ElmsLabTravelTip4Text

ElmsLabTrashcan:
	jumptext ElmsLabTrashcanText

ElmsLabPC:
	jumptext ElmsLabPCText

ElmsLabTrashcan2: ; unreferenced
	jumpstd TrashCanScript

ElmsLabBookshelf:
	jumpstd DifficultBookshelfScript

ElmsLab_WalkUpToElmMovement:
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	turn_head LEFT
	step_end

ElmsLab_CantLeaveMovement:
	step UP
	step_end

MeetCopScript2_StepLeft:
	step LEFT
	step_end

MeetCopScript_WalkUp:
	step UP
	step UP
	turn_head RIGHT
	step_end

OfficerLeavesMovement:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

AideWalksRight1:
	step RIGHT
	step RIGHT
	turn_head UP
	step_end

AideWalksRight2:
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head UP
	step_end

AideWalksLeft1:
	step LEFT
	step LEFT
	turn_head DOWN
	step_end

AideWalksLeft2:
	step LEFT
	step LEFT
	step LEFT
	turn_head DOWN
	step_end

ElmJumpUpMovement:
	fix_facing
	big_step UP
	remove_fixed_facing
	step_end

ElmJumpDownMovement:
	fix_facing
	big_step DOWN
	remove_fixed_facing
	step_end

ElmJumpLeftMovement:
	fix_facing
	big_step LEFT
	remove_fixed_facing
	step_end

ElmJumpRightMovement:
	fix_facing
	big_step RIGHT
	remove_fixed_facing
	step_end

ElmsLab_ElmToDefaultPositionMovement1:
	step UP
	step_end

ElmsLab_ElmToDefaultPositionMovement2:
	step RIGHT
	step RIGHT
	step UP
	turn_head DOWN
	step_end

AfterCyndaquilMovement:
	step LEFT
	step UP
	turn_head UP
	step_end

AfterTotodileMovement:
	step LEFT
	step LEFT
	step UP
	turn_head UP
	step_end

AfterChikoritaMovement:
	step LEFT
	step LEFT
	step LEFT
	step UP
	turn_head UP
	step_end

ElmText_Intro:
	text "空木：<PLAY_G>！"
	line "你終於來了！"
	para "大木博士跟我說過"
	line "你的事了。"
	cont "關都的冠軍，"
	cont "真是了不起！"
	para "其實我有件事"
	line "想拜託你。"
	para "我現在正在進行"
	line "新的寶可夢研究，"
	cont "不知道你"
	cont "願不願意幫忙？"
	para "是這樣的……"
	para "我正在寫一篇"
	line "要在研討會上"
	cont "發表的論文。"
	para "可是有些地方"
	line "我還不是"
	cont "很明白。"
	para "所以！"
	para "我想請你培育"
	line "一隻我最近"
	cont "捕捉到的寶可夢。"
	done

ElmText_PokegearFromOak:
	text "對了，大木博士"
	line "也託我把這個"
	cont "交給你。"
	para "在城都旅行的話，"
	line "一定用得到！"
	done

ElmText_PokegearPhone:
	text "寶可夢裝置"
	line "也能當電話用。"
	para "打開寶可夢裝置，"
	line "選擇電話的圖示"
	cont "就可以了。"
	done

ElmText_Accepted:
	text "謝謝你，<PLAY_G>！"
	para "你真是幫了"
	line "大忙了！"
	done

ElmText_Refused:
	text "可是……"
	line "拜託你，"
	cont "我需要你的幫忙！"
	done

ElmText_ResearchAmbitions:
	text "等我發表研究成果，"
	line "一定能讓大家"
	cont "更深入了解"
	cont "寶可夢的許多謎團。"
	para "你就拭目以待吧！"
	done

ElmText_GotAnEmail:
	text "哦，嘿！"
	line "我收到電子郵件了！"
	para "<……><……><……>"
	line "嗯……嗯嗯……"
	para "好……"
	done

ElmText_MissionFromMrPokemon:
	text "嘿，聽我說。"
	para "我有個朋友"
	line "叫寶可夢爺爺。"
	para "他老是發現一些"
	line "奇怪的東西，"
	cont "然後大肆宣揚。"
	para "總之，他剛剛"
	line "寄信來說"
	cont "這次是真的。"
	para "雖然很有意思，"
	line "可是我們正忙著"
	cont "寶可夢的研究……"
	para "等等！"
	para "有了！"
	para "<PLAY_G>，"
	line "你能代替我們"
	cont "去一趟嗎？"
	done

ElmText_ChooseAPokemon:
	text "我想請你從這些"
	line "寶貝球裡的寶可夢"
	cont "之中選一隻來培育。"
	para "你會成為那隻"
	line "寶可夢的第一個"
	cont "夥伴，<PLAY_G>！"
	para "來吧，選一隻！"
	done

ElmText_LetYourMonBattleIt:
	text "如果遇到"
	line "野生寶可夢，"
	cont "就讓你的寶可夢"
	cont "去對戰吧！"
	done

LabWhereGoingText:
	text "空木：等一下！"
	line "你要去哪裡？"
	done

TakeCyndaquilText:
	text "空木：你要選"
	line "火屬性的寶可夢"
	cont "火球鼠嗎？"
	done

TakeTotodileText:
	text "空木：你想要"
	line "水屬性的寶可夢"
	cont "小鋸鱷嗎？"
	done

TakeChikoritaText:
	text "空木：你喜歡"
	line "草屬性的寶可夢"
	cont "菊草葉嗎？"
	done

DidntChooseStarterText:
	text "空木：好好考慮"
	line "清楚吧。"
	para "夥伴可是很重要的。"
	done

ChoseStarterText:
	text "空木：我也覺得"
	line "那是很棒的寶可夢！"
	done

ReceivedStarterText:
	text "<PLAYER>得到了"
	line "@"
	text_ram wStringBuffer3
	text "！"
	done

ElmDirectionsText1:
	text "寶可夢爺爺"
	line "住在隔壁城市"
	cont "吉花市再過去"
	cont "一點的地方。"
	para "幾乎是一路"
	line "直走就到了，"
	cont "你不會錯過的。"
	para "不過為了以防萬一，"
	line "我把我的電話號碼"
	cont "給你。"
	cont "有什麼事就"
	cont "打給我吧！"
	done

ElmDirectionsText2:
	text "如果你的寶可夢"
	line "受傷了，就用這台"
	cont "機器治療吧。"
	para "隨時都可以"
	line "使用喔。"
	done

ElmDirectionsText3:
	text "<PLAY_G>，"
	line "就拜託你了！"
	done

GotElmsNumberText:
	text "<PLAYER>登記了"
	line "空木博士的"
	cont "電話號碼。"
	done

ElmDescribesMrPokemonText:
	text "寶可夢爺爺到處跑，"
	line "找到很多稀奇的東"
	cont "西。"
	para "可惜那些東西"
	line "只是稀奇，"
	cont "不太有用……"
	done

ElmPokeBallText:
	text "裡面裝著空木博士"
	line "捕捉到的寶可夢。"
	done

ElmsLabHealingMachineText1:
	text "這是做什麼用的呢？"
	done

ElmsLabHealingMachineText2:
	text "要治療你的"
	line "寶可夢嗎？"
	done

ElmAfterTheftText1:
	text "空木：<PLAY_G>，"
	line "大事不好了……"
	para "喔，對了，寶可夢"
	line "爺爺的大發現"
	cont "是什麼呢？"
	done

ElmAfterTheftText2:
	text "<PLAYER>把神秘蛋"
	line "交給了空木博士。"
	done

ElmAfterTheftText3:
	text "空木：這個？"
	done

ElmAfterTheftText4:
	text "不過……"
	line "這是寶可夢的蛋嗎？"
	para "如果是的話，"
	line "那可是個"
	cont "大發現啊！"
	done

ElmAfterTheftText5:
	text "空木：什麼？！"
	para "大木博士幫你把"
	line "寶可夢圖鑑"
	cont "升級了？"
	para "<PLAY_G>，"
	line "是真的嗎？"
	cont "太、太厲害了！"
	para "他看人的眼光"
	line "一向很準。"
	para "不愧是關都的冠軍。"
	para "你和寶可夢"
	line "也相處得很好呢。"
	para "要不要也挑戰"
	line "城都的寶可夢道館？"
	para "最近的道館"
	line "在桔梗市。"
	done

ElmAfterTheftText6:
	text "……<PLAY_G>。"
	para "城都冠軍之路"
	line "也會是一段"
	cont "漫長的旅程。"
	para "出發前好好"
	line "做準備吧。"
	done

ElmStudyingEggText:
	text "空木：別放棄！"
	line "我一查到那顆蛋"
	cont "的事就打給你！"
	done

ElmAideHasEggText:
	text "空木：<PLAY_G>？"
	line "你沒遇到"
	cont "我的助手嗎？"
	para "他應該帶著蛋"
	line "在桔梗市的"
	cont "寶可夢中心"
	cont "等你才對。"
	para "你們大概"
	line "剛好錯過了。"
	cont "去那裡找他吧。"
	done

ElmWaitingEggHatchText:
	text "空木：嘿，那顆蛋"
	line "有沒有什麼變化？"
	done

ElmThoughtEggHatchedText:
	text "<PLAY_G>？"
	line "我以為蛋已經"
	cont "孵化了。"
	para "寶可夢在哪裡呢？"
	done

ShowElmTogepiText1:
	text "空木：<PLAY_G>，"
	line "你看起來很有精神！"
	done

ShowElmTogepiText2:
	text "什麼？"
	line "那隻寶可夢？！"
	done

ShowElmTogepiText3:
	text "蛋孵化了！"
	line "原來寶可夢"
	cont "是從蛋裡出生的……"
	para "不，或許不是"
	line "所有寶可夢都這樣。"
	para "哇，還有好多"
	line "需要研究的事呢。"
	done

ElmGiveEverstoneText1:
	text "謝謝你，<PLAY_G>！"
	line "多虧了你，"
	cont "寶可夢的謎團"
	cont "又解開了一些！"
	para "這個送你，"
	line "當作我們的謝禮。"
	done

ElmGiveEverstoneText2:
	text "那是不變之石。"
	para "有些寶可夢"
	line "成長到一定等級"
	cont "就會進化。"
	para "攜帶不變之石的"
	line "寶可夢不會進化。"
	para "就給你不想讓牠"
	line "進化的寶可夢"
	cont "攜帶吧。"
	done

ElmText_CallYou:
	text "空木：<PLAY_G>，"
	line "有什麼事的話"
	cont "我會打給你。"
	done

AideText_AfterTheft:
	text "……唉……"
	line "那隻被偷走的"
	cont "寶可夢……"
	para "不知道牠"
	line "現在怎麼樣了。"
	para "聽說被壞人養大的"
	line "寶可夢也會變壞。"
	done

ElmGiveMasterBallText1:
	text "空木：嗨，"
	line "<PLAY_G>！多虧了"
	cont "你，我的研究進行得"
	cont "很順利！"
	para "這個送你，"
	line "當作我的謝禮。"
	done

ElmGiveMasterBallText2:
	text "大師球是"
	line "最棒的球！"
	para "是終極的球！"
	line "不管什麼寶可夢"
	cont "都一定抓得到。"
	para "只有受到認可的"
	line "寶可夢研究者"
	cont "才能拿到。"
	para "我想你一定比我"
	line "更能善用它，"
	cont "<PLAY_G>！"
	done

ElmGiveTicketText1:
	text "空木：<PLAY_G>！"
	line "你來了！"
	para "我打電話給你，"
	line "是因為有東西"
	cont "要給你。"
	para "你看！"
	line "是船票。"
	para "這樣你就能"
	line "搭船回關都了。"
	done

ElmGiveTicketText2:
	text "船從淺蔥市出發。"
	para "不過你應該"
	line "早就知道了吧，"
	cont "<PLAY_G>。"
	para "畢竟你已經帶著"
	line "寶可夢走遍了"
	cont "各地。"
	para "幫我向關都的"
	line "大木博士問好！"
	done

ElmsLabMonEggText: ; unreferenced
	text "這是空木博士"
	line "正在研究的"
	cont "寶可夢蛋。"
	done

AideText_GiveYouPotion:
	text "<PLAY_G>，"
	line "這個給你，"
	cont "跑腿時用吧。"
	done

AideText_AlwaysBusy:
	text "這裡只有我們兩個，"
	line "所以總是很忙。"
	done

AideText_TheftTestimony:
	text "外面突然傳來"
	line "很大的聲響……"
	para "我們去看的時候，"
	line "有人偷走了"
	cont "一隻寶可夢。"
	para "真不敢相信"
	line "會有人做這種事！"
	para "……唉……"
	line "那隻被偷走的"
	cont "寶可夢……"
	para "不知道牠"
	line "現在怎麼樣了。"
	para "聽說被壞人養大的"
	line "寶可夢也會變壞。"
	done

AideText_GiveYouBalls:
	text "<PLAY_G>！"
	para "收集城都的圖鑑時"
	line "用這些吧！"
	done

AideText_ExplainBalls:
	text "要增加圖鑑的資料，"
	line "就得捕捉寶可夢。"
	para "對野生寶可夢"
	line "丟寶貝球"
	cont "就能抓到牠們。"
	done

ElmsLabOfficerText1:
	text "我聽說這裡有"
	line "寶可夢被偷了……"
	para "我剛向空木博士"
	line "問了一些情況。"
	para "聽說犯人是個"
	line "留著紅色長髮的"
	cont "少年……"
	para "什麼？"
	para "你跟那樣的"
	line "訓練家對戰過？"
	para "你知道他的"
	line "名字嗎？"
	done

ElmsLabOfficerText2:
	text "……阿銀？"
	para "好，我記下了！"
	line "他叫阿銀啊。"
	para "謝謝你協助調查！"
	done

ElmsLabWindowText1:
	text "窗戶開著。"
	para "舒服的微風"
	line "吹了進來。"
	done

ElmsLabWindowText2:
	text "他是從這裡"
	line "闖進來的！"
	done

ElmsLabTravelTip1Text:
	text "<PLAYER>打開了一本"
	line "書。"
	para "旅行小祕訣1："
	para "按ＳＴＡＲＴ鍵"
	line "可以打開選單。"
	done

ElmsLabTravelTip2Text:
	text "<PLAYER>打開了一本"
	line "書。"
	para "旅行小祕訣2："
	para "用記錄功能"
	line "保存你的旅程！"
	done

ElmsLabTravelTip3Text:
	text "<PLAYER>打開了一本"
	line "書。"
	para "旅行小祕訣3："
	para "打開背包後"
	line "按ＳＥＬＥＣＴ鍵"
	cont "可以移動道具。"
	done

ElmsLabTravelTip4Text:
	text "<PLAYER>打開了一本"
	line "書。"
	para "旅行小祕訣4："
	para "查看寶可夢的招式。"
	line "按Ａ鍵可以"
	cont "調換招式順序。"
	done

ElmsLabTrashcanText:
	text "裡面有空木博士"
	line "吃完的零食包裝……"
	done

ElmsLabPCText:
	text "關於寶可夢進化的"
	line "觀察報告"
	para "……螢幕上"
	line "這麼寫著……"
	done

ElmsLab_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 11, NEW_BARK_TOWN, 1
	warp_event  5, 11, NEW_BARK_TOWN, 1

	def_coord_events
	coord_event  4,  6, SCENE_ELMSLAB_CANT_LEAVE, LabTryToLeaveScript
	coord_event  5,  6, SCENE_ELMSLAB_CANT_LEAVE, LabTryToLeaveScript
	coord_event  4,  5, SCENE_ELMSLAB_MEET_OFFICER, MeetCopScript
	coord_event  5,  5, SCENE_ELMSLAB_MEET_OFFICER, MeetCopScript2
	coord_event  4,  8, SCENE_ELMSLAB_AIDE_GIVES_POTION, AideScript_WalkPotion1
	coord_event  5,  8, SCENE_ELMSLAB_AIDE_GIVES_POTION, AideScript_WalkPotion2
	coord_event  4,  8, SCENE_ELMSLAB_AIDE_GIVES_POKE_BALLS, AideScript_WalkBalls1
	coord_event  5,  8, SCENE_ELMSLAB_AIDE_GIVES_POKE_BALLS, AideScript_WalkBalls2

	def_bg_events
	bg_event  2,  1, BGEVENT_READ, ElmsLabHealingMachine
	bg_event  6,  1, BGEVENT_READ, ElmsLabBookshelf
	bg_event  7,  1, BGEVENT_READ, ElmsLabBookshelf
	bg_event  8,  1, BGEVENT_READ, ElmsLabBookshelf
	bg_event  9,  1, BGEVENT_READ, ElmsLabBookshelf
	bg_event  0,  7, BGEVENT_READ, ElmsLabTravelTip1
	bg_event  1,  7, BGEVENT_READ, ElmsLabTravelTip2
	bg_event  2,  7, BGEVENT_READ, ElmsLabTravelTip3
	bg_event  3,  7, BGEVENT_READ, ElmsLabTravelTip4
	bg_event  6,  7, BGEVENT_READ, ElmsLabBookshelf
	bg_event  7,  7, BGEVENT_READ, ElmsLabBookshelf
	bg_event  8,  7, BGEVENT_READ, ElmsLabBookshelf
	bg_event  9,  7, BGEVENT_READ, ElmsLabBookshelf
	bg_event  9,  3, BGEVENT_READ, ElmsLabTrashcan
	bg_event  5,  0, BGEVENT_READ, ElmsLabWindow
	bg_event  3,  5, BGEVENT_DOWN, ElmsLabPC

	def_object_events
	object_event  5,  2, SPRITE_ELM, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ProfElmScript, -1
	object_event  2,  9, SPRITE_SCIENTIST, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ElmsAideScript, EVENT_ELMS_AIDE_IN_LAB
	object_event  6,  3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CyndaquilPokeBallScript, EVENT_CYNDAQUIL_POKEBALL_IN_ELMS_LAB
	object_event  7,  3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TotodilePokeBallScript, EVENT_TOTODILE_POKEBALL_IN_ELMS_LAB
	object_event  8,  3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ChikoritaPokeBallScript, EVENT_CHIKORITA_POKEBALL_IN_ELMS_LAB
	object_event  5,  3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CopScript, EVENT_COP_IN_ELMS_LAB
	object_event  4,  7, SPRITE_CHRIS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_ELMSLAB_ETHAN_TW
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
