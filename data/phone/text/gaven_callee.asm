GavenAnswerPhoneText:
	text "もしもし "
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "やあ <PLAY_G>！"
	line "おはよう！"
	done

GavenAnswerPhoneDayText:
	text "もしもし "
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "やあ <PLAY_G>！"
	done

GavenAnswerPhoneNiteText:
	text "もしもし "
	line "@"
	text_ram wStringBuffer3
	text "……"

	para "やあ <PLAY_G>！"
	line "こんばんは！"
	done

GavenGreetText:
	text "<PLAY_G> おはよう"

	para "ぼくだよ @"
	text_ram wStringBuffer3
	text "。"
	line "げんきにしてるかい？"
	done

GavenGreetDayText:
	text "やあ <PLAY_G>！"

	para "ぼくだよ @"
	text_ram wStringBuffer3
	text "。"
	line "げんきにしてるかい？"
	done

GavenGreetNiteText:
	text "<PLAY_G> こんばんは"

	para "ぼくだよ @"
	text_ram wStringBuffer3
	text "。"
	line "げんきにしてるかい？"
	done

GavenGenericText:
	text "ポケモンたちは"
	line "げんきにしてるかい？"

	para "ぼくの@"
	text_ram wStringBuffer4
	text_start
	line "はいつもどおり"
	cont "ぜっこうちょうさ。"

	para "おたがいチャンピオン"
	line "めざしてがんばろう"
	done
