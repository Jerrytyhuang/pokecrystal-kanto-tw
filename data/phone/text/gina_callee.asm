GinaAnswerPhoneText:
	text "喂？我是"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "啊，<PLAY_G>！"
	line "早安！"
	done

GinaAnswerPhoneDayText:
	text "喂？我是"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "啊，<PLAY_G>！"
	line "嗨，最近好嗎？"
	done

GinaAnswerPhoneNiteText:
	text "喂？我是"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "啊，<PLAY_G>！"
	line "晚安！"
	done

GinaGreetText:
	text "<PLAY_G>嗎？"

	para "我是@"
	text_ram wStringBuffer3
	text "。"
	line "早安！"
	done

GinaGreetDayText:
	text "<PLAY_G>嗎？"

	para "我是@"
	text_ram wStringBuffer3
	text "。"
	line "現在方便講電話嗎"
	cont "？"
	done

GinaGreetNiteText:
	text "<PLAY_G>嗎？"

	para "我是@"
	text_ram wStringBuffer3
	text "。"
	line "有空聊聊天嗎？"
	done

GinaGenericText:
	text "你的寶可夢們還是"
	line "那麼強嗎？"

	para "我每天都跟"
	line "@"
	text_ram wStringBuffer4
	text "一起"
	cont "訓練喔。"
	done
