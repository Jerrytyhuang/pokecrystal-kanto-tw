RepelWoreOffScript::
	opentext
	writetext .RepelWoreOffText
	callasm CheckRemainingRepel
	iffalse .no_more
	promptbutton
	writetext .UseAnotherRepelText
	yesorno
	iffalse .done
	callasm DoReuseRepel
	playsound SFX_FULL_HEAL
	waitsfx
	writetext .UsedAnotherRepelText
	waitbutton
	closetext
	end
.no_more
	waitbutton
.done
	closetext
	end

.RepelWoreOffText:
	text_far _RepelWoreOffText
	text_end

.UseAnotherRepelText:
	text "Use another"
	line "@"
	text_ram wStringBuffer1
	text "?"
	done

.UsedAnotherRepelText:
	text "<PLAYER> used"
	line "@"
	text_ram wStringBuffer1
	text "!"
	done

CheckRemainingRepel:
	; Prefer the last-used Repel type if still in bag; otherwise fall back to
	; MAX_REPEL -> SUPER_REPEL -> REPEL (handles reload from save).
	ld a, [wRepelType]
	cp REPEL
	jr z, .try_saved
	cp SUPER_REPEL
	jr z, .try_saved
	cp MAX_REPEL
	jr nz, .try_fallback
.try_saved
	ld [wCurItem], a
	ld hl, wNumItems
	call CheckItem
	jr c, .found
.try_fallback
	ld hl, .RepelFallbackList
.loop
	ld a, [hli]
	and a
	jr z, .not_found
	push hl
	ld [wCurItem], a
	ld hl, wNumItems
	call CheckItem
	pop hl
	jr c, .found
	jr .loop
.found
	ld a, [wCurItem]
	ld [wRepelType], a
	ld [wNamedObjectIndex], a
	call GetItemName
	ld a, TRUE
	ld [wScriptVar], a
	ret
.not_found
	xor a
	ld [wScriptVar], a
	ret

.RepelFallbackList:
	db MAX_REPEL, SUPER_REPEL, REPEL, 0

DoReuseRepel:
	ld a, [wRepelType]
	ld [wCurItem], a
	ld b, 100
	cp REPEL
	jr z, .set_steps
	ld b, 200
	cp SUPER_REPEL
	jr z, .set_steps
	ld b, 250
.set_steps
	ld a, b
	ld [wRepelEffect], a
	ld a, 1
	ld [wItemQuantityChange], a
	ld hl, wNumItems
	call TossItem
	ret

SetSafariNormalSteps::
	ld hl, wSafariTimeRemaining
	ld a, LOW(500)
	ld [hli], a
	ld [hl], HIGH(500)
	ld a, 30
	ld [wSafariBallsRemaining], a
	ret

ClearSafariSteps::
	xor a
	ld hl, wSafariTimeRemaining
	ld [hli], a
	ld [hl], a
	ld [wSafariBallsRemaining], a
	ret

SafariBallsOutScript::
	playsound SFX_ELEVATOR_END
	opentext
	writetext .BallsOutText
	waitbutton
	closetext
	clearevent EVENT_SAFARI_PAID_G1
	callasm ClearSafariSteps
	warp SAFARI_ZONE_GATE_G1, 3, 4
	end

.BallsOutText:
	text "PA: Ding-dong!"
	line "You are out of"
	cont "SAFARI BALLS!"
	done

SafariTimeUpScript::
	playsound SFX_ELEVATOR_END
	opentext
	writetext .TimeUpText
	waitbutton
	closetext
	clearevent EVENT_SAFARI_PAID_G1
	callasm ClearSafariSteps
	warp SAFARI_ZONE_GATE_G1, 3, 4
	end

.TimeUpText:
	text "PA: Ding-dong!"
	line "Time's up!"
	cont "Your SAFARI GAME"
	cont "is over!"
	done
