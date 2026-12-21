	object_const_def
	const RADIOTOWER1F_RECEPTIONIST
	const RADIOTOWER1F_LASS
	const RADIOTOWER1F_YOUNGSTER
	const RADIOTOWER1F_ROCKET
	const RADIOTOWER1F_LUCKYNUMBERMAN
	const RADIOTOWER1F_CARD_WOMAN

RadioTower1F_MapScripts:
	def_scene_scripts

	def_callbacks

RadioTower1FReceptionistScript:
	faceplayer
	opentext
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue .Rockets
	writetext RadioTower1FReceptionistWelcomeText
	waitbutton
	closetext
	end

.Rockets:
	writetext RadioTower1FReceptionistNoToursText
	waitbutton
	closetext
	end

RadioTower1FLuckyNumberManScript:
	faceplayer
	opentext
	writetext RadioTower1FLuckyNumberManAskToPlayText
	promptbutton
	special CheckLuckyNumberShowFlag
	iffalse .skip
	special ResetLuckyNumberShowFlag
.skip
	special PrintTodaysLuckyNumber
	checkflag ENGINE_LUCKY_NUMBER_SHOW
	iftrue .GameOver
	writetext RadioTower1FLuckyNumberManThisWeeksIdIsText
	promptbutton
	closetext
	applymovement RADIOTOWER1F_LUCKYNUMBERMAN, RadioTower1FLuckyNumberManGoToPCMovement
	opentext
	writetext RadioTower1FLuckyNumberManCheckIfMatchText
	promptbutton
	waitsfx
	writetext RadioTower1FLuckyNumberManDotDotDotText
	playsound SFX_DEX_FANFARE_20_49
	waitsfx
	promptbutton
	special CheckForLuckyNumberWinners
	closetext
	applymovement RADIOTOWER1F_LUCKYNUMBERMAN, RadioTower1FLuckyNumberManReturnToPlayerMovement
	opentext
	ifequal 1, .FirstPlace
	ifequal 2, .SecondPlace
	ifequal 3, .ThirdPlace
	sjump .NoPrize

.GameOver:
	writetext RadioTower1FLuckyNumberManComeAgainText
	waitbutton
	closetext
	end

.FirstPlace:
	writetext RadioTower1FLuckyNumberManPerfectMatchText
	playsound SFX_1ST_PLACE
	waitsfx
	promptbutton
	giveitem MASTER_BALL
	iffalse .BagFull
	itemnotify
	setflag ENGINE_LUCKY_NUMBER_SHOW
	sjump .GameOver

.SecondPlace:
	writetext RadioTower1FLuckyNumberManOkayMatchText
	playsound SFX_2ND_PLACE
	waitsfx
	promptbutton
	giveitem EXP_SHARE
	iffalse .BagFull
	itemnotify
	setflag ENGINE_LUCKY_NUMBER_SHOW
	sjump .GameOver

.ThirdPlace:
	writetext RadioTower1FLuckyNumberManWeakMatchText
	playsound SFX_3RD_PLACE
	waitsfx
	promptbutton
	giveitem PP_UP
	iffalse .BagFull
	itemnotify
	setflag ENGINE_LUCKY_NUMBER_SHOW
	sjump .GameOver

.NoPrize:
	writetext RadioTower1FLuckyNumberManNoneOfYourIDNumbersMatchText
	waitbutton
	closetext
	end

.BagFull:
	writetext RadioTower1FLuckyNumberManNoRoomForYourPrizeText
	waitbutton
	closetext
	end

RadioTower1FRadioCardWomanScript:
	faceplayer
	opentext
	checkflag ENGINE_RADIO_CARD
	iftrue .GotCard
	writetext RadioTower1FRadioCardWomanOfferQuizText
	yesorno
	iffalse .NoQuiz
	writetext RadioTower1FRadioCardWomanQuestion1Text
	yesorno
	iffalse .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion2Text
	yesorno
	iffalse .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion3Text
	yesorno
	iftrue .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion4Text
	yesorno
	iffalse .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanQuestion5Text
	yesorno
	iftrue .WrongAnswer
	playsound SFX_ELEVATOR_END
	waitsfx
	writetext RadioTower1FRadioCardWomanYouWinText
	promptbutton
	getstring STRING_BUFFER_4, .RadioCardText
	scall .ReceiveItem
	writetext RadioTower1FPokegearIsARadioText
	promptbutton
	setflag ENGINE_RADIO_CARD
