JackAnswerPhoneText:
	text "はい、こちら"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "おはよう、<PLAY_G>！"
	done

JackAnswerPhoneDayText:
	text "はい、こちら"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "<PLAY_G>、さいきん"
	line "げんきにしてる？"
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
	line "げんきにしてるかい？"
	done

JackGreetDayText:
	text "<PLAY_G>こんにちは"
	line "！"

	para "ぼくだよ、@"
	text_ram wStringBuffer3
	text "。"
	line "いいてんきだよね？"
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
	line "げんきにしてるかい？"

	para "ぼくの@"
	text_ram wStringBuffer4
	text_start
	line "こうきしんがつよくて"

	para "こまってるよ。ぼくに"
	line "にたのかなあ……"
	done
