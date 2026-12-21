JackAnswerPhoneText:
	text "はい、こちら"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "おはよう、"
	line "<PLAY_G>！"
	done

JackAnswerPhoneDayText:
	text "はい、こちら"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "<PLAY_G>、最近"
	line "元気にしてる？"
	done

JackAnswerPhoneNiteText:
	text "はい、こちら"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "こんばんは<PLAY_G>"
	done

JackGreetText:
	text "<PLAY_G>おはよう！"

	para "ぼくだよ、@"
	text_ram wStringBuffer3
	text "。"
	line "元気にしてるかい？"
	done

JackGreetDayText:
	text "<PLAY_G>こんにちは"
	line "！"

	para "ぼくだよ、@"
	text_ram wStringBuffer3
	text "。"
	line "いい天気だよね？"
	done

JackGreetNiteText:
	text "<PLAY_G>こんばんは"

	para "ぼくだよ、@"
	text_ram wStringBuffer3
	text "。"
	line "いまひまかい？"
	done

JackGenericText:
	text "きみのポケモンは"
	line "元気にしてるかい？"

	para "ぼくの@"
	text_ram wStringBuffer4
	text_start
	line "こうきしんがつよく"
	cont "て"

	para "こまってるよ。ぼく"
	line "ににたのかなあ……"
	done
