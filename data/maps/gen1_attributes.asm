; Gen 1 Kanto layouts (round 1). See docs/kanto_eras.md.

DEF Route1Gen1_MapScripts EQUS "Route1_MapScripts"
DEF ViridianCityGen1_MapScripts EQUS "ViridianCity_MapScripts"
DEF PewterCityGen1_MapScripts EQUS "PewterCity_MapScripts"
DEF PewterGymGen1_MapScripts EQUS "PewterGym_MapScripts"
DEF PalletTownEra1_Blocks EQUS "PalletTown_Blocks"
DEF PalletTownEra1_MapScripts EQUS "PalletTown_MapScripts"
DEF PalletTownEra1_MapEvents EQUS "PalletTown_MapEvents"
DEF Route22Era1_Blocks EQUS "Route22_Blocks"
DEF Route3Era1_Blocks EQUS "Route3_Blocks"
DEF Route4Era1_Blocks EQUS "Route4_Blocks"

	map_attributes Route1Gen1, ROUTE_1_GEN1, $0f
	connection north, ViridianCityGen1, VIRIDIAN_CITY_GEN1, -5
	connection south, PalletTownEra1, PALLET_TOWN_ERA1, 1 ; Crystal Pallet exit is 1 block west of Gen 1

	map_attributes ViridianCityGen1, VIRIDIAN_CITY_GEN1, $0f
	connection north, Route2Gen1, ROUTE_2_GEN1, 5
	connection south, Route1Gen1, ROUTE_1_GEN1, 5
	connection west, Route22Era1, ROUTE_22_ERA1, 4

	map_attributes Route2Gen1, ROUTE_2_GEN1, $0f
	connection north, PewterCityGen1, PEWTER_CITY_GEN1, -5
	connection south, ViridianCityGen1, VIRIDIAN_CITY_GEN1, -5

	map_attributes PewterCityGen1, PEWTER_CITY_GEN1, $0a
	connection south, Route2Gen1, ROUTE_2_GEN1, 5
	connection east, Route3Era1, ROUTE_3_ERA1, 4

	map_attributes PewterGymGen1, PEWTER_GYM_GEN1, $03
	map_attributes ViridianForest, VIRIDIAN_FOREST, $03
	map_attributes ViridianForestSouthGate, VIRIDIAN_FOREST_SOUTH_GATE, $0a
	map_attributes ViridianForestNorthGate, VIRIDIAN_FOREST_NORTH_GATE, $0a
	map_attributes PewterMuseum1F, PEWTER_MUSEUM_1F, $0a
	map_attributes PewterMuseum2F, PEWTER_MUSEUM_2F, $0a
	map_attributes ViridianSchoolHouse, VIRIDIAN_SCHOOL_HOUSE, $00

; Vanilla blocks/scripts/events, but connected to the Gen 1 neighbours.
	map_attributes PalletTownEra1, PALLET_TOWN_ERA1, $0f
	connection north, Route1Gen1, ROUTE_1_GEN1, -1
	connection south, Route21Gen1, ROUTE_21_GEN1, 0

	map_attributes Route22Era1, ROUTE_22_ERA1, $2c
	connection east, ViridianCityGen1, VIRIDIAN_CITY_GEN1, -4

	map_attributes Route3Era1, ROUTE_3_ERA1, $2c
	connection west, PewterCityGen1, PEWTER_CITY_GEN1, -4
	connection east, Route4Era1, ROUTE_4_ERA1, 0

	map_attributes Route4Era1, ROUTE_4_ERA1, $2c
	connection west, Route3Era1, ROUTE_3_ERA1, 0
	connection east, CeruleanCityGen1, CERULEAN_CITY_GEN1, -4

	map_attributes MountMoonEra1, MOUNT_MOON_ERA1, $03
	map_attributes MountMoonB1FGen1, MOUNT_MOON_B1F_GEN1, $03
	map_attributes MountMoonB2FGen1, MOUNT_MOON_B2F_GEN1, $03

