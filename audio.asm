SECTION "Audio", ROMX

INCLUDE "audio/engine.asm"
INCLUDE "data/trainers/encounter_music.asm"
INCLUDE "audio/music_pointers.asm"
INCLUDE "audio/music/nothing.asm"
INCLUDE "audio/cry_pointers.asm"
INCLUDE "audio/sfx_pointers.asm"


SECTION "Songs 1", ROMX

INCLUDE "audio/music/route36.asm"
INCLUDE "audio/music/rivalbattle.asm"
INCLUDE "audio/music/rocketbattle.asm"
INCLUDE "audio/music/elmslab.asm"
INCLUDE "audio/music/darkcave.asm"
INCLUDE "audio/music/johtogymbattle.asm"
INCLUDE "audio/music/championbattle.asm"
INCLUDE "audio/music/ssaqua.asm"
INCLUDE "audio/music/newbarktown.asm"
INCLUDE "audio/music/goldenrodcity.asm"
INCLUDE "audio/music/vermilioncity.asm"
INCLUDE "audio/music/titlescreen.asm"
INCLUDE "audio/music/ruinsofalphinterior.asm"
INCLUDE "audio/music/lookpokemaniac.asm"


SECTION "Songs 2", ROMX

INCLUDE "audio/music/route1.asm"
INCLUDE "audio/music/route3.asm"
INCLUDE "audio/music/route12.asm"
INCLUDE "audio/music/kantogymbattle.asm"
INCLUDE "audio/music/kantotrainerbattle.asm"
INCLUDE "audio/music/kantowildbattle.asm"
INCLUDE "audio/music/pokemoncenter.asm"
INCLUDE "audio/music/looklass.asm"
INCLUDE "audio/music/lookofficer.asm"
INCLUDE "audio/music/route2.asm"
INCLUDE "audio/music/mtmoon.asm"
INCLUDE "audio/music/showmearound.asm"
INCLUDE "audio/music/gamecorner.asm"
INCLUDE "audio/music/bicycle.asm"
INCLUDE "audio/music/looksage.asm"
INCLUDE "audio/music/pokemonchannel.asm"
INCLUDE "audio/music/lighthouse.asm"
INCLUDE "audio/music/lakeofrage.asm"
INCLUDE "audio/music/indigoplateau.asm"
INCLUDE "audio/music/route37.asm"
INCLUDE "audio/music/rockethideout.asm"
INCLUDE "audio/music/dragonsden.asm"
INCLUDE "audio/music/ruinsofalphradio.asm"
INCLUDE "audio/music/lookbeauty.asm"
INCLUDE "audio/music/route26.asm"
INCLUDE "audio/music/ecruteakcity.asm"
INCLUDE "audio/music/lakeofragerocketradio.asm"
INCLUDE "audio/music/magnettrain.asm"
INCLUDE "audio/music/lavendertown.asm"
INCLUDE "audio/music/dancinghall.asm"
INCLUDE "audio/music/contestresults.asm"
INCLUDE "audio/music/route30.asm"


SECTION "Songs 3", ROMX

INCLUDE "audio/music/violetcity.asm"
INCLUDE "audio/music/route29.asm"
INCLUDE "audio/music/halloffame.asm"
INCLUDE "audio/music/healpokemon.asm"
INCLUDE "audio/music/evolution.asm"
INCLUDE "audio/music/printer.asm"


SECTION "Songs 4", ROMX

INCLUDE "audio/music/viridiancity.asm"
INCLUDE "audio/music/celadoncity.asm"

INCLUDE "audio/music/wildpokemonvictory.asm"
INCLUDE "audio/music/successfulcapture.asm"
assert BANK(Music_WildPokemonVictory) == BANK(Music_SuccessfulCapture)

INCLUDE "audio/music/gymleadervictory.asm"
INCLUDE "audio/music/mtmoonsquare.asm"
INCLUDE "audio/music/gym.asm"
INCLUDE "audio/music/pallettown.asm"
INCLUDE "audio/music/profoakspokemontalk.asm"
INCLUDE "audio/music/profoak.asm"

INCLUDE "audio/music/lookrival.asm"
INCLUDE "audio/music/aftertherivalfight.asm"
assert BANK(Music_LookRival) == BANK(Music_AfterTheRivalFight)

INCLUDE "audio/music/surf.asm"
INCLUDE "audio/music/nationalpark.asm"
INCLUDE "audio/music/azaleatown.asm"
INCLUDE "audio/music/cherrygrovecity.asm"
INCLUDE "audio/music/unioncave.asm"

