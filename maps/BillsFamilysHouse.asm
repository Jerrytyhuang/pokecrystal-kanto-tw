	object_const_def
	const BILLSFAMILYSHOUSE_BILL
	const BILLSFAMILYSHOUSE_POKEFAN_F
	const BILLSFAMILYSHOUSE_TWIN

BillsFamilysHouse_MapScripts:
	def_scene_scripts

	def_callbacks

BillScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_EEVEE
	iftrue .GotEevee
	writetext BillTakeThisEeveeText
	yesorno
	iffalse .Refused
	writetext BillImCountingOnYouText
	promptbutton
	waitsfx
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, .NoRoom
	writetext ReceivedEeveeText
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke EEVEE, 20
	setevent EVENT_GOT_EEVEE
	writetext BillEeveeMayEvolveText
	waitbutton
	closetext
	end

.NoRoom:
	writetext BillPartyFullText
	waitbutton
	closetext
	end

.Refused:
	writetext BillNoEeveeText
	waitbutton
	closetext
	end

.GotEevee:
	writetext BillPopWontWorkText
	waitbutton
	closetext
	end

BillsMomScript:
	faceplayer
	opentext
	checkevent EVENT_MET_BILL
	iffalse .HaventMetBill
	writetext BillsMomText_BeforeEcruteak
	waitbutton
	closetext
	end

.HaventMetBill:
	writetext BillsMomText_AfterEcruteak
	waitbutton
	closetext
	end

BillsYoungerSisterScript:
	faceplayer
	opentext
	checkcellnum PHONE_BILL
	iftrue .GotBillsNumber
	writetext BillsYoungerSisterUsefulNumberText
	askforphonenumber PHONE_BILL
	ifequal PHONE_CONTACTS_FULL, .NoRoom
	ifequal PHONE_CONTACT_REFUSED, .Refused
	waitsfx
	addcellnum PHONE_BILL
	writetext RecordedBillsNumberText
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	promptbutton
.GotBillsNumber:
	writetext BillsYoungerSisterStorageSystemText
	waitbutton
	closetext
	end

.Refused:
	writetext BillsYoungerSisterRefusedNumberText
	waitbutton
	closetext
	end

.NoRoom:
	writetext BillsYoungerSisterPhoneFullText
	promptbutton
	sjump .Refused

BillsHouseBookshelf1:
	jumpstd PictureBookshelfScript

BillsHouseBookshelf2:
	jumpstd MagazineBookshelfScript

BillsHouseRadio:
	jumpstd Radio2Script

BillTakeThisEeveeText:
	text "マサキ:やあ"
	line "<PLAYER>この"
	cont "イーブイをもら<TM>"
	cont "くれないか。"
	para "タイムカプセルを"
	line "ちょうせいしてたら"
	cont "きたんだ"
	para "だれかがめんどうを"
	line "みないとでもそとに"
	cont "でるのはにがて。"
	para "いっしょにぼうけ"
	line "んしてくれないか"
	cont "<PLAYER>？"
	done

BillImCountingOnYouText:
	text "マサキ:ひきうけて"
	line "くれると思<KOUGEKI>よ！"
	para "や<KOUGEKI>ね！やっぱり"
	line "きみでよか<KOUGEKI>よ！"
	para "それじゃあよろ"
	line "しく！大切にして"
	cont "や<TM>な！"
	done

ReceivedEeveeText:
	text "<PLAYER>は"
	line "イーブイ！"
	done

BillEeveeMayEvolveText:
	text "マサキ:ウツギ"
	line "博士がイーブイに"
	cont "は新しいしんかが"
	cont "あるとい<TM>た"
	done

BillPartyFullText:
	text "あっま<TM>くれ。"
	line "てもちの<POKEMON>が"
	cont "いっぱいみたい"
	cont "だぞ。"
	done

BillNoEeveeText:
	text "うーん<……>こま<KOUGEKI>"
	line "な<……>"
	done

BillPopWontWorkText:
	text "マサキ:うちのおや"
	line "じはたらかないで"
	cont "遊んでばかりで"
	cont "こまるよ<……>"
	done

BillsMomText_BeforeEcruteak:
	text "あら<POKEMON>あつ"
	line "め？むすこのマサキ"
	cont "ならそのせんもんか"
	cont "なのよ。"
	para "さっき"
	line "エンジュシティの"
	cont "センターによばれた"
	para "しゅじんはだれに"
	line "もよばれないのに"
	cont "ゲームコーナーへ"
	cont "い<KOUGEKI>わ<……>"
	done

BillsMomText_AfterEcruteak:
	text "しゅじんは昔"
	line "<POKEMON>マニアと"
	cont "よばれてたのマサキ"
	cont "はお父さんにに"
	cont "たのね。"
	done

BillsYoungerSisterUsefulNumberText:
	text "きみ<TRAINER>？"
	para "それなら便利な"
	line "電話番号をあげ"
	cont "るよ！"
	done

RecordedBillsNumberText:
	text "<PLAYER>はマサキ"
	line "の番号をとうろく！"
	done

BillsYoungerSisterRefusedNumberText:
	text "あには<POKEMON>の"
	line "<PC>システムを"
	cont "作<KOUGEKI>の。番号を教"
	cont "えたか<KOUGEKI>のに<……>"
	done

BillsYoungerSisterPhoneFullText:
	text "電話帳がいっぱい"
	line "だよ。"
	done

BillsYoungerSisterStorageSystemText:
	text "あにのマサキは"
	line "<PC>のあずか"
	cont "りシステムを"
	cont "作<KOUGEKI>よ！"
	done

BillsFamilysHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 4
	warp_event  3,  7, GOLDENROD_CITY, 4

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, BillsHouseBookshelf2
	bg_event  1,  1, BGEVENT_READ, BillsHouseBookshelf1
	bg_event  7,  1, BGEVENT_READ, BillsHouseRadio

	def_object_events
	object_event  2,  3, SPRITE_BILL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BillScript, EVENT_MET_BILL
	object_event  5,  3, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BillsMomScript, -1
	object_event  5,  4, SPRITE_TWIN, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, BillsYoungerSisterScript, -1