; r1maps begin
	map_attributes CeruleanCityGen1, CERULEAN_CITY_GEN1, $0a
	connection north, Route24Gen1, ROUTE_24_GEN1, 5
	connection south, Route5Gen1, ROUTE_5_GEN1, 5
	connection west, Route4Era1, ROUTE_4_ERA1, 4
	connection east, Route9Gen1, ROUTE_9_GEN1, 4

	map_attributes Route24Gen1, ROUTE_24_GEN1, $2c
	connection south, CeruleanCityGen1, CERULEAN_CITY_GEN1, -5
	connection east, Route25Gen1, ROUTE_25_GEN1, 0

	map_attributes Route25Gen1, ROUTE_25_GEN1, $2c
	connection west, Route24Gen1, ROUTE_24_GEN1, 0

	map_attributes CeruleanGymGen1, CERULEAN_GYM_GEN1, $03

	map_attributes CeruleanTrashedHouseGen1, CERULEAN_TRASHED_HOUSE_GEN1, $0a

DEF CeruleanMelaniesHouseEra1_Blocks EQUS "CeruleanTradeSpeechHouse_Blocks"

	map_attributes CeruleanMelaniesHouseEra1, CERULEAN_MELANIES_HOUSE_ERA1, $00

DEF CeruleanBadgeHouseEra1_Blocks EQUS "CeruleanGymBadgeSpeechHouse_Blocks"

	map_attributes CeruleanBadgeHouseEra1, CERULEAN_BADGE_HOUSE_ERA1, $00

DEF CeruleanPokecenter1FEra1_Blocks EQUS "CeruleanPokecenter1F_Blocks"

	map_attributes CeruleanPokecenter1FEra1, CERULEAN_POKECENTER_1F_ERA1, $00

DEF CeruleanMartEra1_Blocks EQUS "CeruleanMart_Blocks"

	map_attributes CeruleanMartEra1, CERULEAN_MART_ERA1, $00

DEF BillsHouseEra1_Blocks EQUS "BillsHouse_Blocks"

	map_attributes BillsHouseEra1, BILLS_HOUSE_ERA1, $00

DEF CeruleanBikeShopGen1_Blocks EQUS "GoldenrodBikeShop_Blocks"

	map_attributes CeruleanBikeShopGen1, CERULEAN_BIKE_SHOP_G1, $00

	map_attributes Route5Gen1, ROUTE_5_GEN1, $0a
	connection north, CeruleanCityGen1, CERULEAN_CITY_GEN1, -5
	connection south, SaffronCityGen1, SAFFRON_CITY_GEN1, -5

	map_attributes Route6Gen1, ROUTE_6_GEN1, $0f
	connection north, SaffronCityGen1, SAFFRON_CITY_GEN1, -5
	connection south, VermilionCityGen1, VERMILION_CITY_GEN1, -5

DEF Route5SaffronGateEra1_Blocks EQUS "Route5SaffronGate_Blocks"

	map_attributes Route5SaffronGateEra1, ROUTE_5_SAFFRON_GATE_ERA1, $00

DEF Route6SaffronGateEra1_Blocks EQUS "Route6SaffronGate_Blocks"

	map_attributes Route6SaffronGateEra1, ROUTE_6_SAFFRON_GATE_ERA1, $00

	map_attributes VermilionCityGen1, VERMILION_CITY_GEN1, $43
	connection north, Route6Gen1, ROUTE_6_GEN1, 5
	connection east, Route11Gen1, ROUTE_11_GEN1, 4

	map_attributes VermilionGymGen1, VERMILION_GYM_GEN1, $03

DEF VermilionFanClubEra1_Blocks EQUS "PokemonFanClub_Blocks"

	map_attributes VermilionFanClubEra1, VERMILION_FAN_CLUB_ERA1, $00

DEF VermilionOldRodHouseEra1_Blocks EQUS "VermilionFishingSpeechHouse_Blocks"

	map_attributes VermilionOldRodHouseEra1, VERMILION_OLD_ROD_HOUSE_ERA1, $00

DEF VermilionPidgeyHouseEra1_Blocks EQUS "VermilionDiglettsCaveSpeechHouse_Blocks"

	map_attributes VermilionPidgeyHouseEra1, VERMILION_PIDGEY_HOUSE_ERA1, $00

