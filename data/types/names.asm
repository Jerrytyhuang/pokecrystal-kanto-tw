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

Normal:    db "一般@"
Fighting:  db "格鬥@"
Flying:    db "飛行@"
Poison:    db "毒@"
CurseType: db "？？？@"
Fire:      db "火@"
Water:     db "水@"
Grass:     db "草@"
Electric:  db "電@"
Psychic:   db "超能力@"
Ice:       db "冰@"
Ground:    db "地面@"
Rock:      db "岩石@"
Bird:      db "鳥@"
Bug:       db "蟲@"
Ghost:     db "幽靈@"
Steel:     db "鋼@"
Dragon:    db "龍@"
Dark:      db "惡@"
