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
	text "ヒビキ「ウツギはかせ "
	line "きたよ！"
	para "おっ！きみが"
	line "カントーからきた"
	cont "<PLAY_G>かな？"
	para "ぼくはヒビキ。"
	line "さいしょのポケモンを"
	cont "もらいにきたんだ！"
	done

ElmWelcomeEthanText:
	text "ウツギ「おお！ヒビキ"
	line "いいところにきたな！"
	para "テーブルにあと２ひき"
	line "いるから"
	cont "すきなのをえらべ！"
	done

EthanPicksCyndaquilText:
	text "ヒビキ「じゃあぼくは"
	line "ほのおタイプの"
	cont "ヒノアラシにするよ！"
	done

EthanPicksTotodileText:
	text "ヒビキ「じゃあぼくは"
	line "みずタイプの"
	cont "ワニノコにするよ！"
	done

EthanPicksChikoritaText:
	text "ヒビキ「じゃあぼくは"
	line "くさタイプの"
	cont "チコリータにするよ！"
	done

EthanChallengeText:
	text "ヒビキ「<PLAY_G> "
	line "さっそくポケモンを"
	cont "しょうぶしようよ！"
	para "カントーチャンピオン"
	line "のちから みたいんだ！"
	done

EthanLabWinText:
	text "ヒビキ「わあ！さすが"
	line "カントーチャンピオン"
	cont "やっぱりつよいなあ！"
	done

EthanLabLossText:
	text "ヒビキ「やったー！"
	line "はじめてのしょうぶ"
	cont "かったぞ！"
	done

EthanAfterBattleText:
	text "ヒビキ「きみとの"
	line "しょうぶはあついね！"
	para "ぼくもこのこを"
	line "つれてジョウトのジム"
	cont "にちょうせんするよ！"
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
	text "ウツギ「<PLAY_G>！"
	line "まってたよ！"
	para "オーキドはかせから"
	line "きみのことは"
	cont "きいてるよ。"
	cont "カントーチャンピオン"
	para "とはすごいな！"
	line "じつはきみに"
	para "たのみがあるんだ。"
	line "あたらしいポケモンの"
	cont "けんきゅうをしてて"
	cont "てつだって"
	para "もらえないかな？"
	para "じつは……"
	line "がっかいではっぴょうする"
	cont "ろんぶんを"
	para "かいているんだ。"
	line "でもまだ"
	cont "わからないことが"
	para "たくさんあってね。"
	para "そこで！"
	line "さいきんぼくがつかまえた"
	cont "ポケモンを"
	done

ElmText_PokegearFromOak:
	text "そだててほしいんだ。"
	line "そうだ オーキドはかせ"
	cont "からこれをわたすよう"
	para "たのまれていたよ。"
	line "ジョウトのたびで"
	done

ElmText_PokegearPhone:
	text "きっとやくだつよ！"
	line "ポケギアは"
	para "でんわにもなるんだ。"
	line "ポケギアをひらいて"
	cont "でんわのアイコンを"
	done

ElmText_Accepted:
	text "えらべばいいよ。"
	para "ありがとう<PLAY_G>！"
	line "ほんとうに"
	done

ElmText_Refused:
	text "たすかるよ！"
	line "でも……"
	cont "おねがいだ "
	done

ElmText_ResearchAmbitions:
	text "きみのちからがひつようなんだ"
	line "はっぴょうできれば"
	cont "きっとポケモンの"
	cont "なぞがもっと"
	para "わかるようになる。"
	done

ElmText_GotAnEmail:
	text "たのしみにしててね！"
	line "おっ！"
	para "<……><……><……>"
	line "メールがきたぞ！"
	para "ふむ……ふむふむ……"
	done