DEF VermilionHMHouseEra1_Blocks EQUS "VermilionMagnetTrainSpeechHouse_Blocks"

	map_attributes VermilionHMHouseEra1, VERMILION_HM_HOUSE_ERA1, $00

DEF VermilionPokecenter1FEra1_Blocks EQUS "VermilionPokecenter1F_Blocks"

	map_attributes VermilionPokecenter1FEra1, VERMILION_POKECENTER_1F_ERA1, $00

DEF VermilionMartEra1_Blocks EQUS "VermilionMart_Blocks"

	map_attributes VermilionMartEra1, VERMILION_MART_ERA1, $00

	map_attributes VermilionDockGen1, VERMILION_DOCK_G1, $0f

	map_attributes SSAnne1FGen1, SS_ANNE_1F_G1, $0c

	map_attributes SSAnne2FGen1, SS_ANNE_2F_G1, $0c

	map_attributes SSAnne3FGen1, SS_ANNE_3F_G1, $0c

	map_attributes SSAnneB1FGen1, SS_ANNE_B1F_G1, $0c

	map_attributes SSAnneBowGen1, SS_ANNE_BOW_G1, $23

	map_attributes SSAnneKitchenGen1, SS_ANNE_KITCHEN_G1, $0c

	map_attributes SSAnneCaptainsRoomGen1, SS_ANNE_CAPTAINS_ROOM_G1, $0c

	map_attributes SSAnne1FRoomsGen1, SS_ANNE_1F_ROOMS_G1, $0c

	map_attributes SSAnne2FRoomsGen1, SS_ANNE_2F_ROOMS_G1, $0c

	map_attributes SSAnneB1FRoomsGen1, SS_ANNE_B1F_ROOMS_G1, $0c

	map_attributes Route9Gen1, ROUTE_9_GEN1, $2c
	connection west, CeruleanCityGen1, CERULEAN_CITY_GEN1, -4
	connection east, Route10Gen1, ROUTE_10_GEN1, 0

	map_attributes Route10Gen1, ROUTE_10_GEN1, $2c
	connection south, LavenderTownGen1, LAVENDER_TOWN_GEN1, 0
	connection west, Route9Gen1, ROUTE_9_GEN1, 0

DEF Route10Pokecenter1FEra1_Blocks EQUS "Route10Pokecenter1F_Blocks"

	map_attributes Route10Pokecenter1FEra1, ROUTE_10_POKECENTER_1F_ERA1, $00

	map_attributes RockTunnel1FGen1, ROCK_TUNNEL_1F_GEN1, $03

	map_attributes RockTunnelB1FGen1, ROCK_TUNNEL_B1F_GEN1, $03

	map_attributes LavenderTownGen1, LAVENDER_TOWN_GEN1, $2c
	connection north, Route10Gen1, ROUTE_10_GEN1, 0
	connection south, Route12Gen1, ROUTE_12_GEN1, 0
	connection west, Route8Gen1, ROUTE_8_GEN1, 0

DEF LavenderPokecenter1FEra1_Blocks EQUS "LavenderPokecenter1F_Blocks"

	map_attributes LavenderPokecenter1FEra1, LAVENDER_POKECENTER_1F_ERA1, $00

DEF LavenderMartEra1_Blocks EQUS "LavenderMart_Blocks"

	map_attributes LavenderMartEra1, LAVENDER_MART_ERA1, $00

DEF LavenderCuboneHouseEra1_Blocks EQUS "LavenderSpeechHouse_Blocks"

	map_attributes LavenderCuboneHouseEra1, LAVENDER_CUBONE_HOUSE_ERA1, $00

DEF MrFujisHouseEra1_Blocks EQUS "MrFujisHouse_Blocks"

	map_attributes MrFujisHouseEra1, MR_FUJIS_HOUSE_ERA1, $00

DEF PewterMartEra1_Blocks EQUS "PewterMart_Blocks"

	map_attributes PewterMartEra1, PEWTER_MART_ERA1, $00

	map_attributes Route7Gen1, ROUTE_7_GEN1, $0f
	connection west, CeladonCityGen1, CELADON_CITY_GEN1, -4
	connection east, SaffronCityGen1, SAFFRON_CITY_GEN1, -4

