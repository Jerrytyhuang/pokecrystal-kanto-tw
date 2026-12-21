#!/usr/bin/env python3
"""
Convert Pokemon Yellow (pret/pokeyellow) music .asm files into Pokemon Crystal
(pret/pokecrystal) format for Kanto TW Round 1.

Usage:
    python3 tools-tw/port_yellow_music.py /tmp/pokeyellow/audio/music audio/music/gen1
"""
import os
import re
import sys

# (pokeyellow filename, Crystal label stem without Music_ / Gen1, extra_alt_rival)
SONGS = [
    ("pallettown.asm", "PalletTown"),
    ("cities1.asm", "Cities1"),
    ("cities2.asm", "Cities2"),
    ("celadon.asm", "Celadon"),
    ("vermilion.asm", "Vermilion"),
    ("lavender.asm", "Lavender"),
    ("indigoplateau.asm", "IndigoPlateau"),
    ("routes1.asm", "Routes1"),
    ("routes2.asm", "Routes2"),
    ("routes3.asm", "Routes3"),
    ("routes4.asm", "Routes4"),
    ("oakslab.asm", "OaksLab"),
    ("pokecenter.asm", "Pokecenter"),
    ("pkmnhealed.asm", "PkmnHealed"),
    ("gym.asm", "Gym"),
    ("gamecorner.asm", "GameCorner"),
    ("ssanne.asm", "SSAnne"),
    ("dungeon1.asm", "Dungeon1"),
    ("dungeon2.asm", "Dungeon2"),
    ("dungeon3.asm", "Dungeon3"),
    ("silphco.asm", "SilphCo"),
    ("safarizone.asm", "SafariZone"),
    ("bikeriding.asm", "BikeRiding"),
    ("surfing.asm", "Surfing"),
    ("meetprofoak.asm", "MeetProfOak"),
    ("meetrival.asm", "MeetRival"),
    ("museumguy.asm", "MuseumGuy"),
    ("meetmaletrainer.asm", "MeetMaleTrainer"),
    ("meetfemaletrainer.asm", "MeetFemaleTrainer"),
    ("meeteviltrainer.asm", "MeetEvilTrainer"),
    ("meetjessiejames.asm", "MeetJessieJames"),
    ("wildbattle.asm", "WildBattle"),
    ("trainerbattle.asm", "TrainerBattle"),
    ("gymleaderbattle.asm", "GymLeaderBattle"),
    ("finalbattle.asm", "FinalBattle"),
    ("defeatedwildmon.asm", "DefeatedWildMon"),
    ("defeatedtrainer.asm", "DefeatedTrainer"),
    ("defeatedgymleader.asm", "DefeatedGymLeader"),
    ("halloffame.asm", "HallOfFame"),
    ("credits.asm", "Credits"),
    ("yellowintro.asm", "YellowIntro"),
    ("titlescreen.asm", "TitleScreen"),
]

KIT0 = {i: i for i in range(1, 13)}
KIT1 = {i: i - 7 for i in range(8, 20)}


