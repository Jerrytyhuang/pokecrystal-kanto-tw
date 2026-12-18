	object_const_def
	const DANCETHEATER_KIMONO_GIRL1
	const DANCETHEATER_KIMONO_GIRL2
	const DANCETHEATER_KIMONO_GIRL3
	const DANCETHEATER_KIMONO_GIRL4
	const DANCETHEATER_KIMONO_GIRL5
	const DANCETHEATER_GENTLEMAN
	const DANCETHEATER_RHYDON
	const DANCETHEATER_COOLTRAINER_M
	const DANCETHEATER_GRANNY

DanceTheater_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerKimonoGirlNaoko:
	trainer KIMONO_GIRL, NAOKO, EVENT_BEAT_KIMONO_GIRL_NAOKO, KimonoGirlNaokoSeenText, KimonoGirlNaokoBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext KimonoGirlNaokoAfterBattleText
	waitbutton
	closetext
	end

TrainerKimonoGirlSayo:
	trainer KIMONO_GIRL, SAYO, EVENT_BEAT_KIMONO_GIRL_SAYO, KimonoGirlSayoSeenText, KimonoGirlSayoBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext KimonoGirlSayoAfterBattleText
	waitbutton
	closetext
	end

TrainerKimonoGirlZuki:
	trainer KIMONO_GIRL, ZUKI, EVENT_BEAT_KIMONO_GIRL_ZUKI, KimonoGirlZukiSeenText, KimonoGirlZukiBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext KimonoGirlZukiAfterBattleText
	waitbutton
	closetext
	end

TrainerKimonoGirlKuni:
	trainer KIMONO_GIRL, KUNI, EVENT_BEAT_KIMONO_GIRL_KUNI, KimonoGirlKuniSeenText, KimonoGirlKuniBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext KimonoGirlKuniAfterBattleText
	waitbutton
	closetext
	end

TrainerKimonoGirlMiki:
	trainer KIMONO_GIRL, MIKI, EVENT_BEAT_KIMONO_GIRL_MIKI, KimonoGirlMikiSeenText, KimonoGirlMikiBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext KimonoGirlMikiAfterBattleText
	waitbutton
	closetext
	end

DanceTheaterSurfGuy:
	faceplayer
	opentext
	writetext SurfGuyNeverLeftAScratchText
	promptbutton
	checkevent EVENT_GOT_HM03_SURF
	iftrue SurfGuyAlreadyGaveSurf
	checkevent EVENT_BEAT_KIMONO_GIRL_NAOKO
	iffalse .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_SAYO
	iffalse .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_ZUKI
	iffalse .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_KUNI
	iffalse .KimonoGirlsUndefeated
	checkevent EVENT_BEAT_KIMONO_GIRL_MIKI
	iffalse .KimonoGirlsUndefeated
	sjump .GetSurf

.KimonoGirlsUndefeated:
	checkflag ENGINE_PLAYER_IS_FEMALE
	iftrue .PlayerIsFemale
	writetext SurfGuyLadGiftText
	waitbutton
	closetext
	end

.PlayerIsFemale:
	writetext SurfGuyLassieGiftText
	waitbutton
	closetext
	end

.GetSurf:
	checkitem HM_SURF
	iftrue .AlreadyHaveSurfHM
	writetext SurfGuyLikeADanceText
	promptbutton
	verbosegiveitem HM_SURF
	setevent EVENT_GOT_HM03_SURF
	writetext SurfGuySurfExplanationText
	waitbutton
	closetext
	end

.AlreadyHaveSurfHM:
	writetext DanceTheaterAlreadyHaveHMText
	setevent EVENT_GOT_HM03_SURF
	waitbutton
	closetext
	end

SurfGuyAlreadyGaveSurf:
	writetext SurfGuyElegantKimonoGirlsText
	waitbutton
	closetext
	end

DanceTheaterRhydon:
	opentext
	writetext RhydonText
	cry RHYDON
	waitbutton
	closetext
	end

DanceTheaterCooltrainerMScript:
	jumptextfaceplayer DanceTheaterCooltrainerMText

DanceTheaterGrannyScript:
	jumptextfaceplayer DanceTheaterGrannyText

DanceTheaterFancyPanel:
	jumptext DanceTheaterFancyPanelText

KimonoGirlNaokoSeenText:
	text "你的寶可夢真可愛。"
	line "能讓我在對戰中"
	cont "看看牠們的模樣嗎？"
	done

KimonoGirlNaokoBeatenText:
	text "哇，你好強喔。"
	done

KimonoGirlNaokoAfterBattleText:
	text "這場對戰很開心。"
	line "希望下次還能再"
	cont "見到你。"
	done

KimonoGirlSayoSeenText:
	text "我總是和寶可夢"
	line "一起跳舞。"

	para "當然，我也會好好"
	line "鍛鍊牠們的。"
	done

KimonoGirlSayoBeatenText:
	text "啊，好可惜！"
	line "差一點就贏了。"
	done

