BillPhoneMornGreetingText:
	text "おはようございま"
	line "す！"

	para "こちらはポケモンあ"
	line "ずかりシステムで"
	cont "す！。"
	done

BillPhoneDayGreetingText:
	text "こんにちは！"

	para "こちらはポケモンあ"
	line "ずかりシステムで"
	cont "す！。"
	done

BillPhoneNiteGreetingText:
	text "こんばんは！"

	para "こちらはポケモンあ"
	line "ずかりシステムで"
	cont "す！。"
	done

BillPhoneGenericText:
	text "どちらさまで"
	line "しょうか？"

	para "<PLAY_G>ですか？"
	line "しょうしょうおまち"
	cont "を…"

	para "<……>"
	line "<……>"
	done

BillPhoneNotFullText:
	text "おまたせしました！"

	para "<PLAY_G>のボックス"
	line "はあと@"
	text_ram wStringBuffer3
	text "ひきのポ"
	cont "ケモンが入ります"
	cont "よ。"

	para "じゃんじゃんつかま"
	line "えてくださいね！"
	done

BillPhoneNearlyFullText:
	text "おまたせしました！"

	para "<PLAY_G>のボックス"
	line "はあと@"
	text_ram wStringBuffer3
	text "ひきしか"
	cont "入りませんよ。"

	para "そろそろボックスを"
	line "かえたほうがいい"
	cont "よ。"
	done

BillPhoneFullText:
	text "おまたせしました！"

	para "<PLAY_G>のボックス"
	line "はいっぱいです！"

	para "もっとつかまえるな"
	line "らボックスをかえて"
	cont "くださいね。"
	done

BillPhoneNewlyFullText:
	text "やあ、<PLAY_G>か？"
	line "オレだ、マサキだ"
	cont "よ！"

	para "いつもシステムを"
	line "いつもサンキュ！"

	para "さっきおくったやつ"
	line "でボックスがいっぱ"
	cont "いになっちまった"
	cont "ぞ。"

	para "もっとつかまえるな"
	line "らボックスをかえて"
	cont "からにしてくれよ"
	cont "な。"

	para "じゃあ、またな！"
	done