def convert_song(src_path, src_name, stem):
    with open(src_path, "r", encoding="utf-8") as f:
        lines = f.readlines()

    # Detect original Music_<Orig> prefix
    orig_prefix = None
    channels_found = set()
    drums_used = set()

    for line in lines:
        code = line.split(";")[0].strip()
        m = re.match(r"^(Music_\w+?)_Ch([1-4]):{1,2}$", code)
        if m:
            if orig_prefix is None:
                orig_prefix = m.group(1)
            channels_found.add(int(m.group(2)))
        m_drum = re.match(r"^drum_note\s+(\d+)\s*,", code)
        if m_drum:
            drums_used.add(int(m_drum.group(1)))

    if orig_prefix is None:
        raise ValueError(f"Could not detect Music_*_ChN label in {src_path}")

    new_prefix = f"Music_{stem}Gen1"
    sorted_ch = sorted(channels_found)

    # Choose drumkit if Ch4 present
    drum_kit = None
    drum_map = None
    if 4 in channels_found:
        if drums_used.issubset(KIT0):
            drum_kit = 0
            drum_map = KIT0
        elif drums_used.issubset(KIT1):
            drum_kit = 1
            drum_map = KIT1
        else:
            raise ValueError(
                f"{src_name}: drums {sorted(drums_used)} do not fit Drumkit0 or Drumkit1"
            )

    out = []
    out.append(f"; Ported from pokeyellow audio/music/{src_name} for Kanto TW Round 1.\n")
    out.append(f"{new_prefix}:\n")
    out.append(f"\tchannel_count {len(sorted_ch)}\n")
    for ch in sorted_ch:
        out.append(f"\tchannel {ch}, {new_prefix}_Ch{ch}\n")

    # Special case: meetrival.asm also provides Music_RivalAfterGen1
    if src_name == "meetrival.asm":
        out.append("\n")
        out.append("Music_RivalAfterGen1:\n")
        out.append("\tchannel_count 3\n")
        out.append(f"\tchannel 1, {new_prefix}_Ch1_AlternateStart\n")
        out.append(f"\tchannel 2, {new_prefix}_Ch2_AlternateStart\n")
        out.append(f"\tchannel 3, {new_prefix}_Ch3_AlternateStart\n")

    out.append("\n")

    cur_ch = 0
    perfect_pitch_on = False

    for raw_line in lines:
        # Split comment
        if ";" in raw_line:
            idx = raw_line.index(";")
            code_part = raw_line[:idx]
            comment_part = raw_line[idx:]
        else:
            code_part = raw_line
            comment_part = ""

        # Rename Music_<Orig> -> Music_<Stem>Gen1 in code_part
        code_part = code_part.replace(orig_prefix, new_prefix)

        stripped = code_part.strip()

        # Global label (convert :: to :)
        if stripped and not code_part[0].isspace() and stripped.endswith(":"):
            if stripped.endswith("::"):
                code_part = code_part.replace("::", ":", 1)
                stripped = code_part.strip()
            m_ch = re.match(r"^Music_\w+?_Ch([1-4])", stripped)
            if m_ch:
                cur_ch = int(m_ch.group(1))
                perfect_pitch_on = False
            out.append(code_part + comment_part)
            # Insert toggle_noise right after exact _Ch4: label
            if re.match(rf"^{re.escape(new_prefix)}_Ch4:$", stripped) and drum_kit is not None:
                out.append(f"\ttoggle_noise {drum_kit}\n")
            continue

        # Strip execute_music
        if stripped == "execute_music":
            continue

        # Convert toggle_perfect_pitch -> pitch_offset 1 / 0
        if stripped == "toggle_perfect_pitch":
            perfect_pitch_on = not perfect_pitch_on
            val = 1 if perfect_pitch_on else 0
            out.append(f"\tpitch_offset {val} ; Gen 1 toggle_perfect_pitch\n")
            continue

        # Channel 3: wave 5 -> wave 10
        if cur_ch == 3:
            m_nt = re.match(r"^(\s*note_type\s+\d+\s*,\s*\d+\s*,\s*)(\d+)(.*)$", code_part.rstrip("\n"))
            if m_nt and int(m_nt.group(2)) == 5:
                out.append(f"{m_nt.group(1)}10{m_nt.group(3)} ; Gen 1 wave 5\n")
                continue

        # Channel 4: remap drum_note
        if cur_ch == 4 and drum_map is not None:
            m_dn = re.match(r"^(\s*drum_note\s+)(\d+)(\s*,\s*.*)$", code_part.rstrip("\n"))
            if m_dn:
                old_d = int(m_dn.group(2))
                new_d = drum_map[old_d]
                out.append(f"{m_dn.group(1)}{new_d}{m_dn.group(3)}\n")
                continue

        out.append(code_part + comment_part)

    return "".join(out)


def main():
    if len(sys.argv) != 3:
        print("Usage: port_yellow_music.py <pokeyellow_music_dir> <out_dir>", file=sys.stderr)
        sys.exit(1)
    src_dir, out_dir = sys.argv[1], sys.argv[2]
    os.makedirs(out_dir, exist_ok=True)
    for src_name, stem in SONGS:
        src_path = os.path.join(src_dir, src_name)
        out_name = stem.lower() + "gen1.asm"
        out_path = os.path.join(out_dir, out_name)
        converted = convert_song(src_path, src_name, stem)
        with open(out_path, "w", encoding="utf-8") as f:
            f.write(converted)
    print(f"Successfully converted {len(SONGS)} Yellow songs into {out_dir}")


if __name__ == "__main__":
    main()
