VanceAnswerPhoneText:
	text "もしもし？"
	line "オレだ、@"
	text_ram wStringBuffer3
	text "！"

	para "おはよう、"
	line "<PLAY_G>！"

	para "とりポケモンは"
	line "育てているか？"
	done

VanceAnswerPhoneDayText:
	text "もしもし？"
	line "オレだ、@"
	text_ram wStringBuffer3
	text "！"

	para "やあ、<PLAY_G>！"

	para "きみのとりポケモン"
	line "はおおぞらをとんで"
	cont "るか？"
	done

VanceAnswerPhoneNiteText:
	text "もしもし？"
	line "オレだ、@"
	text_ram wStringBuffer3
	text "！"

	para "こんばんは、"
	line "<PLAY_G>！とりポケ"
	cont "モンをかつやくさせ"
	cont "てるか？"
	done

VanceGreetText:
	text "おはよう、"
	line "<PLAY_G>！"

	para "オレだ、@"
	text_ram wStringBuffer3
	text "！"
	line "おはよう！"
	done

VanceGreetDayText:
	text "やあ、<PLAY_G>！"

	para "オレだ、@"
	text_ram wStringBuffer3
	text "！"
	line "おぼえてるか？"
	done

VanceGreetNiteText:
	text "こんばんは、"
	line "<PLAY_G>！"

	para "オレだ、@"
	text_ram wStringBuffer3
	text "！"
	line "いまひまか？"
	done

VanceGenericText:
	text "きみもポケモンも"
	line "元気か？"

	para "オレの@"
	text_ram wStringBuffer4
	text_start
	line "伝説のとりポケモン"

	para "ともわたりあえるほ"
	line "どつよくなったきが"
	cont "するぜ"
	done
