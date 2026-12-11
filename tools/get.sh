#!/bin/bash
# get.sh : fetch the build tools that are too big for git (checked against known hashes)
set -euo pipefail; cd "$(dirname "$0")"
get(){ if ! echo "$3  $1" | sha256sum -c --quiet 2>/dev/null; then curl -fsSL --retry 3 -o "$1" "$2"; echo "$3  $1" | sha256sum -c --quiet; fi; }
get ecj.jar https://repo1.maven.org/maven2/org/eclipse/jdt/ecj/3.38.0/ecj-3.38.0.jar 97c566b120009c203a2fc8b291f4a9adbc171cf1ccb70f06f6b4e1828c00ce8e
get r8.jar https://dl.google.com/android/maven2/com/android/tools/r8/8.5.35/r8-8.5.35.jar 4733945987ee0a840fafc34080b135259e01678412e07212b23f706334290294
get signer.jar https://github.com/patrickfav/uber-apk-signer/releases/download/v1.3.0/uber-apk-signer-1.3.0.jar e1299fd6fcf4da527dd53735b56127e8ea922a321128123b9c32d619bba1d835
if ! [ -s android.jar ]; then
  get plat.zip https://dl.google.com/android/repository/platform-34-ext7_r03.zip 16fdb74c55e59ae3ef52def135aec713508467bd56d7dabcd8c9be31fa8b20f3
  unzip -qoj plat.zip android-34/android.jar; fi
if ! [ -s prebuilt/linux/aapt2 ]; then
  get apktool.jar https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423
  unzip -qo apktool.jar prebuilt/linux/aapt2 prebuilt/android-framework.jar; chmod +x prebuilt/linux/aapt2; fi
