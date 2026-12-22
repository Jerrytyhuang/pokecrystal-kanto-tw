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
	text "ヒビキ「ウツギ"
	line "博士きたよ！"
	para "おっ！きみが"
	line "カントーからきた"
	cont "<PLAY_G>かな？"
	para "ぼくはヒビキ。"
	line "最初の<POKEMON>をも"
	cont "らいにきたんだ！"
	done

ElmWelcomeEthanText:
	text "ウツギ「おお！"
	line "ヒビキいいところに"
	cont "きたな！"
	para "テーブルにあと2ひ"
	line "きいるからすきなの"
	cont "をえらべ！"
	done

EthanPicksCyndaquilText:
	text "ヒビキ「じゃあぼ"
	line "くはほのおタイプの"
	cont "ヒノアラシに"
	cont "するよ！"
	done

EthanPicksTotodileText:
	text "ヒビキ「じゃあぼ"
	line "くはみずタイプの"
	cont "ワニノコにするよ！"
	done

EthanPicksChikoritaText:
	text "ヒビキ「じゃあぼ"
	line "くはくさタイプの"
	cont "チコリータに"
	cont "するよ！"
	done

EthanChallengeText:
	text "ヒビキ「<PLAY_G>"
	line "さっそく<POKEMON>を"
	cont "勝負しようよ！"
	para "カントーチャ"
	line "ンピオンのちか"
	cont "らみたいんだ！"
	done

EthanLabWinText:
	text "ヒビキ「わあ！"
	line "さすがカントーチャ"
	cont "ンピオンやっぱり"
	cont "強いなあ！"
	done

EthanLabLossText:
	text "ヒビキ「や<KOUGEKI>ー！"
	line "はじめての"
	cont "勝負か<KOUGEKI>ぞ！"
	done

EthanAfterBattleText:
	text "ヒビキ「きみとの"
	line "勝負はあついね！"
	para "ぼくもこのこをつれ"
	line "てジョウトのジムに"
	cont "ちょうせんするよ！"
	para "またジョウトの"
	line "どこであおうね！"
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
	db "ポケギア@"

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
	text "ウツギ"
	line "「<PLAY_G>！"
	cont "ま<TM>たよ！"
	para "オーキド博士から"
	line "きみのことはきいて"
	cont "るよ。カントーチャ"
	cont "ンピオンとはすご"
	cont "いな！"
	para "じつはきみにたの"
	line "みがあるんだ。新し"
	cont "い<POKEMON>の研究を"
	cont "してててつだ<TM>も"
	cont "らえないかな？"
	para "じつは<……>がっか"
	line "いではっぴょう"
	cont "するろんぶんをか"
	cont "い<WATASHI>んだ。"
	para "でもまだわからな"
	line "いことがたくさん"
	cont "あ<TM>ね。"
	para "そこで！最近ぼくが"
	line "つかまえた<POKEMON>"
	cont "を育ててほしい"
	cont "んだ。"
	para "かい<WATASHI>んだ。"
	line "でもまだ"
	cont "わからないことが"
	para "たくさんあ<TM>ね。"
	para "そこで！"
	line "最近ぼくがつかまえ"
	cont "た"
	cont "<POKEMON>を"
	done

ElmText_PokegearFromOak:
	text "そうだオーキド"
	line "博士からこれを"
	cont "わたすようたの"
	cont "まれていたよ。"
	para "ジョウトのたびで"
	line "きっとやくだつよ！"
	done

ElmText_PokegearPhone:
	text "ポケギアは電話に"
	line "もなるんだ。"
	cont "ポケギアをひらいて"
	cont "でんわのアイコンを"
	cont "えらべばいいよ。"
	para "電話にもなるんだ。"
	line "ポケギアをひらいて"
	cont "電話のアイコンを"
	done

ElmText_Accepted:
	text "ありがとう"
	line "<PLAY_G>！本当に"
	cont "たすかるよ！"
	para "ありがとう"
	line "<PLAY_G>！本当に"
	done

