#!/bin/bash
# rec.sh "<input cmds>" secs : record + contact sheets in fr/
cd "$(dirname "$0")/../.."; . ./env.sh; D=$(adbx shell dumpsys SurfaceFlinger --display-id | awk "/port=${3:-1}/{print \$2}")
adbx shell "screenrecord ${SZ:+--size $SZ} --display-id $D --time-limit ${2:-4} /data/local/tmp/r.mp4 & sleep 1.2; $1; wait"; adbx pull /data/local/tmp/r.mp4 r.mp4 >/dev/null; adbx shell rm /data/local/tmp/r.mp4; rm -rf fr; mkdir fr
ffmpeg -v quiet -i r.mp4 -map 0:v:0 -vf "select='not(mod(n,${4:-6}))',scale=${5:-210}:-1,tile=${6:-9x2}" -fps_mode passthrough fr/%02d.png; ls fr
ffprobe -v error -select_streams v:0 -show_entries frame=pts_time -of csv=p=0 r.mp4 | awk -F, 'p{d=$1-p; n++; if(d<.010)a++; else if(d<.018)b++; else c++}{p=$1}END{print n" frames: <10ms "a", <18ms "b", slower "c}'
