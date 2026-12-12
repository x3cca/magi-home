#!/bin/bash
# jw.sh: compile japps/ helpers -> asm/port/*.smali
cd "$(dirname "$0")/.."; rm -rf jacls jadex jasm; mkdir -p jacls jadex asm/port
java -jar tools/ecj.jar -nowarn -source 8 -target 8 -bootclasspath tools/android.jar -d jacls $(find japps -name '*.java') || exit 1
java -cp tools/r8.jar com.android.tools.r8.D8 --min-api 24 --lib tools/android.jar --output jadex $(find jacls -name '*.class') && java -jar tools/baksmali.jar d -o jasm jadex/classes.dex && cp -r jasm/* asm/ && ls asm/port
