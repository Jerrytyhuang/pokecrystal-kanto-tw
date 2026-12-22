	object_const_def
	const CINNABARISLAND_BLUE

CinnabarIsland_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CinnabarIslandFlypointCallback

CinnabarIslandFlypointCallback:
	setflag ENGINE_FLYPOINT_CINNABAR
	endcallback

CinnabarIslandBlue:
	faceplayer
	opentext
	writetext CinnabarIslandBlueText
	waitbutton
	closetext
	playsound SFX_WARP_TO
	applymovement CINNABARISLAND_BLUE, CinnabarIslandBlueTeleport
	disappear CINNABARISLAND_BLUE
	clearevent EVENT_VIRIDIAN_GYM_BLUE
	end

CinnabarIslandGymSign:
	jumptext CinnabarIslandGymSignText

CinnabarIslandSign:
	jumptext CinnabarIslandSignText

CinnabarIslandPokecenterSign:
	jumpstd PokecenterSignScript

CinnabarIslandHiddenRareCandy:
	hiddenitem RARE_CANDY, EVENT_CINNABAR_ISLAND_HIDDEN_RARE_CANDY

CinnabarIslandBlueTeleport:
	teleport_from
	step_end

CinnabarIslandBlueText:
	text "だれだおまえ？ポケ"
	line "モン<TRAINER><TM>"
	cont "ことはみればすぐに"
	cont "わかるけどな<……>"

	para "オレの名前は"
	line "グりーン！"
	cont "チャンピオンに"
	cont "な<KOUGEKI>おとこさ！"
	cont "まあすこしだけ"
	cont "だ<KOUGEKI>けどな<……>"
	cont "レッドのヤローに"
	cont "ジャマされちま<KOUGEKI>"
	cont "からな<……>！"

	para "ところでおまえなに"
	line "かようか？オレと"
	cont "た高いたいのか？"

	para "<……>わりぃがいま"
	line "戦うきぶんじゃ"
	cont "ねーんだ"

	para "みろよこのありさ"
	line "ま<……>"

	para "かざんがちょっとふ"
	line "んかしたらまちひと"
	cont "つなくなっちま<KOUGEKI>"

	para "<POKEMON>勝負で"
	line "か<KOUGEKI>負けたい<TM>"
	cont "も自然のみぶるい"
	cont "ひとつでオレたちは"
	cont "まけちまうんだ<……>"

	para "<……><……><……><……>…"
	line "<……>…まあいいやオ"
	cont "レは<TRAINER>だか"
	cont "らな強いヤツがいた"
	cont "らた高いたくなるん"
	cont "だけどな"

	para "おまえオレとた高い"
	line "たければトキワの"
	cont "ジムにこいよそのと"
	cont "き相手してやるぜ"

	para "<POKEMON>勝負で"
	line "勝<KOUGEKI>負けたと言っ"
	cont "ても"

	para "自然がおこれば"
	line "いっしゅんで全部消"
	cont "える。"

	para "<……>"

	para "そういうことだ<……>"

	para "でも おれだ<TM>"
	line "<TRAINER>のはしく"
	cont "れ。"

	para "強い相手を見れば"
	line "戦いたくもなる。"

	para "勝負したいなら"
	line "トキワのジムに"
	cont "来い。"

	para "そのとき相手す"
	line "るぜ。"
	done

CinnabarIslandGymSignText:
	text "<……>はりがみが"
	line "は<TM>ある！"

	para "グレンタウンのジム"
	line "はふたごじまにうつ"
	cont "りました<……>カツラ"

	para "カツラより"
	done

CinnabarIslandSignText:
	text "<KOKO_WA>"
	line "グレンタウングレン"
	cont "のあかはじょうねつ"
	cont "のいろ"

	para "燃え上がる情熱の"
	line "ほのおの島"
	done

CinnabarIsland_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 11, 11, CINNABAR_POKECENTER_1F, 1

	def_coord_events

	def_bg_events
	bg_event 12, 11, BGEVENT_READ, CinnabarIslandPokecenterSign
	bg_event  9, 11, BGEVENT_READ, CinnabarIslandGymSign
	bg_event  7,  7, BGEVENT_READ, CinnabarIslandSign
	bg_event  9,  1, BGEVENT_ITEM, CinnabarIslandHiddenRareCandy

	def_object_events
	object_event  9,  6, SPRITE_BLUE, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarIslandBlue, EVENT_BLUE_IN_CINNABAR
