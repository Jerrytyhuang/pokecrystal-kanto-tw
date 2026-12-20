BillPhoneMornGreetingText:
	text "早安！"

	para "這裡是寶可夢寄放"
	line "系統管理服務中心"
	cont "。"
	done

BillPhoneDayGreetingText:
	text "你好！"

	para "這裡是寶可夢寄放"
	line "系統管理服務中心"
	cont "。"
	done

BillPhoneNiteGreetingText:
	text "晚安！"

	para "這裡是寶可夢寄放"
	line "系統管理服務中心"
	cont "。"
	done

BillPhoneGenericText:
	text "請問是哪位打來的"
	line "呢？"

	para "是<PLAY_G>嗎？"
	line "請稍等一下……"

	para "<……>"
	line "<……>"
	done

BillPhoneNotFullText:
	text "久等了！"

	para "<PLAY_G>，你的盒"
	line "子還能再放@"
	text_ram wStringBuffer3
	text "隻"
	cont "寶可夢喔。"

	para "快出門去把它裝滿"
	line "吧！"
	done

BillPhoneNearlyFullText:
	text "久等了！"

	para "<PLAY_G>，你的盒"
	line "子只剩下@"
	text_ram wStringBuffer3
	text "個"
	cont "空位了喔。"

	para "差不多該切換盒子"
	line "了呢。"
	done

BillPhoneFullText:
	text "久等了！"

	para "<PLAY_G>，你的盒"
	line "子已經滿了！"

	para "如果要繼續收服寶"
	line "可夢，記得要先切"
	cont "換盒子喔。"
	done

BillPhoneNewlyFullText:
	text "嗨，<PLAY_G>嗎？"
	line "是我，正輝啦！"

	para "謝謝你使用我開發"
	line "的寄放系統。"

	para "你剛才傳過來的那"
	line "隻寶可夢，把盒子"
	cont "裝滿囉。"

	para "如果想再收服寶可"
	line "夢，記得要先切換"
	cont "盒子喔。"

	para "先這樣，掰掰！"
	done
