WiltonAnswerPhoneText:
	text "你好，你打給了"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "啊，是<PLAY_G>。"
	done

WiltonAnswerPhoneDayText:
	text "你好，你打給了"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "啊，是<PLAY_G>吧"
	line "？"
	done

WiltonAnswerPhoneNiteText:
	text "你好，你打給了"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "啊，這不是"
	line "<PLAY_G>嗎。"
	done

WiltonGreetText:
	text "啊，我是@"
	text_ram wStringBuffer3
	text "……"

	para "現在方便嗎？"
	done

WiltonGreetDayText:
	text "啊，我是@"
	text_ram wStringBuffer3
	text "……"

	para "現在方便說話嗎？"
	done

WiltonGreetNiteText:
	text "啊，我是@"
	text_ram wStringBuffer3
	text "……"

	para "抱歉這麼晚打擾你"
	line "。"
	done

WiltonGenericText:
	text "你的寶可夢有長大"
	line "一點嗎？"

	para "我的@"
	text_ram wStringBuffer4
	text_start
	line "倒是長大了不少呢"
	cont "。"
	done
