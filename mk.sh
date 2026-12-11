#!/bin/bash
cd "$(dirname "$0")"; . ./ver.sh; python3 -I build.py && rm -rf out && ./sign.sh unsigned.apk out; ls out
