#!/bin/bash
# ft.sh wait : reload the launcher, wait, swipe forward twice and back, record -> r_<wait>.mp4 + diff
cd "$(dirname "$0")/../.."; . ./env.sh; D=$(adbx shell dumpsys SurfaceFlinger --display-id | awk "/port=1/{print \$2}")
adbx shell "am force-stop jp.co.evangelion.nervhome; sleep 0.7; input keyevent HOME; sleep $1; screenrecord --display-id $D --time-limit 9 /data/local/tmp/r.mp4 & sleep $1; sleep 2.2; input swipe 900 1700 150 1700 600; sleep 1.5; input swipe 900 1700 150 1700 300; sleep 1.5; input swipe 150 1700 900 1700 300; sleep 1; input swipe 150 1700 900 1700 300; wait"
adbx pull /data/local/tmp/r.mp4 r.mp4 >/dev/null; adbx shell rm /data/local/tmp/r.mp4; cp r.mp4 r_$1.mp4; timeout 60 venv/bin/python scripts/experiments/diff.py