DEF Route7SaffronGateEra1_Blocks EQUS "Route7SaffronGate_Blocks"

	map_attributes Route7SaffronGateEra1, ROUTE_7_SAFFRON_GATE_ERA1, $00

	map_attributes Route8Gen1, ROUTE_8_GEN1, $2c
	connection west, SaffronCityGen1, SAFFRON_CITY_GEN1, -4
	connection east, LavenderTownGen1, LAVENDER_TOWN_GEN1, 0

DEF Route8SaffronGateEra1_Blocks EQUS "Route8SaffronGate_Blocks"

	map_attributes Route8SaffronGateEra1, ROUTE_8_SAFFRON_GATE_ERA1, $00

	map_attributes UndergroundPathRoute7Gen1, UNDERGROUND_PATH_ROUTE_7_G1, $00

	map_attributes UndergroundPathRoute8Gen1, UNDERGROUND_PATH_ROUTE_8_G1, $00

	map_attributes UndergroundPathWestEastGen1, UNDERGROUND_PATH_WEST_EAST_G1, $00

	map_attributes CeladonCityGen1, CELADON_CITY_GEN1, $0f
	connection west, Route16Gen1, ROUTE_16_GEN1, 4
	connection east, Route7Gen1, ROUTE_7_GEN1, 4

	map_attributes CeladonGymGen1, CELADON_GYM_GEN1, $03

	map_attributes GameCornerGen1, GAME_CORNER_GEN1, $00

DEF CeladonCafeEra1_Blocks EQUS "CeladonCafe_Blocks"

	map_attributes CeladonCafeEra1, CELADON_CAFE_ERA1, $00

DEF CeladonChiefHouseGen1_Blocks EQUS "LavenderSpeechHouse_Blocks"

	map_attributes CeladonChiefHouseGen1, CELADON_CHIEF_HOUSE_G1, $00

DEF CeladonHotelGen1_Blocks EQUS "CeladonPokecenter1F_Blocks"

	map_attributes CeladonHotelGen1, CELADON_HOTEL_G1, $00

	map_attributes RocketHideoutB1FGen1, ROCKET_HIDEOUT_B1F_G1, $00

	map_attributes RocketHideoutB2FGen1, ROCKET_HIDEOUT_B2F_G1, $00

	map_attributes RocketHideoutB3FGen1, ROCKET_HIDEOUT_B3F_G1, $00

	map_attributes RocketHideoutB4FGen1, ROCKET_HIDEOUT_B4F_G1, $00

	map_attributes RocketHideoutElevatorGen1, ROCKET_HIDEOUT_ELEVATOR_G1, $00

	map_attributes PokemonTower1FGen1, POKEMON_TOWER_1F_G1, $00

	map_attributes PokemonTower2FGen1, POKEMON_TOWER_2F_G1, $00

	map_attributes PokemonTower3FGen1, POKEMON_TOWER_3F_G1, $00

	map_attributes PokemonTower4FGen1, POKEMON_TOWER_4F_G1, $00

	map_attributes PokemonTower5FGen1, POKEMON_TOWER_5F_G1, $00

	map_attributes PokemonTower6FGen1, POKEMON_TOWER_6F_G1, $00

	map_attributes PokemonTower7FGen1, POKEMON_TOWER_7F_G1, $00

	map_attributes Route11Gen1, ROUTE_11_GEN1, $0f
	connection west, VermilionCityGen1, VERMILION_CITY_GEN1, -4
	connection east, Route12Gen1, ROUTE_12_GEN1, -27

	map_attributes Route11Gate1FGen1, ROUTE_11_GATE_1F_G1, $00

	map_attributes Route11Gate2FGen1, ROUTE_11_GATE_2F_G1, $00

	map_attributes Route12Gen1, ROUTE_12_GEN1, $43
	connection north, LavenderTownGen1, LAVENDER_TOWN_GEN1, 0
	connection south, Route13Gen1, ROUTE_13_GEN1, -20
	connection west, Route11Gen1, ROUTE_11_GEN1, 27

	map_attributes Route12Gate1FGen1, ROUTE_12_GATE_1F_G1, $00

	map_attributes Route12Gate2FGen1, ROUTE_12_GATE_2F_G1, $00

