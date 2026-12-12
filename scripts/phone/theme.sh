#!/bin/bash
# theme.sh SEED STYLE : set the phone's Material You palette. Undo: ./theme.sh restore
cd "$(dirname "$0")/../.."; . ./env.sh
if [ "$1" = restore ]; then J=$(head -1 theme_before.txt); else J='{"android.theme.customization.color_source":"preset","android.theme.customization.theme_style":"'$2'","android.theme.customization.system_palette":"'$1'","android.theme.customization.accent_color":"'$1'"}'; fi
adbx shell "settings put secure theme_customization_overlay_packages '$J'"
