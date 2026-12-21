BeverlyAnswerPhoneText:
	text "はい、こちら"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "ああ！おはよう、"
	line "<PLAYER>。"
	done

BeverlyAnswerPhoneDayText:
	text "はい、こちら"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "ああ！こんにちは、"
	line "<PLAYER>。"
	done

BeverlyAnswerPhoneNiteText:
	text "はい、こちら"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "ああ！こんばんは、"
	line "<PLAYER>。"
	done

BeverlyGreetText:
	text "こんにちは"
	line "<PLAYER>。おはよ"
	cont "う。"

	para "あたし@"
	text_ram wStringBuffer3
	text "。"
	line "まだねてるの？"
	done

BeverlyGreetDayText:
	text "やあ、<PLAYER>。"
	line "あたし@"
	text_ram wStringBuffer3
	text "。"

	para "元気にしてる？"
	done

BeverlyGreetNiteText:
	text "やあ、<PLAYER>。"
	line "あたし@"
	text_ram wStringBuffer3
	text "。"

	para "まだおきてるの？"
	done

BeverlyGenericText:
	text "あなたのポケモンは"
	line "元気にしてる？"

	para "あたしの@"
	text_ram wStringBuffer4
	text_start
	line "とっても元気でたく"
	cont "さん食べてるわ。"
	done
