	object_const_def
	const ROUTE32_FISHER1
	const ROUTE32_FISHER2
	const ROUTE32_FISHER3
	const ROUTE32_YOUNGSTER1
	const ROUTE32_YOUNGSTER2
	const ROUTE32_YOUNGSTER3
	const ROUTE32_LASS1
	const ROUTE32_COOLTRAINER_M
	const ROUTE32_YOUNGSTER4
	const ROUTE32_FISHER4
	const ROUTE32_POKE_BALL1
	const ROUTE32_FISHER5
	const ROUTE32_FRIEDA
	const ROUTE32_POKE_BALL2

Route32_MapScripts:
	def_scene_scripts
	scene_script Route32Noop1Scene, SCENE_ROUTE32_COOLTRAINER_M_BLOCKS
	scene_script Route32Noop2Scene, SCENE_ROUTE32_OFFER_SLOWPOKETAIL
	scene_script Route32Noop3Scene, SCENE_ROUTE32_NOOP

	def_callbacks
	callback MAPCALLBACK_OBJECTS, Route32FriedaCallback

Route32Noop1Scene:
	; Kanto TW (M4): an M3 save may already hold Togepi's egg (M3 kept the road closed)
	checkevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE
	iffalse .done
	setscene SCENE_ROUTE32_OFFER_SLOWPOKETAIL
.done
	end

Route32Noop2Scene:
	end

Route32Noop3Scene:
	end

Route32FriedaCallback:
	readvar VAR_WEEKDAY
	ifequal FRIDAY, .FriedaAppears
	disappear ROUTE32_FRIEDA
	endcallback

.FriedaAppears:
	appear ROUTE32_FRIEDA
	endcallback

Route32CooltrainerMScript:
	faceplayer
Route32CooltrainerMContinueScene:
	opentext
	checkevent EVENT_GOT_MIRACLE_SEED_IN_ROUTE_32
	iftrue .GotMiracleSeed
	checkflag ENGINE_ZEPHYRBADGE
	iffalse .DontHaveZephyrBadge
	checkevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE
	iftrue .GiveMiracleSeed
	writetext Route32CooltrainerMText_AideIsWaiting
	waitbutton
	closetext
	end

.GoToSproutTower: ; unreferenced
	writetext Route32CooltrainerMText_UnusedSproutTower
	waitbutton
	closetext
	end

.GiveMiracleSeed:
	writetext Route32CooltrainerMText_HaveThisSeed
	promptbutton
	verbosegiveitem MIRACLE_SEED
	iffalse .BagFull
	setevent EVENT_GOT_MIRACLE_SEED_IN_ROUTE_32
	sjump .GotMiracleSeed

.DontHaveZephyrBadge:
	writetext Route32CooltrainerMText_VioletGym
	waitbutton
	closetext
	end

.GotMiracleSeed:
	writetext Route32CooltrainerMText_ExperiencesShouldBeUseful
	waitbutton
.BagFull:
	closetext
	end

Route32CooltrainerMStopsYouScene:
	turnobject ROUTE32_COOLTRAINER_M, LEFT
	turnobject PLAYER, RIGHT
	opentext
	writetext Route32CooltrainerMText_WhatsTheHurry
	waitbutton
	closetext
	follow PLAYER, ROUTE32_COOLTRAINER_M
	applymovement PLAYER, Movement_Route32CooltrainerMPushesYouBackToViolet
	stopfollow
	turnobject PLAYER, DOWN
	scall Route32CooltrainerMContinueScene
	applymovement ROUTE32_COOLTRAINER_M, Movement_Route32CooltrainerMReset1
	applymovement ROUTE32_COOLTRAINER_M, Movement_Route32CooltrainerMReset2
	end

Route32RoarTMGuyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM05_ROAR
	iftrue .AlreadyHaveRoar
	writetext Text_RoarIntro
	promptbutton
	verbosegiveitem TM_ROAR
	iffalse .Finish
	setevent EVENT_GOT_TM05_ROAR
.AlreadyHaveRoar:
	writetext Text_RoarOutro
	waitbutton
.Finish:
	closetext
	end

Route32WannaBuyASlowpokeTailScript:
	turnobject ROUTE32_FISHER4, DOWN
	turnobject PLAYER, UP
	sjump _OfferToSellSlowpokeTail

SlowpokeTailSalesmanScript:
	faceplayer
_OfferToSellSlowpokeTail:
	setscene SCENE_ROUTE32_NOOP
	opentext
	writetext Text_MillionDollarSlowpokeTail
	yesorno
	iffalse .refused
	writetext Text_ThoughtKidsWereLoaded
	waitbutton
	closetext
	end

