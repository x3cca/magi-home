#!/bin/bash
# Java helpers -> smali
cd "$(dirname "$0")/.."; rm -rf jcls jdex jsm; mkdir jcls jdex
java -jar tools/ecj.jar -nowarn -source 8 -target 8 -bootclasspath tools/android.jar -d jcls $(find java stubs -name '*.java') || exit 1
java -cp tools/r8.jar com.android.tools.r8.D8 --min-api 24 --lib tools/android.jar --output jdex $(find jcls -path '*port*' -name '*.class' -o -name 'PortAnim*.class') || exit 1
java -jar tools/baksmali.jar d -o jsm jdex/classes.dex && cp -r jsm/* smali/ && find jsm -name '*.smali'
