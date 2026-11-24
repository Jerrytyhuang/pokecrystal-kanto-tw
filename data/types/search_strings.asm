PokedexTypeSearchStrings:
; entries correspond with PokedexTypeSearchConversionTable (see data/types/search_types.asm)
	table_width POKEDEX_TYPE_STRING_LENGTH
	db "  ----  @"
	db "  一般  @"
	db "  火    @"
	db "  水    @"
	db "  草    @"
	db "  電    @"
	db "  冰    @"
	db "  格鬥  @"
	db "  毒    @"
	db "  地面  @"
	db "  飛行  @"
	db " 超能力 @"
	db "  蟲    @"
	db "  岩石  @"
	db "  幽靈  @"
	db "  龍    @"
	db "  惡    @"
	db "  鋼    @"
	assert_table_length NUM_TYPES + 1