.refused
	writetext Text_RefusedToBuySlowpokeTail
	waitbutton
	closetext
	end

TrainerCamperRoland:
	trainer CAMPER, ROLAND, EVENT_BEAT_CAMPER_ROLAND, CamperRolandSeenText, CamperRolandBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CamperRolandAfterText
	waitbutton
	closetext
	end

TrainerFisherJustin:
	trainer FISHER, JUSTIN, EVENT_BEAT_FISHER_JUSTIN, FisherJustinSeenText, FisherJustinBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherJustinAfterText
	waitbutton
	closetext
	end

TrainerFisherRalph1:
	trainer FISHER, RALPH1, EVENT_BEAT_FISHER_RALPH, FisherRalph1SeenText, FisherRalph1BeatenText, 0, .Script

.Script:
	loadvar VAR_CALLERID, PHONE_FISHER_RALPH
	endifjustbattled
	opentext
	; Kanto TW (M3): no phone-number offer yet
	writetext FisherRalphAfterText
	waitbutton
	closetext
	end

	checkflag ENGINE_RALPH_READY_FOR_REMATCH
	iftrue .Rematch
	checkflag ENGINE_QWILFISH_SWARM
	iftrue .Swarm
	checkcellnum PHONE_FISHER_RALPH
	iftrue .NumberAccepted
	checkevent EVENT_RALPH_ASKED_FOR_PHONE_NUMBER
	iftrue .AskAgain
	writetext FisherRalphAfterText
	promptbutton
	setevent EVENT_RALPH_ASKED_FOR_PHONE_NUMBER
	scall .AskNumber1
	sjump .AskForNumber

.AskAgain:
	scall .AskNumber2
.AskForNumber:
	askforphonenumber PHONE_FISHER_RALPH
	ifequal PHONE_CONTACTS_FULL, .PhoneFull
	ifequal PHONE_CONTACT_REFUSED, .NumberDeclined
	gettrainername STRING_BUFFER_3, FISHER, RALPH1
	scall .RegisteredNumber
	sjump .NumberAccepted

.Rematch:
	scall .RematchStd
	winlosstext FisherRalph1BeatenText, 0
	readmem wRalphFightCount
	ifequal 4, .Fight4
	ifequal 3, .Fight3
	ifequal 2, .Fight2
	ifequal 1, .Fight1
	ifequal 0, .LoadFight0
.Fight4:
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue .LoadFight4
.Fight3:
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue .LoadFight3
.Fight2:
	checkflag ENGINE_FLYPOINT_LAKE_OF_RAGE
	iftrue .LoadFight2
.Fight1:
	checkflag ENGINE_FLYPOINT_ECRUTEAK
	iftrue .LoadFight1
.LoadFight0:
	loadtrainer FISHER, RALPH1
	startbattle
	reloadmapafterbattle
	loadmem wRalphFightCount, 1
	clearflag ENGINE_RALPH_READY_FOR_REMATCH
	end

.LoadFight1:
	loadtrainer FISHER, RALPH2
	startbattle
	reloadmapafterbattle
	loadmem wRalphFightCount, 2
	clearflag ENGINE_RALPH_READY_FOR_REMATCH
	end

.LoadFight2:
	loadtrainer FISHER, RALPH3
	startbattle
	reloadmapafterbattle
	loadmem wRalphFightCount, 3
	clearflag ENGINE_RALPH_READY_FOR_REMATCH
	end

.LoadFight3:
	loadtrainer FISHER, RALPH4
	startbattle
	reloadmapafterbattle
	loadmem wRalphFightCount, 4
	clearflag ENGINE_RALPH_READY_FOR_REMATCH
	end

.LoadFight4:
	loadtrainer FISHER, RALPH5
	startbattle
	reloadmapafterbattle
	clearflag ENGINE_RALPH_READY_FOR_REMATCH
	end

.Swarm:
	writetext FisherRalphSwarmText
	waitbutton
	closetext
	end

.AskNumber1:
	jumpstd AskNumber1MScript
	end

.AskNumber2:
	jumpstd AskNumber2MScript
	end

.RegisteredNumber:
	jumpstd RegisteredNumberMScript
	end

.NumberAccepted:
	jumpstd NumberAcceptedMScript
	end

.NumberDeclined:
	jumpstd NumberDeclinedMScript
	end

.PhoneFull:
	jumpstd PhoneFullMScript
	end

