import sys, os
from PIL import Image, ImageDraw
d = sys.argv[1]; out = sys.argv[2]
items = [("m4_start_violet","M3 save continued (Violet)"),("m4_pc_menu","PC: whose PC"),("m4_pc_deposit_list","Bill's PC: deposit"),("m4_aide_egg","Aide gives the egg"),
 ("m4_route32_salesman","Route 32 south"),("m4_union_cave_1f","Union Cave 1F"),("m4_ruins_blocked_3","B1F: Ruins blocked"),("m4_route33","Route 33"),
 ("m4_azalea","Azalea Town"),("m4_kurts_house","Kurt's house"),("m4_slowpoke_well_b1f","Slowpoke Well"),("m4_well_cleared","Well cleared"),
 ("m4_azalea_gym","Azalea Gym"),("m4_bugsy_badge","Bugsy: badge"),("m4_card_hive_p2","Trainer card: Johto page"),("m4_azalea_rival_after","Rival after battle"),
 ("m4_ilex_forest","Ilex Forest"),("m4_ilex_cut","Cut tree"),("m4_fish_battle","Old Rod: Magikarp L15 (x1.5)"),("m4_route34_gate_officer","Boundary: Goldenrod closed"),
 ("m4_card_continue_p1","Continue: card"),("m4_continue_gate","Continue: gate")]
items = [(f, l) for f, l in items if os.path.exists(f"{d}/{f}.png")]
S = 2; W, H = 160*S, 144*S; cols = 4; lab = 16
rows = (len(items)+cols-1)//cols
g = Image.new("RGB", (cols*(W+6)+6, rows*(H+lab+6)+6), (40, 40, 40))
dr = ImageDraw.Draw(g)
for i, (f, l) in enumerate(items):
    im = Image.open(f"{d}/{f}.png").convert("RGB").resize((W, H), Image.NEAREST)
    x = 6 + (i % cols)*(W+6); y = 6 + (i//cols)*(H+lab+6)
    g.paste(im, (x, y+lab)); dr.text((x+2, y+2), f"{i+1}. {l}", fill=(255, 255, 255))
g.save(out); print(out, g.size, len(items))
