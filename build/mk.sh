#!/bin/bash
cd "$(dirname "$0")/.."; . ./build/ver.sh; python3 -I build/build.py && rm -rf out && ./build/sign.sh unsigned.apk out; ls out