ElmText_Refused:
	text "でも<……>おねが"
	line "いだ！きみの力が"
	cont "必要なんだ。"
	done

ElmText_ResearchAmbitions:
	text "ろんぶんをはっぴょ"
	line "うできればきっと"
	cont "<POKEMON>のなぞが"
	cont "もっとわかるように"
	cont "なる。たのしみに"
	cont "しててね！"
	para "わかるようになる。"
	done

ElmText_GotAnEmail:
	text "おっ！<……><……><……>"
	line "メールがきたぞ！"
	para "ふむ<……>ふむふ"
	line "む<……>よし<……>"
	para "ふむ<……>ふむふむ…"
	line "…"
	done

ElmText_MissionFromMrPokemon:
	text "ねえ聞いてくれ。し"
	line "りあいに<POKEMON>じ"
	cont "いさんがいるんだ。"
	para "よくへんなもの"
	line "を見つけてはおお"
	cont "さわぎするんだが"
	cont "さっきメールが"
	cont "きてこんどはほんも"
	cont "のだ<TM>いうんだ。"
	para "きになるんだけど"
	line "いま研究でいそが"
	cont "しくて<……>"
	para "そうだ！<PLAY_G>"
	line "いいことおもいつい"
	cont "た！かわりにい<TM>"
	cont "きてくれないかな？"
	para "だ<TM>いうんだ。"
	line "きになるんだけど"
	cont "いま研究で"
	para "いそがしくて<……>"
	para "そうだ！"
	para "<PLAY_G>、"
	line "いいことおもいつい"
	cont "た"
	cont "かわりにい<TM>きて"
	done

ElmText_ChooseAPokemon:
	text "そこのボールか"
	line "ら1ぴきえらんで"
	cont "育ててほしいんだ。"
	para "<PLAY_G>がそのこ"
	line "の最初のパートナー"
	cont "になるんだぞ！"
	cont "さあえらんで！"
	para "になるんだぞ！"
	done

ElmText_LetYourMonBattleIt:
	text "野生の<POKEMON>がで"
	line "たらその<POKEMON>で"
	cont "たたかえばいいよ！"
	done

LabWhereGoingText:
	text "ウツギ「ちょっと！"
	line "どこにいくんだい？"
	done

TakeCyndaquilText:
	text "ウツギ「ほのお"
	line "タイプのヒノアラシ"
	cont "にするんだね？"
	done

TakeTotodileText:
	text "ウツギ「水タイプの"
	line "ワニノコにするん"
	cont "だね？"
	done

TakeChikoritaText:
	text "ウツギ「くさタイプ"
	line "のチコリータに"
	cont "するんだね？"
	done

DidntChooseStarterText:
	text "ウツギ「よく考え"
	line "てきめるんだよ。"
	cont "パートナーは大事だ"
	cont "からね。"
	para "パートナーは"
	line "大事だ。"
	done

ChoseStarterText:
	text "ウツギ「ぼくもと"
	line "てもいい<POKEMON>"
	cont "だと思うよ！"
	done

ReceivedStarterText:
	text "<PLAYER>は@"
	text_ram wStringBuffer3
	text "をもら<KOUGEKI>！"
	done

ElmDirectionsText1:
	text "<POKEMON>じいさんは"
	line "となりのヨシノの"
	cont "すこしさきにすんで"
	cont "いるよ。"
	para "ほぼまっすぐだか"
	line "らすぐわかるよ。"
	para "ねんのため"
	line "電話番号を教えてお"
	cont "くよ。なにかあ<KOUGEKI>"
	cont "ら電話してね！"
	done

ElmDirectionsText2:
	text "<POKEMON>がつか"
	line "れたらこのマシンで"
	cont "回復してね。いつで"
	cont "も使<TM>いいよ。"
	para "いつでも"
	line "使<TM>いいよ。"
	done

ElmDirectionsText3:
	text "<PLAY_G>たの"
	line "んだよ！"
	done