DEF Route12SuperRodHouseEra1_Blocks EQUS "Route12SuperRodHouse_Blocks"

	map_attributes Route12SuperRodHouseEra1, ROUTE_12_SUPER_ROD_HOUSE_ERA1, $00

	map_attributes Route13Gen1, ROUTE_13_GEN1, $43
	connection north, Route12Gen1, ROUTE_12_GEN1, 20
	connection west, Route14Gen1, ROUTE_14_GEN1, 0

	map_attributes Route14Gen1, ROUTE_14_GEN1, $43
	connection west, Route15Gen1, ROUTE_15_GEN1, 18
	connection east, Route13Gen1, ROUTE_13_GEN1, 0

	map_attributes Route15Gen1, ROUTE_15_GEN1, $43
	connection west, FuchsiaCityGen1, FUCHSIA_CITY_GEN1, -4
	connection east, Route14Gen1, ROUTE_14_GEN1, -18

	map_attributes Route15Gate1FGen1, ROUTE_15_GATE_1F_G1, $00

	map_attributes Route15Gate2FGen1, ROUTE_15_GATE_2F_G1, $00

	map_attributes FuchsiaCityGen1, FUCHSIA_CITY_GEN1, $0f
	connection south, Route19Gen1, ROUTE_19_GEN1, 5
	connection west, Route18Gen1, ROUTE_18_GEN1, 4
	connection east, Route15Gen1, ROUTE_15_GEN1, 4

	map_attributes FuchsiaGymGen1, FUCHSIA_GYM_GEN1, $03

DEF FuchsiaMartEra1_Blocks EQUS "FuchsiaMart_Blocks"

	map_attributes FuchsiaMartEra1, FUCHSIA_MART_ERA1, $00

DEF FuchsiaBillHouseEra1_Blocks EQUS "BillsOlderSistersHouse_Blocks"

	map_attributes FuchsiaBillHouseEra1, FUCHSIA_BILL_HOUSE_ERA1, $00

DEF SafariOfficeEra1_Blocks EQUS "SafariZoneMainOffice_Blocks"

	map_attributes SafariOfficeEra1, SAFARI_OFFICE_ERA1, $00

DEF WardensHouseEra1_Blocks EQUS "SafariZoneWardensHome_Blocks"

	map_attributes WardensHouseEra1, WARDENS_HOUSE_ERA1, $00

DEF FuchsiaGoodRodHouseGen1_Blocks EQUS "BillsOlderSistersHouse_Blocks"

	map_attributes FuchsiaGoodRodHouseGen1, FUCHSIA_GOOD_ROD_HOUSE_G1, $00

	map_attributes SafariZoneGateGen1, SAFARI_ZONE_GATE_G1, $00

	map_attributes SafariZoneCenterGen1, SAFARI_ZONE_CENTER_G1, $00

	map_attributes SafariZoneCenterRestHouseGen1, SAFARI_ZONE_CENTER_REST_HOUSE_G1, $00

	map_attributes SafariZoneEastGen1, SAFARI_ZONE_EAST_G1, $00

	map_attributes SafariZoneEastRestHouseGen1, SAFARI_ZONE_EAST_REST_HOUSE_G1, $00

	map_attributes SafariZoneNorthGen1, SAFARI_ZONE_NORTH_G1, $00

	map_attributes SafariZoneNorthRestHouseGen1, SAFARI_ZONE_NORTH_REST_HOUSE_G1, $00

	map_attributes SafariZoneWestGen1, SAFARI_ZONE_WEST_G1, $00

	map_attributes SafariZoneWestRestHouseGen1, SAFARI_ZONE_WEST_REST_HOUSE_G1, $00