INCLUDE "audio/music/johtowildbattle.asm"
INCLUDE "audio/music/johtowildbattlenight.asm"
assert BANK(Music_JohtoWildBattle) == BANK(Music_JohtoWildBattleNight)

INCLUDE "audio/music/johtotrainerbattle.asm"
INCLUDE "audio/music/lookyoungster.asm"
INCLUDE "audio/music/tintower.asm"
INCLUDE "audio/music/sprouttower.asm"
INCLUDE "audio/music/burnedtower.asm"
INCLUDE "audio/music/mom.asm"
INCLUDE "audio/music/victoryroad.asm"
INCLUDE "audio/music/pokemonlullaby.asm"
INCLUDE "audio/music/pokemonmarch.asm"
INCLUDE "audio/music/goldsilveropening.asm"
INCLUDE "audio/music/goldsilveropening2.asm"
INCLUDE "audio/music/lookhiker.asm"

INCLUDE "audio/music/lookrocket.asm"
INCLUDE "audio/music/rockettheme.asm"
assert BANK(Music_LookRocket) == BANK(Music_RocketTheme)

INCLUDE "audio/music/mainmenu.asm"
INCLUDE "audio/music/lookkimonogirl.asm"
INCLUDE "audio/music/pokeflutechannel.asm"
INCLUDE "audio/music/bugcatchingcontest.asm"


SECTION "Songs 5", ROMX

INCLUDE "audio/music/mobileadaptermenu.asm"
INCLUDE "audio/music/buenaspassword.asm"
INCLUDE "audio/music/lookmysticalman.asm"
INCLUDE "audio/music/crystalopening.asm"
INCLUDE "audio/music/battletowertheme.asm"
INCLUDE "audio/music/suicunebattle.asm"
INCLUDE "audio/music/battletowerlobby.asm"
INCLUDE "audio/music/mobilecenter.asm"


SECTION "Extra Songs 1", ROMX

INCLUDE "audio/music/credits.asm"
INCLUDE "audio/music/clair.asm"
INCLUDE "audio/music/mobileadapter.asm"


SECTION "Extra Songs 2", ROMX

INCLUDE "audio/music/postcredits.asm"


SECTION "Song TrainerVictory", ROMX

INCLUDE "audio/music/trainervictory.asm"


SECTION "Kanto TW Songs", ROMX

INCLUDE "audio/music/pokemontowergen1.asm"
INCLUDE "audio/music/cinnabargen1.asm"
INCLUDE "audio/music/cinnabarmansiongen1.asm"

SECTION "Kanto TW Yellow PalletTown", ROMX

INCLUDE "audio/music/gen1/pallettowngen1.asm"

SECTION "Kanto TW Yellow Cities1", ROMX

INCLUDE "audio/music/gen1/cities1gen1.asm"

SECTION "Kanto TW Yellow Cities2", ROMX

INCLUDE "audio/music/gen1/cities2gen1.asm"

SECTION "Kanto TW Yellow Celadon", ROMX

INCLUDE "audio/music/gen1/celadongen1.asm"

SECTION "Kanto TW Yellow Vermilion", ROMX

INCLUDE "audio/music/gen1/vermiliongen1.asm"

SECTION "Kanto TW Yellow Lavender", ROMX

INCLUDE "audio/music/gen1/lavendergen1.asm"

SECTION "Kanto TW Yellow IndigoPlateau", ROMX

INCLUDE "audio/music/gen1/indigoplateaugen1.asm"

SECTION "Kanto TW Yellow Routes1", ROMX

INCLUDE "audio/music/gen1/routes1gen1.asm"

SECTION "Kanto TW Yellow Routes2", ROMX

INCLUDE "audio/music/gen1/routes2gen1.asm"

SECTION "Kanto TW Yellow Routes3", ROMX

INCLUDE "audio/music/gen1/routes3gen1.asm"

SECTION "Kanto TW Yellow Routes4", ROMX

INCLUDE "audio/music/gen1/routes4gen1.asm"

SECTION "Kanto TW Yellow OaksLab", ROMX

INCLUDE "audio/music/gen1/oakslabgen1.asm"

SECTION "Kanto TW Yellow Pokecenter", ROMX

INCLUDE "audio/music/gen1/pokecentergen1.asm"

SECTION "Kanto TW Yellow PkmnHealed", ROMX

