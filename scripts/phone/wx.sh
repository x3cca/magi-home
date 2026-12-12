#!/bin/bash
# wx.sh app.apk... : build, sign, install the extra apps (Maya, wallpapers)
cd "$(dirname "$0")/../.."; . ./env.sh; . ./build/ver.sh ""; [ -d asm/port ] || ./lean.sh ./build/jw.sh >/dev/null || exit 1; CAP=900M ./lean.sh venv/bin/python build/wns.py || exit 1
CAP=900M ./lean.sh venv/bin/python build/wbuild_x.py "$@" 2>&1 | tail -3
for a in "$@"; do b=${a%.apk}; CAP=900M ./lean.sh ./build/sign.sh w/un_x/$a w/out_x; adbx install -r --no-streaming --bypass-low-target-sdk-block w/out_x/$b-aligned-signed.apk 2>&1 | tail -1; done
# a stopped app ignores the widgets' broadcasts, so wake it once
[[ "$*" == *NervStaff* ]] && adbx shell "am start -n jp.co.evangelion.nervagentapps/.NervStaffActivity >/dev/null; sleep 3; input keyevent HOME >/dev/null"
