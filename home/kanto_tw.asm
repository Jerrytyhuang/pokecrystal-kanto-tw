Era1TrainerPicIndex::
; a = trainer class -> a = pic/palette index (round-1 Yellow pics, engine/gfx/era1_pics.asm).
; Preserves bc and de.
	push de
	ld d, a
	farcall Era1PicRemap
	ld a, d
	pop de
	ret
