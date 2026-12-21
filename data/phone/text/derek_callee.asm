DerekAnswerPhoneText:
	text "やあ <PLAY_G>か"
	line "な？"

	para "おはようピカ。"
	line "元気ピカ？"
	done

DerekAnswerPhoneDayText:
	text "やあ <PLAY_G>か"
	line "な？"

	para "こんにちはピカ。"
	line "元気ピカ？"
	done

DerekAnswerPhoneNiteText:
	text "やあ <PLAY_G>か"
	line "な？"

	para "こんばんはピカ。"
	line "元気ピカ？"
	done

DerekGreetText:
	text "<PLAY_G>ピカ、"
	line "おはよう！"

	para "ぼく @"
	text_ram wStringBuffer3
	text "、"
	line "元気ピカ？"
	done

DerekGreetDayText:
	text "<PLAY_G>ピカ、"
	line "こんにちはピカ！"

	para "ぼく @"
	text_ram wStringBuffer3
	text "、"
	line "元気ピカ？"
	done

DerekGreetNiteText:
	text "<PLAY_G>ピカ、"
	line "こんばんは！"

	para "ぼく @"
	text_ram wStringBuffer3
	text "。"
	line "まだおきてるピカ？"
	done

DerekGenericText:
	text "きいてくれよ！"
	line "かわいい"
	cont "@"
	text_ram wStringBuffer4
	text_start
	para "が わらったんだ！"
	line "！"

	para "気持ちが"
	line "つうじてるからに"
	cont "ちがいない！"
	done
