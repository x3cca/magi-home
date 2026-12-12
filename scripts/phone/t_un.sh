#!/bin/bash
# t_un.sh NAME SECS "steps" : reload the unfolded launcher, record while swiping. steps: l/r = swipe left/right (l:250 = ms long). Every swipe first checks that the launcher is in front.
cd "$(dirname "$0")/../.."; . ./env.sh
adbx shell dumpsys device_state | grep mCommittedState | grep -q OPENED || { echo not unfolded; exit 1; }
adbx shell dumpsys window | grep mCurrentFocus | grep -q 'evangelion.nervhome' || { echo not in front; exit 1; }
D=$(adbx shell dumpsys SurfaceFlinger --display-id | awk '/port=0/{print $2}')
G='ok(){ dumpsys window | grep mCurrentFocus | grep -q evangelion.nervhome; }; '
[ -n "$NORELOAD" ] || G+='am force-stop jp.co.evangelion.nervhome; sleep .7; input keyevent HOME; sleep 5; '
S=
for s in $3; do ms=${s#*:}; [ "$ms" = "$s" ] && ms=250
 case $s in l*) c="1500 1300 500 1300 $ms";; r*) c="500 1300 1500 1300 $ms";; esac
 S+="ok && input swipe $c; sleep ${GAP:-1}; "; done
adbx shell "$G screenrecord --size 1038x1076 --bit-rate 20M --display-id $D --time-limit $2 /data/local/tmp/r.mp4 & sleep 2; $S wait"; 
adbx pull /data/local/tmp/r.mp4 t/$1.mp4 >/dev/null; adbx shell rm /data/local/tmp/r.mp4; ls -la t/$1.mp4
