#!/bin/bash
# full launcher rebuild + install
cd "$(dirname "$0")"; . ./env.sh
./lean.sh python3 -I patch3.py >/tmp/p3.log 2>&1 || { tail -25 /tmp/p3.log; exit 1; }
CAP=900M ./lean.sh ./mk.sh 2>&1 | grep -iE "error|Successf|Invalid|Trace"
adbx install -r --no-streaming out/*.apk | tail -1; adbx shell 'logcat -c; input keyevent HOME >/dev/null; sleep 6; logcat -d -b crash | grep -v adbd | tail -5'
