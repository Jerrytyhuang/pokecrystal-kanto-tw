DEF BLUE_CARD_POINT_CAP EQU 30

	object_const_def
	const RADIOTOWER2F_SUPER_NERD
	const RADIOTOWER2F_TEACHER
	const RADIOTOWER2F_ROCKET1
	const RADIOTOWER2F_ROCKET2
	const RADIOTOWER2F_ROCKET3
	const RADIOTOWER2F_ROCKET_GIRL
	const RADIOTOWER2F_BLACK_BELT1
	const RADIOTOWER2F_BLACK_BELT2
	const RADIOTOWER2F_JIGGLYPUFF
	const RADIOTOWER2F_BUENA
	const RADIOTOWER2F_RECEPTIONIST

RadioTower2F_MapScripts:
	def_scene_scripts

	def_callbacks

RadioTower2FNoopScene: ; unreferenced
	end

RadioTower2FSuperNerdScript:
	jumptextfaceplayer RadioTower2FSuperNerdText

RadioTower2FTeacherScript:
	faceplayer
	opentext
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue .Rockets
	writetext RadioTower2FTeacherText
	waitbutton
	closetext
	end

.Rockets:
	writetext RadioTower2FTeacherText_Rockets
	waitbutton
	closetext
	end

RadioTowerJigglypuff:
	opentext
	writetext RadioTowerJigglypuffText
	cry JIGGLYPUFF
	waitbutton
	closetext
	end

RadioTower2FBlackBelt1Script:
	jumptextfaceplayer RadioTower2FBlackBelt1Text

RadioTower2FBlackBelt2Script:
	jumptextfaceplayer RadioTower2FBlackBelt2Text

TrainerGruntM4:
	trainer GRUNTM, GRUNTM_4, EVENT_BEAT_ROCKET_GRUNTM_4, GruntM4SeenText, GruntM4BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM4AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntM5:
	trainer GRUNTM, GRUNTM_5, EVENT_BEAT_ROCKET_GRUNTM_5, GruntM5SeenText, GruntM5BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM5AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntM6:
	trainer GRUNTM, GRUNTM_6, EVENT_BEAT_ROCKET_GRUNTM_6, GruntM6SeenText, GruntM6BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntM6AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntF2:
	trainer GRUNTF, GRUNTF_2, EVENT_BEAT_ROCKET_GRUNTF_2, GruntF2SeenText, GruntF2BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GruntF2AfterBattleText
	waitbutton
	closetext
	end

Buena:
	faceplayer
	opentext
	checkflag ENGINE_ROCKETS_IN_RADIO_TOWER
	iftrue .MidRocketTakeover
	checkevent EVENT_MET_BUENA
	iffalse .Introduction
	checkflag ENGINE_BUENAS_PASSWORD_2
	iftrue .PlayedAlready
	readvar VAR_HOUR
	ifless NITE_HOUR, .TooEarly
	checkflag ENGINE_BUENAS_PASSWORD
	iffalse .TuneIn
	checkitem BLUE_CARD
	iffalse .NoBlueCard
	readvar VAR_BLUECARDBALANCE
	ifequal BLUE_CARD_POINT_CAP, .BlueCardCapped0
	playmusic MUSIC_BUENAS_PASSWORD
	writetext RadioTower2FBuenaDoYouKnowPasswordText
	special AskRememberPassword
	iffalse .ForgotPassword
	writetext RadioTower2FBuenaJoinTheShowText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	readvar VAR_FACING
	ifnotequal RIGHT, .DontNeedToMove
	applymovement PLAYER, RadioTower2FPlayerWalksToMicrophoneMovement
.DontNeedToMove:
	turnobject PLAYER, RIGHT
	opentext
	writetext RadioTower2FBuenaEveryoneSayPasswordText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, DOWN
	reanchormap
	special BuenasPassword
	closetext
	iffalse .WrongAnswer
	opentext
	writetext RadioTower2FBuenaCorrectAnswerText
	waitbutton
	closetext
	readvar VAR_BLUECARDBALANCE
	addval 1
	writevar VAR_BLUECARDBALANCE
	waitsfx
	playsound SFX_TRANSACTION
	setflag ENGINE_BUENAS_PASSWORD_2
	pause 20
	turnobject RADIOTOWER2F_BUENA, RIGHT
	opentext
	writetext RadioTower2FBuenaThanksForComingText
	waitbutton
	closetext
	special FadeOutMusic
	pause 20
	special RestartMapMusic
	readvar VAR_BLUECARDBALANCE
	ifequal BLUE_CARD_POINT_CAP, .BlueCardCapped1
	end

