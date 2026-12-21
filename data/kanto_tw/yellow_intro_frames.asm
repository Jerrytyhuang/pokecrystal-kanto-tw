YellowIntro_AnimatedObjectFramesData:
; entries correspond to INTRO_FRAMESET_* constants (see constants/sprite_anim_constants.asm)
	table_width 2
	dw .Frameset_00
	dw .Frameset_PikachuFar
	dw .Frameset_PikachuMid
	dw .Frameset_PikachuNear
	dw .Frameset_PikachuUnused
	dw .Frameset_PikachuSurfing
	dw .Frameset_PikachuFlying
	dw .Frameset_PikachuThunder
	dw .Frameset_SpeedBar
	dw .Frameset_PikachuEyes
	dw .Frameset_CheekSparks
	assert_table_length NUM_INTRO_FRAMESETS

.Frameset_00:
	yintro_frame INTRO_OAMSET_00, 32
	yintro_endanim

.Frameset_PikachuFar:
	yintro_frame INTRO_OAMSET_PIKACHU_FAR_1, 4
	yintro_frame INTRO_OAMSET_PIKACHU_FAR_2, 4
	yintro_frame INTRO_OAMSET_PIKACHU_FAR_3, 4
	yintro_dorestart

.Frameset_PikachuMid:
	yintro_frame INTRO_OAMSET_PIKACHU_MID_1, 4
	yintro_frame INTRO_OAMSET_PIKACHU_MID_2, 4
	yintro_frame INTRO_OAMSET_PIKACHU_MID_3, 4
	yintro_dorestart

.Frameset_PikachuNear:
	yintro_frame INTRO_OAMSET_PIKACHU_NEAR_1, 4
	yintro_frame INTRO_OAMSET_PIKACHU_NEAR_2, 4
	yintro_frame INTRO_OAMSET_PIKACHU_NEAR_3, 4
	yintro_dorestart

.Frameset_PikachuUnused:
	yintro_frame INTRO_OAMSET_PIKACHU_UNUSED, 32
	yintro_endanim

.Frameset_PikachuSurfing:
	yintro_frame INTRO_OAMSET_PIKACHU_SURFING, 32
	yintro_endanim

.Frameset_PikachuFlying:
	yintro_frame INTRO_OAMSET_PIKACHU_FLYING, 32
	yintro_endanim

.Frameset_PikachuThunder:
	yintro_frame INTRO_OAMSET_PIKACHU_THUNDER, 32
	yintro_endanim

.Frameset_SpeedBar:
	yintro_frame INTRO_OAMSET_SPEED_BAR, 32
	yintro_endanim

.Frameset_PikachuEyes:
	yintro_frame INTRO_OAMSET_PIKACHU_EYES_1, 31
	yintro_frame INTRO_OAMSET_PIKACHU_EYES_3, 2
	yintro_frame INTRO_OAMSET_PIKACHU_EYES_1, 2
	yintro_frame INTRO_OAMSET_PIKACHU_EYES_3, 2
	yintro_frame INTRO_OAMSET_PIKACHU_EYES_1, 31
	yintro_frame INTRO_OAMSET_PIKACHU_EYES_3, 2
	yintro_frame INTRO_OAMSET_PIKACHU_EYES_1, 23
	yintro_frame INTRO_OAMSET_PIKACHU_EYES_2, 32
	yintro_endanim

.Frameset_CheekSparks:
	yintro_frame INTRO_OAMSET_CHEEK_SPARKS_1, 4
	yintro_frame INTRO_OAMSET_CHEEK_SPARKS_2, 4
	yintro_dorestart