ElmText_MissionFromMrPokemon:
	text "よし……"
	para "ねえ きいてくれ。"
	line "しりあいにポケモン"
	para "じいさんがいるんだ。"
	line "よくへんものを"
	cont "みつけては"
	para "おおさわぎするんだが"
	line "さっきメールがきて"
	cont "こんどはほんもの"
	para "だっていうんだ。"
	line "きになるんだけど"
	cont "いまけんきゅうで"
	para "いそがしくて……"
	para "そうだ！"
	para "<PLAY_G> "
	line "いいことおもいついた"
	cont "かわりにいってきて"
	done

ElmText_ChooseAPokemon:
	text "くれないかな？"
	line "そこのボールから"
	cont "１ぴきえらんで"
	para "そだててほしいんだ。"
	line "<PLAY_G>がそのこの"
	cont "さいしょのパートナー"
	para "になるんだぞ！"
	done

ElmText_LetYourMonBattleIt:
	text "さあ えらんで！"
	line "やせいのポケモンが"
	cont "でたらそのポケモンで"
	cont "たたかえばいいよ！"
	done

LabWhereGoingText:
	text "ウツギ「ちょっと！"
	line "どこにいくんだい？"
	done

TakeCyndaquilText:
	text "ウツギ「ほのおタイプ"
	line "のヒノアラシに"
	cont "するんだね？"
	done

TakeTotodileText:
	text "ウツギ「みずタイプの"
	line "ワニノコに"
	cont "するんだね？"
	done

TakeChikoritaText:
	text "ウツギ「くさタイプの"
	line "チコリータに"
	cont "するんだね？"
	done

DidntChooseStarterText:
	text "ウツギ「よくかんがえ"
	line "てきめるんだよ。"
	para "パートナーはだいじだ。"
	done

ChoseStarterText:
	text "ウツギ「ぼくもとても"
	line "いいポケモンだと"
	done

ReceivedStarterText:
	text "おもうよ！"
	line "@"
	text_ram wStringBuffer3
	text "！"
	done

ElmDirectionsText1:
	text "<PLAYER>はもらった！"
	line "ポケモンじいさんは"
	cont "となりのヨシノの"
	cont "すこしさきに"
	para "すんでいるよ。"
	line "ほぼまっすぐだから"
	cont "すぐわかるよ。"
	para "ねんのため"
	line "でんわばんごうを"
	cont "おしえておくよ。"
	cont "なにかあったら"
	cont "でんわしてね！"
	done

ElmDirectionsText2:
	text "ポケモンがつかれたら"
	line "このマシンで"
	cont "かいふくしてね。"
	para "いつでも"
	line "つかっていいよ。"
	done

ElmDirectionsText3:
	text "<PLAY_G> "
	line "たのんだよ！"
	done

GotElmsNumberText:
	text "<PLAYER>は"
	line "ウツギはかせのでんわ"
	cont "ばんごうをとうろく。"
	done

ElmDescribesMrPokemonText:
	text "ポケモンじいさんは"
	line "へんなものばかり"
	cont "。"
	para "みつけてくるが"
	line "めずらしいだけで"
	cont "あまりやくには"
	done

ElmPokeBallText:
	text "たたないんだ……"
	line "ウツギはかせがつかまえ"
	done

ElmsLabHealingMachineText1:
	text "たポケモンだ。"
	done

ElmsLabHealingMachineText2:
	text "なんにつかうのかな？"
	line "ポケモンを"
	done

ElmAfterTheftText1:
	text "かいふくするかい？"
	line "ウツギ「<PLAY_G> "
	para "たいへんなんだ……"
	line "あっ そうだ！"
	cont "じいさんのはっけんは"
	done

ElmAfterTheftText2:
	text "なんだったんだい？"
	line "<PLAYER>はタマゴを"
	done

ElmAfterTheftText3:
	text "ウツギはかせにわたした"
	done

ElmAfterTheftText4:
	text "ウツギ「これは？"
	line "でも……"
	para "ポケモンのタマゴか？"
	line "そうだとすれば"
	cont "これはすごい"
	done

