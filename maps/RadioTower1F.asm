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
	db "ラジオカード@"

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
	text "ようこそ！"
	done

RadioTower1FReceptionistNoToursText:
	text "<……>ようこそ申し"
	line "訳ありませんが"
	cont "いまはけんがくで"
	cont "きないんです"
	done

RadioTower1FLuckyNumberManAskToPlayText:
	text "はいこちらひきか"
	line "えじょです"
	para "あなたの<POKEMON>の"
	line "アイディナンバーで"
	cont "うんがよければしょ"
	cont "うひんゲット！"
	para "見事あたれば"
	line "賞品をプレゼント！"
	done

RadioTower1FLuckyNumberManThisWeeksIdIsText:
	text "こんしゅうの番号は@"
	text_ram wStringBuffer3
	text "。"
	done

RadioTower1FLuckyNumberManCheckIfMatchText:
	text "それではさっそく"
	line "チェックしてみ"
	cont "ましょう"
	done

RadioTower1FLuckyNumberManDotDotDotText:
	text "<……><……><……><……>…"
	line "<……><……><……><……>…"
	cont "<……>"
	done

RadioTower1FLuckyNumberManComeAgainText:
	text "次のはっぴょうを"
	line "おたのしみにおまち"
	cont "ください"
	done

RadioTower1FLuckyNumberManPerfectMatchText:
	text "ななんと5ケタ"
	line "あ<TM>ます！1と"
	cont "う！1とうです！"
	para "1とうしょうひんは"
	line "マスターボール"
	cont "です！"
	para "マスターボールどう"
	line "ぞ"
	done

RadioTower1FLuckyNumberManOkayMatchText:
	text "なんとしも3ケタ"
	line "あ<TM>ます！2と"
	cont "うです！"
	para "2とうしょうひんは"
	line "がくしゅうそうち"
	cont "です！"
	done

RadioTower1FLuckyNumberManWeakMatchText:
	text "しも2ケタあ<TM>"
	line "ました！3とうが"
	cont "あたりました！"
	para "3とうしょうひんは"
	line "ポイントアップ"
	cont "です！"
	done

RadioTower1FLuckyNumberManNoneOfYourIDNumbersMatchText:
	text "残念ながらすべては"
	line "ずれでした"
	done

RadioTower1FLuckyNumberManNoRoomForYourPrizeText:
	text "にもつがいっぱいの"
	line "ようですねにもつを"
	cont "へらしてはやめに"
	cont "おこしください"
	para "空きを作<TM>からま"
	line "た来てくださいね。"
	done

RadioTower1FRadioCardWomanOfferQuizText:
	text "ただいまキャン"
	line "ぺーンちゅう！"
	para "クイズに5もんつづ"
	line "けてせいかいすると"
	cont "ラジオカードを"
	cont "プレゼント！"
	para "ポケギアにさせば"
	line "いつでもどこでも"
	cont "ラジオがきけます"
	cont "クイズにちょうせん"
	cont "しますか？"
	para "ちょうせんし"
	line "ますか？"
	done

RadioTower1FRadioCardWomanQuestion1Text:
	text "ではだい1もん！"
	para "朝しかでない"
	line "<POKEMON>っ<WATASHI>？"
	done

RadioTower1FRadioCardWomanQuestion2Text:
	text "せいかいですじゃあ"
	line "だい2もん！"
	para "きのみ<TM>おみせで"
	line "かえない？"
	para "「ショップではきの"
	line "み"
	cont "は買えない。」"
	done

RadioTower1FRadioCardWomanQuestion3Text:
	text "せいかいですつづい"
	line "てだい3もん！"
	para "ひでんマシン01の"
	line "わざはいあいぬき？"
	done

RadioTower1FRadioCardWomanQuestion4Text:
	text "またまたせいかいで"
	line "はだい4もん！"
	para "キキョウシティの"
	line "<POKEMON>ジムと"
	cont "り<POKEMON>をあや"
	cont "つるりーダーの"
	cont "名前はハヤト？"
	done

RadioTower1FRadioCardWomanQuestion5Text:
	text "すごーい！いよいよ"
	line "最後の問題よ"
	para "コガネシティの"
	line "ゲームコー"
	cont "ナースロットに"
	cont "ヒトカゲのえはつか"
	cont "われ<WATASHI>？"
	done

RadioTower1FRadioCardWomanYouWinText:
	text "ぜんもんせいか"
	line "いおめでとうござい"
	cont "ます！しょうひんの"
	cont "ラジオカードです！"
	para "賞品のラジオカード"
	line "を"
	cont "どうぞ！"
	done

RadioTower1FPokegearIsARadioText:
	text "<PLAYER>の"
	line "<POKEMON>ギアで"
	cont "ラジオがきけるよう"
	cont "にな<KOUGEKI>！"
	done

RadioTower1FRadioCardWomanTuneInText:
	text "私たちのばんぐみ"
	line "いつでも聞いてたの"
	cont "しんでね！"
	done

RadioTower1FRadioCardWomanWrongAnswerText:
	text "あらあらまちがっち"
	line "ゃいましたね残念ま"
	cont "たのちょうせんをど"
	cont "うぞ！"
	done

RadioTower1FRadioCardWomanNotTakingQuizText:
	text "そうですかきが"
	line "むいたらいらしてく"
	cont "ださいね"
	done

RadioTower1FLassText:
	text "ディージェイと"
	line "い<KOUGEKI>らセージよ"
	cont "ね！あのあまいこえ"
	cont "とい<KOUGEKI>ら<……>"
	done

RadioTower1FYoungsterText:
	text "ぼくは<POKEMON>こう"
	line "ざのクルミちゃんが"
	cont "すきだな！"
	para "<……>声しか知らな"
	line "いけど"
	done

GruntM3SeenText:
	text "ついにラジオと"
	line "うをのっと<KOUGEKI>！"
	cont "<ROCKET>のおそ"
	cont "ろしさをぜんこくに"
	cont "しらせてやるのだ！"
	para "まずはおまえに"
	line "おれたちのおそろし"
	cont "さをおもいしらせて"
	cont "やる！"
	para "おれたちの強さを"
	line "思い知らせてやる！"
	done

GruntM3BeatenText:
	text "ここいつは強い<……>"
	line "よ宇宙いだな"
	done

GruntM3AfterBattleText:
	text "おまえつよすぎる"
	done

RadioTower1FDirectoryText:
	text "1かい<……>うけつけ"
	line "2かい<……>えいぎょ"
	cont "うぶ3かい<……>そう"
	cont "むぶ4かい<……>せい"
	cont "さくしつ5かい<……>"
	cont "きょくちょうしつ"
	para "3階 じんじぶ"
	line "4階 せいさくぶ"
	para "5階 きょくちょう室"
	done

RadioTower1FLuckyChannelSignText:
	text "ラッキーチャンネル"
	line "！あなたの<POKEMON>"
	cont "なんばん？"
	para "<POKEMON>交換して"
	line "いろんな番号あつめ"
	cont "よう！"
	para "どんどん交換して"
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
