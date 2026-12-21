DEF __trainer_class__ = 0

MACRO trainerclass
	DEF \1 EQU __trainer_class__
	DEF __trainer_class__ += 1
	const_def 1
ENDM

; trainer class ids
; `trainerclass` indexes are for:
; - TrainerClassNames (see data/trainers/class_names.asm)
; - TrainerClassAttributes (see data/trainers/attributes.asm)
; - TrainerClassDVs (see data/trainers/dvs.asm)
; - TrainerGroups (see data/trainers/party_pointers.asm)
; - TrainerEncounterMusic (see data/trainers/encounter_music.asm)
; - TrainerPicPointers (see data/trainers/pic_pointers.asm)
; - TrainerPalettes (see data/trainers/palettes.asm)
; - BTTrainerClassSprites (see data/trainers/sprites.asm)
; - BTTrainerClassGenders (see data/trainers/genders.asm)
; trainer constants are Trainers indexes, for the sub-tables of TrainerGroups (see data/trainers/parties.asm)
DEF CHRIS EQU __trainer_class__
	trainerclass TRAINER_NONE ; 0
	const PHONECONTACT_MOM
	const PHONECONTACT_BIKESHOP
	const PHONECONTACT_BILL
	const PHONECONTACT_ELM
	const PHONECONTACT_BUENA
DEF NUM_NONTRAINER_PHONECONTACTS EQU const_value - 1

DEF KRIS EQU __trainer_class__
	trainerclass FALKNER ; 1
	const FALKNER1

	trainerclass WHITNEY ; 2
	const WHITNEY1

	trainerclass BUGSY ; 3
	const BUGSY1

	trainerclass MORTY ; 4
	const MORTY1

	trainerclass PRYCE ; 5
	const PRYCE1

	trainerclass JASMINE ; 6
	const JASMINE1

	trainerclass CHUCK ; 7
	const CHUCK1

	trainerclass CLAIR ; 8
	const CLAIR1

	trainerclass RIVAL1 ; 9
	const RIVAL1_1_CHIKORITA
	const RIVAL1_1_CYNDAQUIL
	const RIVAL1_1_TOTODILE
	const RIVAL1_2_CHIKORITA
	const RIVAL1_2_CYNDAQUIL
	const RIVAL1_2_TOTODILE
	const RIVAL1_3_CHIKORITA
	const RIVAL1_3_CYNDAQUIL
	const RIVAL1_3_TOTODILE
	const RIVAL1_4_CHIKORITA
	const RIVAL1_4_CYNDAQUIL
	const RIVAL1_4_TOTODILE
	const RIVAL1_5_CHIKORITA
	const RIVAL1_5_CYNDAQUIL
	const RIVAL1_5_TOTODILE