ElmAfterTheftText5:
	text "だいはっけんだぞ！"
	para "ウツギ「なにっ？！"
	line "オーキドはかせが"
	cont "ずかんを"
	para "<PLAY_G> "
	line "パワーアップしたって"
	cont "ほんとうかい？"
	para "す すごいなあ！"
	line "さすがひとをみるめ"
	para "があるね。"
	para "さすがチャンピオンだ"
	line "ポケモンとも"
	para "なかよさそうだね。"
	line "ジョウトのジムにも"
	para "ちょうせんしないかい"
	line "ちかくのジムは"
	done

ElmAfterTheftText6:
	text "……<PLAY_G>。"
	para "キキョウシティだよ。"
	line "ジョウトのみちのりも"
	cont "ながくなるだろう。"
	para "しっかりじゅんびして"
	line "いくんだよ。"
	done

ElmStudyingEggText:
	text "ウツギ「あきらめるな"
	line "タマゴのことが"
	cont "わかったらでんわする"
	done

ElmAideHasEggText:
	text "ウツギ「<PLAY_G>？"
	line "じょしゅには"
	cont "あえたかい？"
	para "タマゴをもって"
	line "キキョウの"
	cont "ポケモンセンターに"
	cont "いるはずなんだが。"
	para "すれちがったのかな。"
	line "いってみてくれ。"
	cont "ウツギ「やあ タマゴ"
	done

ElmWaitingEggHatchText:
	text "になにかへんかは？"
	line "タマゴがもう"
	done

ElmThoughtEggHatchedText:
	text "<PLAY_G>？"
	line "かえったと"
	cont "おもってたよ。"
	para "ポケモンはどこだい？"
	done

ShowElmTogepiText1:
	text "ウツギ「<PLAY_G> "
	line "げんきそうだね！"
	done

ShowElmTogepiText2:
	text "なに？"
	line "そのポケモン？！"
	done

ShowElmTogepiText3:
	text "タマゴがかえったのか"
	line "ポケモンはタマゴから"
	cont "うまれるんだ……"
	para "いや ぜんぶじゃ"
	line "ないかもしれない。"
	para "まだまだけんきゅう"
	line "することがあるなあ。"
	done

ElmGiveEverstoneText1:
	text "ありがとう<PLAY_G>！"
	line "きみのおかげで"
	cont "ポケモンのなぞが"
	cont "すこしとけたよ！"
	para "これをおれいに"
	line "うけとってくれ。"
	done

ElmGiveEverstoneText2:
	text "かわらずのいしだ。"
	para "ポケモンはレベルが"
	line "あがるとしんかする"
	cont "ものもいる。"
	para "かわらずのいしを"
	line "もたせると"
	para "しんかしないんだ。"
	line "しんかさせたくない"
	cont "ポケモンにもたせて"
	done

ElmText_CallYou:
	text "あげるといいよ。"
	line "ウツギ「<PLAY_G> "
	cont "なにかあったら"
	done

AideText_AfterTheft:
	text "でんわするからね。"
	line "……はあ……"
	cont "ぬすまれた"
	para "ポケモン……"
	line "いまどうしている"
	para "んだろう。"
	line "わるいひとにそだて"
	done

ElmGiveMasterBallText1:
	text "られるとわるくなる。"
	line "！"
	cont "ウツギ「<PLAY_G> "
	cont "おかげでけんきゅうが"
	para "どんどんすすむよ！"
	line "これをおれいに"
	done

ElmGiveMasterBallText2:
	text "うけとってくれ。"
	line "マスターボールは"
	para "さいこうのボールだ！"
	line "きゅうきょくのボール"
	cont "どんなポケモンも"
	para "かならずつかまるぞ。"
	line "みとめられた"
	cont "けんきゅうしゃしか"
	para "もてないんだ。"
	line "ぼくよりきみのほうが"
	cont "<PLAY_G>！"
	done