GotElmsNumberText:
	text "<PLAYER>はウツギ"
	line "博士の電話番号をと"
	cont "うろくした！"
	done

ElmDescribesMrPokemonText:
	text "<POKEMON>じいさんは"
	line "へんなものばか"
	cont "り見つけてくるが"
	cont "めずらしいだけで"
	cont "あまりやくには"
	cont "たたないんだ<……>"
	para "みつけてくるが"
	line "めずらしいだけで"
	cont "あまりやくには"
	done

ElmPokeBallText:
	text "ウツギ博士がつか"
	line "まえた<POKEMON>だ。"
	done

ElmsLabHealingMachineText1:
	text "なにに使うのかな？"
	done

ElmsLabHealingMachineText2:
	text "<POKEMON>を回復する"
	line "かい？"
	done

ElmAfterTheftText1:
	text "ウツギ「<PLAY_G>"
	line "大変だ<……>"
	cont "あっそうだ！"
	cont "じいさんの発見は"
	cont "なんだ<KOUGEKI>んだい？"
	para "たいへんなんだ<……>"
	line "あっ、そうだ！"
	cont "じいさんの発見は"
	done

ElmAfterTheftText2:
	text "<PLAYER>はタマゴ"
	line "をウツギ博士に"
	cont "私た。"
	done

ElmAfterTheftText3:
	text "ウツギ「これ"
	line "は<……>？"
	done

ElmAfterTheftText4:
	text "でも<……><POKEMON>の"
	line "タマゴか？そうだと"
	cont "すればこれはすごい"
	cont "だい発見だぞ！"
	para "<POKEMON>のタマゴ"
	line "か？そうだとすれば"
	cont "これはすごい"
	done

ElmAfterTheftText5:
	text "ウツギ「なにっ！？"
	line "オーキド博士がずか"
	cont "んをパワーアップ"
	cont "した<TM>？"
	para "すすごいなあ！"
	line "さすが人をみるめが"
	cont "あるね。さすが"
	cont "チャンピオンだ！"
	para "<POKEMON>ともなか"
	line "よさそうだね。"
	cont "ジョウトのジムに"
	cont "もちょうせんしない"
	cont "かい？"
	para "近くのジムは"
	line "キキョウシティ"
	cont "だよ。"
	para "があるね。"
	para "さすがチャンピオン"
	line "だ"
	cont "<POKEMON>とも"
	para "なかよさそうだね。"
	line "ジョウトのジムにも"
	para "ちょうせんしないか"
	line "い"
	cont "ちかくのジムは"
	done

ElmAfterTheftText6:
	text "<……><PLAY_G>。"
	line "ジョウトの道のりも"
	cont "ながくなるだろう。"
	para "しっかり準備してい"
	line "くんだよ。"
	para "しっかり準備して"
	line "いくんだよ。"
	done

ElmStudyingEggText:
	text "ウツギ「あきらめ"
	line "るなよ！タマゴの"
	cont "ことがわか<KOUGEKI>らで"
	cont "んわするからね。"
	done

ElmAideHasEggText:
	text "ウツギ「<PLAY_G>？"
	line "じょしゅには"
	cont "あえたかい？"
	para "タマゴを持<TM>"
	line "キキョウの"
	cont "<POKEMON>センターに"
	cont "いるはずだが。す"
	cont "れちが<KOUGEKI>のかな。"
	cont "い<TM>みてくれ。"
	para "すれちが<KOUGEKI>のか"
	line "な。い<TM>みてく"
	cont "れ。ウツギ「やあ、"
	cont "タマゴ"
	done

ElmWaitingEggHatchText:
	text "ウツギ「やあタマゴ"
	line "になにかへんかは"
	cont "あるかい？"
	done

ElmThoughtEggHatchedText:
	text "<PLAY_G>？"
	line "タマゴがもうか"
	cont "え<KOUGEKI>と思<TM>"
	cont "たよ。<POKEMON>は"
	cont "どこだい？"
	para "<POKEMON>はどこ"
	line "だい？"
	done

