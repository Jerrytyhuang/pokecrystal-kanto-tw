StatNames:
; entries correspond to stat ids
	list_start STRING_BUFFER_LENGTH - 1
	li "こうげき"
	li "ぼうぎょ"
	li "すばやさ"
	li "とくこう"
	li "とくぼう"
	li "めいちゅう"
	li "かいひ"
	li "のうりょく" ; used for BattleCommand_Curse
	assert_list_length NUM_LEVEL_STATS
