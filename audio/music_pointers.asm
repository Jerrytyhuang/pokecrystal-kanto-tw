; See song sections in audio.asm.

Music:
; entries correspond to MUSIC_* constants
	table_width 3
	dba Music_Nothing
	dba Music_TitleScreen
	dba Music_Route1
	dba Music_Route3
	dba Music_Route12
	dba Music_MagnetTrain
	dba Music_KantoGymBattle
	dba Music_KantoTrainerBattle
	dba Music_KantoWildBattle
	dba Music_PokemonCenter
	dba Music_LookHiker
	dba Music_LookLass
	dba Music_LookOfficer
	dba Music_HealPokemon
	dba Music_LavenderTown
	dba Music_Route2
	dba Music_MtMoon
	dba Music_ShowMeAround
	dba Music_GameCorner
	dba Music_Bicycle
	dba Music_HallOfFame
	dba Music_ViridianCity
	dba Music_CeladonCity
	dba Music_TrainerVictory
	dba Music_WildPokemonVictory
	dba Music_GymLeaderVictory
	dba Music_MtMoonSquare
	dba Music_Gym
	dba Music_PalletTown
	dba Music_ProfOaksPokemonTalk
	dba Music_ProfOak
	dba Music_LookRival
	dba Music_AfterTheRivalFight
	dba Music_Surf
	dba Music_Evolution
	dba Music_NationalPark
	dba Music_Credits
	dba Music_AzaleaTown
	dba Music_CherrygroveCity
	dba Music_LookKimonoGirl
	dba Music_UnionCave
	dba Music_JohtoWildBattle
	dba Music_JohtoTrainerBattle
	dba Music_Route30
	dba Music_EcruteakCity
	dba Music_VioletCity
	dba Music_JohtoGymBattle
	dba Music_ChampionBattle
	dba Music_RivalBattle
	dba Music_RocketBattle
	dba Music_ElmsLab
	dba Music_DarkCave
	dba Music_Route29
	dba Music_Route36
	dba Music_SSAqua
	dba Music_LookYoungster
	dba Music_LookBeauty
	dba Music_LookRocket
	dba Music_LookPokemaniac
	dba Music_LookSage
	dba Music_NewBarkTown
	dba Music_GoldenrodCity
	dba Music_VermilionCity
	dba Music_PokemonChannel
	dba Music_PokeFluteChannel
	dba Music_TinTower
	dba Music_SproutTower
	dba Music_BurnedTower
	dba Music_Lighthouse
	dba Music_LakeOfRage
	dba Music_IndigoPlateau
	dba Music_Route37
	dba Music_RocketHideout
	dba Music_DragonsDen
	dba Music_JohtoWildBattleNight
	dba Music_RuinsOfAlphRadio
	dba Music_SuccessfulCapture
	dba Music_Route26
	dba Music_Mom
	dba Music_VictoryRoad
	dba Music_PokemonLullaby
	dba Music_PokemonMarch
	dba Music_GoldSilverOpening
	dba Music_GoldSilverOpening2
	dba Music_MainMenu
	dba Music_RuinsOfAlphInterior
	dba Music_RocketTheme
	dba Music_DancingHall
	dba Music_ContestResults
	dba Music_BugCatchingContest
	dba Music_LakeOfRageRocketRadio
	dba Music_Printer
	dba Music_PostCredits
; new to Crystal
	dba Music_Clair
	dba Music_MobileAdapterMenu
	dba Music_MobileAdapter
	dba Music_BuenasPassword
	dba Music_LookMysticalMan
	dba Music_CrystalOpening
	dba Music_BattleTowerTheme
	dba Music_SuicuneBattle
	dba Music_BattleTowerLobby
	dba Music_MobileCenter
; Kanto TW
	dba Music_PokemonTowerGen1
	dba Music_CinnabarGen1
	dba Music_CinnabarMansionGen1
	dba Music_Cities2Gen1
	dba Music_Routes2Gen1
	dba Music_SilphCoGen1
	dba Music_SafariZoneGen1
	dba Music_MeetJessieJamesGen1
	dba Music_YellowIntroGen1
	dba Music_TitleScreenGen1
	assert_table_length NUM_MUSIC_SONGS

