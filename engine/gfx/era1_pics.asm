SECTION "Era1 Trainer Pic Remap", ROMX

Era1PicRemap::
; d = trainer class -> d = pic index (class, or TRAINERPIC_G1_*).
; In round 1/2 (wKantoEra < KANTO_ERA_GSC), when d is the current opponent's class,
; look (class, wOtherTrainerID) up in Era1PicRemapTable (tools-tw/gen_era1_pics.py).
	ldh a, [rWBK]
	push af
	ld a, 1
	ldh [rWBK], a
	ld a, [wKantoEra]
	cp KANTO_ERA_GSC
	jr nc, .done
	ld a, [wOtherTrainerClass]
	cp d
	jr nz, .done
	ld a, [wOtherTrainerID]
	ld e, a
	ld hl, Era1PicRemapTable
.loop
	ld a, [hli]
	cp -1
	jr z, .done
	cp d
	jr nz, .skip2
	ld a, [hli]
	cp e
	jr nz, .skip1
	ld d, [hl]
	jr .done
.skip2
	inc hl
.skip1
	inc hl
	jr .loop
.done
	pop af
	ldh [rWBK], a
	ret

Era1PicRemapTable:
	era1_pic_remap
