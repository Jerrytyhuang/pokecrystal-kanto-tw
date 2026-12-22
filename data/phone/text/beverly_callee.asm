BeverlyAnswerPhoneText:
	text "はいこちら@"
	text_ram wStringBuffer3
	text "。"

	para "ああ！おはよう"
	line "<PLAYER>。"
	done

BeverlyAnswerPhoneDayText:
	text "はいこちら@"
	text_ram wStringBuffer3
	text "。"

	para "ああ！こんにちは"
	line "<PLAYER>。"
	done

BeverlyAnswerPhoneNiteText:
	text "はいこちら@"
	text_ram wStringBuffer3
	text "。"

	para "ああ！こんばんは"
	line "<PLAYER>。"
	done

BeverlyGreetText:
	text "こんにちは"
	line "<PLAYER>。おは"
	cont "よう。"

	para "あたし@"
	text_ram wStringBuffer3
	text "。まだねてるの？"
	done

BeverlyGreetDayText:
	text "やあ<PLAYER>。"
	line "あたし@"
	text_ram wStringBuffer3
	text "。"

	para "元気にしてる？"
	done

BeverlyGreetNiteText:
	text "やあ<PLAYER>。"
	line "あたし@"
	text_ram wStringBuffer3
	text "。"

	para "まだ起きてるの？"
	done

BeverlyGenericText:
	text "あなたの<POKEMON>は"
	line "元気にしてる？"

	para "あたしの@"
	text_ram wStringBuffer4
	text_start
	line "と<TM>も元気でたく"
	line "さん食べてるわ。"
	done