.Introduction:
	writetext RadioTower2FBuenaShowIntroductionText
	promptbutton
	setevent EVENT_MET_BUENA
	verbosegiveitem BLUE_CARD
.TuneIn:
	writetext RadioTower2FBuenaTuneInToMyShowText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered0
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftrue .OfferedNumberBefore
.Registered0:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.ForgotPassword:
	writetext RadioTower2FBuenaComeBackAfterListeningText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	special FadeOutMusic
	pause 20
	special RestartMapMusic
	end

.PlayedAlready:
	writetext RadioTower2FBuenaAlreadyPlayedText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered1
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftrue .OfferedNumberBefore
.Registered1:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	pause 10
	end

.WrongAnswer:
	setflag ENGINE_BUENAS_PASSWORD_2
	opentext
	writetext RadioTower2FBuenaDidYouForgetText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	pause 20
	opentext
	writetext RadioTower2FBuenaThanksForComingText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	special FadeOutMusic
	pause 20
	special RestartMapMusic
	end

.MidRocketTakeover:
	writetext RadioTower2FBuenaPasswordIsHelpText
	waitbutton
	closetext
	end

.NoBlueCard:
	writetext RadioTower2FBuenaNoBlueCardText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered2
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftrue .OfferedNumberBefore
.Registered2:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.BlueCardCapped0:
	writetext RadioTower2FBuenaCardIsFullText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered3
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftrue .OfferedNumberBefore
.Registered3:
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.TooEarly:
	writetext RadioTower2FBuenaTuneInAfterSixText
	waitbutton
	closetext
	checkcellnum PHONE_BUENA
	iftrue .Registered4
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	iftrue .OfferedNumberBefore
.Registered4:
	end

.BlueCardCapped1:
	checkcellnum PHONE_BUENA
	iftrue .HasNumber
	pause 20
	turnobject RADIOTOWER2F_BUENA, DOWN
	pause 15
	turnobject PLAYER, UP
	pause 15
	checkevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	iftrue .OfferedNumberBefore
	showemote EMOTE_SHOCK, RADIOTOWER2F_BUENA, 15
	setevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER_NO_BLUE_CARD
	setevent EVENT_BUENA_OFFERED_HER_PHONE_NUMBER
	opentext
	writetext RadioTower2FBuenaOfferPhoneNumberText
	sjump .AskForNumber

.OfferedNumberBefore:
	opentext
	writetext RadioTower2FBuenaOfferNumberAgainText
.AskForNumber:
	askforphonenumber PHONE_BUENA
	ifequal PHONE_CONTACTS_FULL, .PhoneFull
	ifequal PHONE_CONTACT_REFUSED, .NumberDeclined
	writetext RadioTower2FRegisteredBuenasNumberText
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	promptbutton
	writetext RadioTower2FBuenaCallMeText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	addcellnum PHONE_BUENA
	end

.NumberDeclined:
	writetext RadioTower2FBuenaSadRejectedText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
	end

.PhoneFull:
	writetext RadioTower2FBuenaYourPhoneIsFullText
	waitbutton
	closetext
	turnobject RADIOTOWER2F_BUENA, RIGHT
.HasNumber:
	end

RadioTowerBuenaPrizeReceptionist:
	faceplayer
	opentext
	checkitem BLUE_CARD
	iffalse .NoCard
	writetext RadioTower2FBuenaReceptionistPointsForPrizesText
	promptbutton
	special BuenaPrize
	closetext
	end

.NoCard:
	writetext RadioTower2FBuenaReceptionistNoCardText
	promptbutton
	closetext
	end

RadioTower2FSalesSign:
	jumptext RadioTower2FSalesSignText

RadioTower2FOaksPKMNTalkSign:
	jumptext RadioTower2FOaksPKMNTalkSignText

RadioTower2FPokemonRadioSign:
	jumptext RadioTower2FPokemonRadioSignText

RadioTower2FBookshelf:
	jumpstd MagazineBookshelfScript

RadioTower2FPlayerWalksToMicrophoneMovement:
	slow_step DOWN
	slow_step RIGHT
	step_end

RadioTower2FSuperNerdText:
	text "不管在哪裡都能收聽"
	line "廣播喔，記得調頻來"
	cont "聽！"
	done