DEF SafariZoneSecretHouseGen1_Blocks EQUS "BillsOlderSistersHouse_Blocks"

	map_attributes SafariZoneSecretHouseGen1, SAFARI_ZONE_SECRET_HOUSE_G1, $00

	map_attributes SaffronCityGen1, SAFFRON_CITY_GEN1, $0f
	connection north, Route5Gen1, ROUTE_5_GEN1, 5
	connection south, Route6Gen1, ROUTE_6_GEN1, 5
	connection west, Route7Gen1, ROUTE_7_GEN1, 4
	connection east, Route8Gen1, ROUTE_8_GEN1, 4

	map_attributes SaffronGymGen1, SAFFRON_GYM_GEN1, $2e

	map_attributes SilphCo1FGen1, SILPH_CO_1F_GEN1, $00

	map_attributes SilphCo2FGen1, SILPH_CO_2F_G1, $00

	map_attributes SilphCo3FGen1, SILPH_CO_3F_G1, $00

	map_attributes SilphCo4FGen1, SILPH_CO_4F_G1, $00

	map_attributes SilphCo5FGen1, SILPH_CO_5F_G1, $00

	map_attributes SilphCo6FGen1, SILPH_CO_6F_G1, $00

	map_attributes SilphCo7FGen1, SILPH_CO_7F_G1, $00

	map_attributes SilphCo8FGen1, SILPH_CO_8F_G1, $00

	map_attributes SilphCo9FGen1, SILPH_CO_9F_G1, $00

	map_attributes SilphCo10FGen1, SILPH_CO_10F_G1, $00

	map_attributes SilphCo11FGen1, SILPH_CO_11F_G1, $00

	map_attributes SilphCoElevatorGen1, SILPH_CO_ELEVATOR_G1, $00

	map_attributes Route21Gen1, ROUTE_21_GEN1, $43
	connection north, PalletTownEra1, PALLET_TOWN_ERA1, 0
	connection south, CinnabarIslandGen1, CINNABAR_ISLAND_GEN1, 0

	map_attributes CinnabarIslandGen1, CINNABAR_ISLAND_GEN1, $43
	connection north, Route21Gen1, ROUTE_21_GEN1, 0
	connection east, Route20Gen1, ROUTE_20_GEN1, 0

	map_attributes PokemonMansion1FGen1, POKEMON_MANSION_1F_G1, $00

	map_attributes PokemonMansion2FGen1, POKEMON_MANSION_2F_G1, $00

	map_attributes PokemonMansion3FGen1, POKEMON_MANSION_3F_G1, $00

	map_attributes PokemonMansionB1FGen1, POKEMON_MANSION_B1F_G1, $00

	map_attributes CinnabarGymGen1, CINNABAR_GYM_G1, $00

	map_attributes CinnabarLabGen1, CINNABAR_LAB_G1, $00

	map_attributes CinnabarLabFossilRoomGen1, CINNABAR_LAB_FOSSIL_ROOM_G1, $00

DEF CinnabarMartGen1_Blocks EQUS "FuchsiaMart_Blocks"

	map_attributes CinnabarMartGen1, CINNABAR_MART_G1, $00