.GotCard:
	writetext RadioTower1FRadioCardWomanTuneInText
	waitbutton
	closetext
	end

.RadioCardText:
	db "アールエーディーアイオー シーエーアールディー@"

.ReceiveItem:
	jumpstd ReceiveItemScript
	end

.WrongAnswer:
	playsound SFX_WRONG
	writetext RadioTower1FRadioCardWomanWrongAnswerText
	waitbutton
	closetext
	end

.NoQuiz:
	writetext RadioTower1FRadioCardWomanNotTakingQuizText
	waitbutton
	closetext
	end

RadioTower1FLassScript:
	jumptextfaceplayer RadioTower1FLassText

RadioTower1FYoungsterScript:
	jumptextfaceplayer RadioTower1FYoungsterText

TrainerGruntM3:
	trainer GRUNTM, GRUNTM_3, EVENT_BEAT_ROCKET_GRUNTM_3, GruntM3SeenText, GruntM3BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM3AfterBattleText
	waitbutton
	closetext
	end

RadioTower1FDirectory:
	jumptext RadioTower1FDirectoryText

RadioTower1FLuckyChannelSign:
	jumptext RadioTower1FLuckyChannelSignText

RadioTower1FLuckyNumberManGoToPCMovement:
	step RIGHT
	turn_head UP
	step_end

RadioTower1FLuckyNumberManReturnToPlayerMovement:
	step LEFT
	turn_head UP
	step_end

RadioTower1FReceptionistWelcomeText:
	text "いらっしゃいませ！"
	done

RadioTower1FReceptionistNoToursText:
	text "もうしわけありませ"
	line "ん"
	cont "今日は見学できませ"
	cont "ん"
	done

RadioTower1FLuckyNumberManAskToPlayText:
	text "こんにちは"
	line "ラッキー"
	cont "ナンバーショーです"
	cont "！"
	para "ポケモンのアイディ"
	line "ー番号を"
	cont "確認しますか？"
	para "見事あたれば"
	line "賞品をプレゼント！"
	done

RadioTower1FLuckyNumberManThisWeeksIdIsText:
	text "今週の番号は"
	line "@"
	text_ram wStringBuffer3
	text "。"
	done

RadioTower1FLuckyNumberManCheckIfMatchText:
	text "あたっているか"
	line "調べてみましょう！"
	done

RadioTower1FLuckyNumberManDotDotDotText:
	text "<……>"
	line "<……>"
	done

RadioTower1FLuckyNumberManComeAgainText:
	text "また来週"
	line "ちょうせんしてくだ"
	cont "さいね！"
	done

RadioTower1FLuckyNumberManPerfectMatchText:
	text "わあ！5ケタ"
	line "すべていっちです！"
	para "特賞が出ました！"
	para "マスターボールどう"
	line "ぞ"
	done

RadioTower1FLuckyNumberManOkayMatchText:
	text "おっ 下3ケタいっち"
	line "！"
	cont "！"
	para "2等のがくしゅう"
	line "そうちをどうぞ！"
	done

RadioTower1FLuckyNumberManWeakMatchText:
	text "あっ 下2ケタいっち"
	line "！"
	cont "！"
	para "3等のポイントアッ"
	line "プ"
	cont "をどうぞ！"
	done

RadioTower1FLuckyNumberManNoneOfYourIDNumbersMatchText:
	text "残念ですがいっちし"
	line "た"
	cont "アイディーはありま"
	cont "せんでした"
	done

RadioTower1FLuckyNumberManNoRoomForYourPrizeText:
	text "バッグがいっぱいで"
	line "受け取れませんよ。"
	para "空きを作ってから"
	line "また来てくださいね"
	cont "。"
	done

RadioTower1FRadioCardWomanOfferQuizText:
	text "ただいま特別クイズ"
	line "をかいさい中です！"
	para "5問続けて正解で"
	line "ラジオカードしんて"
	cont "い！"
	para "ポケギアにさせば"
	line "いつでもどこでも"
	cont "ラジオがきけますよ"
	cont "！"
	para "ちょうせんしますか"
	line "？"
	done

