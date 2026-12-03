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
; gen1-wild end

	db -1 ; end
