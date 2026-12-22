WadeAnswerPhoneText:
	text "もしもし？@"
	text_ram wStringBuffer3
	text "。"

	para "あ<PLAY_G>！"
	line "おはよう！"
	done

WadeAnswerPhoneDayText:
	text "もしもし？@"
	text_ram wStringBuffer3
	text "。"

	para "あ<PLAY_G>！"
	done

WadeAnswerPhoneNiteText:
	text "もしもし？@"
	text_ram wStringBuffer3
	text "。"

	para "あ<PLAY_G>！"
	line "こんばんは！"
	done

WadeGreetText:
	text "<PLAY_G>おは"
	line "よう！"

	para "ぼくだよ@"
	text_ram wStringBuffer3
	text "。いい天気だよね？"
	done

WadeGreetDayText:
	text "<PLAY_G>こんに"
	line "ちは！"

	para "ぼくだよ@"
	text_ram wStringBuffer3
	text "。いい天気だよね？"
	done

WadeGreetNiteText:
	text "こんばんは"
	line "<PLAY_G>"

	para "ぼくだよ@"
	text_ram wStringBuffer3
	text "。まだ起きてる？"
	done

WadeGenericText:
	text "きみの<POKEMON>は"
	line "元気にしてる？"

	para "ぼくの<POKEMON>は"
	line "元気すぎてこま"
	cont "るよ。"

	para "中でも@"
	text_ram wStringBuffer4
	text_start
	line "が一番大変で"
	line "遊ぶだけでぼくが"
	cont "くたくたになるよ。"
	done
