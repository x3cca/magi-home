#!/bin/bash
cd "$(dirname "$0")/../.."; . ./env.sh; D=$(adbx shell dumpsys SurfaceFlinger --display-id | awk "/port=${2:-0}/{print \$2}"); adbx exec-out screencap -p -d $D > $1.png; venv/bin/python -c "
from PIL import Image; im=Image.open('$1.png').convert('RGB'); im.thumbnail((700,700)); im.save('$1_s.png')"
