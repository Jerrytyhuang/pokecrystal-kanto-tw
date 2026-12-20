WadeAnswerPhoneText:
	text "喂？我是"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "啊，嗨，<PLAY_G>！"
	line "早安！"
	done

WadeAnswerPhoneDayText:
	text "喂？我是"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "啊，嗨，<PLAY_G>！"
	done

WadeAnswerPhoneNiteText:
	text "喂？我是"
	line "@"
	text_ram wStringBuffer3
	text "。"

	para "啊，嗨，<PLAY_G>！"
	line "晚安！"
	done

WadeGreetText:
	text "<PLAY_G>，早安！"

	para "是我，@"
	text_ram wStringBuffer3
	text "。"
	line "外面天氣真好吧？"
	done

WadeGreetDayText:
	text "<PLAY_G>，你好呀"
	line "！"

	para "是我，@"
	text_ram wStringBuffer3
	text "。"
	line "外面天氣真好吧？"
	done

WadeGreetNiteText:
	text "晚安，<PLAY_G>！"

	para "是我，@"
	text_ram wStringBuffer3
	text "。"
	line "你還醒著嗎？"
	done

WadeGenericText:
	text "你的寶可夢們還好"
	line "嗎？"

	para "我的寶可夢精力過"
	line "剩，讓我好傷腦筋"
	cont "。"

	para "其中@"
	text_ram wStringBuffer4
	text_start
	line "是最難應付的，"
	cont "陪牠玩都快累死我"
	cont "了。"
	done
