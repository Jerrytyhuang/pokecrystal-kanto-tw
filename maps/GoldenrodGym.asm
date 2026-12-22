	object_const_def
	const GOLDENRODGYM_WHITNEY
	const GOLDENRODGYM_LASS1
	const GOLDENRODGYM_LASS2
	const GOLDENRODGYM_BEAUTY1
	const GOLDENRODGYM_BEAUTY2
	const GOLDENRODGYM_GYM_GUIDE

GoldenrodGym_MapScripts:
	def_scene_scripts
	scene_script GoldenrodGymNoop1Scene, SCENE_GOLDENRODGYM_NOOP
	scene_script GoldenrodGymNoop2Scene, SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING

	def_callbacks

GoldenrodGymNoop1Scene:
	end

GoldenrodGymNoop2Scene:
	end

GoldenrodGymWhitneyScript:
	faceplayer
	checkevent EVENT_BEAT_WHITNEY
	iftrue .FightDone
	opentext
	writetext WhitneyBeforeText
	waitbutton
	closetext
	winlosstext WhitneyShouldntBeSoSeriousText, 0
	loadtrainer WHITNEY, WHITNEY1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_WHITNEY
	setevent EVENT_MADE_WHITNEY_CRY
	setscene SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING
	setevent EVENT_BEAT_BEAUTY_VICTORIA
	setevent EVENT_BEAT_BEAUTY_SAMANTHA
	setevent EVENT_BEAT_LASS_CARRIE
	setevent EVENT_BEAT_LASS_BRIDGET
.FightDone:
	opentext
	checkevent EVENT_MADE_WHITNEY_CRY
	iffalse .StoppedCrying
	writetext WhitneyYouMeanieText
	waitbutton
	closetext
	end

.StoppedCrying:
	checkevent EVENT_GOT_TM45_ATTRACT
	iftrue .GotAttract
	checkflag ENGINE_PLAINBADGE
	iftrue .GotPlainBadge
	writetext WhitneyWhatDoYouWantText
	promptbutton
	waitsfx
	writetext PlayerReceivedPlainBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_PLAINBADGE
	readvar VAR_BADGES
	scall GoldenrodGymActivateRockets
.GotPlainBadge:
	writetext WhitneyPlainBadgeText
	promptbutton
	verbosegiveitem TM_ATTRACT
	iffalse .NoRoomForAttract
	setevent EVENT_GOT_TM45_ATTRACT
	writetext WhitneyAttractText
	waitbutton
	closetext
	end

.GotAttract:
	writetext WhitneyGoodCryText
	waitbutton
.NoRoomForAttract:
	closetext
	end

GoldenrodGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

TrainerLassCarrie:
	trainer LASS, CARRIE, EVENT_BEAT_LASS_CARRIE, LassCarrieSeenText, LassCarrieBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext LassCarrieAfterBattleText
	waitbutton
	closetext
	end

WhitneyCriesScript:
	showemote EMOTE_SHOCK, GOLDENRODGYM_LASS2, 15
	applymovement GOLDENRODGYM_LASS2, BridgetWalksUpMovement
	turnobject PLAYER, DOWN
	opentext
	writetext BridgetWhitneyCriesText
	waitbutton
	closetext
	applymovement GOLDENRODGYM_LASS2, BridgetWalksAwayMovement
	setscene SCENE_GOLDENRODGYM_NOOP
	clearevent EVENT_MADE_WHITNEY_CRY
	end

TrainerLassBridget:
	trainer LASS, BRIDGET, EVENT_BEAT_LASS_BRIDGET, LassBridgetSeenText, LassBridgetBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext LassBridgetAfterBattleText
	waitbutton
	closetext
	end

TrainerBeautyVictoria:
	trainer BEAUTY, VICTORIA, EVENT_BEAT_BEAUTY_VICTORIA, BeautyVictoriaSeenText, BeautyVictoriaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautyVictoriaAfterBattleText
	waitbutton
	closetext
	end

TrainerBeautySamantha:
	trainer BEAUTY, SAMANTHA, EVENT_BEAT_BEAUTY_SAMANTHA, BeautySamanthaSeenText, BeautySamanthaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautySamanthaAfterBattleText
	waitbutton
	closetext
	end

GoldenrodGymGuideScript:
	faceplayer
	checkevent EVENT_BEAT_WHITNEY
	iftrue .GoldenrodGymGuideWinScript
	opentext
	writetext GoldenrodGymGuideText
	waitbutton
	closetext
	end

.GoldenrodGymGuideWinScript:
	opentext
	writetext GoldenrodGymGuideWinText
	waitbutton
	closetext
	end

GoldenrodGymStatue:
	checkflag ENGINE_PLAINBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, WHITNEY, WHITNEY1
	jumpstd GymStatue2Script

BridgetWalksUpMovement:
	step LEFT
	turn_head UP
	step_end

BridgetWalksAwayMovement:
	step RIGHT
	turn_head LEFT
	step_end

WhitneyBeforeText:
	text "はーい！うちが"
	line "アカネちゃーん！！"
	para "みんな<POKEMON>"
	line "や<TM>るやんうちも"
	cont "始めたらもーめっ"
	cont "ちゃかわいーて！"
	para "えーちょうせんする"
	line "の？ゆうとくけどう"
	cont "ちめっちゃ強いで！"
	para "私と戦うの？"
	line "強いんだからね！"
	done

WhitneyShouldntBeSoSeriousText:
	text "うう<……>"
	para "<……>うわーん！！ひ"
	line "どいよひどいよ！！"
	para "むきになんないで"
	line "よ！！もお子供なん"
	cont "やから<……>"
	done

