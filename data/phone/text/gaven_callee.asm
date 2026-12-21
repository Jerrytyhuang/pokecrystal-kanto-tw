GavenAnswerPhoneText:
	text "もしもし、"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "やあ、<PLAY_G>！"
	line "おはよう！"
	done

GavenAnswerPhoneDayText:
	text "もしもし、"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "やあ、<PLAY_G>！"
	done

GavenAnswerPhoneNiteText:
	text "もしもし、"
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "やあ、<PLAY_G>！"
	line "こんばんは！"
	done

GavenGreetText:
	text "<PLAY_G>、おはよう"

	para "ぼくだよ、@"
	text_ram wStringBuffer3
	text "。"
	line "元気にしてるかい？"
	done

GavenGreetDayText:
	text "やあ、<PLAY_G>！"

	para "ぼくだよ、@"
	text_ram wStringBuffer3
	text "。"
	line "元気にしてるかい？"
	done

GavenGreetNiteText:
	text "<PLAY_G>、こんばん"
	line "は"

	para "ぼくだよ、@"
	text_ram wStringBuffer3
	text "。"
	line "元気にしてるかい？"
	done

GavenGenericText:
	text "ポケモンたちは"
	line "元気にしてるかい？"

	para "ぼくの@"
	text_ram wStringBuffer4
	text_start
	line "はいつもどおり"
	cont "絶好調さ。"

	para "おたがいチャンピオ"
	line "ン目指してがんばろ"
	cont "う"
	done