.RematchStd:
	jumpstd RematchMScript
	end

TrainerFisherHenry:
	trainer FISHER, HENRY, EVENT_BEAT_FISHER_HENRY, FisherHenrySeenText, FisherHenryBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherHenryAfterText
	waitbutton
	closetext
	end

TrainerPicnickerLiz1:
	trainer PICNICKER, LIZ1, EVENT_BEAT_PICNICKER_LIZ, PicnickerLiz1SeenText, PicnickerLiz1BeatenText, 0, .Script

.Script:
	loadvar VAR_CALLERID, PHONE_PICNICKER_LIZ
	endifjustbattled
	opentext
	; Kanto TW (M3): no phone-number offer yet
	writetext PicnickerLiz1AfterText
	waitbutton
	closetext
	end

	checkflag ENGINE_LIZ_READY_FOR_REMATCH
	iftrue .Rematch
	checkcellnum PHONE_PICNICKER_LIZ
	iftrue .NumberAccepted
	checkevent EVENT_LIZ_ASKED_FOR_PHONE_NUMBER
	iftrue .AskAgain
	writetext PicnickerLiz1AfterText
	promptbutton
	setevent EVENT_LIZ_ASKED_FOR_PHONE_NUMBER
	scall .AskNumber1
	sjump .AskForNumber

.AskAgain:
	scall .AskNumber2
.AskForNumber:
	askforphonenumber PHONE_PICNICKER_LIZ
	ifequal PHONE_CONTACTS_FULL, .PhoneFull
	ifequal PHONE_CONTACT_REFUSED, .NumberDeclined
	gettrainername STRING_BUFFER_3, PICNICKER, LIZ1
	scall .RegisteredNumber
	sjump .NumberAccepted

.Rematch:
	scall .RematchStd
	winlosstext PicnickerLiz1BeatenText, 0
	readmem wLizFightCount
	ifequal 4, .Fight4
	ifequal 3, .Fight3
	ifequal 2, .Fight2
	ifequal 1, .Fight1
	ifequal 0, .LoadFight0
.Fight4:
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue .LoadFight4
.Fight3:
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue .LoadFight3
.Fight2:
	checkevent EVENT_CLEARED_ROCKET_HIDEOUT
	iftrue .LoadFight2
.Fight1:
	checkflag ENGINE_FLYPOINT_ECRUTEAK
	iftrue .LoadFight1
.LoadFight0:
	loadtrainer PICNICKER, LIZ1
	startbattle
	reloadmapafterbattle
	loadmem wLizFightCount, 1
	clearflag ENGINE_LIZ_READY_FOR_REMATCH
	end

.LoadFight1:
	loadtrainer PICNICKER, LIZ2
	startbattle
	reloadmapafterbattle
	loadmem wLizFightCount, 2
	clearflag ENGINE_LIZ_READY_FOR_REMATCH
	end

.LoadFight2:
	loadtrainer PICNICKER, LIZ3
	startbattle
	reloadmapafterbattle
	loadmem wLizFightCount, 3
	clearflag ENGINE_LIZ_READY_FOR_REMATCH
	end

.LoadFight3:
	loadtrainer PICNICKER, LIZ4
	startbattle
	reloadmapafterbattle
	loadmem wLizFightCount, 4
	clearflag ENGINE_LIZ_READY_FOR_REMATCH
	end

.LoadFight4:
	loadtrainer PICNICKER, LIZ5
	startbattle
	reloadmapafterbattle
	clearflag ENGINE_LIZ_READY_FOR_REMATCH
	end

.AskNumber1:
	jumpstd AskNumber1FScript
	end

.AskNumber2:
	jumpstd AskNumber2FScript
	end

.RegisteredNumber:
	jumpstd RegisteredNumberFScript
	end

.NumberAccepted:
	jumpstd NumberAcceptedFScript
	end

.NumberDeclined:
	jumpstd NumberDeclinedFScript
	end

.PhoneFull:
	jumpstd PhoneFullFScript
	end

.RematchStd:
	jumpstd RematchFScript
	end

TrainerYoungsterAlbert:
	trainer YOUNGSTER, ALBERT, EVENT_BEAT_YOUNGSTER_ALBERT, YoungsterAlbertSeenText, YoungsterAlbertBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext YoungsterAlbertAfterText
	waitbutton
	closetext
	end

TrainerYoungsterGordon:
	trainer YOUNGSTER, GORDON, EVENT_BEAT_YOUNGSTER_GORDON, YoungsterGordonSeenText, YoungsterGordonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext YoungsterGordonAfterText
	waitbutton
	closetext
	end

