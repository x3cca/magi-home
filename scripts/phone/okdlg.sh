#!/bin/bash
# dismiss the one-time "built for an older Android" dialog, only if that is what has focus
cd "$(dirname "$0")/../.."; . ./env.sh
adbx shell dumpsys window | grep mCurrentFocus | grep -q DeprecatedTarget || exit 0
adbx shell uiautomator dump /data/local/tmp/u.xml >/dev/null; b=$(adbx shell cat /data/local/tmp/u.xml | grep -oE 'resource-id="android:id/button1"[^>]*bounds="\[[0-9]+,[0-9]+\]\[[0-9]+,[0-9]+\]"' | grep -oE '[0-9]+' | tail -4 | tr '\n' ' '); adbx shell rm /data/local/tmp/u.xml
set -- $b; [ -n "$4" ] && adbx shell input tap $((($1+$3)/2)) $((($2+$4)/2)) && echo dismissed