INCLUDE "audio/music/gen1/pkmnhealedgen1.asm"

SECTION "Kanto TW Yellow Gym", ROMX

INCLUDE "audio/music/gen1/gymgen1.asm"

SECTION "Kanto TW Yellow GameCorner", ROMX

INCLUDE "audio/music/gen1/gamecornergen1.asm"

SECTION "Kanto TW Yellow SSAnne", ROMX

INCLUDE "audio/music/gen1/ssannegen1.asm"

SECTION "Kanto TW Yellow Dungeon1", ROMX

INCLUDE "audio/music/gen1/dungeon1gen1.asm"

SECTION "Kanto TW Yellow Dungeon2", ROMX

INCLUDE "audio/music/gen1/dungeon2gen1.asm"

SECTION "Kanto TW Yellow Dungeon3", ROMX

INCLUDE "audio/music/gen1/dungeon3gen1.asm"

SECTION "Kanto TW Yellow SilphCo", ROMX

INCLUDE "audio/music/gen1/silphcogen1.asm"

SECTION "Kanto TW Yellow SafariZone", ROMX

INCLUDE "audio/music/gen1/safarizonegen1.asm"

SECTION "Kanto TW Yellow BikeRiding", ROMX

INCLUDE "audio/music/gen1/bikeridinggen1.asm"

SECTION "Kanto TW Yellow Surfing", ROMX

INCLUDE "audio/music/gen1/surfinggen1.asm"

SECTION "Kanto TW Yellow MeetProfOak", ROMX

INCLUDE "audio/music/gen1/meetprofoakgen1.asm"

SECTION "Kanto TW Yellow MeetRival", ROMX

INCLUDE "audio/music/gen1/meetrivalgen1.asm"

SECTION "Kanto TW Yellow MuseumGuy", ROMX

INCLUDE "audio/music/gen1/museumguygen1.asm"

SECTION "Kanto TW Yellow MeetMaleTrainer", ROMX

INCLUDE "audio/music/gen1/meetmaletrainergen1.asm"

SECTION "Kanto TW Yellow MeetFemaleTrainer", ROMX

INCLUDE "audio/music/gen1/meetfemaletrainergen1.asm"

SECTION "Kanto TW Yellow MeetEvilTrainer", ROMX

INCLUDE "audio/music/gen1/meeteviltrainergen1.asm"

SECTION "Kanto TW Yellow MeetJessieJames", ROMX

INCLUDE "audio/music/gen1/meetjessiejamesgen1.asm"

SECTION "Kanto TW Yellow WildBattle", ROMX

INCLUDE "audio/music/gen1/wildbattlegen1.asm"

SECTION "Kanto TW Yellow TrainerBattle", ROMX

INCLUDE "audio/music/gen1/trainerbattlegen1.asm"

SECTION "Kanto TW Yellow GymLeaderBattle", ROMX

INCLUDE "audio/music/gen1/gymleaderbattlegen1.asm"

SECTION "Kanto TW Yellow FinalBattle", ROMX

INCLUDE "audio/music/gen1/finalbattlegen1.asm"

SECTION "Kanto TW Yellow DefeatedWildMon", ROMX

INCLUDE "audio/music/gen1/defeatedwildmongen1.asm"

SECTION "Kanto TW Yellow DefeatedTrainer", ROMX

INCLUDE "audio/music/gen1/defeatedtrainergen1.asm"

SECTION "Kanto TW Yellow DefeatedGymLeader", ROMX

INCLUDE "audio/music/gen1/defeatedgymleadergen1.asm"

SECTION "Kanto TW Yellow HallOfFame", ROMX

INCLUDE "audio/music/gen1/halloffamegen1.asm"

SECTION "Kanto TW Yellow Credits", ROMX

INCLUDE "audio/music/gen1/creditsgen1.asm"

SECTION "Kanto TW Yellow YellowIntro", ROMX

INCLUDE "audio/music/gen1/yellowintrogen1.asm"

SECTION "Kanto TW Yellow TitleScreen", ROMX

INCLUDE "audio/music/gen1/titlescreengen1.asm"


SECTION "Sound Effects", ROMX

INCLUDE "audio/sfx.asm"


SECTION "Crystal Sound Effects", ROMX

INCLUDE "audio/sfx_crystal.asm"


SECTION "Cries", ROMX

INCLUDE "data/pokemon/cries.asm"

INCLUDE "audio/cries.asm"