TrainerBirdKeeperPeter:
	trainer BIRD_KEEPER, PETER, EVENT_BEAT_BIRD_KEEPER_PETER, BirdKeeperPeterSeenText, BirdKeeperPeterBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperPeterAfterText
	waitbutton
	closetext
	end

FriedaScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_POISON_BARB_FROM_FRIEDA
	iftrue .Friday
	readvar VAR_WEEKDAY
	ifnotequal FRIDAY, .NotFriday
	checkevent EVENT_MET_FRIEDA_OF_FRIDAY
	iftrue .MetFrieda
	writetext MeetFriedaText
	promptbutton
	setevent EVENT_MET_FRIEDA_OF_FRIDAY
.MetFrieda:
	writetext FriedaGivesGiftText
	promptbutton
	verbosegiveitem POISON_BARB
	iffalse .Done
	setevent EVENT_GOT_POISON_BARB_FROM_FRIEDA
	writetext FriedaGaveGiftText
	waitbutton
	closetext
	end

.Friday:
	writetext FriedaFridayText
	waitbutton
.Done:
	closetext
	end

.NotFriday:
	writetext FriedaNotFridayText
	waitbutton
	closetext
	end

Route32GreatBall:
	itemball GREAT_BALL

Route32Repel:
	itemball REPEL

Route32Sign:
	jumptext Route32SignText

Route32RuinsSign:
	jumptext Route32RuinsSignText

Route32UnionCaveSign:
	jumptext Route32UnionCaveSignText

Route32PokecenterSign:
	jumpstd PokecenterSignScript

Route32HiddenGreatBall:
	hiddenitem GREAT_BALL, EVENT_ROUTE_32_HIDDEN_GREAT_BALL

Route32HiddenSuperPotion:
	hiddenitem SUPER_POTION, EVENT_ROUTE_32_HIDDEN_SUPER_POTION

Movement_Route32CooltrainerMPushesYouBackToViolet:
	step UP
	step UP
	step_end

Movement_Route32CooltrainerMReset1:
	step DOWN
	step_end

Movement_Route32CooltrainerMReset2:
	step RIGHT
	step_end

Route32CooltrainerMText_WhatsTheHurry:
	text "ちょっとまて！"
	line "いそいでいるのか？"
	done

Route32CooltrainerMText_AideIsWaiting:
	text "<PLAYER>だな？"
	para "メガネをかけたひと"
	line "が探していたぞ。"
	para "自分でみにいけ。"
	line "<POKEMON>センターで"
	cont "まっ<WATASHI>ぞ。"
	done

Route32CooltrainerMText_UnusedSproutTower:
	text "マダツボミのとうに"
	line "入<KOUGEKI>のか？"
	para "キキョウシティに"
	line "きたらみんなそこで"
	cont "修行するんだ。"
	para "<TRAINER>のきほん"
	line "だ。マダツボミのと"
	cont "うへいくといいぞ！"
	done

Route32CooltrainerMText_VioletGym:
	text "<POKEMON>ジムに"
	line "入<KOUGEKI>のか？"
	para "おまえと<POKEMON>の"
	line "ちからをためすと"
	cont "ころだ"
	para "<TRAINER>のと"
	line "うりゅうもんさ！"
	done

Route32CooltrainerMText_HaveThisSeed:
	text "いい<POKEMON>だな。"
	line "キキョウのあたりで"
	para "しっかりきたえたみ"
	line "たいだな。"
	para "ジムの修行がや"
	line "くだ<KOUGEKI>んだろう。"
	para "これをやろう"
	line "キキョウの記念だ。"
	para "くさタイプのわざが"
	line "強くなるぞ。"
	done

Route32CooltrainerMText_ExperiencesShouldBeUseful:
	text "キキョウでの"
	line "けいけんはこれか"
	cont "らのたびのやくに"
	cont "たつだろう。"
	done

Text_MillionDollarSlowpokeTail:
	text "おいしくてえいよう"
	line "なヤドンのシッポは"
	cont "いかがかな？"
	para "今だけなんと"
	line "1000000えんだ！"
	para "ほしいだろう？"
	done

Text_ThoughtKidsWereLoaded:
	text "ちっ！今のガキはか"
	line "ねもちだと思<KOUGEKI>が"
	done

Text_RefusedToBuySlowpokeTail:
	text "いらない<TM>？"
	line "ならあっちへいけ。"
	cont "しっしっ！"
	done

