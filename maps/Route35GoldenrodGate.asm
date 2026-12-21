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
	db   "くらやみのほらあな は"
	next "べつのみちへ つうじる@"

GiftSpearowName:
	db "ケーイーエヌワイエー@"

GiftSpearowOTName:
	db "アールエーエヌディーワイ@"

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
	text "おっと ぼうず！"
	line "たのまれてくれないか？"
	para "メールを もった"
	line "ポケモンを ともだちに"
	cont "とどけて ほしいんだ。"
	para "31ばんどうろ にいる。"
	done

Route35GoldenrodGateRandyThanksText:
	text "やってくれるか！"
	line "たすかる よ！"
	para "ふとって て"
	line "いつも ねむそうな"
	cont "おじさん だから"
	cont "すぐ わかるぞ！"
	done

Route35GoldenrodGatePlayerReceivedAMonWithMailText:
	text "<PLAYER>は メールつき"
	line "ポケモンをうけとった。"
	done

Route35GoldenrodGateRandyWeirdTreeBlockingRoadText:
	text "よんでも いいけど"
	line "なくすなよ！ ばしょは"
	cont "31ばん どうろ だ！"
	para "さきに へんなきが"
	line "あったけど"
	cont "どいた かな？"
	done

Route35GoldenrodGateRandyCantCarryAnotherMonText:
	text "これいじょう"
	line "もてない みたいだな…"
	done

Route35GoldenrodGateRandyOhNeverMindThenText:
	text "そうか…しかたないな…"
	done

Route35GoldenrodGateRandySomethingForYourTroubleText:
	text "ありがとう！"
	line "とどけて くれたな！"
	para "おれいに これを"
	line "やる よ！"
	done

Route35GoldenrodGateRandyMyPalWasSnoozingRightText:
	text "やっぱり ねむそうに"
	line "してただろ？ ヘヘッ"
	cont "あたり だったな！"
	done

Route35GoldenrodGatePokefanFText:
	text "さきに へんな きが"
	line "じゃま してるんだ。"
	para "はなしかけると"
	line "くねくね うごくぞ。"
	para "ゼニガメじょうろ で"
	line "みずを かけたら"
	cont "いきなり あばれ"
	cont "だした らしい。"
	done

Route35GoldenrodGatePokefanFText_FoughtSudowoodo:
	text "ラジオの こもりうたが"
	line "すき なんだ。"
	done

Route35GoldenrodGateFisherText:
	text "せかいに なんしゅるい"
	line "ポケモンがいるのかな。"
	para "3ねんまえは"
	line "150しゅるい だった。"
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
