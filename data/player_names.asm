ChrisNameMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 10, TEXTBOX_Y - 1
	dw .MaleNames
	db 1 ; default option
	db 0 ; ???

.MaleNames:
	db STATICMENU_CURSOR | STATICMENU_PLACE_TITLE | STATICMENU_DISABLE_B ; flags
	db 5 ; items
	db "新名字@"
MalePlayerNameArray:
	db "赤紅@"
	db "阿豪@"
	db "阿明@"
	db "阿剛@"
	db 2 ; title indent
	db " 名字 @" ; title

KrisNameMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 10, TEXTBOX_Y - 1
	dw .FemaleNames
	db 1 ; default option
	db 0 ; ???

.FemaleNames:
	db STATICMENU_CURSOR | STATICMENU_PLACE_TITLE | STATICMENU_DISABLE_B ; flags
	db 5 ; items
	db "新名字@"
FemalePlayerNameArray:
	db "葉子@"
	db "小美@"
	db "小綠@"
	db "亞弓@"
	db 2 ; title indent
	db " 名字 @" ; title

RivalNameMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 0, 10, TEXTBOX_Y - 1
	dw .Names
	db 1 ; default option
	db 0

.Names:
	db STATICMENU_CURSOR | STATICMENU_PLACE_TITLE | STATICMENU_DISABLE_B ; flags
	db 5 ; items
	db "新名字@"
RivalNameArray:
	db "青綠@"
	db "小藍@"
	db "阿藍@"
	db "小綠@"
	db 2 ; title indent
	db " 名字 @" ; title