KimonoGirlSayoAfterBattleText:
	text "無論是跳舞還是"
	line "寶可夢對戰，"

	para "節奏感都是非常"
	line "重要的喔。"
	done

KimonoGirlZukiSeenText:
	text "我的髮夾是不是"
	line "很漂亮呀？"

	para "哎呀，你要跟我"
	line "進行寶可夢對戰嗎？"
	done

KimonoGirlZukiBeatenText:
	text "我已經沒有能"
	line "戰鬥的寶可夢了…"
	done

KimonoGirlZukiAfterBattleText:
	text "我每個月都會在"
	line "髮夾上換不同的花。"
	done

KimonoGirlKuniSeenText:
	text "哇，真是位可愛的"
	line "訓練家。要不要"
	cont "跟我對戰一場？"
	done

KimonoGirlKuniBeatenText:
	text "你比看起來"
	line "還要強得多呢。"
	done

KimonoGirlKuniAfterBattleText:
	text "我明明很努力練習，"
	line "還以為自己很強，"

	para "看來還不夠呢。"
	done

KimonoGirlMikiSeenText:
	text "你喜歡我的舞嗎？"
	line "我對寶可夢對戰"
	cont "也很拿手喔。"
	done

KimonoGirlMikiBeatenText:
	text "哇，你連寶可夢"
	line "對戰都這麼厲害！"
	done

KimonoGirlMikiAfterBattleText:
	text "因為有喜歡看我"
	line "跳舞的觀眾，"
	cont "我才能一直跳下去。"

	para "寶可夢也一直"
	line "在身邊鼓勵我呢。"
	done

SurfGuyNeverLeftAScratchText:
	text "舞妓們不只舞藝"
	line "精湛，連寶可夢"

	para "對戰也都非常厲害。"

	para "我每次都來挑戰，"
	line "卻連牠們一根寒毛"
	cont "都碰不到……"
	done

SurfGuyLadGiftText:
	text "小弟！要是你能"
	line "打敗所有的舞妓，"

	para "我就送你一份"
	line "禮物喔。"
	done

SurfGuyLassieGiftText:
	text "小妹！要是你能"
	line "打敗所有的舞妓，"

	para "我就送你一份"
	line "禮物喔。"
	done

SurfGuyLikeADanceText:
	text "你剛才的對戰方式"
	line "簡直就像在跳舞！"

	para "真是太難得見到的"
	line "精彩場面了！"

	para "我想把這個送給你。"
	line "別客氣，收下吧！"
	done

SurfGuySurfExplanationText:
	text "這是「衝浪」。"

	para "能讓寶可夢游過"
	line "水面的招式喔。"
	done

SurfGuyElegantKimonoGirlsText:
	text "真希望我的寶可夢"
	line "也能像舞妓一樣"
	cont "優雅呢……"
	done

RhydonText:
	text "鑽角犀獸：吼嚕"
	line "吼嚕嚕嚕！"
	done

DanceTheaterCooltrainerMText:
	text "那位先生總是帶著"
	line "他的鑽角犀獸。"

	para "他說想要一隻會"
	line "衝浪又會跳舞的"
	cont "寶可夢。"

	para "難道他想培養"
	line "水上芭蕾寶可夢嗎？"
	done

DanceTheaterGrannyText:
	text "舞妓們真的"
	line "好漂亮啊……"

	para "不過，她們可是"
	line "經歷過非常嚴格的"
	cont "訓練呢。"

	para "還要學會各種禮儀，"
	line "才能登台表演。"

	para "只要真心熱愛，"
	line "沒有什麼是辦不到"
	cont "的喔。"
	done

DanceTheaterFancyPanelText:
	text "這是一面用花朵"
	line "裝飾得非常華麗的"
	cont "屏風。"
	done

DanceTheaterAlreadyHaveHMText:
	text "啊，你已經有啦？"
	line "那我就給有緣人啦。"
	done

DanceTheater_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5, 13, ECRUTEAK_CITY, 8
	warp_event  6, 13, ECRUTEAK_CITY, 8

	def_coord_events

	def_bg_events
	bg_event  5,  6, BGEVENT_UP, DanceTheaterFancyPanel
	bg_event  6,  6, BGEVENT_UP, DanceTheaterFancyPanel

	def_object_events
	object_event  0,  2, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINCOUNTERCLOCKWISE, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 0, TrainerKimonoGirlNaoko, -1
	object_event  2,  1, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 0, TrainerKimonoGirlSayo, -1
	object_event  6,  2, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerKimonoGirlZuki, -1
	object_event  9,  1, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 0, TrainerKimonoGirlKuni, -1
	object_event 11,  2, SPRITE_KIMONO_GIRL, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 0, TrainerKimonoGirlMiki, -1
	object_event  7, 10, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DanceTheaterSurfGuy, -1
	object_event  6,  8, SPRITE_RHYDON, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, DanceTheaterRhydon, -1
	object_event 10, 10, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, DanceTheaterCooltrainerMScript, -1
	object_event  3,  6, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DanceTheaterGrannyScript, -1
