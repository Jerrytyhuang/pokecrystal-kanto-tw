GavenAnswerPhoneText:
	text "你好，我是"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "嗨，<PLAY_G>！"
	line "早安！"
	done

GavenAnswerPhoneDayText:
	text "你好，我是"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "嗨，<PLAY_G>！"
	done

GavenAnswerPhoneNiteText:
	text "你好，我是"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "嗨，<PLAY_G>！"
	line "晚安！"
	done

GavenGreetText:
	text "<PLAY_G>，早安！"

	para "是我，@"
	text_ram wStringBuffer3
	text "。"
	line "最近還好嗎？"
	done

GavenGreetDayText:
	text "嗨，<PLAY_G>！"

	para "是我，@"
	text_ram wStringBuffer3
	text "。"
	line "最近還好嗎？"
	done

GavenGreetNiteText:
	text "<PLAY_G>，晚安！"

	para "是我，@"
	text_ram wStringBuffer3
	text "。"
	line "最近還好嗎？"
	done

GavenGenericText:
	text "你的寶可夢們還好"
	line "嗎？"

	para "我的@"
	text_ram wStringBuffer4
	text_start
	line "狀況還是一如既往"
	cont "地絕佳。"

	para "我們一起努力，成"
	line "為寶可夢冠軍吧！"
	done
