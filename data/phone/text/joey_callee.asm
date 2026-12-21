JoeyAnswerPhoneText:
	text "やあ、@"
	text_ram wStringBuffer3
	text "！"

	para "あ、<PLAYER>か？"
	line "元気にしてるか？"
	done

JoeyAnswerPhoneDayText:
	text "やあ、@"
	text_ram wStringBuffer3
	text "！"

	para "あ、<PLAYER>か？"
	line "元気にしてるか？"
	done

JoeyAnswerPhoneNiteText:
	text "やあ、@"
	text_ram wStringBuffer3
	text "！"

	para "あ、<PLAYER>か？"
	line "元気にしてるか？"
	done

JoeyGreetText:
	text "よお、<PLAYER>！"
	line "元気か？"

	para "おれだよ、@"
	text_ram wStringBuffer3
	text "、"
	line "いまひまか？"
	done

JoeyGreetDayText:
	text "よお、<PLAYER>！"
	line "どうしてる？"

	para "おれだよ、@"
	text_ram wStringBuffer3
	text "。"
	line "いまひまか？"
	done

JoeyGreetNiteText:
	text "よお、<PLAYER>！"
	line "元気か？"

	para "おれだよ、@"
	text_ram wStringBuffer3
	text "、"
	line "いまひまか？"
	done

JoeyGenericText:
	text "おまえのポケモンは"
	line "元気にしてるか？"

	para "おれの@"
	text_ram wStringBuffer4
	text_start
	line "いつもどおりやるき"
	cont "まんまんだぜ。"

	para "ただ一人のあいぼう"
	line "だからいっしょに"
	cont "つよくなるんだ！"
	done
