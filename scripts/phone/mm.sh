#!/bin/bash
# mm.sh : rebuild + install the memo app
cd "$(dirname "$0")/../.."; . ./env.sh; . ./build/ver.sh; CAP=900M ./lean.sh ./build/jw.sh >/tmp/jw.log 2>&1 || { tail -20 /tmp/jw.log; exit 1; };  rm -f asm/jp/co/evangelion/memopad/MemoPadProvider*.smali
CAP=900M ./lean.sh venv/bin/python build/memo.py && ./scripts/phone/wsign.sh MemoPad
