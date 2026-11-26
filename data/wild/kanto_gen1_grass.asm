; Round-1 (Gen 1 era) Kanto grass encounters, converted from pokeyellow
; (10 Gen 1 slots -> 7 Crystal slots: 1,2,3,4,5,7,9 / forest 1-6,10).

KantoGen1GrassWildMons:

	def_grass_wildmons ROUTE_2
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db 3, RATTATA
	db 3, PIDGEY
	db 4, RATTATA
	db 4, NIDORAN_M
	db 4, NIDORAN_F
	db 6, NIDORAN_M
	db 7, PIDGEY
	; day
	db 3, RATTATA
	db 3, PIDGEY
	db 4, RATTATA
	db 4, NIDORAN_M
	db 4, NIDORAN_F
	db 6, NIDORAN_M
	db 7, PIDGEY
	; nite
	db 3, RATTATA
	db 3, PIDGEY
	db 4, RATTATA
	db 4, NIDORAN_M
	db 4, NIDORAN_F
	db 6, NIDORAN_M
	db 7, PIDGEY
	end_grass_wildmons

	db -1 ; end
