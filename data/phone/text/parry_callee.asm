ParryAnswerPhoneText:
	text "おう！ おう！ わし"
	line "@"
	text_ram wStringBuffer3
	text "！"

	para "なんだ <PLAY_G>"
	line "かあ！"
	done

ParryAnswerPhoneDayText:
	text "おう！ おう！ わし"
	line "@"
	text_ram wStringBuffer3
	text "！"

	para "なんだ <PLAY_G>"
	line "かあ！"
	done

ParryAnswerPhoneNiteText:
	text "おう！ おう！ わし"
	line "@"
	text_ram wStringBuffer3
	text "！"

	para "なんだ <PLAY_G>"
	line "かあ！"
	done

ParryGreetText:
	text "<PLAY_G>、"
	line "@"
	text_ram wStringBuffer3
	text "！"

	para "あさごはん くったか？"
	line "？"
	done

ParryGreetDayText:
	text "<PLAY_G>、"
	line "@"
	text_ram wStringBuffer3
	text "！"

	para "ひるごはん くったか？"
	line "？"
	done

ParryGreetNiteText:
	text "<PLAY_G>、"
	line "@"
	text_ram wStringBuffer3
	text "！"

	para "ばんごはん くったか？"
	line "？"
	done

ParryGenericText:
	text "ポケモンは"
	line "げんきか？"

	para "わしと @"
	text_ram wStringBuffer4
	text_start
	line "は げんき いっぱい"
	cont "だぞ！ ハハハ！"
	done
