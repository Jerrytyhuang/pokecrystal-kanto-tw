TiffanyAnswerPhoneText:
	text "もしもし？"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "あ <PLAY_G>。"
	line "おはよう。"
	done

TiffanyAnswerPhoneDayText:
	text "もしもし？"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "あ <PLAY_G>。"
	line "こんにちは。"
	done

TiffanyAnswerPhoneNiteText:
	text "もしもし？"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "あ <PLAY_G> "
	line "こんばんは。"
	done

TiffanyGreetText:
	text "<PLAY_G>？"

	para "おはよう わたし"
	line "@"
	text_ram wStringBuffer3
	text "。"
	done

TiffanyGreetDayText:
	text "<PLAY_G>？"

	para "やあ わたし"
	line "@"
	text_ram wStringBuffer3
	text "。"
	done

TiffanyGreetNiteText:
	text "<PLAY_G>？"

	para "こんばんは わたし"
	line "@"
	text_ram wStringBuffer3
	text "。"
	done

TiffanyGenericText:
	text "ポケモンたちは"
	line "げんきにしてる？"

	para "まいにちちゃんと"
	line "センターへつれて"
	cont "いってあげてね。"
	cont "ムリさせないで。"

	para "わたしの@"
	text_ram wStringBuffer4
	text_start
	line "がかわいくてげんき"
	cont "なのは まいにち"
	cont "センターへいってる"
	cont "からなのよ。"
	done
