ItemPocketNames:
; entries correspond to item type constants
	table_width 2
	dw .Item
	dw .Key
	dw .Ball
	dw .TM
	assert_table_length NUM_ITEM_TYPES

.Item: db "道具口袋@"
.Key:  db "重要物品口袋@"
.Ball: db "球類口袋@"
.TM:   db "招式機口袋@"