RadioTower2FTeacherText:
	text "廣播裡播放的搖籃曲"
	line "說不定能讓寶可夢睡"
	cont "著喔。"
	done

RadioTower2FTeacherText_Rockets:
	text "他們為什麼要佔領廣"
	line "播塔呢？"
	done

RadioTowerJigglypuffText:
	text "胖丁：胖～丁……"
	done

RadioTower2FBlackBelt1Text:
	text "抱歉，非相關人員禁"
	line "止進入。"
	para "以前明明不是這樣的"
	line "，局長好像有點不對"
	cont "勁……"
	done

RadioTower2FBlackBelt2Text:
	text "請隨意參觀吧！"
	para "局長又變回以前那樣"
	line "親切了。"
	done

GruntM4SeenText:
	text "三年前火箭隊被迫解"
	line "散，但我們要在這裡"
	cont "東山再起！"
	done

GruntM4BeatenText:
	text "哇啊！別太囂張！"
	done

GruntM4AfterBattleText:
	text "我們絕不允許你破壞"
	line "我們的復活計畫！"
	done

GruntM5SeenText:
	text "我們是剝削寶可夢的"
	line "火箭隊！"
	para "做壞事超爽的！怕了"
	line "嗎？"
	done

GruntM5BeatenText:
	text "你以為自己是正義使"
	line "者嗎？"
	done

GruntM5AfterBattleText:
	text "我們也不是整天都在"
	line "做壞事啦，只是想幹"
	cont "嘛就幹嘛而已。"
	done

GruntM6SeenText:
	text "喂喂！別擋路！"
	done

GruntM6BeatenText:
	text "唔啊，我投降。"
	done

GruntM6AfterBattleText:
	text "我們的幹部正在佔領"
	line "這裡。"
	para "他們有個大計畫，不"
	line "知道是什麼呢？"
	done

GruntF2SeenText:
	text "哈哈哈！"
	para "真無聊，佔領這裡也"
	line "太輕鬆了吧！"
	para "來吧，陪我解解悶！"
	done

GruntF2BeatenText:
	text "你、你是誰啊？"
	done

GruntF2AfterBattleText:
	text "你竟敢打贏我，我不"
	line "會忘記這筆帳的！"
	done

RadioTower2FBuenaShowIntroductionText:
	text "葵：嗨！我是葵！"
	para "你知道「暗號」這個廣"
	line "播節目嗎？"
	para "只要你能告訴我節目"
	line "裡說的暗號，就能獲"
	cont "得點數。"
	para "存下點數就可以跟那"
	line "邊那位親切的小姐兌"
	cont "換精選獎品喔！"
	para "給，這是專屬於你的"
	line "點數卡！"
	done

RadioTower2FBuenaTuneInToMyShowText:
	text "葵：記得收聽我的「"
	line "暗號秀」喔！"
	done

RadioTower2FBuenaDoYouKnowPasswordText:
	text "葵：嗨！你有收聽我"
	line "的廣播節目嗎？"
	para "記得今天的暗號嗎？"
	done

RadioTower2FBuenaJoinTheShowText:
	text "葵：喔哇！謝謝你！"
	para "請問你叫什麼名字？"
	para "……<PLAY_G>，OK！"
	para "來吧，<PLAY_G>，一"
	line "起參加節目！"
	done

RadioTower2FBuenaEveryoneSayPasswordText:
	text "葵：大家都準備好了"
	line "嗎？"
	para "我要聽大家一起為"
	line "<PLAY_G>大聲喊出今"
	cont "天的暗號！"
	done

RadioTower2FBuenaComeBackAfterListeningText:
	text "葵：聽完我的節目再"
	line "回來喔，OK？待會見"
	cont "！"
	done

RadioTower2FBuenaAlreadyPlayedText:
	text "葵：抱歉……"
	para "每天只有一次機會喔"
	line "。"
	para "明天再來挑戰吧！"
	done

RadioTower2FBuenaCorrectAnswerText:
	text "葵：耶！答對了！"
	para "你真的有在聽呢！我"
	line "好開心！"
	para "獲得1點！恭喜你！"
	done

RadioTower2FBuenaDidYouForgetText:
	text "葵：哎呀……不是這個"
	line "耶……"
	para "你忘記暗號了嗎？"
	done

RadioTower2FBuenaThanksForComingText:
	text "葵：沒錯！今天的來"
	line "賓是<PLAY_G>，謝謝"
	cont "你的參與！"
	para "希望各位聽眾朋友也"
	line "一起來玩喔！我等你"
	cont "們！"
	done

