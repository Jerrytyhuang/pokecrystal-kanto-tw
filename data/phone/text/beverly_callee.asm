BeverlyAnswerPhoneText:
	text "はい こちら"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "ああ！おはよう "
	line "<PLAYER>。"
	done

BeverlyAnswerPhoneDayText:
	text "はい こちら"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "ああ！こんにちは "
	line "<PLAYER>。"
	done

BeverlyAnswerPhoneNiteText:
	text "はい こちら"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "ああ！こんばんは "
	line "<PLAYER>。"
	done

BeverlyGreetText:
	text "こんにちは<PLAYER>。"
	line "おはよう。"

	para "あたし@"
	text_ram wStringBuffer3
	text "。"
	line "まだねてるの？"
	done

BeverlyGreetDayText:
	text "やあ <PLAYER>。"
	line "あたし@"
	text_ram wStringBuffer3
	text "。"

	para "げんきにしてる？"
	done

BeverlyGreetNiteText:
	text "やあ <PLAYER>。"
	line "あたし@"
	text_ram wStringBuffer3
	text "。"

	para "まだおきてるの？"
	done

BeverlyGenericText:
	text "あなたのポケモンは"
	line "げんきにしてる？"

	para "あたしの@"
	text_ram wStringBuffer4
	text_start
	line "とってもげんきで"
	cont "たくさんたべてるわ。"
	done
