#!/bin/bash
# pages.sh NAME [n]: open the NERV launcher, save nshots/NAME_k.png of n screens. Only captures while the NERV launcher is in front; never presses HOME.
cd "$(dirname "$0")/../.."; . ./env.sh
front(){ adbx shell dumpsys window | grep mCurrentFocus | grep -q 'evangelion.nervhome/'; }
adbx shell am start -n jp.co.evangelion.nervhome/.Launcher >/dev/null; sleep 2
D=$(adbx shell dumpsys SurfaceFlinger --display-id | awk '/port=0/{print $2}')
for k in $(seq 0 $((${2:-3}-1))); do front || { echo "launcher not in front, stopping"; exit 1; }
  adbx exec-out screencap -p -d $D > nshots/$1_$k.png
  adbx shell input swipe 1700 1100 400 1100 180; sleep 2; done
