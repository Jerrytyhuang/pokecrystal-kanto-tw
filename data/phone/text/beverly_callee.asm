BeverlyAnswerPhoneText:
	text "你好，我是"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "啊！早安，"
	line "<PLAYER>。"
	done

BeverlyAnswerPhoneDayText:
	text "你好，我是"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "啊！你好，"
	line "<PLAYER>。"
	done

BeverlyAnswerPhoneNiteText:
	text "你好，我是"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "啊！晚安，"
	line "<PLAYER>。"
	done

BeverlyGreetText:
	text "你好，<PLAYER>。"
	line "早安。"

	para "我是@"
	text_ram wStringBuffer3
	text "。"
	line "你還在睡嗎？"
	done

BeverlyGreetDayText:
	text "嗨，<PLAYER>。"
	line "我是@"
	text_ram wStringBuffer3
	text "。"

	para "最近過得好嗎？"
	done

BeverlyGreetNiteText:
	text "嗨，<PLAYER>。"
	line "我是@"
	text_ram wStringBuffer3
	text "。"

	para "你還醒著嗎？"
	done

BeverlyGenericText:
	text "你的寶可夢們都開"
	line "心嗎？"

	para "我的@"
	text_ram wStringBuffer4
	text_start
	line "很健康，每天都吃"
	cont "很多呢。"
	done
