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
	text "マサキ:やあ <PLAYER>"
	line "このイーブイを"
	cont "もらってくれないか。"
	para "タイムカプセルを"
	line "ちょうせいしてたらきたんだ"
	para "だれかがめんどうをみないと"
	line "でもそとにでるのはにがて"
	cont "。"
	para "いっしょにぼうけんして"
	line "くれないか <PLAYER>？"
	done

BillImCountingOnYouText:
	text "マサキ:ひきうけて"
	line "くれるとおもったよ！"
	para "やったね！やっぱり"
	line "きみでよかったよ！"
	para "それじゃあよろしく！"
	line "たいせつにしてやってな！"
	done

ReceivedEeveeText:
	text "<PLAYER>はイーブイ"
	line "！"
	done

BillEeveeMayEvolveText:
	text "マサキ:ウツギはかせが"
	line "イーブイにはあたらしい"
	cont "しんかがあるといってた"
	done

BillPartyFullText:
	text "あっ まってくれ。"
	line "てもちのポケモンが"
	cont "いっぱいみたいだぞ。"
	done

BillNoEeveeText:
	text "うーん……こまったな"
	line "……"
	done

BillPopWontWorkText:
	text "マサキ:うちのおやじ"
	line "はたらかないであそんで"
	cont "ばかりでこまるよ……"
	done

BillsMomText_BeforeEcruteak:
	text "あら ポケモンあつめ？"
	line "むすこのマサキなら"
	cont "そのせんもんかなのよ。"
	para "さっきエンジュシティ"
	line "のセンターによばれた"
	para "しゅじんはだれにもよばれ"
	line "ないのにゲームコーナ"
	cont "ーへいったわ……"
	done

BillsMomText_AfterEcruteak:
	text "しゅじんはむかしポケモン"
	line "マニアとよばれてたの"
	cont "マサキはおちちさんに"
	cont "にたのね。"
	done

BillsYoungerSisterUsefulNumberText:
	text "きみトレーナー？"
	para "それならべんりな"
	line "でんわばんごうをあげるよ！"
	cont "。"
	done

RecordedBillsNumberText:
	text "<PLAYER>はマサキ"
	line "のばんごうをとうろく！"
	done

BillsYoungerSisterRefusedNumberText:
	text "あにはポケモンの"
	line "パソコンシステムを"
	cont "つくったの。ばんごうを"
	cont "おしえたかったのに……"
	done

BillsYoungerSisterPhoneFullText:
	text "でんわちょうが"
	line "いっぱいだよ。"
	done

BillsYoungerSisterStorageSystemText:
	text "あにのマサキは"
	line "パソコンのあずかり"
	cont "システムをつくったよ！"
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
