#!/usr/bin/env python3
"""Report object sprites that are missing from their map group's outdoor
sprite list (they would be drawn with the player's tiles)."""
import re, sys, glob, os
os.chdir(os.path.join(os.path.dirname(__file__), '..'))
vals = {}
for l in open('constants/sprite_constants.asm'):
    m = re.match(r'\s*const (SPRITE_\w+)\s*;\s*([0-9a-fA-F]+)', l)
    if m: vals[m.group(1)] = int(m.group(2), 16)
src = open('data/maps/outdoor_sprites.asm').read()
lists = {}
for m in re.finditer(r'(\w+)GroupSprites:\n((?:\tdb \w+\n)+)', src):
    lists[m.group(1).upper()] = re.findall(r'db (\w+)', m.group(2))

def audit(files, group):
    bad = {}
    for f in files:
        for m in re.finditer(r'object_event\s+\d+,\s*\d+,\s*(SPRITE_\w+)', open(f).read()):
            sp = m.group(1)
            if sp not in lists[group]:
                bad.setdefault(sp, []).append(os.path.basename(f))
    return bad


OUTDOOR = {
    "PALLET": ["Route1", "PalletTown", "Route1Gen1"],
    "VIRIDIAN": ["Route2", "Route22", "Route22Era1", "ViridianCity", "Route2Gen1", "ViridianCityGen1"],
    "PEWTER": ["Route3", "Route3Era1", "PewterCity", "PewterCityGen1"],
    "CERULEAN": ["Route4", "Route4Era1", "Route9", "Route10North", "Route24", "Route25", "CeruleanCity",
                 "CeruleanCityGen1", "Route24Gen1", "Route25Gen1", "Route9Gen1", "Route10Gen1"],
    "LAVENDER": ["Route8", "Route12", "Route10South", "LavenderTown", "LavenderTownGen1", "Route8Gen1", "Route12Gen1"],
    "CELADON": ["Route7", "Route16", "Route17", "CeladonCity", "Route7Gen1", "CeladonCityGen1", "Route16Gen1", "Route17Gen1"],
    "SAFFRON": ["Route5", "SaffronCity", "Route5Gen1", "SaffronCityGen1"],
    "FUCHSIA": ["Route13", "Route14", "Route15", "FuchsiaCity", "Route13Gen1", "Route14Gen1", "Route15Gen1",
                "FuchsiaCityGen1", "SafariZoneCenterGen1", "SafariZoneEastGen1", "SafariZoneNorthGen1", "SafariZoneWestGen1", "Route18", "Route18Gen1"],
    "CINNABAR": ["Route19", "Route20", "Route21", "CinnabarIsland", "Route21Gen1", "CinnabarIslandGen1", "Route19Gen1", "Route20Gen1"],
    "INDIGO": ["Route23Gen1", "IndigoPlateauGen1"],
    "NEWBARK": ["Route26", "Route27", "Route29", "NewBarkTown"],
    "CHERRYGROVE": ["Route30", "Route31", "CherrygroveCity"],
    "VIOLET": ["VioletCity", "Route32", "Route36"],
    "AZALEA": ["Route33", "AzaleaTown"],
    "BLACKTHORN": ["Route46"],
    "VERMILION": ["Route6", "Route11", "VermilionCity", "Route6Gen1", "VermilionCityGen1", "Route11Gen1"],
}

if __name__ == '__main__':
    rc = 0
    for g, names in OUTDOOR.items():
        fs = [f for n in names for f in glob.glob('maps/%s.asm' % n) + glob.glob('maps/gen1/%s.asm' % n)]
        bad = audit(fs, g)
        for sp, where in bad.items():
            print("sprite_lists: %s uses %s (%s) but %sGroupSprites lacks it" % (g, sp, ", ".join(sorted(set(where))), g.title()), file=sys.stderr)
            rc = 1
    sys.exit(rc)
