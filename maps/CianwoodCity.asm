	object_const_def
	const CIANWOODCITY_STANDING_YOUNGSTER
	const CIANWOODCITY_POKEFAN_M
	const CIANWOODCITY_LASS
	const CIANWOODCITY_ROCK1
	const CIANWOODCITY_ROCK2
	const CIANWOODCITY_ROCK3
	const CIANWOODCITY_ROCK4
	const CIANWOODCITY_ROCK5
	const CIANWOODCITY_ROCK6
	const CIANWOODCITY_POKEFAN_F
	const CIANWOODCITY_EUSINE
	const CIANWOODCITY_SUICUNE

CianwoodCity_MapScripts:
	def_scene_scripts
	scene_script CianwoodCityNoop1Scene, SCENE_CIANWOODCITY_NOOP
	scene_script CianwoodCityNoop2Scene, SCENE_CIANWOODCITY_SUICUNE_AND_EUSINE

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CianwoodCityFlypointAndSuicuneCallback

CianwoodCityNoop1Scene:
	end

CianwoodCityNoop2Scene:
	end

CianwoodCityFlypointAndSuicuneCallback:
	setflag ENGINE_FLYPOINT_CIANWOOD
	setevent EVENT_EUSINE_IN_BURNED_TOWER
	checkevent EVENT_FOUGHT_EUSINE
	iffalse .Done
	disappear CIANWOODCITY_EUSINE
.Done:
	endcallback

CianwoodCitySuicuneAndEusine:
	turnobject PLAYER, UP
	showemote EMOTE_SHOCK, PLAYER, 15
	pause 15
	playsound SFX_WARP_FROM
	applymovement CIANWOODCITY_SUICUNE, CianwoodCitySuicuneApproachMovement
	turnobject PLAYER, DOWN
	pause 15
	playsound SFX_WARP_FROM
	applymovement CIANWOODCITY_SUICUNE, CianwoodCitySuicuneDepartMovement
	disappear CIANWOODCITY_SUICUNE
	pause 10
	setscene SCENE_CIANWOODCITY_NOOP
	clearevent EVENT_SAW_SUICUNE_ON_ROUTE_42
	setmapscene ROUTE_42, SCENE_ROUTE42_SUICUNE
	checkevent EVENT_FOUGHT_EUSINE
	iftrue .Done
	setevent EVENT_FOUGHT_EUSINE
	playmusic MUSIC_MYSTICALMAN_ENCOUNTER
	appear CIANWOODCITY_EUSINE
	applymovement CIANWOODCITY_EUSINE, CianwoodCityEusineApproachMovement
	opentext
	writetext EusineSuicuneText
	waitbutton
	closetext
	winlosstext EusineBeatenText, 0
	setlasttalked CIANWOODCITY_EUSINE
	loadtrainer MYSTICALMAN, EUSINE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	playmusic MUSIC_MYSTICALMAN_ENCOUNTER
	opentext
	writetext EusineAfterText
	waitbutton
	closetext
	applymovement CIANWOODCITY_EUSINE, CianwoodCityEusineDepartMovement
	disappear CIANWOODCITY_EUSINE
	pause 20
	special FadeOutMusic
	playmapmusic
	pause 10
.Done:
	end

CianwoodCityChucksWife:
	faceplayer
	opentext
	checkevent EVENT_GOT_HM02_FLY
	iftrue .GotFly
	writetext ChucksWifeEasierToFlyText
	promptbutton
	checkevent EVENT_BEAT_CHUCK
	iftrue .BeatChuck
	writetext ChucksWifeBeatChuckText
	waitbutton
	closetext
	end

.BeatChuck:
	checkitem HM_FLY
	iftrue .AlreadyHaveFlyHM
	writetext ChucksWifeGiveHMText
	promptbutton
	verbosegiveitem HM_FLY
	iffalse .Done
	setevent EVENT_GOT_HM02_FLY
	writetext ChucksWifeFlySpeechText
	promptbutton
	sjump .GotFly
.AlreadyHaveFlyHM:
	writetext CianwoodAlreadyHaveHMText
	setevent EVENT_GOT_HM02_FLY
	waitbutton
	closetext
	end
.GotFly:
	writetext ChucksWifeChubbyText
	waitbutton
.Done:
	closetext
	end

CianwoodCityYoungster:
	jumptextfaceplayer CianwoodCityYoungsterText

CianwoodCityPokefanM:
	jumptextfaceplayer CianwoodCityPokefanMText

CianwoodCityLass:
	jumptextfaceplayer CianwoodCityLassText

CianwoodCityUnusedScript: ; unreferenced
	jumptextfaceplayer CianwoodCityUnusedText

