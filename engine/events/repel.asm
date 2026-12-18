RepelWoreOffScript::
	opentext
	writetext .RepelWoreOffText
	waitbutton
	closetext
	end

.RepelWoreOffText:
	text_far _RepelWoreOffText
	text_end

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
	text "狩獵球用完了！"
	line "請回到櫃台！"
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
	text "時間到了！"
	line "狩獵時間結束，"
	cont "請回到櫃台！"
	done
