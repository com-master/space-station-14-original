#!/usr/bin/env bash
# Curates and converts iconic SS14 sounds to WAV 44.1kHz 16-bit for SP-404 (or any sampler).
# Requires: ffmpeg
#
# Usage:
#   ./generate_sp404_samples.sh [output_dir]
#   output_dir defaults to ./ss14_samples_sp404
#
# The script must be run from the repository root, or set REPO_ROOT.

set -euo pipefail

REPO_ROOT="${REPO_ROOT:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}"
AUDIO="$REPO_ROOT/Resources/Audio"
OUT="${1:-./ss14_samples_sp404}"

if ! command -v ffmpeg &>/dev/null; then
  echo "ERROR: ffmpeg not found. Install it first." >&2
  exit 1
fi

mkdir -p "$OUT"

conv() {
  local src="$1" dest="$2"
  if [[ ! -f "$src" ]]; then
    echo "SKIP (missing): $src" >&2
    return
  fi
  ffmpeg -y -i "$src" -ar 44100 -acodec pcm_s16le -ac 2 "$OUT/$dest.wav" -loglevel error
  printf "  %-40s -> %s.wav\n" "$(basename "$src")" "$dest"
}

echo "=== SS14 SP-404 Sample Pack ==="
echo "Output: $OUT"
echo ""

echo "[LOBBY / JUKEBOX]"
conv "$AUDIO/Lobby/mod.flip-flap.ogg"               "01_LOBBY_flip-flap"
conv "$AUDIO/Lobby/thunderdome.ogg"                  "02_LOBBY_thunderdome"
conv "$AUDIO/Lobby/singuloose.ogg"                   "03_LOBBY_singuloose"
conv "$AUDIO/Lobby/title2.ogg"                       "04_LOBBY_title2"
conv "$AUDIO/Lobby/title3.ogg"                       "05_LOBBY_title3"
conv "$AUDIO/Lobby/Spac_Stac.ogg"                    "06_LOBBY_Spac_Stac"
conv "$AUDIO/Jukebox/constellations.ogg"             "07_JBX_constellations"
conv "$AUDIO/Jukebox/drifting.ogg"                   "08_JBX_drifting"
conv "$AUDIO/Jukebox/sector11.ogg"                   "09_JBX_sector11"
conv "$AUDIO/Jukebox/starlight.ogg"                  "10_JBX_starlight"
conv "$AUDIO/Jukebox/sunset.ogg"                     "11_JBX_sunset"

echo ""
echo "[ALERTS]"
conv "$AUDIO/Misc/redalert.ogg"                      "12_ALERT_redalert"
conv "$AUDIO/Misc/bluealert.ogg"                     "13_ALERT_bluealert"
conv "$AUDIO/Misc/delta.ogg"                         "14_ALERT_code_delta"
conv "$AUDIO/Misc/gamma.ogg"                         "15_ALERT_code_gamma"
conv "$AUDIO/Misc/epsilon.ogg"                       "16_ALERT_code_epsilon"

echo ""
echo "[MISC]"
conv "$AUDIO/Misc/narsie_rises.ogg"                  "17_MISC_narsie_rises"
conv "$AUDIO/Misc/ratvar_rises.ogg"                  "18_MISC_ratvar_rises"
conv "$AUDIO/Misc/ninja_greeting.ogg"                "19_MISC_ninja_greeting"
conv "$AUDIO/Misc/thief_greeting.ogg"                "20_MISC_thief_greeting"

echo ""
echo "[STATION EVENTS]"
conv "$AUDIO/StationEvents/blatantly_nuclear.ogg"    "21_EVENT_blatantly_nuclear"
conv "$AUDIO/StationEvents/sound_station_14.ogg"     "22_EVENT_sound_station_14"
conv "$AUDIO/StationEvents/countdown.ogg"            "23_EVENT_countdown"
conv "$AUDIO/StationEvents/running_out.ogg"          "24_EVENT_running_out"

echo ""
echo "[ANNOUNCEMENTS]"
conv "$AUDIO/Announcements/bloblarm.ogg"             "25_ANN_bloblarm"
conv "$AUDIO/Announcements/war.ogg"                  "26_ANN_war"
conv "$AUDIO/Announcements/aliens.ogg"               "27_ANN_aliens"
conv "$AUDIO/Announcements/sentience.ogg"            "28_ANN_sentience"
conv "$AUDIO/Announcements/shuttlecalled.ogg"        "29_ANN_shuttle_called"

