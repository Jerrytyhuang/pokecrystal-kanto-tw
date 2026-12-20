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

; gen1-wild begin
	def_grass_wildmons MOUNT_MOON ; yellow MtMoon1F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db  8, ZUBAT
	db  9, ZUBAT
	db 10, GEODUDE
	db  6, ZUBAT
	db  7, ZUBAT
	db 10, GEODUDE
	db 11, CLEFAIRY
	; day
	db  8, ZUBAT
	db  9, ZUBAT
	db 10, GEODUDE
	db  6, ZUBAT
	db  7, ZUBAT
	db 10, GEODUDE
	db 11, CLEFAIRY
	; nite
	db  8, ZUBAT
	db  9, ZUBAT
	db 10, GEODUDE
	db  6, ZUBAT
	db  7, ZUBAT
	db 10, GEODUDE
	db 11, CLEFAIRY
	end_grass_wildmons

	def_grass_wildmons MOUNT_MOON_B1F_GEN1 ; yellow MtMoonB1F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db  8, ZUBAT
	db  9, ZUBAT
	db 10, ZUBAT
	db 10, GEODUDE
	db 11, GEODUDE
	db  9, PARAS
	db 10, CLEFAIRY
	; day
	db  8, ZUBAT
	db  9, ZUBAT
	db 10, ZUBAT
	db 10, GEODUDE
	db 11, GEODUDE
	db  9, PARAS
	db 10, CLEFAIRY
	; nite
	db  8, ZUBAT
	db  9, ZUBAT
	db 10, ZUBAT
	db 10, GEODUDE
	db 11, GEODUDE
	db  9, PARAS
	db 10, CLEFAIRY
	end_grass_wildmons

	def_grass_wildmons MOUNT_MOON_B2F_GEN1 ; yellow MtMoonB2F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 10, ZUBAT
	db 11, GEODUDE
	db 13, PARAS
	db 11, ZUBAT
	db 11, ZUBAT
	db 13, ZUBAT
	db 11, CLEFAIRY
	; day
	db 10, ZUBAT
	db 11, GEODUDE
	db 13, PARAS
	db 11, ZUBAT
	db 11, ZUBAT
	db 13, ZUBAT
	db 11, CLEFAIRY
	; nite
	db 10, ZUBAT
	db 11, GEODUDE
	db 13, PARAS
	db 11, ZUBAT
	db 11, ZUBAT
	db 13, ZUBAT
	db 11, CLEFAIRY
	end_grass_wildmons

	def_grass_wildmons ROUTE_24 ; yellow Route24
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db 12, ODDISH
	db 12, BELLSPROUT
	db 13, PIDGEY
	db 14, ODDISH
	db 14, BELLSPROUT
	db 13, VENONAT
	db 17, PIDGEOTTO
	; day
	db 12, ODDISH
	db 12, BELLSPROUT
	db 13, PIDGEY
	db 14, ODDISH
	db 14, BELLSPROUT
	db 13, VENONAT
	db 17, PIDGEOTTO
	; nite
	db 12, ODDISH
	db 12, BELLSPROUT
	db 13, PIDGEY
	db 14, ODDISH
	db 14, BELLSPROUT
	db 13, VENONAT
	db 17, PIDGEOTTO
	end_grass_wildmons

	def_grass_wildmons ROUTE_25 ; yellow Route25
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 12, ODDISH
	db 12, BELLSPROUT
	db 13, PIDGEY
	db 14, ODDISH
	db 14, BELLSPROUT
	db 13, VENONAT
	db 17, PIDGEOTTO
	; day
	db 12, ODDISH
	db 12, BELLSPROUT
	db 13, PIDGEY
	db 14, ODDISH
	db 14, BELLSPROUT
	db 13, VENONAT
	db 17, PIDGEOTTO
	; nite
	db 12, ODDISH
	db 12, BELLSPROUT
	db 13, PIDGEY
	db 14, ODDISH
	db 14, BELLSPROUT
	db 13, VENONAT
	db 17, PIDGEOTTO
	end_grass_wildmons

	def_grass_wildmons ROUTE_5 ; yellow Route5
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 15, PIDGEY
	db 14, RATTATA
	db  7, ABRA
	db 16, PIDGEY
	db 16, RATTATA
	db 17, PIDGEOTTO
	db  5, JIGGLYPUFF
	; day
	db 15, PIDGEY
	db 14, RATTATA
	db  7, ABRA
	db 16, PIDGEY
	db 16, RATTATA
	db 17, PIDGEOTTO
	db  5, JIGGLYPUFF
	; nite
	db 15, PIDGEY
	db 14, RATTATA
	db  7, ABRA
	db 16, PIDGEY
	db 16, RATTATA
	db 17, PIDGEOTTO
	db  5, JIGGLYPUFF
	end_grass_wildmons

	def_grass_wildmons ROUTE_6 ; yellow Route6
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 15, PIDGEY
	db 14, RATTATA
	db  7, ABRA
	db 16, PIDGEY
	db 16, RATTATA
	db 17, PIDGEOTTO
	db  5, JIGGLYPUFF
	; day
	db 15, PIDGEY
	db 14, RATTATA
	db  7, ABRA
	db 16, PIDGEY
	db 16, RATTATA
	db 17, PIDGEOTTO
	db  5, JIGGLYPUFF
	; nite
	db 15, PIDGEY
	db 14, RATTATA
	db  7, ABRA
	db 16, PIDGEY
	db 16, RATTATA
	db 17, PIDGEOTTO
	db  5, JIGGLYPUFF
	end_grass_wildmons

	def_grass_wildmons ROUTE_9 ; yellow Route9
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 16, NIDORAN_M
	db 16, NIDORAN_F
	db 18, RATTATA
	db 18, NIDORAN_M
	db 18, NIDORAN_F
	db 18, NIDORINO
	db 19, FEAROW
	; day
	db 16, NIDORAN_M
	db 16, NIDORAN_F
	db 18, RATTATA
	db 18, NIDORAN_M
	db 18, NIDORAN_F
	db 18, NIDORINO
	db 19, FEAROW
	; nite
	db 16, NIDORAN_M
	db 16, NIDORAN_F
	db 18, RATTATA
	db 18, NIDORAN_M
	db 18, NIDORAN_F
	db 18, NIDORINO
	db 19, FEAROW
	end_grass_wildmons

	def_grass_wildmons ROUTE_10_NORTH ; yellow Route10
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 16, MAGNEMITE
	db 18, RATTATA
	db 18, MAGNEMITE
	db 20, MAGNEMITE
	db 17, NIDORAN_M
	db 22, MAGNEMITE
	db 16, MACHOP
	; day
	db 16, MAGNEMITE
	db 18, RATTATA
	db 18, MAGNEMITE
	db 20, MAGNEMITE
	db 17, NIDORAN_M
	db 22, MAGNEMITE
	db 16, MACHOP
	; nite
	db 16, MAGNEMITE
	db 18, RATTATA
	db 18, MAGNEMITE
	db 20, MAGNEMITE
	db 17, NIDORAN_M
	db 22, MAGNEMITE
	db 16, MACHOP
	end_grass_wildmons

	def_grass_wildmons ROCK_TUNNEL_1F ; yellow RockTunnel1F
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 15, ZUBAT
	db 16, GEODUDE
	db 17, ZUBAT
	db 19, ZUBAT
	db 18, GEODUDE
	db 21, ZUBAT
	db 19, MACHOP
	; day
	db 15, ZUBAT
	db 16, GEODUDE
	db 17, ZUBAT
	db 19, ZUBAT
	db 18, GEODUDE
	db 21, ZUBAT
	db 19, MACHOP
	; nite
	db 15, ZUBAT
	db 16, GEODUDE
	db 17, ZUBAT
	db 19, ZUBAT
	db 18, GEODUDE
	db 21, ZUBAT
	db 19, MACHOP
	end_grass_wildmons

	def_grass_wildmons ROCK_TUNNEL_B1F ; yellow RockTunnelB1F
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 20, ZUBAT
	db 17, GEODUDE
	db 18, MACHOP
	db 21, ZUBAT
	db 22, ZUBAT
	db 20, MACHOP
	db 18, ONIX
	; day
	db 20, ZUBAT
	db 17, GEODUDE
	db 18, MACHOP
	db 21, ZUBAT
	db 22, ZUBAT
	db 20, MACHOP
	db 18, ONIX
	; nite
	db 20, ZUBAT
	db 17, GEODUDE
	db 18, MACHOP
	db 21, ZUBAT
	db 22, ZUBAT
	db 20, MACHOP
	db 18, ONIX
	end_grass_wildmons

	def_grass_wildmons ROUTE_7 ; yellow Route7
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 20, PIDGEY
	db 22, PIDGEY
	db 20, RATTATA
	db 15, ABRA
	db 19, ABRA
	db 26, ABRA
	db 24, JIGGLYPUFF
	; day
	db 20, PIDGEY
	db 22, PIDGEY
	db 20, RATTATA
	db 15, ABRA
	db 19, ABRA
	db 26, ABRA
	db 24, JIGGLYPUFF
	; nite
	db 20, PIDGEY
	db 22, PIDGEY
	db 20, RATTATA
	db 15, ABRA
	db 19, ABRA
	db 26, ABRA
	db 24, JIGGLYPUFF
	end_grass_wildmons

	def_grass_wildmons ROUTE_8 ; yellow Route8
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 20, PIDGEY
	db 22, PIDGEY
	db 20, RATTATA
	db 15, ABRA
	db 19, ABRA
	db 19, JIGGLYPUFF
	db 20, KADABRA
	; day
	db 20, PIDGEY
	db 22, PIDGEY
	db 20, RATTATA
	db 15, ABRA
	db 19, ABRA
	db 19, JIGGLYPUFF
	db 20, KADABRA
	; nite
	db 20, PIDGEY
	db 22, PIDGEY
	db 20, RATTATA
	db 15, ABRA
	db 19, ABRA
	db 19, JIGGLYPUFF
	db 20, KADABRA
	end_grass_wildmons

	def_grass_wildmons POKEMON_TOWER_3F_G1 ; yellow PokemonTower3F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 20, GASTLY
	db 21, GASTLY
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 18, GASTLY
	db 20, HAUNTER
	; day
	db 20, GASTLY
	db 21, GASTLY
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 18, GASTLY
	db 20, HAUNTER
	; nite
	db 20, GASTLY
	db 21, GASTLY
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 18, GASTLY
	db 20, HAUNTER
	end_grass_wildmons

	def_grass_wildmons POKEMON_TOWER_4F_G1 ; yellow PokemonTower4F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 20, GASTLY
	db 21, GASTLY
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 18, GASTLY
	db 20, HAUNTER
	; day
	db 20, GASTLY
	db 21, GASTLY
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 18, GASTLY
	db 20, HAUNTER
	; nite
	db 20, GASTLY
	db 21, GASTLY
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 18, GASTLY
	db 20, HAUNTER
	end_grass_wildmons

	def_grass_wildmons POKEMON_TOWER_5F_G1 ; yellow PokemonTower5F
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 25, GASTLY
	db 26, GASTLY
	db 20, CUBONE
	db 22, HAUNTER
	; day
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 25, GASTLY
	db 26, GASTLY
	db 20, CUBONE
	db 22, HAUNTER
	; nite
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 25, GASTLY
	db 26, GASTLY
	db 20, CUBONE
	db 22, HAUNTER
	end_grass_wildmons

	def_grass_wildmons POKEMON_TOWER_6F_G1 ; yellow PokemonTower6F
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 25, GASTLY
	db 26, GASTLY
	db 22, CUBONE
	db 22, HAUNTER
	; day
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 25, GASTLY
	db 26, GASTLY
	db 22, CUBONE
	db 22, HAUNTER
	; nite
	db 22, GASTLY
	db 23, GASTLY
	db 24, GASTLY
	db 25, GASTLY
	db 26, GASTLY
	db 22, CUBONE
	db 22, HAUNTER
	end_grass_wildmons

	def_grass_wildmons POKEMON_TOWER_7F_G1 ; yellow PokemonTower7F
	db 8 percent, 8 percent, 8 percent ; encounter rates: morn/day/nite
	; morn
	db 24, GASTLY
	db 25, GASTLY
	db 26, GASTLY
	db 27, GASTLY
	db 28, GASTLY
	db 24, CUBONE
	db 24, HAUNTER
	; day
	db 24, GASTLY
	db 25, GASTLY
	db 26, GASTLY
	db 27, GASTLY
	db 28, GASTLY
	db 24, CUBONE
	db 24, HAUNTER
	; nite
	db 24, GASTLY
	db 25, GASTLY
	db 26, GASTLY
	db 27, GASTLY
	db 28, GASTLY
	db 24, CUBONE
	db 24, HAUNTER
	end_grass_wildmons

	def_grass_wildmons ROUTE_11 ; yellow Route11
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 16, PIDGEY
	db 15, RATTATA
	db 18, PIDGEY
	db 15, DROWZEE
	db 17, RATTATA
	db 18, PIDGEOTTO
	db 17, RATICATE
	; day
	db 16, PIDGEY
	db 15, RATTATA
	db 18, PIDGEY
	db 15, DROWZEE
	db 17, RATTATA
	db 18, PIDGEOTTO
	db 17, RATICATE
	; nite
	db 16, PIDGEY
	db 15, RATTATA
	db 18, PIDGEY
	db 15, DROWZEE
	db 17, RATTATA
	db 18, PIDGEOTTO
	db 17, RATICATE
	end_grass_wildmons

	def_grass_wildmons ROUTE_12 ; yellow Route12
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 25, ODDISH
	db 25, BELLSPROUT
	db 28, PIDGEY
	db 28, PIDGEOTTO
	db 27, ODDISH
	db 29, GLOOM
	db 26, FARFETCH_D
	; day
	db 25, ODDISH
	db 25, BELLSPROUT
	db 28, PIDGEY
	db 28, PIDGEOTTO
	db 27, ODDISH
	db 29, GLOOM
	db 26, FARFETCH_D
	; nite
	db 25, ODDISH
	db 25, BELLSPROUT
	db 28, PIDGEY
	db 28, PIDGEOTTO
	db 27, ODDISH
	db 29, GLOOM
	db 26, FARFETCH_D
	end_grass_wildmons

	def_grass_wildmons ROUTE_13 ; yellow Route13
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 25, ODDISH
	db 25, BELLSPROUT
	db 28, PIDGEOTTO
	db 28, PIDGEY
	db 27, ODDISH
	db 29, GLOOM
	db 26, FARFETCH_D
	; day
	db 25, ODDISH
	db 25, BELLSPROUT
	db 28, PIDGEOTTO
	db 28, PIDGEY
	db 27, ODDISH
	db 29, GLOOM
	db 26, FARFETCH_D
	; nite
	db 25, ODDISH
	db 25, BELLSPROUT
	db 28, PIDGEOTTO
	db 28, PIDGEY
	db 27, ODDISH
	db 29, GLOOM
	db 26, FARFETCH_D
	end_grass_wildmons

	def_grass_wildmons ROUTE_14 ; yellow Route14
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 26, ODDISH
	db 26, BELLSPROUT
	db 24, VENONAT
	db 30, PIDGEOTTO
	db 28, ODDISH
	db 30, GLOOM
	db 30, VENOMOTH
	; day
	db 26, ODDISH
	db 26, BELLSPROUT
	db 24, VENONAT
	db 30, PIDGEOTTO
	db 28, ODDISH
	db 30, GLOOM
	db 30, VENOMOTH
	; nite
	db 26, ODDISH
	db 26, BELLSPROUT
	db 24, VENONAT
	db 30, PIDGEOTTO
	db 28, ODDISH
	db 30, GLOOM
	db 30, VENOMOTH
	end_grass_wildmons

	def_grass_wildmons ROUTE_15 ; yellow Route15
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 26, ODDISH
	db 26, BELLSPROUT
	db 24, VENONAT
	db 32, PIDGEOTTO
	db 28, ODDISH
	db 30, GLOOM
	db 30, VENOMOTH
	; day
	db 26, ODDISH
	db 26, BELLSPROUT
	db 24, VENONAT
	db 32, PIDGEOTTO
	db 28, ODDISH
	db 30, GLOOM
	db 30, VENOMOTH
	; nite
	db 26, ODDISH
	db 26, BELLSPROUT
	db 24, VENONAT
	db 32, PIDGEOTTO
	db 28, ODDISH
	db 30, GLOOM
	db 30, VENOMOTH
	end_grass_wildmons

	def_grass_wildmons ROUTE_16 ; yellow Route16
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db 22, SPEAROW
	db 22, DODUO
	db 23, RATTATA
	db 24, DODUO
	db 24, RATTATA
	db 23, SPEAROW
	db 25, RATICATE
	; day
	db 22, SPEAROW
	db 22, DODUO
	db 23, RATTATA
	db 24, DODUO
	db 24, RATTATA
	db 23, SPEAROW
	db 25, RATICATE
	; nite
	db 22, SPEAROW
	db 22, DODUO
	db 23, RATTATA
	db 24, DODUO
	db 24, RATTATA
	db 23, SPEAROW
	db 25, RATICATE
	end_grass_wildmons

	def_grass_wildmons ROUTE_17 ; yellow Route17
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db 26, DODUO
	db 27, FEAROW
	db 27, DODUO
	db 28, DODUO
	db 28, PONYTA
	db 29, FEAROW
	db 29, DODRIO
	; day
	db 26, DODUO
	db 27, FEAROW
	db 27, DODUO
	db 28, DODUO
	db 28, PONYTA
	db 29, FEAROW
	db 29, DODRIO
	; nite
	db 26, DODUO
	db 27, FEAROW
	db 27, DODUO
	db 28, DODUO
	db 28, PONYTA
	db 29, FEAROW
	db 29, DODRIO
	end_grass_wildmons

	def_grass_wildmons ROUTE_18 ; yellow Route18
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db 22, SPEAROW
	db 22, DODUO
	db 23, RATTATA
	db 24, DODUO
	db 24, RATTATA
	db 23, SPEAROW
	db 25, RATICATE
	; day
	db 22, SPEAROW
	db 22, DODUO
	db 23, RATTATA
	db 24, DODUO
	db 24, RATTATA
	db 23, SPEAROW
	db 25, RATICATE
	; nite
	db 22, SPEAROW
	db 22, DODUO
	db 23, RATTATA
	db 24, DODUO
	db 24, RATTATA
	db 23, SPEAROW
	db 25, RATICATE
	end_grass_wildmons

	def_grass_wildmons SAFARI_ZONE_CENTER_G1 ; yellow SafariZoneCenter
	db 12 percent, 12 percent, 12 percent ; encounter rates: morn/day/nite
	; morn
	db 14, NIDORAN_M
	db 36, NIDORAN_F
	db 24, EXEGGCUTE
	db 20, RHYHORN
	db 23, NIDORINO
	db 27, PARAS
	db  7, CHANSEY
	; day
	db 14, NIDORAN_M
	db 36, NIDORAN_F
	db 24, EXEGGCUTE
	db 20, RHYHORN
	db 23, NIDORINO
	db 27, PARAS
	db  7, CHANSEY
	; nite
	db 14, NIDORAN_M
	db 36, NIDORAN_F
	db 24, EXEGGCUTE
	db 20, RHYHORN
	db 23, NIDORINO
	db 27, PARAS
	db  7, CHANSEY
	end_grass_wildmons

	def_grass_wildmons SAFARI_ZONE_EAST_G1 ; yellow SafariZoneEast
	db 12 percent, 12 percent, 12 percent ; encounter rates: morn/day/nite
	; morn
	db 21, NIDORAN_M
	db 29, NIDORAN_F
	db 22, EXEGGCUTE
	db 21, TAUROS
	db 32, NIDORINA
	db 26, EXEGGCUTE
	db 15, SCYTHER
	; day
	db 21, NIDORAN_M
	db 29, NIDORAN_F
	db 22, EXEGGCUTE
	db 21, TAUROS
	db 32, NIDORINA
	db 26, EXEGGCUTE
	db 15, SCYTHER
	; nite
	db 21, NIDORAN_M
	db 29, NIDORAN_F
	db 22, EXEGGCUTE
	db 21, TAUROS
	db 32, NIDORINA
	db 26, EXEGGCUTE
	db 15, SCYTHER
	end_grass_wildmons

	def_grass_wildmons SAFARI_ZONE_NORTH_G1 ; yellow SafariZoneNorth
	db 12 percent, 12 percent, 12 percent ; encounter rates: morn/day/nite
	; morn
	db 36, NIDORAN_M
	db 14, NIDORAN_F
	db 20, EXEGGCUTE
	db 25, RHYHORN
	db 23, NIDORINA
	db 16, CUBONE
	db 15, PINSIR
	; day
	db 36, NIDORAN_M
	db 14, NIDORAN_F
	db 20, EXEGGCUTE
	db 25, RHYHORN
	db 23, NIDORINA
	db 16, CUBONE
	db 15, PINSIR
	; nite
	db 36, NIDORAN_M
	db 14, NIDORAN_F
	db 20, EXEGGCUTE
	db 25, RHYHORN
	db 23, NIDORINA
	db 16, CUBONE
	db 15, PINSIR
	end_grass_wildmons

	def_grass_wildmons SAFARI_ZONE_WEST_G1 ; yellow SafariZoneWest
	db 12 percent, 12 percent, 12 percent ; encounter rates: morn/day/nite
	; morn
	db 29, NIDORAN_M
	db 21, NIDORAN_F
	db 22, EXEGGCUTE
	db 21, TAUROS
	db 32, NIDORINO
	db 26, EXEGGCUTE
	db 27, TANGELA
	; day
	db 29, NIDORAN_M
	db 21, NIDORAN_F
	db 22, EXEGGCUTE
	db 21, TAUROS
	db 32, NIDORINO
	db 26, EXEGGCUTE
	db 27, TANGELA
	; nite
	db 29, NIDORAN_M
	db 21, NIDORAN_F
	db 22, EXEGGCUTE
	db 21, TAUROS
	db 32, NIDORINO
	db 26, EXEGGCUTE
	db 27, TANGELA
	end_grass_wildmons

	def_grass_wildmons ROUTE_21 ; yellow Route21
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db 15, PIDGEY
	db 13, RATTATA
	db 13, PIDGEY
	db 11, PIDGEY
	db 17, PIDGEY
	db 15, RATICATE
	db 19, PIDGEOTTO
	; day
	db 15, PIDGEY
	db 13, RATTATA
	db 13, PIDGEY
	db 11, PIDGEY
	db 17, PIDGEY
	db 15, RATICATE
	db 19, PIDGEOTTO
	; nite
	db 15, PIDGEY
	db 13, RATTATA
	db 13, PIDGEY
	db 11, PIDGEY
	db 17, PIDGEY
	db 15, RATICATE
	db 19, PIDGEOTTO
	end_grass_wildmons

	def_grass_wildmons POKEMON_MANSION_1F_G1 ; yellow PokemonMansion1F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 34, RATTATA
	db 34, RATICATE
	db 23, GRIMER
	db 26, GROWLITHE
	db 37, RATTATA
	db 30, GROWLITHE
	db 34, GROWLITHE
	; day
	db 34, RATTATA
	db 34, RATICATE
	db 23, GRIMER
	db 26, GROWLITHE
	db 37, RATTATA
	db 30, GROWLITHE
	db 34, GROWLITHE
	; nite
	db 34, RATTATA
	db 34, RATICATE
	db 23, GRIMER
	db 26, GROWLITHE
	db 37, RATTATA
	db 30, GROWLITHE
	db 34, GROWLITHE
	end_grass_wildmons

	def_grass_wildmons POKEMON_MANSION_2F_G1 ; yellow PokemonMansion2F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 37, RATTATA
	db 37, RATICATE
	db 26, GRIMER
	db 29, GRIMER
	db 40, RATTATA
	db 32, GRIMER
	db 35, MUK
	; day
	db 37, RATTATA
	db 37, RATICATE
	db 26, GRIMER
	db 29, GRIMER
	db 40, RATTATA
	db 32, GRIMER
	db 35, MUK
	; nite
	db 37, RATTATA
	db 37, RATICATE
	db 26, GRIMER
	db 29, GRIMER
	db 40, RATTATA
	db 32, GRIMER
	db 35, MUK
	end_grass_wildmons

	def_grass_wildmons POKEMON_MANSION_3F_G1 ; yellow PokemonMansion3F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 40, RATTATA
	db 40, RATICATE
	db 32, GRIMER
	db 35, GRIMER
	db 43, RATTATA
	db 38, GRIMER
	db 38, MUK
	; day
	db 40, RATTATA
	db 40, RATICATE
	db 32, GRIMER
	db 35, GRIMER
	db 43, RATTATA
	db 38, GRIMER
	db 38, MUK
	; nite
	db 40, RATTATA
	db 40, RATICATE
	db 32, GRIMER
	db 35, GRIMER
	db 43, RATTATA
	db 38, GRIMER
	db 38, MUK
	end_grass_wildmons

	def_grass_wildmons POKEMON_MANSION_B1F_G1 ; yellow PokemonMansionB1F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 35, GRIMER
	db 38, GRIMER
	db 37, RATICATE
	db 40, RATICATE
	db 41, MUK
	db 24, DITTO
	db 18, DITTO
	; day
	db 35, GRIMER
	db 38, GRIMER
	db 37, RATICATE
	db 40, RATICATE
	db 41, MUK
	db 24, DITTO
	db 18, DITTO
	; nite
	db 35, GRIMER
	db 38, GRIMER
	db 37, RATICATE
	db 40, RATICATE
	db 41, MUK
	db 24, DITTO
	db 18, DITTO
	end_grass_wildmons

	def_grass_wildmons SEAFOAM_ISLANDS_1F_G1 ; yellow SeafoamIslands1F
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 18, ZUBAT
	db 25, KRABBY
	db 27, KRABBY
	db 27, ZUBAT
	db 36, ZUBAT
	db 30, SLOWPOKE
	db 27, GOLBAT
	; day
	db 18, ZUBAT
	db 25, KRABBY
	db 27, KRABBY
	db 27, ZUBAT
	db 36, ZUBAT
	db 30, SLOWPOKE
	db 27, GOLBAT
	; nite
	db 18, ZUBAT
	db 25, KRABBY
	db 27, KRABBY
	db 27, ZUBAT
	db 36, ZUBAT
	db 30, SLOWPOKE
	db 27, GOLBAT
	end_grass_wildmons

	def_grass_wildmons SEAFOAM_ISLANDS_B1F_G1 ; yellow SeafoamIslandsB1F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 27, ZUBAT
	db 26, KRABBY
	db 36, ZUBAT
	db 28, KRABBY
	db 27, GOLBAT
	db 18, ZUBAT
	db 22, SEEL
	; day
	db 27, ZUBAT
	db 26, KRABBY
	db 36, ZUBAT
	db 28, KRABBY
	db 27, GOLBAT
	db 18, ZUBAT
	db 22, SEEL
	; nite
	db 27, ZUBAT
	db 26, KRABBY
	db 36, ZUBAT
	db 28, KRABBY
	db 27, GOLBAT
	db 18, ZUBAT
	db 22, SEEL
	end_grass_wildmons

	def_grass_wildmons SEAFOAM_ISLANDS_B2F_G1 ; yellow SeafoamIslandsB2F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 27, ZUBAT
	db 27, KRABBY
	db 36, ZUBAT
	db 27, GOLBAT
	db 28, KINGLER
	db 29, KRABBY
	db 31, SLOWBRO
	; day
	db 27, ZUBAT
	db 27, KRABBY
	db 36, ZUBAT
	db 27, GOLBAT
	db 28, KINGLER
	db 29, KRABBY
	db 31, SLOWBRO
	; nite
	db 27, ZUBAT
	db 27, KRABBY
	db 36, ZUBAT
	db 27, GOLBAT
	db 28, KINGLER
	db 29, KRABBY
	db 31, SLOWBRO
	end_grass_wildmons

	def_grass_wildmons SEAFOAM_ISLANDS_B3F_G1 ; yellow SeafoamIslandsB3F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 27, GOLBAT
	db 36, ZUBAT
	db 29, KRABBY
	db 27, ZUBAT
	db 30, KINGLER
	db 31, KRABBY
	db 28, DEWGONG
	; day
	db 27, GOLBAT
	db 36, ZUBAT
	db 29, KRABBY
	db 27, ZUBAT
	db 30, KINGLER
	db 31, KRABBY
	db 28, DEWGONG
	; nite
	db 27, GOLBAT
	db 36, ZUBAT
	db 29, KRABBY
	db 27, ZUBAT
	db 30, KINGLER
	db 31, KRABBY
	db 28, DEWGONG
	end_grass_wildmons

	def_grass_wildmons SEAFOAM_ISLANDS_B4F_G1 ; yellow SeafoamIslandsB4F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 36, GOLBAT
	db 36, ZUBAT
	db 30, KRABBY
	db 32, KINGLER
	db 28, SEEL
	db 27, GOLBAT
	db 30, DEWGONG
	; day
	db 36, GOLBAT
	db 36, ZUBAT
	db 30, KRABBY
	db 32, KINGLER
	db 28, SEEL
	db 27, GOLBAT
	db 30, DEWGONG
	; nite
	db 36, GOLBAT
	db 36, ZUBAT
	db 30, KRABBY
	db 32, KINGLER
	db 28, SEEL
	db 27, GOLBAT
	db 30, DEWGONG
	end_grass_wildmons

	def_grass_wildmons ROUTE_23_G1 ; yellow Route23
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 41, NIDORINO
	db 41, NIDORINA
	db 36, MANKEY
	db 44, NIDORINO
	db 44, NIDORINA
	db 41, MANKEY
	db 41, PRIMEAPE
	; day
	db 41, NIDORINO
	db 41, NIDORINA
	db 36, MANKEY
	db 44, NIDORINO
	db 44, NIDORINA
	db 41, MANKEY
	db 41, PRIMEAPE
	; nite
	db 41, NIDORINO
	db 41, NIDORINA
	db 36, MANKEY
	db 44, NIDORINO
	db 44, NIDORINA
	db 41, MANKEY
	db 41, PRIMEAPE
	end_grass_wildmons

	def_grass_wildmons VICTORY_ROAD_1F_G1 ; yellow VictoryRoad1F
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 26, GEODUDE
	db 31, GEODUDE
	db 36, GEODUDE
	db 39, ZUBAT
	db 44, ZUBAT
	db 43, ONIX
	db 41, GRAVELER
	; day
	db 26, GEODUDE
	db 31, GEODUDE
	db 36, GEODUDE
	db 39, ZUBAT
	db 44, ZUBAT
	db 43, ONIX
	db 41, GRAVELER
	; nite
	db 26, GEODUDE
	db 31, GEODUDE
	db 36, GEODUDE
	db 39, ZUBAT
	db 44, ZUBAT
	db 43, ONIX
	db 41, GRAVELER
	end_grass_wildmons

	def_grass_wildmons VICTORY_ROAD_2F_G1 ; yellow VictoryRoad2F
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 31, GEODUDE
	db 36, GEODUDE
	db 41, GEODUDE
	db 44, ZUBAT
	db 39, GOLBAT
	db 45, ONIX
	db 39, MACHOKE
	; day
	db 31, GEODUDE
	db 36, GEODUDE
	db 41, GEODUDE
	db 44, ZUBAT
	db 39, GOLBAT
	db 45, ONIX
	db 39, MACHOKE
	; nite
	db 31, GEODUDE
	db 36, GEODUDE
	db 41, GEODUDE
	db 44, ZUBAT
	db 39, GOLBAT
	db 45, ONIX
	db 39, MACHOKE
	end_grass_wildmons

	def_grass_wildmons VICTORY_ROAD_3F_G1 ; yellow VictoryRoad3F
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 36, GEODUDE
	db 44, GOLBAT
	db 41, GEODUDE
	db 49, ONIX
	db 46, GEODUDE
	db 42, MACHOKE
	db 47, GRAVELER
	; day
	db 36, GEODUDE
	db 44, GOLBAT
	db 41, GEODUDE
	db 49, ONIX
	db 46, GEODUDE
	db 42, MACHOKE
	db 47, GRAVELER
	; nite
	db 36, GEODUDE
	db 44, GOLBAT
	db 41, GEODUDE
	db 49, ONIX
	db 46, GEODUDE
	db 42, MACHOKE
	db 47, GRAVELER
	end_grass_wildmons
	def_grass_wildmons CERULEAN_CAVE_1F_G1 ; yellow CeruleanCave1F
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db 50, GOLBAT
	db 55, GOLBAT
	db 45, GRAVELER
	db 55, GLOOM
	db 55, WEEPINBELL
	db 52, SANDSLASH
	db 60, DITTO
	; day
	db 50, GOLBAT
	db 55, GOLBAT
	db 45, GRAVELER
	db 54, VENOMOTH
	db 54, PARASECT
	db 52, SANDSLASH
	db 60, DITTO
	; nite
	db 50, GOLBAT
	db 55, GOLBAT
	db 45, GRAVELER
	db 54, VENOMOTH
	db 54, PARASECT
	db 55, DITTO
	db 60, DITTO
	end_grass_wildmons

	def_grass_wildmons CERULEAN_CAVE_2F_G1 ; yellow CeruleanCave2F
	db 15 percent, 15 percent, 15 percent ; encounter rates: morn/day/nite
	; morn
	db 52, GOLBAT
	db 57, GOLBAT
	db 50, GRAVELER
	db 56, SANDSLASH
	db 50, RHYHORN
	db 60, DITTO
	db 60, RHYDON
	; day
	db 52, GOLBAT
	db 57, GOLBAT
	db 50, GRAVELER
	db 58, GLOOM
	db 58, WEEPINBELL
	db 60, DITTO
	db 60, RHYDON
	; nite
	db 52, GOLBAT
	db 57, GOLBAT
	db 50, GRAVELER
	db 56, SANDSLASH
	db 50, RHYHORN
	db 60, DITTO
	db 58, RHYDON
	end_grass_wildmons

	def_grass_wildmons CERULEAN_CAVE_B1F_G1 ; yellow CeruleanCaveB1F
	db 25 percent, 25 percent, 25 percent ; encounter rates: morn/day/nite
	; morn
	db 54, GOLBAT
	db 59, GOLBAT
	db 55, GRAVELER
	db 52, RHYHORN
	db 62, RHYDON
	db 60, DITTO
	db 56, CHANSEY
	; day
	db 54, GOLBAT
	db 59, GOLBAT
	db 55, GRAVELER
	db 55, LICKITUNG
	db 62, RHYDON
	db 60, DITTO
	db 65, DITTO
	; nite
	db 54, GOLBAT
	db 59, GOLBAT
	db 55, GRAVELER
	db 50, LICKITUNG
	db 62, RHYDON
	db 56, CHANSEY
	db 65, DITTO
	end_grass_wildmons
; gen1-wild end

	db -1 ; end
