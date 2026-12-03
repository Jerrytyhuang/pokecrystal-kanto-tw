; Round-1 (Gen 1 era) Kanto grass encounters, converted from pokeyellow
; (10 Gen 1 slots -> 7 Crystal slots: 1,2,3,4,5,7,9 / forest 1-6,10).
; Route 3/4, Mt. Moon and Diglett's Cave: Yellow's tables (Route 4 = Route 3's).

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

	def_grass_wildmons ROUTE_3
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db  8, SPEAROW
	db  9, SPEAROW
	db  9, MANKEY
	db 10, SPEAROW
	db  8, SANDSHREW
	db 10, SANDSHREW
	db 11, SPEAROW
	; day
	db  8, SPEAROW
	db  9, SPEAROW
	db  9, MANKEY
	db 10, SPEAROW
	db  8, SANDSHREW
	db 10, SANDSHREW
	db 11, SPEAROW
	; nite
	db  8, SPEAROW
	db  9, SPEAROW
	db  9, MANKEY
	db 10, SPEAROW
	db  8, SANDSHREW
	db 10, SANDSHREW
	db 11, SPEAROW
	end_grass_wildmons

	def_grass_wildmons ROUTE_4
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db  8, SPEAROW
	db  9, SPEAROW
	db  9, MANKEY
	db 10, SPEAROW
	db  8, SANDSHREW
	db 10, SANDSHREW
	db 11, SPEAROW
	; day
	db  8, SPEAROW
	db  9, SPEAROW
	db  9, MANKEY
	db 10, SPEAROW
	db  8, SANDSHREW
	db 10, SANDSHREW
	db 11, SPEAROW
	; nite
	db  8, SPEAROW
	db  9, SPEAROW
	db  9, MANKEY
	db 10, SPEAROW
	db  8, SANDSHREW
	db 10, SANDSHREW
	db 11, SPEAROW
	end_grass_wildmons

	def_grass_wildmons MOUNT_MOON
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db  8, ZUBAT
	db  9, ZUBAT
	db 10, GEODUDE
	db  6, ZUBAT
	db  7, ZUBAT
	db 10, GEODUDE
	db 12, SANDSHREW
	; day
	db  8, ZUBAT
	db  9, ZUBAT
	db 10, GEODUDE
	db  6, ZUBAT
	db  7, ZUBAT
	db 10, GEODUDE
	db 12, SANDSHREW
	; nite
	db  8, ZUBAT
	db  9, ZUBAT
	db 10, GEODUDE
	db  6, ZUBAT
	db  7, ZUBAT
	db 10, GEODUDE
	db 12, SANDSHREW
	end_grass_wildmons

	def_grass_wildmons DIGLETTS_CAVE
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db 18, DIGLETT
	db 19, DIGLETT
	db 17, DIGLETT
	db 20, DIGLETT
	db 16, DIGLETT
	db 21, DIGLETT
	db 29, DUGTRIO
	; day
	db 18, DIGLETT
	db 19, DIGLETT
	db 17, DIGLETT
	db 20, DIGLETT
	db 16, DIGLETT
	db 21, DIGLETT
	db 29, DUGTRIO
	; nite
	db 18, DIGLETT
	db 19, DIGLETT
	db 17, DIGLETT
	db 20, DIGLETT
	db 16, DIGLETT
	db 21, DIGLETT
	db 29, DUGTRIO
	end_grass_wildmons

	db -1 ; end