RadioTower2FBuenaPasswordIsHelpText:
	text "葵：咦？今天的暗號"
	line "？"
	para "當然是「救命」啊！"
	done

RadioTower2FBuenaCardIsFullText:
	text "葵：你的藍卡點數已"
	line "經集滿了！"
	para "快去兌換超棒的獎品"
	line "吧！"
	done

RadioTower2FBuenaTuneInAfterSixText:
	text "葵：每晚六點到十二"
	line "點記得收聽「暗號」喔"
	cont "！"
	para "聽完節目就順道來找"
	line "我玩吧！"
	done

RadioTower2FBuenaNoBlueCardText:
	text "葵：咦？你忘了帶藍"
	line "卡嗎？"
	para "沒有藍卡的話我沒辦"
	line "法給你點數喔。"
	done

RadioTower2FBuenaOfferPhoneNumberText:
	text "葵：喔！你的藍卡今"
	line "天集滿30點了耶！太"
	cont "厲害了吧！"
	para "嗯……雖然集滿30點沒"
	line "有特別獎品，不過……"
	para "<PLAY_G>你這麼常來"
	line "找我，我就給你一個"
	cont "特別優惠吧！"
	para "要不要交換我的電話"
	line "號碼？"
	done

RadioTower2FBuenaOfferNumberAgainText:
	text "葵：<PLAY_G>，你要"
	line "登錄我的電話號碼嗎"
	cont "？"
	done

RadioTower2FRegisteredBuenasNumberText:
	text "<PLAYER>登錄了葵的"
	line "電話號碼！"
	done

RadioTower2FBuenaCallMeText:
	text "葵：我很期待你的來"
	line "電喔！"
	done

RadioTower2FBuenaSadRejectedText:
	text "葵：哎呀……這可是特"
	line "別獎品耶……"
	done

RadioTower2FBuenaYourPhoneIsFullText:
	text "葵：<PLAY_G>，你的"
	line "電話簿已經沒有位子"
	cont "留給我了……"
	done

RadioTower2FBuenaReceptionistPointsForPrizesText:
	text "你可以用存下來的點"
	line "數兌換你喜歡的可愛"
	cont "獎品喔！"
	done

RadioTower2FBuenaReceptionistNoCardText:
	text "沒有藍卡就沒辦法兌"
	line "換點數喔，別忘了帶"
	cont "藍卡！"
	done

RadioTower2FSalesSignText:
	text "2樓 販售部"
	done

RadioTower2FOaksPKMNTalkSignText:
	text "大木博士的寶可夢講"
	line "座"
	para "廣播界最熱門的節目"
	line "！"
	done

RadioTower2FPokemonRadioSignText:
	text "隨時隨地，寶可夢廣"
	line "播"
	done

RadioTower2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  0, RADIO_TOWER_3F, 1
	warp_event 15,  0, RADIO_TOWER_1F, 3

	def_coord_events

	def_bg_events
	bg_event  3,  0, BGEVENT_READ, RadioTower2FSalesSign
	bg_event  5,  0, BGEVENT_READ, RadioTower2FOaksPKMNTalkSign
	bg_event  9,  1, BGEVENT_READ, RadioTower2FBookshelf
	bg_event 10,  1, BGEVENT_READ, RadioTower2FBookshelf
	bg_event 11,  1, BGEVENT_READ, RadioTower2FBookshelf
	bg_event 13,  0, BGEVENT_READ, RadioTower2FPokemonRadioSign

	def_object_events
	object_event  6,  6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTower2FSuperNerdScript, EVENT_GOLDENROD_CITY_CIVILIANS
	object_event 17,  2, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTower2FTeacherScript, -1
	object_event  1,  4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM4, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  8,  4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM5, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  4,  1, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerGruntM6, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 10,  5, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerGruntF2, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event  0,  1, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTower2FBlackBelt1Script, EVENT_RADIO_TOWER_BLACKBELT_BLOCKS_STAIRS
	object_event  1,  1, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTower2FBlackBelt2Script, EVENT_RADIO_TOWER_CIVILIANS_AFTER
	object_event 12,  1, SPRITE_JIGGLYPUFF, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RadioTowerJigglypuff, -1
	object_event 14,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Buena, -1
	object_event 12,  7, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, RadioTowerBuenaPrizeReceptionist, EVENT_GOLDENROD_CITY_CIVILIANS