WhitneyYouMeanieText:
	text "わーん！！"
	para "わーん！！"
	para "<……>ぐっすんひっ"
	line "ぐ<……>ひどいよ"
	cont "お！！"
	done

WhitneyWhatDoYouWantText:
	text "<……>ぐすん"
	para "なに？まだなんかあ"
	line "るの？ああバッジ？"
	para "ごめん忘れてたは"
	line "いレギュラーバッジ"
	cont "これがほしいん"
	cont "でしょ！"
	done

PlayerReceivedPlainBadgeText:
	text "<PLAYER>は"
	line "アカネから"
	cont "レギュラーバッジを"
	cont "もら<KOUGEKI>！"
	done

WhitneyPlainBadgeText:
	text "レギュラーバッジを"
	line "持<TM>ると戦<TM>"
	cont "ないときでもか"
	cont "いりきのわざがつか"
	cont "えるし<POKEMON>の"
	cont "素早さもあがるんよ"
	para "あとはこれも"
	line "あげる！"
	para "そうだ、これも"
	line "あげるね！"
	done

WhitneyAttractText:
	text "なかみはメロメロ"
	line "ゆーて<POKEMON>の"
	cont "みりょくをさいだ"
	cont "いげんに使うわざや"
	cont "ねんかわいーうちに"
	cont "ぴ<KOUGEKI>しやろ？"
	para "私みたいな美少女に"
	line "ピッタリでしょ？"
	done

WhitneyGoodCryText:
	text "ふう！ないたらすっ"
	line "きりしちゃ<KOUGEKI>！"
	para "ほなまたあそびに"
	line "おいでーな！"
	cont "バイバイ！"
	done

LassCarrieSeenText:
	text "あたしの<POKEMON>か"
	line "わいいから<TM>ゆだ"
	cont "んしてるといたいめ"
	cont "みるわよ！"
	done

LassCarrieBeatenText:
	text "やっちゃ<KOUGEKI><……>"
	line "あたしがゆだんし"
	cont "ちゃ<KOUGEKI>みたい"
	done

LassCarrieAfterBattleText:
	text "<POKEMON>のほうは"
	line "あたしのことか"
	cont "わいい<TM>思<TM>く"
	cont "れてるのかな？"
	done

LassBridgetSeenText:
	text "強い<POKEMON>よりか"
	line "わいい<POKEMON>が"
	cont "すきー！"
	para "でもあたしが持<TM>"
	line "るのは強くてか"
	cont "わいい<POKEMON>よ！"
	done

LassBridgetBeatenText:
	text "あーんダメダメー！"
	done

LassBridgetAfterBattleText:
	text "アカネちゃんにか"
	line "てるようがんば<TM>"
	cont "るのにまだまだなの"
	cont "かななーんかおちこ"
	cont "んじゃう<……>"
	para "なーんてね負けたら"
	line "次がんばればいい"
	cont "のよ！"
	done

BridgetWhitneyCriesText:
	text "あーあアカネちゃん"
	line "なかしちゃ<KOUGEKI>のね"
	para "だいじょうぶ！"
	line "しばらくしたらなき"
	cont "やむから負けるとい"
	cont "つもないちゃうのよ"
	done

BeautyVictoriaSeenText:
	text "あらかわいい"
	line "<TRAINER>ね！"
	cont "おねーさんきにいっ"
	cont "ちゃ<KOUGEKI>！でもてか"
	cont "げんはしないわよ！"
	para "気に入<KOUGEKI>けど"
	line "手加減しないわよ！"
	done

BeautyVictoriaBeatenText:
	text "えーと<……>あらお"
	line "わ<TM>る？"
	done

BeautyVictoriaAfterBattleText:
	text "おねーさんをまかす"
	line "なんてすごいすごー"
	cont "い！そのちょうしで"
	cont "がんば<TM>ね"
	done

BeautySamanthaSeenText:
	text "ほんきでこないと"
	line "きつーいのおみまい"
	cont "しちゃうわよ！"
	done

BeautySamanthaBeatenText:
	text "いやーん！！"
	line "ごめんね私の"
	cont "ニャースちゃん"
	done

BeautySamanthaAfterBattleText:
	text "どんなタイプの"
	line "<POKEMON>もこうげき"
	cont "できるようにわざを"
	cont "教えたんだけどな"
	done

GoldenrodGymGuideText:
	text "おーす！みらいの"
	line "チャンピオン！"
	para "このジムは"
	line "ノーマルタ"
	cont "イプ<POKEMON>のつか"
	cont "いてがあつま<TM>"
	cont "いる！"
	para "たたかわせるならか"
	line "くとうタイプの"
	cont "<POKEMON>がおすすめ"
	cont "だな！"
	done

GoldenrodGymGuideWinText:
	text "か<KOUGEKI>か？それはよ"
	line "か<KOUGEKI>！おれは女の"
	cont "子にみとれていたよ"
	done

GoldenrodGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2, 17, GOLDENROD_CITY, 1
	warp_event  3, 17, GOLDENROD_CITY, 1

	def_coord_events
	coord_event  8,  5, SCENE_GOLDENRODGYM_WHITNEY_STOPS_CRYING, WhitneyCriesScript

	def_bg_events
	bg_event  1, 15, BGEVENT_READ, GoldenrodGymStatue
	bg_event  4, 15, BGEVENT_READ, GoldenrodGymStatue

	def_object_events
	object_event  8,  3, SPRITE_WHITNEY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GoldenrodGymWhitneyScript, -1
	object_event  9, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerLassCarrie, -1
	object_event  9,  6, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerLassBridget, -1
	object_event  0,  2, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBeautyVictoria, -1
	object_event 19,  5, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBeautySamantha, -1
	object_event  5, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GoldenrodGymGuideScript, -1
