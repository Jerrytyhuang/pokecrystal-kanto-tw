TypeNames:
; entries correspond to types (see constants/type_constants.asm)
	table_width 2

	dw Normal
	dw Fighting
	dw Flying
	dw Poison
	dw Ground
	dw Rock
	dw Bird
	dw Bug
	dw Ghost
	dw Steel
	assert_table_length UNUSED_TYPES

rept UNUSED_TYPES_END - UNUSED_TYPES - 1 ; discount CURSE_TYPE
	dw Normal
endr
	dw CurseType
	assert_table_length UNUSED_TYPES_END

	dw Fire
	dw Water
	dw Grass
	dw Electric
	dw Psychic
	dw Ice
	dw Dragon
	dw Dark
	assert_table_length TYPES_END

Normal:    db "ノーマル@"
Fighting:  db "かくとう@"
Flying:    db "飛行@"
Poison:    db "どく@"
CurseType: db "？？？@"
Fire:      db "ほのお@"
Water:     db "みず@"
Grass:     db "くさ@"
Electric:  db "電気@"
Psychic:   db "エスパー@"
Ice:       db "氷@"
Ground:    db "地面@"
Rock:      db "いわ@"
Bird:      db "とり@"
Bug:       db "むし@"
Ghost:     db "ゴースト@"
Steel:     db "鋼@"
Dragon:    db "ドラゴン@"
Dark:      db "あく@"
