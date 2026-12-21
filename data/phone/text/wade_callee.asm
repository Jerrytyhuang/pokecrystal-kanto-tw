WadeAnswerPhoneText:
	text "もしもし？"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "あ、<PLAY_G>！"
	line "おはよう！"
	done

WadeAnswerPhoneDayText:
	text "もしもし？"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "あ、<PLAY_G>！"
	done

WadeAnswerPhoneNiteText:
	text "もしもし？"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "あ、<PLAY_G>！"
	line "こんばんは！"
	done

WadeGreetText:
	text "<PLAY_G>おはよう！"

	para "ぼくだよ、@"
	text_ram wStringBuffer3
	text "。"
	line "いい天気だよね？"
	done

WadeGreetDayText:
	text "<PLAY_G>こんにちは"
	line "！"

	para "ぼくだよ、@"
	text_ram wStringBuffer3
	text "。"
	line "いい天気だよね？"
	done

WadeGreetNiteText:
	text "こんばんは<PLAY_G>"

	para "ぼくだよ、@"
	text_ram wStringBuffer3
	text "。"
	line "まだおきてる？"
	done

WadeGenericText:
	text "きみのポケモンは"
	line "元気にしてる？"

	para "ぼくのポケモンは"
	line "元気すぎてこまるよ"
	cont "。"

	para "なかでも@"
	text_ram wStringBuffer4
	text_start
	line "が一番たいへんで"
	cont "遊ぶだけでぼくが"
	cont "くたくたになるよ。"
	done