FisherJustinSeenText:
	text "うわあっ！"
	para "魚がにげたぞ！"
	done

FisherJustinBeatenText:
	text "ドボンッ！"
	done

FisherJustinAfterText:
	text "れいせいちんちゃ"
	line "く…つりと<POKEMON>"
	cont "のしんずいはおな"
	cont "じだ。"
	done

FisherRalph1SeenText:
	text "つりも<POKEMON>も"
	line "どっちもとくいな"
	cont "んだ。"
	para "子供にはまけな"
	line "いぞ！"
	done

FisherRalph1BeatenText:
	text "ちっ！あせりすぎた"
	line "か<……>"
	done

FisherRalphAfterText:
	text "つりはいっしょうの"
	line "じょうねつだ。"
	para "<POKEMON>はいっしょ"
	line "うの友達だ！"
	done

FisherRalphSwarmText:
	text "いちにさん<……>"
	line "わはははは！"
	cont "だいりょうだ！"
	cont "もうまんぞくだ！"
	para "ぼうずすきなだけ"
	line "つ<TM>いいぞ！"
	done

Route32UnusedFisher1SeenText: ; unreferenced
	text "おなじ<POKEMON>ばっ"
	line "かりつれるんだよ"
	cont "な<……>"
	para "勝負をしたらうんが"
	line "かわるかも。"
	done

Route32UnusedFisher1BeatenText: ; unreferenced
	text "最近ぜんぜんダメ"
	line "だなあ<……>"
	done

Route32UnusedFisher1AfterText: ; unreferenced
	text "なんでとなりの"
	line "ひとはいつもいい"
	cont "<POKEMON>をつれるん"
	cont "だろう？"
	done

Route32UnusedFisher2SeenText: ; unreferenced
	text "おう今日はツイてる"
	line "ぞ。ぼうず勝負だ！"
	done

Route32UnusedFisher2BeatenText: ; unreferenced
	text "うむ。今回はふう"
	line "んか。"
	done

Route32UnusedFisher2AfterText: ; unreferenced
	text "いい<POKEMON>をつる"
	line "にはいいつりざおが"
	cont "必要なんだ。"
	done

FisherHenrySeenText:
	text "ぼくの<POKEMON>？い"
	line "まつ<KOUGEKI>ばかりさ！"
	done

FisherHenryBeatenText:
	text "はねる？"
	done

FisherHenryAfterText:
	text "つ<KOUGEKI>ばかりの"
	line "<POKEMON>はちゃんと"
	cont "育てたやつにか"
	cont "なわないんだね。"
	done

YoungsterAlbertSeenText:
	text "みないかおだね。"
	para "自分のこと強いと"
	line "思<TM>るのか？"
	done

YoungsterAlbertBeatenText:
	text "強いなあ！"
	done

YoungsterAlbertAfterText:
	text "すきな<POKEMON>で"
	line "最強になるんだ。"
	para "みんながつか<TM>る"
	line "強いだけのやつは"
	cont "つかわないぞ。"
	done

YoungsterGordonSeenText:
	text "草むらですごい"
	line "<POKEMON>を見つけた"
	cont "んだ！"
	para "絶対かてると思う"
	line "んだ！"
	done

YoungsterGordonBeatenText:
	text "くそっ。かてると"
	line "思<KOUGEKI>のに。"
	done

YoungsterGordonAfterText:
	text "草むらはくっつくも"
	line "のがいっぱいなんだ"
	cont "よね。"
	done

CamperRolandSeenText:
	text "そのめつき<……>"
	line "面白いな。"
	done

CamperRolandBeatenText:
	text "うーん<……>がっか"
	line "りだ。"
	done

CamperRolandAfterText:
	text "勝負したくないなら"
	line "めをあわせないこと"
	cont "だね。"
	done

PicnickerLiz1SeenText:
	text "うんうん。そうそう"
	line "それできいた？<……>"
	para "え？勝負？でんわ"
	line "ちゅうなのよ。"
	para "まあいいわ。てみじ"
	line "かにしてよね。"
	done

PicnickerLiz1BeatenText:
	text "もうっ！うっぷんば"
	line "らしをしなきゃ！"
	done

PicnickerLiz1AfterText:
	text "楽しくおしゃべり"
	line "してたのに。"
	done

BirdKeeperPeterSeenText:
	text "そのバッジ！"
	line "キキョウのもの"
	cont "だな！"
	para "ハヤトにかてた"
	line "のか？"
	done

