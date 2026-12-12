"""Check the names Android will display in each packaged APK."""
import re
import subprocess
import sys


def dump(apk, *args):
    return subprocess.check_output(
        ['tools/prebuilt/linux/aapt2', 'dump', *args, apk], text=True)


for apk in sys.argv[1:]:
    badging = dump(apk, 'badging')
    labels = re.findall(r"^application-label(?:-[^:]+)?:'(.*)'$", badging, re.M)
    if not re.search(r"^application-label:'", badging, re.M) or any(
            not name.strip() or name.startswith('@0x') for name in labels):
        sys.exit(f'{apk}: missing or unresolved app name')
    manifest = dump(apk, 'xmltree', '--file', 'AndroidManifest.xml')
    for line in manifest.splitlines():
        if 'android:label(' in line and ('="@0x' in line or '=@0x0104000f' in line):
            sys.exit(f'{apk}: placeholder label: {line.strip()}')
