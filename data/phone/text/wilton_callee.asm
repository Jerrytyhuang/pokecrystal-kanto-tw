WiltonAnswerPhoneText:
	text "はい、こちら"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "ああ、<PLAY_G>か。"
	done

WiltonAnswerPhoneDayText:
	text "はい、こちら"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "ああ、<PLAY_G>だな"
	line "？"
	done

WiltonAnswerPhoneNiteText:
	text "はい、こちら"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "ああ、これは"
	line "<PLAY_G>ではない"
	cont "か。"
	done

WiltonGreetText:
	text "ああ、@"
	text_ram wStringBuffer3
	text "……"

	para "いまよろしいかな？"
	done

WiltonGreetDayText:
	text "ああ、@"
	text_ram wStringBuffer3
	text "……"

	para "いまはなせるかな？"
	done

WiltonGreetNiteText:
	text "ああ、@"
	text_ram wStringBuffer3
	text "……"

	para "おそくにすまない"
	line "な。。"
	done

WiltonGenericText:
	text "きみのポケモンはす"
	line "こしそだったかな？"

	para "わしの@"
	text_ram wStringBuffer4
	text_start
	line "はかなりおおきく"
	cont "。"
	done
