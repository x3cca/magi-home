#!/bin/bash
# t_ns.sh 'adb shell cmds' NAME [wait] : act in NERV Staff (only if an Eva app is in front), then screenshot to nshots/NAME.png and a half-size copy NAME_s.png
cd "$(dirname "$0")/../.."; . ./env.sh
adbx shell "dumpsys window | grep mCurrentFocus | grep -q jp.co.evangelion || { echo NOT-EVA; exit 1; }; $1; sleep ${3:-2}" || exit 1
./scripts/phone/snap.sh $2 && venv/bin/python -c "
from PIL import Image; i=Image.open('nshots/$2.png'); i.resize((i.size[0]//2,i.size[1]//2)).save('nshots/$2_s.png')"