CianwoodCitySign:
	jumptext CianwoodCitySignText

CianwoodGymSign:
	jumptext CianwoodGymSignText

CianwoodPharmacySign:
	jumptext CianwoodPharmacySignText

CianwoodPhotoStudioSign:
	jumptext CianwoodPhotoStudioSignText

CianwoodPokeSeerSign:
	jumptext CianwoodPokeSeerSignText

CianwoodPokecenterSign:
	jumpstd PokecenterSignScript

CianwoodCityRock:
	jumpstd SmashRockScript

CianwoodCityHiddenRevive:
	hiddenitem REVIVE, EVENT_CIANWOOD_CITY_HIDDEN_REVIVE

CianwoodCityHiddenMaxEther:
	hiddenitem MAX_ETHER, EVENT_CIANWOOD_CITY_HIDDEN_MAX_ETHER

CianwoodCitySuicuneApproachMovement:
	set_sliding
	fast_jump_step DOWN
	fast_jump_step DOWN
	fast_jump_step RIGHT
	remove_sliding
	step_end

CianwoodCitySuicuneDepartMovement:
	set_sliding
	fast_jump_step RIGHT
	fast_jump_step UP
	fast_jump_step RIGHT
	fast_jump_step RIGHT
	remove_sliding
	step_end

CianwoodCityEusineApproachMovement:
	step UP
	step UP
	step UP
	step UP
	step_end

CianwoodCityEusineDepartMovement:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

ChucksWifeEasierToFlyText:
	text "あの海をわた<TM>"
	line "きたの？それは"
	cont "大変だ<KOUGEKI>でしょ"

	para "<POKEMON>が空をとぶ"
	line "わざを覚えていれば"
	cont "らくなんだけど<……>"

	para "<POKEMON>がそらをと"
	line "ぶ"
	cont "をおぼえていれば"

	para "いどうもぐっと"
	line "らくになるんだけど"
	cont "ね。"
	done

ChucksWifeBeatChuckText:
	text "ジムバッジがないと"
	line "つかえないのよあ"
	cont "なたこのまちのジム"
	cont "りーダーにか<KOUGEKI>ら"
	cont "またいらっしゃいい"
	cont "いものをあげるから"

	para "ここのリーダーに"
	line "か<KOUGEKI>らまた"
	cont "話しかけてね。"

	para "いいものを"
	line "あげるわよ。"
	done

ChucksWifeGiveHMText:
	text "それはタンバの"
	line "ジムバッジ！"

	para "じゃあこのひでん"
	line "マシンを持<TM>いく"
	cont "といいわ"
	done

ChucksWifeFlySpeechText:
	text "空をとぶをおぼえ"
	line "させるといままで"
	cont "い<KOUGEKI>場所にいっ"
	cont "しゅんでいけるよう"
	cont "になるわ"

	para "いちどい<KOUGEKI>まちな"
	line "ら"
	cont "いっしゅんでとんで"
	cont "いけるわよ。"
	done

ChucksWifeChubbyText:
	text "ふふふうちのだん"
	line "な<KOUGEKI>らあなたに"
	cont "負けたから特訓ね"

	para "いいのよ最近おなか"
	line "たるんできたから"
	done

CianwoodCityYoungsterText:
	text "空をとぶわざがつか"
	line "えるとアサギシティ"
	cont "にもすぐいける"
	cont "よね！"
	done

CianwoodCityPokefanMText:
	text "町のきたにある"
	line "いわをくだくと"
	cont "いろんなものがで"
	cont "てくるんだわ"

	para "いわをこわしたきゃ"
	line "<POKEMON>にいわくだ"
	cont "きをさせりゃあいい"
	cont "んだわ"

	para "<POKEMON>に"
	line "「いわくだき」で"
	cont "わらせるといい。"
	done

CianwoodCityLassText:
	text "ジムりーダーの"
	line "シジマさんかくとう"
	cont "<POKEMON>きたえるの"
	cont "に自分が相手してあ"
	cont "げるのよ"
	done

CianwoodCityUnusedText:
	text "こことアサギの"
	line "あいだにいくつか"
	cont "しまがあ<KOUGEKI>でしょ"

	para "中には海のかみさま"
	line "がすんでいる<TM>は"
	cont "なしなの"
	done

