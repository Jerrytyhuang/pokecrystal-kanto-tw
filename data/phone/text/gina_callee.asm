GinaAnswerPhoneText:
	text "もしもし？ わたし"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "あっ <PLAY_G>！"
	line "おはよう！"
	done

GinaAnswerPhoneDayText:
	text "もしもし？ わたし"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "あっ <PLAY_G>！"
	line "げんき してる？"
	done

GinaAnswerPhoneNiteText:
	text "もしもし？ わたし"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "あっ <PLAY_G>！"
	line "こんばんは！"
	done

GinaGreetText:
	text "<PLAY_G>かな？"

	para "わたし @"
	text_ram wStringBuffer3
	text "。"
	line "おはよう！"
	done

GinaGreetDayText:
	text "<PLAY_G>かな？"

	para "わたし @"
	text_ram wStringBuffer3
	text "。"
	line "いま いいかな？"
	cont "？"
	done

GinaGreetNiteText:
	text "<PLAY_G>かな？"

	para "わたし @"
	text_ram wStringBuffer3
	text "。"
	line "おしゃべり できる？"
	done

GinaGenericText:
	text "きみの ポケモン"
	line "まだ つよいの？"

	para "わたしは まいにち"
	line "@"
	text_ram wStringBuffer4
	text "と"
	cont "とっくん ちゅうよ。"
	done
