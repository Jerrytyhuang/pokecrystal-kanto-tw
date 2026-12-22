	object_const_def
	const ROUTE24_ROCKET

Route24_MapScripts:
	def_scene_scripts

	def_callbacks

Route24RocketScript:
	faceplayer
	playmusic MUSIC_ROCKET_ENCOUNTER
	opentext
	writetext Route24RocketSeenText
	waitbutton
	closetext
	winlosstext Route24RocketBeatenText, -1
	loadtrainer GRUNTM, GRUNTM_31
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	playmusic MUSIC_ROCKET_ENCOUNTER
	opentext
	writetext Route24RocketAfterBattleText
	promptbutton
	special FadeOutMusic
	writetext Route24RocketDisappearsText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear ROUTE24_ROCKET
	pause 25
	special FadeInFromBlack
	playmapmusic
	end

Route24RocketSeenText:
	text "へーイキッド！"
	line "私<ROCKET>"
	cont "メンバーね！"

	para "いこくの"
	line "カントりーから"
	cont "カミングナンバー"
	cont "ワン<TRAINER>よ！"

	para "私一人で"
	line "シンキングストッ"
	cont "プザエネルギーで"
	cont "ピープルおどろきも"
	cont "ものき！パニックに"
	cont "なるね！"

	para "マイオぺ"
	line "レーションユーに教"
	cont "えるできませーん！"

	para "しかーし！私に"
	line "ウインできたなら"
	cont "私おとこらしく"
	cont "シークレットユーに"
	cont "おしえまーす！"
	done

Route24RocketBeatenText:
	text "オーノー！"
	line "キャントビりーブ！"

	para "ユーはブルー"
	line "べりーストロ"
	cont "べりー！<……>ソー"
	cont "りーミステイク！"
	cont "ユーはべ"
	cont "りーストロング！"
	cont "はがたちませーん！"
	done

Route24RocketAfterBattleText:
	text "わかりました<……>"
	line "マイシークレット"
	cont "おしえまーす"

	para "マシンのぶひ"
	line "んぬすんでか"
	cont "くしたインザジム"
	cont "オブハナダ！"

	para "水のなか"
	line "ルックフォーすれば"
	cont "ユーはきっと"
	cont "見つけるでしょう"
	cont "ジャストセンター"
	cont "あたりでーす！"

	para "しかーし！ドントフ"
	line "ォーゲット！"
	done

Route24RocketDisappearsText:
	text "<……><……><……><……>…"
	line "<……>…フォワット？"
	cont "<ROCKET>ブローク"
	cont "ン？きえてなくなっ"
	cont "たですかー？"

	para "オー！ノー！"
	line "私これからどーすれ"
	cont "ばいいですかー！？"

	para "うわ！これから"
	line "オレどうすればいい"
	cont "んだ？"
	done

Route24_MapEvents:
	db 0, 0 ; filler

	def_warp_events

	def_coord_events

	def_bg_events

	def_object_events
	object_event  8,  7, SPRITE_ROCKET, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route24RocketScript, EVENT_ROUTE_24_ROCKET
