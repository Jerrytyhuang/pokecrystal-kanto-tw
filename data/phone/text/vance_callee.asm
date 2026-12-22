VanceAnswerPhoneText:
	text "もしもし？オレだ@"
	text_ram wStringBuffer3
	text "！"

	para "おはよう"
	line "<PLAY_G>！"

	para "とり<POKEMON>は"
	line "育て<WATASHI>か？"
	done

VanceAnswerPhoneDayText:
	text "もしもし？オレだ@"
	text_ram wStringBuffer3
	text "！"

	para "やあ<PLAY_G>！"

	para "きみのとり<POKEMON>"
	line "はおおぞらをとんで"
	cont "るか？"
	done

VanceAnswerPhoneNiteText:
	text "もしもし？オレだ@"
	text_ram wStringBuffer3
	text "！"

	para "こんばんは"
	line "<PLAY_G>！とり"
	cont "<POKEMON>をかつや"
	cont "くさせてるか？"
	done

VanceGreetText:
	text "おはよう"
	line "<PLAY_G>！"

	para "オレだ@"
	text_ram wStringBuffer3
	text "！おはよう！"
	done

VanceGreetDayText:
	text "やあ<PLAY_G>！"

	para "オレだ@"
	text_ram wStringBuffer3
	text "！覚えてるか？"
	done

VanceGreetNiteText:
	text "こんばんは"
	line "<PLAY_G>！"

	para "オレだ@"
	text_ram wStringBuffer3
	text "！いまひまか？"
	done

VanceGenericText:
	text "きみも<POKEMON>も"
	line "元気か？"

	para "オレの@"
	text_ram wStringBuffer4
	text_start
	line "伝説のとり<POKEMON>"

	para "ともわたりあえる"
	line "ほど強くな<KOUGEKI>きが"
	cont "するぜ"
	done
