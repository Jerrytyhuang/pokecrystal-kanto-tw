SECTION "Kanto TW DFS", ROMX

INCLUDE "engine/kanto_tw/dfs.asm"
INCLUDE "engine/kanto_tw/follower.asm"
INCLUDE "engine/kanto_tw/naming.asm"
INCLUDE "engine/kanto_tw/vermilion_gym.asm"
INCLUDE "engine/kanto_tw/pikachu_power.asm"

SECTION "Kanto TW Font A", ROMX

TWFontA::
	INCBIN "gfx/kanto_tw/font_12x12_a.bin"

SECTION "Kanto TW Font B", ROMX

TWFontB::
	INCBIN "gfx/kanto_tw/font_12x12_b.bin"

SECTION "Kanto TW Font C", ROMX

TWFontC::
	INCBIN "gfx/kanto_tw/font_12x12_c.bin"


SECTION "Kanto TW Save Names", ROMX

INCLUDE "engine/kanto_tw/save_names.asm"
