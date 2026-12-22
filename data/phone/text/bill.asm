BillPhoneMornGreetingText:
	text "おはようござい"
	line "ます！"

	para "こちらは<POKEMON>"
	line "あずかりシステム"
	cont "です！"
	done

BillPhoneDayGreetingText:
	text "こんにちは！"

	para "こちらは<POKEMON>"
	line "あずかりシステム"
	cont "です！"
	done

BillPhoneNiteGreetingText:
	text "こんばんは！"

	para "こちらは<POKEMON>"
	line "あずかりシステム"
	cont "です！"
	done

BillPhoneGenericText:
	text "どちらさまでしょ"
	line "うか？"

	para "<PLAY_G>ですか？"
	line "しょうしょうおま"
	cont "ちを…"

	para "<……><……>"
	done

BillPhoneNotFullText:
	text "おまたせしました！"

	para "<PLAY_G>の"
	line "ボックスはあと@"
	text_ram wStringBuffer3
	text "ひきの<POKEMON>がは"
	line "いりますよ。"

	para "じゃんじゃんつか"
	line "まえてくださいね！"
	done

BillPhoneNearlyFullText:
	text "おまたせしました！"

	para "<PLAY_G>の"
	line "ボックスはあと@"
	text_ram wStringBuffer3
	text "ひきしかはいりませ"
	line "んよ。"

	para "そろそろボックスを"
	line "かえたほうが"
	cont "いいよ。"
	done

BillPhoneFullText:
	text "おまたせしました！"

	para "<PLAY_G>の"
	line "ボックスはいっぱい"
	cont "です！"

	para "もっとつかまえる"
	line "ならボックスをか"
	cont "えてくださいね。"
	done

BillPhoneNewlyFullText:
	text "やあ<PLAY_G>か？"
	line "オレだマサキだよ！"

	para "いつもシステムを"
	line "いつもサンキュ！"

	para "さっきおく<KOUGEKI>や"
	line "つでボックスが"
	cont "いっぱいになっち"
	cont "ま<KOUGEKI>ぞ。"

	para "もっとつかまえる"
	line "ならボックスをか"
	cont "えてからにしてくれ"
	cont "よな。"

	para "じゃあまたな！"
	done