ShowElmTogepiText1:
	text "ウツギ「<PLAY_G>"
	line "元気そうだね！"
	done

ShowElmTogepiText2:
	text "なに？その"
	line "<POKEMON>！？"
	done

ShowElmTogepiText3:
	text "タマゴがかえ<KOUGEKI>の"
	line "か！<POKEMON>は"
	cont "タマゴからうまれる"
	cont "んだ<……>"
	para "いや全部じゃないか"
	line "もしれない。まだ"
	cont "まだ研究することが"
	cont "あるなあ。"
	para "まだまだ研究するこ"
	line "とがあるなあ。"
	done

ElmGiveEverstoneText1:
	text "ありがとう"
	line "<PLAY_G>！きみの"
	cont "おかげで<POKEMON>の"
	cont "なぞがすこしと"
	cont "けたよ！"
	para "これをおれいに"
	line "うけと<TM>くれ。"
	done

ElmGiveEverstoneText2:
	text "かわらずのいしだ。"
	para "<POKEMON>はレベルが"
	line "あがるとしんか"
	cont "するものもいる。"
	para "かわらずのいしを"
	line "もたせるとしんか"
	cont "しないんだ。"
	para "進化させたくない"
	line "<POKEMON>にもたせて"
	cont "あげるといいよ。"
	done

ElmText_CallYou:
	text "ウツギ「<PLAY_G>"
	line "なにかあ<KOUGEKI>ら"
	cont "電話するからね。"
	done

AideText_AfterTheft:
	text "<……>はあ<……>ぬす"
	line "まれた<POKEMON><……>"
	cont "いまどうし<WATASHI>ん"
	cont "だろう。"
	para "悪い人にそだてられ"
	line "ると悪くな<TM>しま"
	cont "うんだ。"
	para "んだろう。"
	line "悪いひとにそだて"
	done

ElmGiveMasterBallText1:
	text "ウツギ"
	line "「<PLAY_G>！"
	cont "おかげで研究が"
	cont "どんどんすすむよ！"
	para "これをおれいに"
	line "うけと<TM>くれ。"
	done

ElmGiveMasterBallText2:
	text "マスターボールは"
	line "最高のボールだ！"
	cont "どんな<POKEMON>もか"
	cont "ならずつかまるぞ。"
	para "みとめられた"
	line "研究者しかも"
	cont "てないんだ。ぼく"
	cont "よりきみのほうが"
	cont "うまくつかえるだろ"
	cont "う<PLAY_G>！"
	para "かならずつかまる"
	line "ぞ。みとめられた"
	cont "研究しゃしか"
	para "もてないんだ。"
	line "ぼくよりきみのほう"
	cont "が"
	cont "<PLAY_G>！"
	done

ElmGiveTicketText1:
	text "ウツギ"
	line "「<PLAY_G>！"
	cont "きてくれたか！"
	para "電話したのは私た"
	line "いものがあ<KOUGEKI>か"
	cont "らなんだ。"
	para "ほら！船のチケット"
	line "だ。これでカントー"
	cont "へかえれるよ。"
	para "ふねのチケットだ。"
	line "これでカントーへ"
	done

ElmGiveTicketText2:
	text "船はアサギ体。"
	line "まあきみならもう"
	cont "知<TM>るだろうけど"
	cont "<PLAY_G>。"
	para "<POKEMON>といろい"
	line "ろたびしてきたか"
	cont "らな。カントーの"
	cont "オーキド博士に"
	cont "よろしくな！"
	para "もうし<TM>る"
	line "だろうけど、"
	cont "<POKEMON>といろいろ"
	para "たびしてきた"
	line "からな。"
	done

ElmsLabMonEggText: ; unreferenced
	text "ウツギ博士が"
	line "研究し<WATASHI>"
	cont "タマゴだ。"
	done

AideText_GiveYouPotion:
	text "<PLAY_G>！これを"
	line "持<TM>い<TM>くれ。"
	done

AideText_AlwaysBusy:
	text "二人きりだからいつ"
	line "もいそがしいよ。"
	done