ElmGiveTicketText1:
	text "うまくつかえるだろう"
	line "ウツギ「<PLAY_G>！"
	para "きてくれたか！"
	line "でんわしたのは"
	cont "わたしたいものが"
	para "あったからなんだ。"
	line "ほら！"
	para "ふねのチケットだ。"
	line "これでカントーへ"
	done

ElmGiveTicketText2:
	text "かえれるよ。"
	para "ふねはアサギからだ。"
	line "まあきみなら"
	cont "<PLAY_G>。"
	para "もうしってる"
	line "だろうけど "
	cont "ポケモンといろいろ"
	para "たびしてきた"
	line "からな。"
	done

ElmsLabMonEggText: ; unreferenced
	text "カントーのオーキド"
	line "はかせによろしくな！"
	cont "ウツギはかせが"
	done

AideText_GiveYouPotion:
	text "<PLAY_G> "
	line "けんきゅうしている"
	cont "タマゴだ。"
	done

AideText_AlwaysBusy:
	text "これをもって"
	line "いってくれ。"
	done

AideText_TheftTestimony:
	text "ふたりきりだから"
	line "いつもいそがしいよ。"
	para "そとでおおきなおとが"
	line "したんだ……"
	cont "みにいったら"
	para "だれかがポケモンを"
	line "ぬすんでいたんだ。"
	para "そんなひどいことを"
	line "するひとがいるなんて"
	cont "……はあ……"
	para "ぬすまれた"
	line "ポケモン……"
	para "いまどうしている"
	line "んだろう。"
	done

AideText_GiveYouBalls:
	text "<PLAY_G>！"
	para "わるいひとにそだて"
	line "られるとわるくなる。"
	done

AideText_ExplainBalls:
	text "ジョウトのずかんを"
	line "あつめるときつかえ！"
	para "ずかんをうめるには"
	line "ポケモンをつかまえろ"
	cont "やせいのポケモンに"
	done

ElmsLabOfficerText1:
	text "ボールをなげれば"
	line "つかまるぞ。"
	para "ポケモンがぬすまれた"
	line "ときいたんだ……"
	para "いまウツギはかせから"
	line "じじょうをきいたよ。"
	cont "はんにんはあかい"
	para "ながいかみの"
	para "しょうねんだって……"
	line "なに？"
	para "そんなトレーナーと"
	line "たたかったのか？"
	done

ElmsLabOfficerText2:
	text "なまえを"
	para "しってるかい？"
	line "……シルバーか？"
	para "よし おぼえた！"
	done

ElmsLabWindowText1:
	text "シルバーだな。"
	para "きょうりょくかんしゃだ！"
	line "まどがあいている。"
	done

ElmsLabWindowText2:
	text "きもちのいいかぜが"
	line "はいってくる。"
	done

ElmsLabTravelTip1Text:
	text "ここから"
	line "しのびこんだのか！"
	para "<PLAYER>はほんを"
	para "ひらいた。"
	line "たびのコツ１："
	done

ElmsLabTravelTip2Text:
	text "スタートボタンで"
	line "メニューがひらく。"
	para "<PLAYER>はほんを"
	para "ひらいた。"
	line "たびのコツ２："
	done

ElmsLabTravelTip3Text:
	text "レポートで"
	line "きろくのこそう！"
	para "<PLAYER>はほんを"
	para "ひらいた。"
	line "たびのコツ３："
	cont "バッグでセレクト"
	done

ElmsLabTravelTip4Text:
	text "おすとどうぐを"
	line "いれかえられる。"
	para "<PLAYER>はほんを"
	para "ひらいた。"
	line "たびのコツ４："
	cont "ワザをみるとき"
	done

ElmsLabTrashcanText:
	text "エーボタンで"
	line "ならびかえられる。"
	done

ElmsLabPCText:
	text "ウツギはかせの"
	line "おかしのごみだ……"
	para "……とがめんに"
	line "かいてある……"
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
