BillPhoneMornGreetingText:
	text "おはようございます！"

	para "こちらはポケモン"
	line "あずかりシステムです！"
	cont "。"
	done

BillPhoneDayGreetingText:
	text "こんにちは！"

	para "こちらはポケモン"
	line "あずかりシステムです！"
	cont "。"
	done

BillPhoneNiteGreetingText:
	text "こんばんは！"

	para "こちらはポケモン"
	line "あずかりシステムです！"
	cont "。"
	done

BillPhoneGenericText:
	text "どちらさまで"
	line "しょうか？"

	para "<PLAY_G>ですか？"
	line "しょうしょうおまちを…"

	para "<……>"
	line "<……>"
	done

BillPhoneNotFullText:
	text "おまたせしました！"

	para "<PLAY_G>のボックスは"
	line "あと@"
	text_ram wStringBuffer3
	text "ひきの"
	cont "ポケモンがはいりますよ。"

	para "じゃんじゃんつかまえて"
	line "くださいね！"
	done

BillPhoneNearlyFullText:
	text "おまたせしました！"

	para "<PLAY_G>のボックスは"
	line "あと@"
	text_ram wStringBuffer3
	text "ひきしか"
	cont "はいりませんよ。"

	para "そろそろボックスを"
	line "かえたほうがいいよ。"
	done

BillPhoneFullText:
	text "おまたせしました！"

	para "<PLAY_G>のボックスは"
	line "いっぱいです！"

	para "もっとつかまえるなら"
	line "ボックスをかえて"
	cont "くださいね。"
	done

BillPhoneNewlyFullText:
	text "やあ <PLAY_G>か？"
	line "オレだ マサキだよ！"

	para "いつもシステムを"
	line "いつもサンキュ！"

	para "さっきおくったやつで"
	line "ボックスがいっぱいに"
	cont "なっちまったぞ。"

	para "もっとつかまえるなら"
	line "ボックスをかえてからに"
	cont "してくれよな。"

	para "じゃあ またな！"
	done
