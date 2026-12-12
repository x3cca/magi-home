#!/bin/bash
# wsign.sh app...: sign + install the vector builds of these widgets
cd "$(dirname "$0")/../.."; . ./env.sh
for a in "$@"; do f=$(ls w/un_vector/$a*.apk); b=$(basename $f .apk)
./lean.sh ./build/sign.sh $f w/out_vector
adbx install -r --no-streaming --bypass-low-target-sdk-block w/out_vector/$b-aligned-signed.apk 2>&1 | tail -1; done