DEF DiglettsCaveEra1_Blocks EQUS "DiglettsCave_Blocks"

	map_attributes DiglettsCaveEra1, DIGLETTS_CAVE_ERA1, $00

	map_attributes Route19Gen1, ROUTE_19_GEN1, $43
	connection north, FuchsiaCityGen1, FUCHSIA_CITY_GEN1, -5
	connection west, Route20Gen1, ROUTE_20_GEN1, 18

	map_attributes Route20Gen1, ROUTE_20_GEN1, $43
	connection west, CinnabarIslandGen1, CINNABAR_ISLAND_GEN1, 0
	connection east, Route19Gen1, ROUTE_19_GEN1, -18

	map_attributes SeafoamIslands1FGen1, SEAFOAM_ISLANDS_1F_G1, $7d

	map_attributes SeafoamIslandsB1FGen1, SEAFOAM_ISLANDS_B1F_G1, $7d

	map_attributes SeafoamIslandsB2FGen1, SEAFOAM_ISLANDS_B2F_G1, $7d

	map_attributes SeafoamIslandsB3FGen1, SEAFOAM_ISLANDS_B3F_G1, $7d

	map_attributes SeafoamIslandsB4FGen1, SEAFOAM_ISLANDS_B4F_G1, $7d

	map_attributes Route16Gen1, ROUTE_16_GEN1, $0f
	connection south, Route17Gen1, ROUTE_17_GEN1, 0
	connection east, CeladonCityGen1, CELADON_CITY_GEN1, -4

	map_attributes Route17Gen1, ROUTE_17_GEN1, $43
	connection north, Route16Gen1, ROUTE_16_GEN1, 0
	connection south, Route18Gen1, ROUTE_18_GEN1, 0

	map_attributes Route18Gen1, ROUTE_18_GEN1, $43
	connection north, Route17Gen1, ROUTE_17_GEN1, 0
	connection east, FuchsiaCityGen1, FUCHSIA_CITY_GEN1, -4

	map_attributes Route16Gate1FGen1, ROUTE_16_GATE_1F_G1, $00

	map_attributes Route16Gate2FGen1, ROUTE_16_GATE_2F_G1, $00

	map_attributes Route16FlyHouseGen1, ROUTE_16_FLY_HOUSE_G1, $00

	map_attributes Route18Gate1FGen1, ROUTE_18_GATE_1F_G1, $00

	map_attributes Route18Gate2FGen1, ROUTE_18_GATE_2F_G1, $00

	map_attributes FightingDojoGen1, FIGHTING_DOJO_GEN1, $03

	map_attributes ViridianGymGen1, VIRIDIAN_GYM_GEN1, $03

	map_attributes Route22GateGen1, ROUTE_22_GATE_G1, $0a

	map_attributes Route23Gen1, ROUTE_23_G1, $0f
	connection north, IndigoPlateauGen1, INDIGO_PLATEAU_G1, 0

	map_attributes VictoryRoad1FGen1, VICTORY_ROAD_1F_G1, $7d

	map_attributes VictoryRoad2FGen1, VICTORY_ROAD_2F_G1, $7d

	map_attributes VictoryRoad3FGen1, VICTORY_ROAD_3F_G1, $7d

	map_attributes IndigoPlateauGen1, INDIGO_PLATEAU_G1, $0e
	connection south, Route23Gen1, ROUTE_23_G1, 0

DEF IndigoPlateauLobbyEra1_Blocks EQUS "IndigoPlateauPokecenter1F_Blocks"

	map_attributes IndigoPlateauLobbyEra1, INDIGO_PLATEAU_LOBBY_G1, $00

	map_attributes LoreleisRoomGen1, LORELEIS_ROOM_G1, $03

	map_attributes BrunosRoomGen1, BRUNOS_ROOM_G1, $03

	map_attributes AgathasRoomGen1, AGATHAS_ROOM_G1, $00

	map_attributes LancesRoomGen1, LANCES_ROOM_G1, $03

	map_attributes ChampionsRoomGen1, CHAMPIONS_ROOM_G1, $03

	map_attributes HallOfFameGen1, HALL_OF_FAME_G1, $03

DEF CeladonPokecenter1FEra1_Blocks EQUS "CeladonPokecenter1F_Blocks"

	map_attributes CeladonPokecenter1FEra1, CELADON_POKECENTER_1F_ERA1, $00

DEF CinnabarPokecenter1FEra1_Blocks EQUS "CinnabarPokecenter1F_Blocks"

	map_attributes CinnabarPokecenter1FEra1, CINNABAR_POKECENTER_1F_ERA1, $00

DEF SaffronPokecenter1FEra1_Blocks EQUS "SaffronPokecenter1F_Blocks"

	map_attributes SaffronPokecenter1FEra1, SAFFRON_POKECENTER_1F_ERA1, $00

DEF FuchsiaPokecenter1FEra1_Blocks EQUS "FuchsiaPokecenter1F_Blocks"

	map_attributes FuchsiaPokecenter1FEra1, FUCHSIA_POKECENTER_1F_ERA1, $00
	map_attributes CeruleanCave1FGen1, CERULEAN_CAVE_1F_G1, $7d

	map_attributes CeruleanCave2FGen1, CERULEAN_CAVE_2F_G1, $7d

	map_attributes CeruleanCaveB1FGen1, CERULEAN_CAVE_B1F_G1, $7d
; r1maps end