AideText_TheftTestimony:
	text "外で大きな音が"
	line "下<……>みにい<KOUGEKI>ら"
	cont "だれかが<POKEMON>を"
	cont "ぬすんでいたんだ。"
	para "そんなひどいことを"
	line "するひとがいるなん"
	cont "て<……>はあ<……>"
	para "ぬすまれた"
	line "<POKEMON><……>"
	cont "いまどうし<WATASHI>ん"
	cont "だろう。"
	para "悪い人にそだてられ"
	line "ると悪くな<TM>しま"
	cont "うんだ。"
	para "ぬすまれた"
	line "<POKEMON><……>"
	para "いまどうし<WATASHI>"
	line "んだろう。"
	done

AideText_GiveYouBalls:
	text "<PLAY_G>！"
	line "ジョウトのずかんを"
	cont "あつめるときこれを"
	cont "使<TM>くれ！"
	para "悪いひとにそだてら"
	line "れるとわるくなる。"
	done

AideText_ExplainBalls:
	text "ずかんをうめるに"
	line "は<POKEMON>をつか"
	cont "まえないとな！"
	para "野生の<POKEMON>に"
	line "ボールをなげればつ"
	cont "かまるぞ。"
	done

ElmsLabOfficerText1:
	text "<POKEMON>がぬすまれ"
	line "たときいた<……>いま"
	cont "ウツギ博士からじ"
	cont "じょうをきいたよ。"
	para "はんにんはあか"
	line "い長いかみの"
	cont "少年だ<TM><……>"
	para "なに？そんな"
	line "<TRAINER>と"
	cont "戦<KOUGEKI>のか？名前を"
	cont "知<TM>るかい？"
	para "ながいかみの"
	para "しょうねんだ<TM>…"
	line "…"
	cont "なに？"
	para "そんな<TRAINER>と"
	line "たたか<KOUGEKI>のか？"
	done

ElmsLabOfficerText2:
	text "<……><RIVAL>か？"
	line "よし覚えた！"
	cont "<RIVAL>だな。"
	cont "協力かんしゃす"
	cont "るよ！"
	para "し<TM>るかい？"
	line "<……>シルバーか？"
	para "よし、覚えた！"
	done

ElmsLabWindowText1:
	text "まどが開い<WATASHI>。"
	line "気持ちのいい風が"
	cont "入<TM>くる。"
	done

ElmsLabWindowText2:
	text "ここからしのびこん"
	line "だのか！"
	done

ElmsLabTravelTip1Text:
	text "<PLAYER>はほんを"
	line "ひらいた。"
	para "たびのコツ1："
	line "スタートでメニュー"
	cont "がひらく。"
	para "ひらいた。"
	line "たびのコツ1:"
	done

ElmsLabTravelTip2Text:
	text "<PLAYER>はほんを"
	line "ひらいた。"
	para "たびのコツ2："
	line "レポートで記録をの"
	cont "こそう！"
	para "ひらいた。"
	line "たびのコツ2:"
	done

ElmsLabTravelTip3Text:
	text "<PLAYER>はほんを"
	line "ひらいた。"
	para "たびのコツ3："
	line "バッグでセレクトを"
	cont "おすと道具をいれか"
	cont "えられる。"
	para "ひらいた。"
	line "たびのコツ3:"
	cont "バッグでセレクト"
	done

ElmsLabTravelTip4Text:
	text "<PLAYER>はほんを"
	line "ひらいた。"
	para "たびのコツ4："
	line "ワザをみるときA"
	cont "ボタンでならびか"
	cont "えられる。"
	para "ひらいた。"
	line "たびのコツ4:"
	cont "ワザを見るとき"
	done

ElmsLabTrashcanText:
	text "ウツギ博士のおか"
	line "しのごみだ<……>"
	done

ElmsLabPCText:
	text "<POKEMON>の進化につ"
	line "いて<……><……>とがめ"
	cont "んにかいてある<……>"
	para "<……>と画面に"
	line "かいてある<……>"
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
