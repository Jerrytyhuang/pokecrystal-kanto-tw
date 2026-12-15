SECTION "Kanto TW DFS", ROMX

INCLUDE "engine/kanto_tw/dfs.asm"
INCLUDE "engine/kanto_tw/follower.asm"
INCLUDE "engine/kanto_tw/naming.asm"
INCLUDE "engine/kanto_tw/vermilion_gym.asm"
INCLUDE "engine/kanto_tw/gift_moves.asm"

SECTION "Kanto TW Pikachu Talk", ROMX

INCLUDE "engine/kanto_tw/pikachu_power.asm"

INCLUDE "engine/kanto_tw/pikachu_talk.asm"

INCLUDE "data/pikachu_tw/pikapic_gfx.asm"

INCLUDE "audio/pikachu_cries_tw.asm"

SECTION "Kanto TW Pikachu Home", ROM0

FollowerPikachuScript::
	farsjump FollowerPikachuScriptMain

PlayPikachuPCMClip::
; Play Yellow-format 1-bit PCM at b:hl (length word first, 8 samples per byte,
; ~22 kHz at single speed). Interrupts must be off; channel 3 set up by the caller.
	ldh a, [hROMBank]
	push af
	ld a, b
	rst Bankswitch
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
.loop
	ld a, [hli]
	ld d, a
	ld a, 3
.wait
	dec a
	jr nz, .wait
REPT 7
	call .LoadSample
	call .PlaySample
ENDR
	call .LoadSample
	dec bc
	ld a, c
	or b
	jr nz, .loop
	pop af
	rst Bankswitch
	ret

.LoadSample:
	ld a, d
	and $80
	srl a
	srl a
	ldh [rNR32], a
	sla d
	ret

.PlaySample:
	ld a, 3
.delay
	dec a
	jr nz, .delay
	ret

SECTION "Kanto TW Font A", ROMX

TWFontA::
	INCBIN "gfx/kanto_tw/font_12x12_a.bin"

SECTION "Kanto TW Font B", ROMX

TWFontB::
	INCBIN "gfx/kanto_tw/font_12x12_b.bin"

SECTION "Kanto TW Font C", ROMX

TWFontC::
	INCBIN "gfx/kanto_tw/font_12x12_c.bin"

SECTION "Kanto TW Font D", ROMX

TWFontD::
	INCBIN "gfx/kanto_tw/font_12x12_d.bin"


SECTION "Kanto TW Save Names", ROMX

INCLUDE "engine/kanto_tw/save_names.asm"


SECTION "Kanto TW Continue Objects", ROMX

INCLUDE "engine/kanto_tw/continue_objects.asm"


SECTION "Kanto TW Ghost", ROMX

INCLUDE "engine/kanto_tw/gen1_ghost.asm"