BirdKeeperPeterBeatenText:
	text "自分のじゃくてんが"
	line "わか<KOUGEKI>ぞ。"
	done

BirdKeeperPeterAfterText:
	text "キキョウジムで"
	line "もっときたえなお"
	cont "すよ。"
	done

Route32UnusedText: ; unreferenced
	text "つりびとのじゃまを"
	line "しておこられ"
	cont "ちゃ<KOUGEKI>んだよ<……>"
	done

Text_RoarIntro:
	text "ガオーッ！おれが"
	line "ほえるとみんなに"
	cont "げていくんだ！"
	para "でもおまえはよ<TM>"
	line "きた！"
	para "うれしいぞ！これを"
	line "やるよ！"
	done

Text_RoarOutro:
	text "ガオーッ！これが"
	line "ほえるだ！"
	para "いいほえかたなら"
	line "<POKEMON>だ<TM>に"
	cont "げていくぞ！"
	done

MeetFriedaText:
	text "カネコ：イェーイ！"
	line "今日は金曜日！"
	para "あたしは金曜日の"
	line "カネコよ！"
	para "よろしくね！"
	done

FriedaGivesGiftText:
	text "どくバリをあげ"
	line "るね！"
	done

FriedaGaveGiftText:
	text "カネコ：どく"
	line "タイプのわざを"
	cont "つかう<POKEMON>にも"
	cont "たせてね。"
	para "おおっ！"
	para "すごいわよ！"
	para "どくタイプのわざが"
	line "びっくりするくらい"
	cont "強くなるの！"
	done

FriedaFridayText:
	text "カネコ：やっほー！"
	line "なん曜日がすき？"
	para "あたしは金曜日！"
	line "絶対に！"
	para "ステキだとおも"
	line "わない？"
	done

FriedaNotFridayText:
	text "カネコ：きょう<TM>"
	line "金曜日じゃないの？"
	para "金曜日じゃないと"
	line "たいくつだわ！"
	done

Route32SignText:
	text "32<ROUTE>"
	para "キキョウーヒワダ"
	done

Route32RuinsSignText:
	text "アルフのいせき"
	line "東ぐち"
	done

Route32UnionCaveSignText:
	text "このさきつなが"
	line "りのどう"
	done

Route32_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 11, 73, ROUTE_32_POKECENTER_1F, 1
	warp_event  4,  2, ROUTE_32_RUINS_OF_ALPH_GATE, 3
	warp_event  4,  3, ROUTE_32_RUINS_OF_ALPH_GATE, 4
	warp_event  6, 79, UNION_CAVE_1F, 4

	def_coord_events
	coord_event 18,  8, SCENE_ROUTE32_COOLTRAINER_M_BLOCKS, Route32CooltrainerMStopsYouScene
	coord_event  7, 71, SCENE_ROUTE32_OFFER_SLOWPOKETAIL, Route32WannaBuyASlowpokeTailScript

	def_bg_events
	bg_event 13,  5, BGEVENT_READ, Route32Sign
	bg_event  9,  1, BGEVENT_READ, Route32RuinsSign
	bg_event 10, 84, BGEVENT_READ, Route32UnionCaveSign
	bg_event 12, 73, BGEVENT_READ, Route32PokecenterSign
	bg_event 12, 67, BGEVENT_ITEM, Route32HiddenGreatBall
	bg_event 11, 40, BGEVENT_ITEM, Route32HiddenSuperPotion

	def_object_events
	object_event  8, 49, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerFisherJustin, -1
	object_event 12, 56, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerFisherRalph1, -1
	object_event  6, 48, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerFisherHenry, -1
	object_event 12, 22, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerYoungsterAlbert, -1
	object_event  4, 63, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerYoungsterGordon, -1
	object_event  3, 45, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 3, TrainerCamperRoland, -1
	object_event 10, 30, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerPicnickerLiz1, -1
	object_event 19,  8, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route32CooltrainerMScript, -1
	object_event 11, 82, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperPeter, -1
	object_event  7, 70, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeTailSalesmanScript, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event  6, 53, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route32GreatBall, EVENT_ROUTE_32_GREAT_BALL
	object_event 15, 13, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route32RoarTMGuyScript, -1
	object_event 12, 67, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, FriedaScript, EVENT_ROUTE_32_FRIEDA_OF_FRIDAY
	object_event  3, 30, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route32Repel, EVENT_ROUTE_32_REPEL
	object_event  0,  0, SPRITE_PIKACHU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, FollowerPikachuScript, EVENT_HIDE_FOLLOWER_PIKACHU
