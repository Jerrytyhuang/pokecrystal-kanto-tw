; Kanto first-playthrough (Gen 1 layout) data: tilesets, maps, scripts.
; Lives in ROM bank $79. The ROM stays at 2 MB (banks $00-$7F) on a plain
; MBC3+RTC cart, like retail Crystal: banks $80+ (MBC30) are not mapped by
; every emulator / flash cart. tools-tw/check_rom_layout.py enforces this.

SECTION "Kanto Gen1 Marker", ROMX, BANK[$79]

KantoGen1Marker::
	db "KANTO GEN1 DATA"
