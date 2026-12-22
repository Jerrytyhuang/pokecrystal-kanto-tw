	object_const_def
	const ROUTE35GOLDENRODGATE_RANDY
	const ROUTE35GOLDENRODGATE_POKEFAN_F
	const ROUTE35GOLDENRODGATE_FISHER

Route35GoldenrodGate_MapScripts:
	def_scene_scripts

	def_callbacks

RandyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_HP_UP_FROM_RANDY
	iftrue .gothpup
	checkevent EVENT_GAVE_KENYA
	iftrue .questcomplete
	checkevent EVENT_GOT_KENYA
	iftrue .alreadyhavekenya
	writetext Route35GoldenrodGateRandyAskTakeThisMonToMyFriendText
	yesorno
	iffalse .refused
	writetext Route35GoldenrodGateRandyThanksText
	promptbutton
	waitsfx
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .partyfull
	writetext Route35GoldenrodGatePlayerReceivedAMonWithMailText
	playsound SFX_KEY_ITEM
	waitsfx
	givepoke SPEAROW, 10, NO_ITEM, GiftSpearowName, GiftSpearowOTName
	givepokemail GiftSpearowMail
	setevent EVENT_GOT_KENYA
.alreadyhavekenya
	writetext Route35GoldenrodGateRandyWeirdTreeBlockingRoadText
	waitbutton
	closetext
	end

.partyfull
	writetext Route35GoldenrodGateRandyCantCarryAnotherMonText
	waitbutton
	closetext
	end

.refused
	writetext Route35GoldenrodGateRandyOhNeverMindThenText
	waitbutton
	closetext
	end

.questcomplete
	writetext Route35GoldenrodGateRandySomethingForYourTroubleText
	promptbutton
	verbosegiveitem HP_UP
	iffalse .bagfull
	setevent EVENT_GOT_HP_UP_FROM_RANDY
.gothpup
	writetext Route35GoldenrodGateRandyMyPalWasSnoozingRightText
	waitbutton
.bagfull
	closetext
	end

GiftSpearowMail:
	db FLOWER_MAIL
	db   "暗やみのほらあなは"
	next "べつの道へつうじる@"

GiftSpearowName:
	db "ひきゃく@"

GiftSpearowOTName:
	db "ヒキャク@"

	db 0 ; unused

Route35GoldenrodGatePokefanFScript:
	faceplayer
	opentext
	checkevent EVENT_FOUGHT_SUDOWOODO
	iftrue .FoughtSudowoodo
	writetext Route35GoldenrodGatePokefanFText
	waitbutton
	closetext
	end

.FoughtSudowoodo
	writetext Route35GoldenrodGatePokefanFText_FoughtSudowoodo
	waitbutton
	closetext
	end

Route35GoldenrodGateFisherScript:
	jumptextfaceplayer Route35GoldenrodGateFisherText

Route35GoldenrodGateRandyAskTakeThisMonToMyFriendText:
	text "おっとぼうず！たの"
	line "まれてくれないか？"
	para "メールを持<KOUGEKI>"
	line "<POKEMON>を友達にと"
	cont "どけてほしいんだ。"
	para "31<ROUTE>にいる。"
	done

Route35GoldenrodGateRandyThanksText:
	text "や<TM>くれるか！"
	line "たすかるよ！"
	para "ふと<TM>ていつもね"
	line "むそうなおじさんだ"
	cont "からすぐわかるぞ！"
	done

Route35GoldenrodGatePlayerReceivedAMonWithMailText:
	text "<PLAYER>はメール"
	line "つき<POKEMON>を"
	cont "うけと<KOUGEKI>。"
	done

Route35GoldenrodGateRandyWeirdTreeBlockingRoadText:
	text "よんでもいいけど"
	line "なくすなよ！場所は"
	cont "31ばん道路だ！"
	para "さきにへんなきが"
	line "あ<KOUGEKI>けどどいた"
	cont "かな？"
	done

Route35GoldenrodGateRandyCantCarryAnotherMonText:
	text "これ以上もてないみ"
	line "たいだな…"
	done

Route35GoldenrodGateRandyOhNeverMindThenText:
	text "そうか…しかたな"
	line "いな…"
	done

Route35GoldenrodGateRandySomethingForYourTroubleText:
	text "ありがとう！"
	line "とどけてくれたな！"
	para "おれいにこれをや"
	line "るよ！"
	done

Route35GoldenrodGateRandyMyPalWasSnoozingRightText:
	text "やっぱりねむそうに"
	line "してただろ？ヘヘッ"
	cont "あたりだ<KOUGEKI>な！"
	done

Route35GoldenrodGatePokefanFText:
	text "さきにへんなきが"
	line "じゃましてるんだ。"
	para "はなしかけると"
	line "くねくねうごくぞ。"
	para "ゼニガメじょうろで"
	line "みずをかけたらいき"
	cont "なりあばれだしたら"
	cont "しい。"
	done

Route35GoldenrodGatePokefanFText_FoughtSudowoodo:
	text "ラジオのこもりうた"
	line "がすきなんだ。"
	done

Route35GoldenrodGateFisherText:
	text "世界になん種類"
	line "<POKEMON>がいるの"
	cont "かな。"
	para "3ねんまえは150"
	line "種類だ<KOUGEKI>。"
	done

Route35GoldenrodGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  0, ROUTE_35, 1
	warp_event  5,  0, ROUTE_35, 2
	warp_event  4,  7, GOLDENROD_CITY, 12
	warp_event  5,  7, GOLDENROD_CITY, 12

	def_coord_events

	def_bg_events

	def_object_events
	object_event  0,  4, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RandyScript, -1
	object_event  6,  4, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route35GoldenrodGatePokefanFScript, -1
	object_event  3,  2, SPRITE_FISHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Route35GoldenrodGateFisherScript, -1
