#!/bin/bash
# sign.sh IN OUTDIR : sign an apk (or a folder of them) with our key. The key (port.jks) and its password (.kspass) are never in git;
# phones refuse updates signed with any other key, so keep a backup of both.
cd "$(dirname "$0")/.."; P=${KS_PASS:-$(cat .kspass)}
java -jar tools/signer.jar -a "$1" -o "$2" --allowResign --ks port.jks --ksAlias port --ksPass "$P" --ksKeyPass "$P" 2>&1 | grep -iE 'success|error|fail|exception'
