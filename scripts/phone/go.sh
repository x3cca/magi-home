#!/bin/bash
# full launcher rebuild + install
cd "$(dirname "$0")/../.."; . ./env.sh
./lean.sh python3 -I build/patch3.py >/tmp/p3.log 2>&1 || { tail -25 /tmp/p3.log; exit 1; }
CAP=900M ./lean.sh ./build/mk.sh 2>&1 | grep -iE "error|Successf|Invalid|Trace"
adbx install -r --no-streaming out/*.apk | tail -1; adbx shell 'logcat -c; input keyevent HOME >/dev/null; sleep 6; logcat -d -b crash | grep -v adbd | tail -5'
# Android sometimes leaves the new launcher's process start pending forever after an update: restart it
adbx shell 'pidof jp.co.evangelion.nervhome >/dev/null || { echo "launcher did not start: restarting it"; am force-stop jp.co.evangelion.nervhome; am start -a android.intent.action.MAIN -c android.intent.category.HOME -n jp.co.evangelion.nervhome/.Launcher >/dev/null; }'
