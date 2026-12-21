ChrisNameMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 10, TEXTBOX_Y - 1
	dw .MaleNames
	db 1 ; default option
	db 0 ; ???

.MaleNames:
	db STATICMENU_CURSOR | STATICMENU_PLACE_TITLE | STATICMENU_DISABLE_B ; flags
	db 5 ; items
	db "じぶんで@"
MalePlayerNameArray:
	db "レッド@"
	db "サトシ@"
	db "ヒビキ@"
	db "タケル@"
	db 2 ; title indent
	db " なまえ @" ; title

KrisNameMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 10, TEXTBOX_Y - 1
	dw .FemaleNames
	db 1 ; default option
	db 0 ; ???

.FemaleNames:
	db STATICMENU_CURSOR | STATICMENU_PLACE_TITLE | STATICMENU_DISABLE_B ; flags
	db 5 ; items
	db "じぶんで@"
FemalePlayerNameArray:
	db "リーフ@"
	db "クリス@"
	db "コトネ@"
	db "ハルカ@"
	db 2 ; title indent
	db " なまえ @" ; title

RivalNameMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 10, TEXTBOX_Y - 1
	dw .Names
	db 1 ; default option
	db 0

.Names:
	db STATICMENU_CURSOR | STATICMENU_PLACE_TITLE | STATICMENU_DISABLE_B ; flags
	db 5 ; items
	db "じぶんで@"
RivalNameArray:
	db "シゲル@"
	db "ブルー@"
	db "シルバ@"
	db "カズ@"
	db 2 ; title indent
	db " なまえ @" ; title