DEF NUM_CRYSTAL_RIVAL1 EQU const_value - 1 ; Kanto TW: Crystal's own rival fights (the rest are round 1)
	const RIVAL1_EEVEE ; Kanto: Oak's Lab rival battle
	; era1-gen begin
	const RIVAL1_ROUTE22_G1
	const RIVAL1_CERULEAN_G1
	const RIVAL1_SS_ANNE_G1
	const RIVAL1_TOWER_G1
	const RIVAL1_SILPH_G1
	const RIVAL1_TOWER_G1F
	const RIVAL1_TOWER_G1V
	const RIVAL1_SILPH_G1F
	const RIVAL1_SILPH_G1V
	const RIVAL1_ROUTE22B_G1J
	const RIVAL1_ROUTE22B_G1F
	const RIVAL1_ROUTE22B_G1V
	const RIVAL1_CHAMPION_G1J
	const RIVAL1_CHAMPION_G1F
	const RIVAL1_CHAMPION_G1V
	; era1-gen end

	trainerclass POKEMON_PROF ; a
	const OAK1

	trainerclass WILL ; b
	const WILL1
	; era1-gen begin
	const LANCE_G1
	; era1-gen end

	trainerclass CAL ; c
	const CAL1 ; unused (Ethan Totodile)
	const CAL2
	const CAL3
	const ETHAN_CHIKORITA
	const ETHAN_CYNDAQUIL
	const ETHAN_1_TOTODILE
	const ETHAN_1_CHIKORITA
	const ETHAN_1_CYNDAQUIL
	const ETHAN_2_TOTODILE
	const ETHAN_2_CHIKORITA
	const ETHAN_2_CYNDAQUIL
	const ETHAN_3_TOTODILE
	const ETHAN_3_CHIKORITA
	const ETHAN_3_CYNDAQUIL
	const ETHAN_4_TOTODILE
	const ETHAN_4_CHIKORITA
	const ETHAN_4_CYNDAQUIL
	const ETHAN_5_TOTODILE
	const ETHAN_5_CHIKORITA
	const ETHAN_5_CYNDAQUIL
	const ETHAN_6_TOTODILE
	const ETHAN_6_CHIKORITA
	const ETHAN_6_CYNDAQUIL
	const ETHAN_7_TOTODILE
	const ETHAN_7_CHIKORITA
	const ETHAN_7_CYNDAQUIL

	trainerclass BRUNO ; d
	const BRUNO1
	; era1-gen begin
	const BRUNO_G1
	; era1-gen end

	trainerclass KAREN ; e
	const KAREN1
	; era1-gen begin
	const LORELEI_G1
	const AGATHA_G1
	; era1-gen end

	trainerclass KOGA ; f
	const KOGA1
	const KOGA_REMATCH1
	const KOGA_REMATCH2
	const KOGA_REMATCH3
	const KOGA_REMATCH4
	const KOGA_REMATCH5
	const KOGA_REMATCH6
	const KOGA_REMATCH7
	const KOGA_REMATCH8
	; era1-gen begin
	const KOGA_GEN1
	; era1-gen end

	trainerclass CHAMPION ; 10
	const LANCE

	trainerclass BROCK ; 11
	const BROCK1
	const BROCK_GEN1
	const BROCK_REMATCH1
	const BROCK_REMATCH2
	const BROCK_REMATCH3
	const BROCK_REMATCH4
	const BROCK_REMATCH5
	const BROCK_REMATCH6
	const BROCK_REMATCH7
	const BROCK_REMATCH8

	trainerclass MISTY ; 12
	const MISTY1
	const MISTY_GEN1
	const MISTY_REMATCH1
	const MISTY_REMATCH2
	const MISTY_REMATCH3
	const MISTY_REMATCH4
	const MISTY_REMATCH5
	const MISTY_REMATCH6
	const MISTY_REMATCH7
	const MISTY_REMATCH8

	trainerclass LT_SURGE ; 13
	const LT_SURGE1
	const LT_SURGE_GEN1
	const LT_SURGE_REMATCH1
	const LT_SURGE_REMATCH2
	const LT_SURGE_REMATCH3
	const LT_SURGE_REMATCH4
	const LT_SURGE_REMATCH5
	const LT_SURGE_REMATCH6
	const LT_SURGE_REMATCH7
	const LT_SURGE_REMATCH8

	trainerclass SCIENTIST ; 14
	const ROSS
	const MITCH
	const JED
	const MARC
	const RICH
	; era1-gen begin
	const SCIENTIST_SILPH2_G1A
	const SCIENTIST_SILPH2_G1B
	const SCIENTIST_SILPH3_G1B
	const SCIENTIST_SILPH4_G1B
	const SCIENTIST_SILPH5_G1B
	const SCIENTIST_SILPH6_G1B
	const SCIENTIST_SILPH7_G1B
	const SCIENTIST_SILPH8_G1B
	const SCIENTIST_SILPH9_G1B
	const SCIENTIST_SILPH10_G1B
	const SCIENTIST_MAN1F_G1A
	const SCIENTIST_MAN3F_G1B
	const SCIENTIST_MANB1F_G1B
	; era1-gen end

	trainerclass ERIKA ; 15
	const ERIKA1
	const ERIKA_GEN1
	const ERIKA_REMATCH1
	const ERIKA_REMATCH2
	const ERIKA_REMATCH3
	const ERIKA_REMATCH4
	const ERIKA_REMATCH5
	const ERIKA_REMATCH6
	const ERIKA_REMATCH7
	const ERIKA_REMATCH8

	trainerclass YOUNGSTER ; 16
	const JOEY1
	const MIKEY
	const ALBERT
	const GORDON
	const SAMUEL
	const IAN
	const JOEY2
	const JOEY3
	const WARREN
	const JIMMY
	const OWEN
	const JASON
	const JOEY4
	const JOEY5
	const YOUNGSTER_R3A ; Kanto round 1: Route 3 (Pokemon Yellow parties)
	const YOUNGSTER_R3B
	; era1-gen begin
	const YOUNGSTER_MTMOON
	const YOUNGSTER_R24_G1
	const YOUNGSTER_R25_G1A
	const YOUNGSTER_R25_G1B
	const YOUNGSTER_R25_G1C
	const YOUNGSTER_SS_ANNE_G1
	const YOUNGSTER_R9_G1
	const YOUNGSTER_R11_G1C
	const YOUNGSTER_R11_G1E
	const YOUNGSTER_R11_G1H
	const YOUNGSTER_R11_G1J
	; era1-gen end

	trainerclass SCHOOLBOY ; 17
	const JACK1
	const KIPP
	const ALAN1
	const JOHNNY
	const DANNY
	const TOMMY
	const DUDLEY
	const JOE
	const BILLY
	const CHAD1
	const NATE
	const RICKY
	const JACK2
	const JACK3
	const ALAN2
	const ALAN3
	const CHAD2
	const CHAD3
	const JACK4
	const JACK5
	const ALAN4
	const ALAN5
	const CHAD4
	const CHAD5

	trainerclass BIRD_KEEPER ; 18
	const ROD
	const ABE
	const BRYAN
	const THEO
	const TOBY
	const DENIS
	const VANCE1
	const HANK
	const ROY
	const BORIS
	const BOB
	const JOSE1
	const PETER
	const JOSE2
	const PERRY
	const BRET
	const JOSE3
	const VANCE2
	const VANCE3
	; era1-gen begin
	const BIRD_KEEPER_R13_G1A
	const BIRD_KEEPER_R13_G1F
	const BIRD_KEEPER_R13_G1J
	const BIRD_KEEPER_R14_G1A
	const BIRD_KEEPER_R14_G1B
	const BIRD_KEEPER_R14_G1C
	const BIRD_KEEPER_R14_G1D
	const BIRD_KEEPER_R14_G1E
	const BIRD_KEEPER_R14_G1F
	const BIRD_KEEPER_R15_G1C
	const BIRD_KEEPER_R15_G1D
	const BIRD_KEEPER_ROUTE20_G1G
	const BIRD_KEEPER_R18_G1A
	const BIRD_KEEPER_R18_G1B
	const BIRD_KEEPER_R18_G1C
	; era1-gen end

	trainerclass LASS ; 19
	const CARRIE
	const BRIDGET
	const ALICE
	const KRISE
	const CONNIE1
	const LINDA
	const LAURA
	const SHANNON
	const MICHELLE
	const DANA1
	const ELLEN
	const CONNIE2 ; unused
	const CONNIE3 ; unused
	const DANA2
	const DANA3
	const DANA4
	const DANA5
	const LASS_VF
	const LASS_R3A ; Kanto round 1: Route 3 / Route 4 (Pokemon Yellow parties)
	const LASS_R3B
	const LASS_R3C
	const LASS_R4
	; era1-gen begin
	const LASS_MTMOON1
	const LASS_MTMOON2
	const LASS_R24_G1A
	const LASS_R24_G1B
	const LASS_R25_G1A
	const LASS_R25_G1B
	const LASS_SS_ANNE_G1A
	const LASS_SS_ANNE_G1B
	const LASS_R8_G1A
	const LASS_R8_G1B
	const LASS_R8_G1C
	const LASS_R8_G1D
	const LASS_CELADON_GYM_G1A
	const LASS_CELADON_GYM_G1B
	; era1-gen end

	trainerclass JANINE ; 1a
	const JANINE1

	trainerclass COOLTRAINERM ; 1b
	const NICK
	const AARON
	const PAUL
	const CODY
	const MIKE
	const GAVEN1
	const GAVEN2
	const RYAN
	const JAKE
	const GAVEN3
	const BLAKE
	const BRIAN
	const ERICK ; unused
	const ANDY ; unused
	const TYLER ; unused
	const SEAN
	const KEVIN
	const STEVE ; unused
	const ALLEN
	const DARIN
	; era1-gen begin
	const COOLTRAINERM_VGYM_G1A
	const COOLTRAINERM_VGYM_G1E
	const COOLTRAINERM_VGYM_G1H
	const COOLTRAINERM_VR1F_G1B
	const COOLTRAINERM_VR3F_G1A
	const COOLTRAINERM_VR3F_G1C
	; era1-gen end

	trainerclass COOLTRAINERF ; 1c
	const GWEN
	const LOIS
	const FRAN
	const LOLA
	const KATE
	const IRENE
	const KELLY
	const JOYCE
	const BETH1
	const REENA1
	const MEGAN
	const BETH2
	const CAROL
	const QUINN
	const EMMA
	const CYBIL
	const JENN
	const BETH3
	const REENA2
	const REENA3
	const CARA
	; era1-gen begin
	const COOLTRAINERF_CELADON_GYM_G1
	const COOLTRAINERF_VR1F_G1A
	const COOLTRAINERF_VR3F_G1B
	const COOLTRAINERF_VR3F_G1D
	; era1-gen end

	trainerclass BEAUTY ; 1d
	const VICTORIA
	const SAMANTHA
	const JULIE ; unused
	const JACLYN ; unused
	const BRENDA ; unused
	const CASSIE
	const CAROLINE ; unused
	const CARLENE ; unused
	const JESSICA ; unused
	const RACHAEL ; unused
	const ANGELICA ; unused
	const KENDRA ; unused
	const VERONICA ; unused
	const JULIA
	const THERESA ; unused
	const VALERIE
	const OLIVIA
	; era1-gen begin
	const BEAUTY_CELADON_GYM_G1A
	const BEAUTY_CELADON_GYM_G1B
	const BEAUTY_CELADON_GYM_G1C
	const BEAUTY_R13_G1G
	const BEAUTY_R13_G1H
	const BEAUTY_R15_G1E
	const BEAUTY_R15_G1F
	const BEAUTY_ROUTE19_G1G
	const BEAUTY_ROUTE19_G1H
	const BEAUTY_ROUTE19_G1J
	const BEAUTY_ROUTE20_G1B
	const BEAUTY_ROUTE20_G1C
	const BEAUTY_ROUTE20_G1H
	const BEAUTY_ROUTE20_G1J
	; era1-gen end

	trainerclass POKEMANIAC ; 1e
	const LARRY
	const ANDREW
	const CALVIN
	const SHANE
	const BEN
	const BRENT1
	const RON
	const ETHAN
	const BRENT2
	const BRENT3
	const ISSAC
	const DONALD
	const ZACH
	const BRENT4
	const MILLER
	; era1-gen begin
	const POKEMANIAC_R10_G1A
	const POKEMANIAC_R10_G1B
	const POKEMANIAC_RT1F_G1
	const POKEMANIAC_RTB1F_G1A
	const POKEMANIAC_RTB1F_G1B
	const POKEMANIAC_RTB1F_G1C
	const POKEMANIAC_VR2F_G1D
	; era1-gen end

	trainerclass GRUNTM ; 1f
	const GRUNTM_1
	const GRUNTM_2
	const GRUNTM_3
	const GRUNTM_4
	const GRUNTM_5
	const GRUNTM_6
	const GRUNTM_7
	const GRUNTM_8
	const GRUNTM_9
	const GRUNTM_10
	const GRUNTM_11
	const GRUNTM_12 ; unused
	const GRUNTM_13
	const GRUNTM_14
	const GRUNTM_15
	const GRUNTM_16
	const GRUNTM_17
	const GRUNTM_18
	const GRUNTM_19
	const GRUNTM_20
	const GRUNTM_21
	const GRUNTM_22 ; unused
	const GRUNTM_23 ; unused
	const GRUNTM_24
	const GRUNTM_25
	const GRUNTM_26 ; unused
	const GRUNTM_27 ; unused
	const GRUNTM_28
	const GRUNTM_29
	const GRUNTM_30 ; unused
	const GRUNTM_31
	; era1-gen begin
	const GRUNTM_MTMOON1
	const GRUNTM_MTMOON2
	const GRUNTM_MTMOON3
	const GRUNTM_CERULEAN_G1
	const GRUNTM_NUGGET_G1
	const GRUNTM_GAME_CORNER_G1
	const GRUNTM_HIDEOUT_G1A
	const GRUNTM_HIDEOUT_G1B
	const GRUNTM_HIDEOUT_G1C
	const GRUNTM_HIDEOUT_G1D
	const GRUNTM_HIDEOUT_G1E
	const GRUNTM_HIDEOUT_G1F
	const GRUNTM_HIDEOUT_G1G
	const GRUNTM_HIDEOUT_G1H
	const GRUNTM_HIDEOUT_G1I
	const GRUNTM_SILPH2_G1C
	const GRUNTM_SILPH2_G1D
	const GRUNTM_SILPH3_G1A
	const GRUNTM_SILPH4_G1A
	const GRUNTM_SILPH4_G1C
	const GRUNTM_SILPH5_G1A
	const GRUNTM_SILPH5_G1D
	const GRUNTM_SILPH6_G1A
	const GRUNTM_SILPH6_G1C
	const GRUNTM_SILPH7_G1A
	const GRUNTM_SILPH7_G1C
	const GRUNTM_SILPH7_G1D
	const GRUNTM_SILPH8_G1A
	const GRUNTM_SILPH8_G1C
	const GRUNTM_SILPH9_G1A
	const GRUNTM_SILPH9_G1C
	const GRUNTM_SILPH10_G1A
	const GRUNTM_SILPH11_G1B
	; era1-gen end

	trainerclass GENTLEMAN ; 20
	const PRESTON
	const EDWARD
	const GREGORY
	const VIRGIL ; unused
	const ALFRED
	; era1-gen begin
	const GENTLEMAN_SS_ANNE_G1A
	const GENTLEMAN_SS_ANNE_G1B
	const GENTLEMAN_SS_ANNE_G1C
	const GENTLEMAN_SS_ANNE_G1D
	const GENTLEMAN_VERMILION_GYM_G1
	; era1-gen end

	trainerclass SKIER ; 21
	const ROXANNE
	const CLARISSA

	trainerclass TEACHER ; 22
	const COLETTE
	const HILLARY
	const SHIRLEY

	trainerclass SABRINA ; 23
	const SABRINA1
	const SABRINA_REMATCH1
	const SABRINA_REMATCH2
	const SABRINA_REMATCH3
	const SABRINA_REMATCH4
	const SABRINA_REMATCH5
	const SABRINA_REMATCH6
	const SABRINA_REMATCH7
	const SABRINA_REMATCH8
	; era1-gen begin
	const SABRINA_GEN1
	; era1-gen end

	trainerclass BUG_CATCHER ; 24
	const DON
	const ROB
	const ED
	const WADE1
	const BUG_CATCHER_BENNY
	const AL
	const JOSH
	const ARNIE1
	const KEN
	const WADE2
	const WADE3
	const DOUG
	const ARNIE2
	const ARNIE3
	const WADE4
	const WADE5
	const ARNIE4
	const ARNIE5
	const WAYNE
	const BUG_CATCHER_VF1
	const BUG_CATCHER_VF2
	const BUG_CATCHER_VF3
	const BUG_CATCHER_VF4
	const BUG_CATCHER_R3A ; Kanto round 1: Route 3 (Pokemon Yellow parties)
	const BUG_CATCHER_R3B
	const BUG_CATCHER_R3C
	; era1-gen begin
	const BUG_CATCHER_MTMOON1
	const BUG_CATCHER_MTMOON2
	const BUG_CATCHER_R24_G1
	const BUG_CATCHER_R6_G1A
	const BUG_CATCHER_R6_G1B
	const BUG_CATCHER_R9_G1A
	const BUG_CATCHER_R9_G1B
	; era1-gen end

	trainerclass FISHER ; 25
	const JUSTIN
	const RALPH1
	const ARNOLD
	const KYLE
	const HENRY
	const MARVIN
	const TULLY1
	const ANDRE
	const RAYMOND
	const WILTON1
	const EDGAR
	const JONAH
	const MARTIN
	const STEPHEN
	const BARNEY
	const RALPH2
	const RALPH3
	const TULLY2
	const TULLY3
	const WILTON2
	const SCOTT
	const WILTON3
	const RALPH4
	const RALPH5
	const TULLY4
	; era1-gen begin
	const FISHER_SS_ANNE_G1A
	const FISHER_SS_ANNE_G1B
	const FISHER_R12_G1A
	const FISHER_R12_G1B
	const FISHER_R12_G1E
	const FISHER_R12_G1F
	const FISHER_R12_G1G
	const FISHER_ROUTE21_G1A
	const FISHER_ROUTE21_G1B
	const FISHER_ROUTE21_G1H
	const FISHER_ROUTE21_G1I
	; era1-gen end

	trainerclass SWIMMERM ; 26
	const HAROLD
	const SIMON
	const RANDALL
	const CHARLIE
	const GEORGE
	const BERKE
	const KIRK
	const MATHEW
	const HAL ; unused
	const PATON ; unused
	const DARYL ; unused
	const WALTER ; unused
	const TONY ; unused
	const JEROME
	const TUCKER
	const RICK ; unused
	const CAMERON
	const SETH
	const JAMES ; unused
	const LEWIS ; unused
	const PARKER
	; era1-gen begin
	const SWIMMERM_CERULEAN_GYM_G1
	const SWIMMERM_ROUTE21_G1C
	const SWIMMERM_ROUTE21_G1E
	const SWIMMERM_ROUTE21_G1F
	const SWIMMERM_ROUTE21_G1G
	const SWIMMERM_ROUTE19_G1A
	const SWIMMERM_ROUTE19_G1B
	const SWIMMERM_ROUTE19_G1C
	const SWIMMERM_ROUTE19_G1D
	const SWIMMERM_ROUTE19_G1E
	const SWIMMERM_ROUTE19_G1F
	const SWIMMERM_ROUTE19_G1I
	const SWIMMERM_ROUTE20_G1A
	const SWIMMERM_ROUTE20_G1E
	const SWIMMERM_ROUTE20_G1F
	; era1-gen end

	trainerclass SWIMMERF ; 27
	const ELAINE
	const PAULA
	const KAYLEE
	const SUSIE
	const DENISE
	const KARA
	const WENDY
	const LISA ; unused
	const JILL ; unused
	const MARY ; unused
	const KATIE ; unused
	const DAWN
	const TARA ; unused
	const NICOLE
	const LORI
	const JODY ; unused
	const NIKKI
	const DIANA
	const BRIANA

	trainerclass SAILOR ; 28
	const EUGENE
	const HUEY1
	const TERRELL
	const KENT
	const ERNEST
	const JEFF
	const GARRETT
	const KENNETH
	const STANLY
	const HARRY
	const HUEY2
	const HUEY3
	const HUEY4
	; era1-gen begin
	const SAILOR_SS_ANNE_G1A
	const SAILOR_SS_ANNE_G1B
	const SAILOR_SS_ANNE_G1C
	const SAILOR_SS_ANNE_G1D
	const SAILOR_SS_ANNE_G1E
	const SAILOR_SS_ANNE_G1F
	const SAILOR_SS_ANNE_G1G
	const SAILOR_VERMILION_GYM_G1
	; era1-gen end

	trainerclass SUPER_NERD ; 29
	const STAN
	const ERIC
	const GREGG ; unused
	const JAY ; unused
	const DAVE ; unused
	const SAM
	const TOM
	const PAT
	const SHAWN
	const TERU
	const RUSS ; unused
	const NORTON ; unused
	const HUGH
	const MARKUS
	; era1-gen begin
	const SUPER_NERD_MTMOON1
	const SUPER_NERD_MTMOON2
	const SUPER_NERD_R8_G1A
	const SUPER_NERD_R8_G1B
	const SUPER_NERD_R8_G1C
	const SUPER_NERD_R11_G1D
	const SUPER_NERD_R11_G1I
	const SUPER_NERD_CGYM_G1B
	const SUPER_NERD_CGYM_G1D
	const SUPER_NERD_CGYM_G1F
	const SUPER_NERD_CGYM_G1H
	; era1-gen end

	trainerclass RIVAL2 ; 2a
	const RIVAL2_1_CHIKORITA
	const RIVAL2_1_CYNDAQUIL
	const RIVAL2_1_TOTODILE
	const RIVAL2_2_CHIKORITA
	const RIVAL2_2_CYNDAQUIL
	const RIVAL2_2_TOTODILE

	trainerclass GUITARIST ; 2b
	const CLYDE
	const VINCENT
	; era1-gen begin
	const GUITARIST_VERMILION_GYM_G1
	const GUITARIST_R12_G1D
	; era1-gen end

	trainerclass HIKER ; 2c
	const ANTHONY1
	const RUSSELL
	const PHILLIP
	const LEONARD
	const ANTHONY2
	const BENJAMIN
	const ERIK
	const MICHAEL
	const PARRY1
	const TIMOTHY
	const BAILEY
	const ANTHONY3
	const TIM
	const NOLAND
	const SIDNEY
	const KENNY
	const JIM
	const DANIEL
	const PARRY2
	const PARRY3
	const ANTHONY4
	const ANTHONY5
	; era1-gen begin
	const HIKER_MTMOON
	const HIKER_R25_G1A
	const HIKER_R25_G1B
	const HIKER_R25_G1C
	const HIKER_R9_G1A
	const HIKER_R9_G1B
	const HIKER_R9_G1C
	const HIKER_R10_G1A
	const HIKER_R10_G1B
	const HIKER_RT1F_G1A
	const HIKER_RT1F_G1B
	const HIKER_RT1F_G1C
	const HIKER_RTB1F_G1A
	const HIKER_RTB1F_G1B
	const HIKER_RTB1F_G1C
	; era1-gen end

	trainerclass BIKER ; 2d
	const BIKER_BENNY ; unused
	const KAZU ; unused
	const DWAYNE
	const HARRIS
	const ZEKE
	const CHARLES
	const RILEY
	const JOEL
	const GLENN
	; era1-gen begin
	const BIKER_R13_G1I
	const BIKER_R14_G1G
	const BIKER_R14_G1H
	const BIKER_R14_G1I
	const BIKER_R14_G1J
	const BIKER_R15_G1G
	const BIKER_R15_G1H
	const BIKER_ROUTE21_G1D
	const BIKER_R16_G1A
	const BIKER_R16_G1B
	const BIKER_R16_G1C
	const BIKER_R16_G1D
	const BIKER_R16_G1E
	const BIKER_R16_G1F
	const BIKER_R17_G1A
	const BIKER_R17_G1B
	const BIKER_R17_G1C
	const BIKER_R17_G1D
	const BIKER_R17_G1E
	const BIKER_R17_G1F
	const BIKER_R17_G1G
	const BIKER_R17_G1H
	const BIKER_R17_G1I
	const BIKER_R17_G1J
	; era1-gen end

	trainerclass BLAINE ; 2e
	const BLAINE1
	const BLAINE_REMATCH1
	const BLAINE_REMATCH2
	const BLAINE_REMATCH3
	const BLAINE_REMATCH4
	const BLAINE_REMATCH5
	const BLAINE_REMATCH6
	const BLAINE_REMATCH7
	const BLAINE_REMATCH8
	; era1-gen begin
	const BLAINE_GEN1
	; era1-gen end

	trainerclass BURGLAR ; 2f
	const DUNCAN
	const EDDIE
	const COREY
	; era1-gen begin
	const BURGLAR_MAN2F_G1A
	const BURGLAR_MAN3F_G1A
	const BURGLAR_MANB1F_G1A
	const BURGLAR_CGYM_G1C
	const BURGLAR_CGYM_G1E
	const BURGLAR_CGYM_G1G
	; era1-gen end

	trainerclass FIREBREATHER ; 30
	const OTIS
	const DICK ; unused
	const NED ; unused
	const BURT
	const BILL
	const WALT
	const RAY
	const LYLE

	trainerclass JUGGLER ; 31
	const IRWIN1
	const FRITZ
	const HORTON
	const IRWIN2 ; unused
	const IRWIN3 ; unused
	const IRWIN4 ; unused
	; era1-gen begin
	const JUGGLER_FGYM_G1B
	const JUGGLER_FGYM_G1C
	const JUGGLER_FGYM_G1D
	const JUGGLER_FGYM_G1G
	const JUGGLER_SILPH5_G1C
	const JUGGLER_VR2F_G1B
	const JUGGLER_VR2F_G1E
	; era1-gen end

	trainerclass BLACKBELT_T ; 32
	const KENJI1 ; unused
	const YOSHI
	const KENJI2 ; unused
	const LAO
	const NOB
	const KIYO
	const LUNG
	const KENJI3
	const WAI
	; era1-gen begin
	const BLACKBELT_T_DOJO_G1A
	const BLACKBELT_T_DOJO_G1B
	const BLACKBELT_T_DOJO_G1C
	const BLACKBELT_T_DOJO_G1D
	const BLACKBELT_T_DOJO_G1E
	const BLACKBELT_T_VGYM_G1B
	const BLACKBELT_T_VGYM_G1D
	const BLACKBELT_T_VGYM_G1F
	const BLACKBELT_T_VR2F_G1A
	; era1-gen end

	trainerclass EXECUTIVEM ; 33
	const EXECUTIVEM_1
	const EXECUTIVEM_2
	const EXECUTIVEM_3
	const EXECUTIVEM_4
	; era1-gen begin
	const JESSIE_JAMES_MTMOON
	const JESSIE_JAMES_HIDEOUT
	const GIOVANNI_HIDEOUT
	const JESSIE_JAMES_TOWER
	const GIOVANNI_SILPH
	const JESSIE_JAMES_SILPH
	; era1-gen end

	trainerclass PSYCHIC_T ; 34
	const NATHAN
	const FRANKLIN
	const HERMAN
	const FIDEL
	const GREG
	const NORMAN
	const MARK
	const PHIL
	const RICHARD
	const GILBERT
	const JARED
	const RODNEY
	; era1-gen begin
	const PSYCHIC_T_SGYM_G1C
	const PSYCHIC_T_SGYM_G1E
	const PSYCHIC_T_SGYM_G1G
	const PSYCHIC_T_SGYM_G1H
	; era1-gen end

	trainerclass PICNICKER ; 35
	const LIZ1
	const GINA1
	const BROOKE
	const KIM
	const CINDY
	const HOPE
	const SHARON
	const DEBRA
	const GINA2
	const ERIN1
	const LIZ2
	const LIZ3
	const HEIDI
	const EDNA
	const GINA3
	const TIFFANY1
	const TIFFANY2
	const ERIN2
	const TANYA
	const TIFFANY3
	const ERIN3
	const LIZ4
	const LIZ5
	const GINA4
	const GINA5
	const TIFFANY4
	; era1-gen begin
	const PICNICKER_CERULEAN_GYM_G1
	const PICNICKER_R6_G1A
	const PICNICKER_R6_G1B
	const PICNICKER_R9_G1A
	const PICNICKER_R9_G1B
	const PICNICKER_R10_G1A
	const PICNICKER_R10_G1B
	const PICNICKER_RT1F_G1A
	const PICNICKER_RT1F_G1B
	const PICNICKER_RT1F_G1C
	const PICNICKER_RTB1F_G1A
	const PICNICKER_RTB1F_G1B
	const PICNICKER_CELADON_GYM_G1
	const PICNICKER_R13_G1B
	const PICNICKER_R13_G1C
	const PICNICKER_R13_G1D
	const PICNICKER_R13_G1E
	const PICNICKER_R15_G1A
	const PICNICKER_R15_G1B
	const PICNICKER_R15_G1I
	const PICNICKER_R15_G1J
	const PICNICKER_ROUTE20_G1D
	const PICNICKER_ROUTE20_G1I
	; era1-gen end

	trainerclass CAMPER ; 36
	const ROLAND
	const TODD1
	const IVAN
	const ELLIOT
	const BARRY
	const LLOYD
	const DEAN
	const SID
	const HARVEY ; unused
	const DALE ; unused
	const TED
	const TODD2
	const TODD3
	const THOMAS ; unused
	const LEROY ; unused
	const DAVID ; unused
	const JOHN ; unused
	const JERRY
	const SPENCER
	const TODD4
	const TODD5
	const QUENTIN
	const CAMPER_PEWTER_GYM
	; era1-gen begin
	const CAMPER_R24_G1A
	const CAMPER_R24_G1B
	const CAMPER_R25_G1
	const CAMPER_R6_G1A
	const CAMPER_R6_G1B
	const CAMPER_R9_G1
	const CAMPER_R12_G1C
	; era1-gen end

	trainerclass EXECUTIVEF ; 37
	const EXECUTIVEF_1
	const EXECUTIVEF_2

	trainerclass SAGE ; 38
	const CHOW
	const NICO
	const JIN
	const TROY
	const JEFFREY
	const PING
	const EDMOND
	const NEAL
	const LI
	const GAKU
	const MASA
	const KOJI

	trainerclass MEDIUM ; 39
	const MARTHA
	const GRACE
	const BETHANY ; unused
	const MARGRET ; unused
	const ETHEL ; unused
	const REBECCA
	const DORIS
	; era1-gen begin
	const MEDIUM_TOWER3_G1A
	const MEDIUM_TOWER3_G1B
	const MEDIUM_TOWER3_G1C
	const MEDIUM_TOWER4_G1A
	const MEDIUM_TOWER4_G1B
	const MEDIUM_TOWER4_G1C
	const MEDIUM_TOWER5_G1A
	const MEDIUM_TOWER5_G1B
	const MEDIUM_TOWER5_G1C
	const MEDIUM_TOWER5_G1D
	const MEDIUM_TOWER6_G1A
	const MEDIUM_TOWER6_G1B
	const MEDIUM_TOWER6_G1C
	const MEDIUM_SGYM_G1B
	const MEDIUM_SGYM_G1D
	const MEDIUM_SGYM_G1F
	; era1-gen end

	trainerclass BOARDER ; 3a
	const RONALD
	const BRAD
	const DOUGLAS

	trainerclass POKEFANM ; 3b
	const WILLIAM
	const DEREK1
	const ROBERT
	const JOSHUA
	const CARTER
	const TREVOR
	const BRANDON
	const JEREMY
	const COLIN
	const DEREK2 ; unused
	const DEREK3 ; unused
	const ALEX
	const REX
	const ALLAN
	; era1-gen begin
	const GAMBLER_R8_G1A
	const GAMBLER_R8_G1B
	const POKEFANM_R11_G1A
	const POKEFANM_R11_G1B
	const POKEFANM_R11_G1F
	const POKEFANM_R11_G1G
	const POKEFANM_FGYM_G1E
	const POKEFANM_FGYM_G1F
	const POKEFANM_VGYM_G1C
	const POKEFANM_VGYM_G1G
	const POKEFANM_VR2F_G1C
	; era1-gen end

	trainerclass KIMONO_GIRL ; 3c
	const NAOKO_UNUSED ; unused
	const NAOKO
	const SAYO
	const ZUKI
	const KUNI
	const MIKI

	trainerclass TWINS ; 3d
	const AMYANDMAY1
	const ANNANDANNE1
	const ANNANDANNE2
	const AMYANDMAY2
	const JOANDZOE1
	const JOANDZOE2
	const MEGANDPEG1
	const MEGANDPEG2
	const LEAANDPIA1
	const LEAANDPIA2 ; unused

	trainerclass POKEFANF ; 3e
	const BEVERLY1
	const RUTH
	const BEVERLY2 ; unused
	const BEVERLY3 ; unused
	const GEORGIA
	const JAIME

	trainerclass RED ; 3f
	const RED1

	trainerclass BLUE ; 40
	const BLUE1
	const GIOVANNI_REMATCH1
	const GIOVANNI_REMATCH2
	const GIOVANNI_REMATCH3
	const GIOVANNI_REMATCH4
	const GIOVANNI_REMATCH5
	const GIOVANNI_REMATCH6
	const GIOVANNI_REMATCH7
	const GIOVANNI_REMATCH8
	; era1-gen begin
	const GIOVANNI_GYM_G1
	; era1-gen end

	trainerclass OFFICER ; 41
	const KEITH
	const DIRK

	trainerclass GRUNTF ; 42
	const GRUNTF_1
	const GRUNTF_2
	const GRUNTF_3
	const GRUNTF_4
	const GRUNTF_5

	trainerclass MYSTICALMAN ; 43
	const EUSINE

DEF NUM_TRAINER_CLASSES EQU __trainer_class__ - 1
