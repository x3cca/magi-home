#!/bin/bash
# snapw.sh NAME : screenshot of whichever display is active, only while a NERV wallpaper app is in front
cd "$(dirname "$0")/../.."; . ./env.sh
front(){ adbx shell dumpsys window | grep mCurrentFocus | grep -q nervwallpaper; }
port=1; adbx shell dumpsys device_state | grep mCommittedState | grep -q OPENED && port=0
D=$(adbx shell dumpsys SurfaceFlinger --display-id | awk "/port=$port/{print \$2}")
front || { echo not in front; exit 1; }
adbx exec-out screencap -p -d $D > nshots/$1.png; front || { rm nshots/$1.png; echo left; exit 1; }