EusineSuicuneText:
	text "ミナキ「よう"
	line "<PLAYER>"

	para "今の<……>スイクン"
	line "じゃなか<KOUGEKI>か？"

	para "ちらっとしかみえ"
	line "なか<KOUGEKI>がうみの"
	cont "上をスイクンが"
	cont "走<TM>い<KOUGEKI>ように"
	cont "みえたぜ…"

	para "スイクンはうつくし"
	line "くてりりしい"

	para "しかもものすごいは"
	line "やさでまちや道をか"
	cont "けめぐる"

	para "素晴らしい"

	para "私ももっと近くで"
	line "スイクンを見てみた"
	cont "いのだが<……>"

	para "よし！"

	para "<TRAINER>で"
	line "あるきみと戦<TM>"
	cont "私もスイクンにみと"
	cont "めてもらう"

	para "さっそく勝負だ！"
	line "いくぞ<PLAYER>！"

	para "きみと勝負して"
	line "スイクンにみと"
	cont "めさせてみせる！"

	para "さあ、<PLAYER>。"
	line "いまここで勝負だ！"
	done

EusineBeatenText:
	text "くやしいけど私の"
	line "まけだ！"
	done

EusineAfterText:
	text "すごいぜ"
	line "<PLAYER>！"

	para "どうりで<PLAYER>"
	line "のまわりを…"

	para "なるほど"

	para "私はスイクンを探す"

	para "またあうであろう"
	line "じゃあな！"

	para "またな！"
	done

CianwoodCitySignText:
	text "<KOKO_WA>タンバシティ"
	line "あらなみにかこまれ"
	cont "た海のまち"

	para "あらいなみにかこま"
	line "れた"
	cont "みなとまち"
	done

CianwoodGymSignText:
	text "タンバシティ"
	line "<POKEMON>ジム"
	cont "りーダーシジマ"
	cont "うなるこぶしでか"
	cont "たるおとこ"

	para "リーダー:シジマ"

	para "ほえるこぶしで"
	line "かたるおとこ"
	done

CianwoodPharmacySignText:
	text "そうぎょう500ねん"
	line "タンバくすりや"
	cont "くすりのそうだん"
	cont "ま<TM>おります"

	para "タンバのくすりや"

	para "どんなおくすりも"
	line "そうだんにのります"
	done

CianwoodPhotoStudioSignText:
	text "タンバ写真オヤジ"
	line "たびの記念に1まい"
	cont "どうぞ"

	para "記念写真をどうぞ！"
	done

CianwoodPokeSeerSignText:
	text "このさきなんでも"
	line "おみとおし"
	done

CianwoodAlreadyHaveHMText:
	text "おもう持<TM>るか。"
	line "ならほかのひとにや"
	cont "るよ。"
	done

CianwoodCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 17, 41, MANIAS_HOUSE, 1
	warp_event  8, 43, CIANWOOD_GYM, 1
	warp_event 23, 43, CIANWOOD_POKECENTER_1F, 1
	warp_event 15, 47, CIANWOOD_PHARMACY, 1
	warp_event  9, 31, CIANWOOD_PHOTO_STUDIO, 1
	warp_event 15, 37, CIANWOOD_LUGIA_SPEECH_HOUSE, 1
	warp_event  5, 17, POKE_SEERS_HOUSE, 1

	def_coord_events
	coord_event 11, 16, SCENE_CIANWOODCITY_SUICUNE_AND_EUSINE, CianwoodCitySuicuneAndEusine

	def_bg_events
	bg_event 20, 34, BGEVENT_READ, CianwoodCitySign
	bg_event  7, 45, BGEVENT_READ, CianwoodGymSign
	bg_event 24, 43, BGEVENT_READ, CianwoodPokecenterSign
	bg_event 19, 47, BGEVENT_READ, CianwoodPharmacySign
	bg_event  8, 32, BGEVENT_READ, CianwoodPhotoStudioSign
	bg_event  8, 24, BGEVENT_READ, CianwoodPokeSeerSign
	bg_event  4, 19, BGEVENT_ITEM, CianwoodCityHiddenRevive
	bg_event  5, 29, BGEVENT_ITEM, CianwoodCityHiddenMaxEther

	def_object_events
	object_event 21, 37, SPRITE_STANDING_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CianwoodCityYoungster, -1
	object_event 17, 33, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodCityPokefanM, -1
	object_event 14, 42, SPRITE_LASS, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodCityLass, -1
	object_event  8, 16, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodCityRock, -1
	object_event  9, 17, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodCityRock, -1
	object_event  4, 25, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodCityRock, -1
	object_event  5, 29, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodCityRock, -1
	object_event 10, 27, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodCityRock, -1
	object_event  4, 19, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodCityRock, -1
	object_event 10, 46, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodCityChucksWife, -1
	object_event 11, 21, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_CIANWOOD_CITY_EUSINE
	object_event 10, 14, SPRITE_SUICUNE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_SAW_SUICUNE_AT_CIANWOOD_CITY