echo ""
echo "[SFX]"
conv "$AUDIO/Effects/explosion1.ogg"                 "30_SFX_explosion1"
conv "$AUDIO/Effects/explosion2.ogg"                 "31_SFX_explosion2"
conv "$AUDIO/Effects/singularity.ogg"                "32_SFX_singularity"
conv "$AUDIO/Effects/singularity_form.ogg"           "33_SFX_singularity_form"
conv "$AUDIO/Effects/singularity_collapse.ogg"       "34_SFX_singularity_collapse"
conv "$AUDIO/Effects/tesla.ogg"                      "35_SFX_tesla"
conv "$AUDIO/Effects/tesla_consume.ogg"              "36_SFX_tesla_consume"
conv "$AUDIO/Effects/kaching.ogg"                    "37_SFX_kaching"
conv "$AUDIO/Effects/sadtrombone.ogg"                "38_SFX_sadtrombone"
conv "$AUDIO/Effects/hallelujah.ogg"                 "39_SFX_hallelujah"
conv "$AUDIO/Effects/slip.ogg"                       "40_SFX_slip"
conv "$AUDIO/Effects/church_bell1.ogg"               "41_SFX_church_bell"
conv "$AUDIO/Effects/flash_bang.ogg"                 "42_SFX_flash_bang"
conv "$AUDIO/Effects/bodyfall1.ogg"                  "43_SFX_bodyfall"
conv "$AUDIO/Effects/bone_rattle.ogg"                "44_SFX_bone_rattle"
conv "$AUDIO/Effects/metal_thud1.ogg"                "45_SFX_metal_thud"
conv "$AUDIO/Effects/metal_slam1.ogg"                "46_SFX_metal_slam"
conv "$AUDIO/Effects/sparks1.ogg"                    "47_SFX_sparks"
conv "$AUDIO/Effects/zzzt.ogg"                       "48_SFX_zzzt"
conv "$AUDIO/Effects/gib1.ogg"                       "49_SFX_gib"
conv "$AUDIO/Effects/chime.ogg"                      "50_SFX_chime"
conv "$AUDIO/Effects/Gasp/deathgasp_1.ogg"           "51_SFX_deathgasp"
conv "$AUDIO/Effects/Gasp/male_deathgasp_1.ogg"      "52_SFX_male_deathgasp"

echo ""
echo "[GUNS]"
conv "$AUDIO/Weapons/Guns/Gunshots/laser.ogg"        "53_GUN_laser"
conv "$AUDIO/Weapons/Guns/Gunshots/pistol.ogg"       "54_GUN_pistol"
conv "$AUDIO/Weapons/Guns/Gunshots/revolver.ogg"     "55_GUN_revolver"
conv "$AUDIO/Weapons/Guns/Gunshots/minigun.ogg"      "56_GUN_minigun"
conv "$AUDIO/Weapons/Guns/Gunshots/bang.ogg"         "57_GUN_bang"

echo ""
echo "[CREATURES]"
conv "$AUDIO/Animals/space_dragon_roar.ogg"          "58_CREATURE_space_dragon"
conv "$AUDIO/Animals/monkey_scream.ogg"              "59_CREATURE_monkey_scream"
conv "$AUDIO/Animals/wawa_exclaim.ogg"               "60_CREATURE_wawa_exclaim"
conv "$AUDIO/Animals/goose_honk.ogg"                 "61_CREATURE_goose_honk"
conv "$AUDIO/Animals/cerberus.ogg"                   "62_CREATURE_cerberus"

echo ""
echo "[VOICE / EMOTES]"
conv "$AUDIO/Voice/Human/wilhelm_scream.ogg"         "63_VOICE_wilhelm_scream"
conv "$AUDIO/Voice/Human/malescream_1.ogg"           "64_VOICE_malescream"
conv "$AUDIO/Voice/Human/manlaugh1.ogg"              "65_VOICE_manlaugh"
conv "$AUDIO/Effects/Emotes/clap1.ogg"               "66_EMOTE_clap"
conv "$AUDIO/Effects/Emotes/snap1.ogg"               "67_EMOTE_snap"
conv "$AUDIO/Effects/Emotes/salute.ogg"              "68_EMOTE_salute"

echo ""
echo "[MACHINES]"
conv "$AUDIO/Machines/vending_jingle.ogg"            "69_MACH_vending_jingle"
conv "$AUDIO/Machines/Nuke/nuke_alarm.ogg"           "70_MACH_nuke_alarm"
conv "$AUDIO/Machines/chime.ogg"                     "71_MACH_chime"

echo ""
echo "[TOYS / ITEMS]"
conv "$AUDIO/Items/Toys/sitcom_laugh.ogg"            "72_TOY_sitcom_laugh"
conv "$AUDIO/Items/Toys/weh.ogg"                     "73_TOY_weh"
conv "$AUDIO/Items/Toys/bee.ogg"                     "74_TOY_bee"
conv "$AUDIO/Items/airhorn.ogg"                      "75_ITEM_airhorn"
conv "$AUDIO/Items/bikehorn.ogg"                     "76_ITEM_bikehorn"

echo ""
echo "[MAGIC]"
conv "$AUDIO/Magic/fireball.ogg"                     "77_MAGIC_fireball"
conv "$AUDIO/Magic/disintegrate.ogg"                 "78_MAGIC_disintegrate"
conv "$AUDIO/Magic/rumble.ogg"                       "79_MAGIC_rumble"

echo ""
echo "Done. $(ls "$OUT"/*.wav 2>/dev/null | wc -l) WAV files in $OUT"