; Kanto TW Round 1 (before EVENT_GOT_HM07_FROM_OAK_TW):
; Remaps Crystal song IDs to authentic Pokemon Yellow (Gen 1) tracks.
; Format: db <crystal_song_id>, <0-based index into Gen1Music>
Gen1MusicRemap::
	db MUSIC_PALLET_TOWN,               0
	db MUSIC_VIRIDIAN_CITY,             1
	db MUSIC_CELADON_CITY,              2
	db MUSIC_VERMILION_CITY,            3
	db MUSIC_LAVENDER_TOWN,             4
	db MUSIC_INDIGO_PLATEAU,            5
	db MUSIC_ROUTE_1,                   6
	db MUSIC_ROUTE_2,                   6
	db MUSIC_ROUTE_3,                   7
	db MUSIC_ROUTE_12,                  8
	db MUSIC_POKEMON_TALK,              9
	db MUSIC_POKEMON_CENTER,            10
	db MUSIC_HEAL,                      11
	db MUSIC_GYM,                       12
	db MUSIC_GAME_CORNER,               13
	db MUSIC_SS_AQUA,                   14
	db MUSIC_ROCKET_HIDEOUT,            15
	db MUSIC_MT_MOON,                   16
	db MUSIC_UNION_CAVE,                16
	db MUSIC_VICTORY_ROAD,              17
	db MUSIC_BICYCLE,                   18
	db MUSIC_SURF,                      19
	db MUSIC_PROF_OAK,                  20
	db MUSIC_RIVAL_ENCOUNTER,           21
	db MUSIC_RIVAL_AFTER,               22
	db MUSIC_SHOW_ME_AROUND,            23
	db MUSIC_YOUNGSTER_ENCOUNTER,       24
	db MUSIC_HIKER_ENCOUNTER,           24
	db MUSIC_OFFICER_ENCOUNTER,         24
	db MUSIC_SAGE_ENCOUNTER,            24
	db MUSIC_LASS_ENCOUNTER,            25
	db MUSIC_BEAUTY_ENCOUNTER,          25
	db MUSIC_KIMONO_ENCOUNTER,          25
	db MUSIC_ROCKET_ENCOUNTER,          26
	db MUSIC_POKEMANIAC_ENCOUNTER,      26
	db MUSIC_KANTO_WILD_BATTLE,         27
	db MUSIC_KANTO_TRAINER_BATTLE,      28
	db MUSIC_ROCKET_BATTLE,             28
	db MUSIC_RIVAL_BATTLE,              28
	db MUSIC_KANTO_GYM_LEADER_BATTLE,   29
	db MUSIC_CHAMPION_BATTLE,           30
	db MUSIC_WILD_VICTORY,              31
	db MUSIC_TRAINER_VICTORY,           32
	db MUSIC_GYM_VICTORY,               33
	db MUSIC_HALL_OF_FAME,              34
	db MUSIC_CREDITS,                   35
	db -1

Gen1Music::
	dba Music_PalletTownGen1        ; 0
	dba Music_Cities1Gen1           ; 1
	dba Music_CeladonGen1           ; 2
	dba Music_VermilionGen1         ; 3
	dba Music_LavenderGen1          ; 4
	dba Music_IndigoPlateauGen1     ; 5
	dba Music_Routes1Gen1           ; 6
	dba Music_Routes3Gen1           ; 7
	dba Music_Routes4Gen1           ; 8
	dba Music_OaksLabGen1           ; 9
	dba Music_PokecenterGen1        ; 10
	dba Music_PkmnHealedGen1        ; 11
	dba Music_GymGen1               ; 12
	dba Music_GameCornerGen1        ; 13
	dba Music_SSAnneGen1            ; 14
	dba Music_Dungeon1Gen1          ; 15
	dba Music_Dungeon2Gen1          ; 16
	dba Music_Dungeon3Gen1          ; 17
	dba Music_BikeRidingGen1        ; 18
	dba Music_SurfingGen1           ; 19
	dba Music_MeetProfOakGen1       ; 20
	dba Music_MeetRivalGen1         ; 21
	dba Music_RivalAfterGen1        ; 22
	dba Music_MuseumGuyGen1         ; 23
	dba Music_MeetMaleTrainerGen1   ; 24
	dba Music_MeetFemaleTrainerGen1 ; 25
	dba Music_MeetEvilTrainerGen1   ; 26
	dba Music_WildBattleGen1        ; 27
	dba Music_TrainerBattleGen1     ; 28
	dba Music_GymLeaderBattleGen1   ; 29
	dba Music_FinalBattleGen1       ; 30
	dba Music_DefeatedWildMonGen1   ; 31
	dba Music_DefeatedTrainerGen1   ; 32
	dba Music_DefeatedGymLeaderGen1 ; 33
	dba Music_HallOfFameGen1        ; 34
	dba Music_CreditsGen1           ; 35

; Kanto TW Round 2+ (after EVENT_GOT_HM07_FROM_OAK_TW):
; Reverse-remaps Gen1-only map/script music constants back to Crystal equivalents.
Gen2MusicRemap::
	db MUSIC_CITIES2_GEN1,              MUSIC_CELADON_CITY
	db MUSIC_ROUTES2_GEN1,              MUSIC_ROUTE_3
	db MUSIC_SILPH_CO_GEN1,             MUSIC_ROCKET_HIDEOUT
	db MUSIC_SAFARI_ZONE_GEN1,          MUSIC_ROUTE_12
	db MUSIC_MEET_JESSIE_JAMES_GEN1,    MUSIC_ROCKET_ENCOUNTER
	db MUSIC_POKEMON_TOWER_GEN1,        MUSIC_LAVENDER_TOWN
	db MUSIC_CINNABAR_GEN1,             MUSIC_VIRIDIAN_CITY
	db MUSIC_CINNABAR_MANSION_GEN1,     MUSIC_MT_MOON
	db -1