RadioTower1FRadioCardWomanQuestion1Text:
	text "第1問:"
	para "朝にしか出てこない"
	line "ポケモンはいる？"
	done

RadioTower1FRadioCardWomanQuestion2Text:
	text "正解！第2問:"
	para "これは本当？"
	para "「ショップではきの"
	line "み"
	cont "は買えない。」"
	done

RadioTower1FRadioCardWomanQuestion3Text:
	text "大正解！第3問:"
	para "ひでんマシン01は"
	line "フラッシュである？"
	done

RadioTower1FRadioCardWomanQuestion4Text:
	text "いい調子！第4問:"
	line "どうぞ！"
	para "キキョウジムの"
	line "とり使いリーダーの"
	cont "名前はハヤト？"
	done

RadioTower1FRadioCardWomanQuestion5Text:
	text "すごい！また正解！"
	line "最後の問題です:"
	para "コガネゲームコーナ"
	line "ー"
	cont "のスロットのえがら"
	cont "に"
	cont "ヒトカゲはある？"
	done

RadioTower1FRadioCardWomanYouWinText:
	text "ピンポーン！"
	line "全問正解"
	cont "！"
	para "賞品のラジオカード"
	line "を"
	cont "どうぞ！"
	done

RadioTower1FPokegearIsARadioText:
	text "<PLAYER>のポケギア"
	line "がラジオとして"
	cont "使えるようになった"
	cont "！"
	done

RadioTower1FRadioCardWomanTuneInText:
	text "これからもラジオを"
	line "よろしくおねがいし"
	cont "ます"
	done

RadioTower1FRadioCardWomanWrongAnswerText:
	text "あーっ 残念はずれ"
	line "！"
	cont "またちょうせんして"
	cont "ね。"
	cont "！"
	done

RadioTower1FRadioCardWomanNotTakingQuizText:
	text "そうですか。気が"
	line "向いたらまたどうぞ"
	cont "。"
	cont "。"
	done

RadioTower1FLassText:
	text "マイクっていいディ"
	line "ージェイね"
	cont "あまい声でうっとり"
	cont "しちゃうわ！"
	done

RadioTower1FYoungsterText:
	text "ポケモン講座の"
	line "クルミちゃん大好き"
	cont "！"
	para "まだ声しかきいたこ"
	line "と"
	cont "ないんだけどね。"
	done

GruntM3SeenText:
	text "ラジオとうを"
	line "乗っ取ったぜ！"
	para "ロケット団の本当の"
	line "おそろしさを教えて"
	cont "やる"
	cont "！"
	para "おれたちの強さを"
	line "思い知らせてやる！"
	done

GruntM3BeatenText:
	text "強いな！おまえには"
	line "注意しないとな……"
	done

GruntM3AfterBattleText:
	text "計画がじゃまされる"
	line "。"
	cont "ほかのやつらに"
	cont "知らせないと……"
	done

RadioTower1FDirectoryText:
	text "1階 うけつけ"
	line "2階 はんばいぶ"
	para "3階 じんじぶ"
	line "4階 せいさくぶ"
	para "5階 きょくちょう室"
	done

RadioTower1FLuckyChannelSignText:
	text "ラッキーチャンネル"
	line "！"
	para "アイディー番号で賞"
	line "品を"
	cont "当てよう！"
	para "どんどん効果んして"
	line "いろんなアイディー"
	cont "番号を"
	cont "集めよう！"
	done

RadioTower1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 11
	warp_event  3,  7, GOLDENROD_CITY, 11
	warp_event 15,  0, RADIO_TOWER_2F, 2

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, RadioTower1FDirectory
	bg_event 13,  0, BGEVENT_READ, RadioTower1FLuckyChannelSign

	def_object_events
	object_event  5,  6, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower1FReceptionistScript, -1
	object_event 16,  4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower1FLassScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 15,  4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RadioTower1FYoungsterScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 14,  1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM3, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  8,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, RadioTower1FLuckyNumberManScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 12,  6, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTower1FRadioCardWomanScript, EVENT_GOLDENROD_CITY_CIVILIANS
