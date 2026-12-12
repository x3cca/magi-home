#!/bin/bash
# build_all.sh [VERSION] : build and sign every app -> dist/
set -euo pipefail; cd "$(dirname "$0")"; . ./build/ver.sh "${1:-}"; tools/get.sh
PY=python3; [ -x venv/bin/python ] && PY=venv/bin/python   # drawing new artwork needs venv; a plain python3 is enough otherwise
rm -rf dist w/all w/un w/un_vector w/un_x; mkdir -p w/all
echo "== launcher"; python3 -I build/patch3.py >/dev/null; python3 -I build/build.py; mv unsigned.apk w/all/MAGIHome.apk
echo "== widgets"; ./build/jw.sh >/dev/null; rm -f asm/jp/co/evangelion/memopad/MemoPadProvider*.smali
$PY build/wbuild.py; $PY build/wbuild2.py vector; $PY build/memo.py; cp w/un_vector/*.apk w/all/
echo "== NERV Staff"; $PY build/wns.py; $PY build/wbuild_x.py NervStaff-release.apk; cp w/un_x/NervStaff-release.apk w/all/
python3 build/check_labels.py w/all/*.apk
python3 build/check_helpers.py w/all/*.apk
echo "== sign"; ./build/sign.sh w/all dist
cd dist; for f in *-aligned-signed.apk; do n=${f%-aligned-signed.apk}; mv "$f" "${n%-release}.apk"; done; rm -f *.idsig
n=$(ls ./*.apk | wc -l); [ "$n" = 19 ] || { echo "expected 19 apps, got $n"; exit 1; }; ls -l
