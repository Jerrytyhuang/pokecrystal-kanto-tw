DerekAnswerPhoneText:
	text "嗨，<PLAY_G>嗎？"

	para "早安皮卡。最近好"
	line "嗎皮卡？"
	done

DerekAnswerPhoneDayText:
	text "嗨，<PLAY_G>嗎？"

	para "你好皮卡，最近好"
	line "嗎皮卡？"
	done

DerekAnswerPhoneNiteText:
	text "嗨，<PLAY_G>嗎？"

	para "晚安皮卡，最近好"
	line "嗎皮卡？"
	done

DerekGreetText:
	text "<PLAY_G>皮卡，"
	line "早安！"

	para "我是@"
	text_ram wStringBuffer3
	text "，"
	line "你好嗎皮卡？"
	done

DerekGreetDayText:
	text "<PLAY_G>皮卡，"
	line "你好皮卡！"

	para "我是@"
	text_ram wStringBuffer3
	text "，"
	line "你好嗎皮卡？"
	done

DerekGreetNiteText:
	text "<PLAY_G>皮卡，"
	line "晚安！"

	para "我是@"
	text_ram wStringBuffer3
	text "。"
	line "你還醒著嗎皮卡？"
	done

DerekGenericText:
	text "你一定要聽我說！"
	line "我心愛的"
	cont "@"
	text_ram wStringBuffer4
	text_start
	para "看著我露出笑容了"
	line "！"

	para "這一定是因為我們"
	line "心靈相通的關係！"
	done
