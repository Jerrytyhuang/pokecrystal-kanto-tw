LoadOverworldFont::
; Kanto TW: keep vTiles1 tiles $80-$DF for the DFS glyph ring.
	farcall TW_InvalidateGlyphCache
	ld de, .OverworldFontGFX + $60 tiles
	ld hl, vTiles1 tile $60
	lb bc, BANK(.OverworldFontGFX), $20
	call Get2bpp
	ld de, .OverworldFontSpaceGFX
	ld hl, vTiles2 tile ' '
	lb bc, BANK(.OverworldFontSpaceGFX), 1
	call Get2bpp
	ret

.OverworldFontGFX:
INCBIN "gfx/font/overworld.2bpp"

.OverworldFontSpaceGFX:
INCBIN "gfx/font/overworld_space.2bpp"
