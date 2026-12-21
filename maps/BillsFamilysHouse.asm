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
	line "<PLAYER>"
	cont "このイーブイを"
	cont "もらってくれないか"
	cont "。"
	para "タイムカプセルを"
	line "調整してたら来たん"
	cont "だ"
	para "だれかがめんどうを"
	line "みないと"
	cont "でも外に出るのはに"
	cont "がて"
	cont "。"
	para "いっしょにぼうけん"
	line "して"
	cont "くれないか"
	cont "<PLAYER>？"
	done

BillImCountingOnYouText:
	text "マサキ:引き受けて"
	line "くれると思ったよ！"
	para "やったね！やっぱり"
	line "きみでよかったよ！"
	para "それじゃあよろしく"
	line "！"
	cont "大切にしてやってな"
	cont "！"
	done

ReceivedEeveeText:
	text "<PLAYER>はイーブイ"
	line "！"
	done

BillEeveeMayEvolveText:
	text "マサキ:ウツギ博士"
	line "が"
	cont "イーブイには新しい"
	cont "進化があると言って"
	cont "た"
	done

BillPartyFullText:
	text "あっ 待ってくれ。"
	line "手持ちのポケモンが"
	cont "いっぱいみたいだぞ"
	cont "。"
	done

BillNoEeveeText:
	text "うーん……困ったな"
	line "……"
	done

BillPopWontWorkText:
	text "マサキ:うちの親父"
	line "働かないで遊んで"
	cont "ばかりで困るよ……"
	done

BillsMomText_BeforeEcruteak:
	text "あら ポケモン集め"
	line "？"
	cont "息子のマサキなら"
	cont "その専門家なのよ。"
	para "さっきエンジュシテ"
	line "ィ"
	cont "のセンターに呼ばれ"
	cont "た"
	para "主人はだれにも呼ば"
	line "れ"
	cont "ないのにゲームコー"
	cont "ナ"
	cont "ーへ行ったわ……"
	done

BillsMomText_AfterEcruteak:
	text "主人は昔ポケモン"
	line "マニアと呼ばれてた"
	cont "の"
	cont "マサキはお父さんに"
	cont "似たのね。"
	done

BillsYoungerSisterUsefulNumberText:
	text "きみトレーナー？"
	para "それなら便利な"
	line "電話番号をあげるよ"
	cont "！"
	cont "。"
	done

RecordedBillsNumberText:
	text "<PLAYER>はマサキ"
	line "の番号をとうろく！"
	done

BillsYoungerSisterRefusedNumberText:
	text "兄はポケモンの"
	line "パソコンシステムを"
	cont "作ったの。番号を"
	cont "教えたかったのに…"
	cont "…"
	done

BillsYoungerSisterPhoneFullText:
	text "電話ちょうが"
	line "いっぱいだよ。"
	done

BillsYoungerSisterStorageSystemText:
	text "兄のマサキは"
	line "パソコンのあずかり"
	cont "システムを作ったよ"
	cont "！"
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
