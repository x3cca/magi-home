#!/bin/bash
cd "$(dirname "$0")/../.."; . ./env.sh; ./build/mk.sh 2>&1 | grep -iE 'error|fail|exception|successfully' ; adbx install -r out/*.apk 2>&1 | tail -1; adbx logcat -c; adbx shell am start -n jp.co.evangelion.nervhome/.Launcher >/dev/null; sleep 6
D=$(adbx shell dumpsys SurfaceFlinger --display-id | awk '/ORIGINAL|REPLACED/{print $2}'); adbx exec-out screencap -p -d $D > shot.png; file shot.png
P=$(adbx shell pidof jp.co.evangelion.nervhome); echo "pid=$P"; adbx shell dumpsys activity activities | grep -m1 topResumedActivity; adbx logcat -d -b crash | tail -30; [ -n "$P" ] && adbx logcat -d --pid=$P -v brief '*:W' | tail -30
