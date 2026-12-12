"""obtainium.py : writes obtainium.json, the list of apps to import into Obtainium"""
import json
REPO='https://github.com/x3cca/magi-home'
APPS='''MAGIHome nervhome MAGI Home (launcher)
NervStaff nervagentapps NERV Staff
MemoPad memopad MAGI Memo Pad
AnalogClock analogclock NERV Clock
EvaDigitalClockWidget digitalclock NERV Date / Time
EvaCalendarWidget calendar NERV Calendar
BatteryReceiver batteryreceiver NERV Battery
EvaCPUWidget cpucounter NERV CPU
EvaMemoryWidget memorycounter NERV Memory
EvaStorageCounterWidget storagecounter NERV Storage
EvaAntennaLevelWidget antennareceiver NERV Antenna Level
EvaDetectEarphoneWidget earphonedetector NERV Earphone
EvaDetectUSBWidget usbdetector NERV USB
EvaGoogle googletoolbar NERV Google Search
EvaNewsReceiver evanewsreceiver NERV News
EvaWeather evaweather NERV Weather
LocationReceiver locationreceiver NERV Location
EvaUserPhoneNoWidget telephonenumber NERV Phone Number
magiUniqueId uniquenumber MAGI Unique ID'''
out=[]
for l in APPS.split('\n'):
    f,p,n=l.split(' ',2)
    out.append(dict(id='jp.co.evangelion.'+p,url=REPO,author='x3cca',name=n,preferredApkIndex=0,
        additionalSettings=json.dumps(dict(apkFilterRegEx=r'^%s\.apk$'%f,versionDetection=True,fallbackToOlderReleases=True,appName=n)),allowIdChange=False,pinned=False))
assert len(out)==19
json.dump({'apps':out},open('obtainium.json','w'),indent=1)

# Keep the multi-app link below 8 KiB for browsers and HTTP servers.
# Omit default fields and duplicate names from the import file.
from pathlib import Path
from urllib.parse import quote
def compact(obj):
    return json.dumps(obj, separators=(',', ':'))

apps = []
for app in out:
    entry = {key: app[key] for key in ('id', 'url', 'author', 'name')}
    settings = json.loads(app['additionalSettings'])
    del settings['appName']
    entry['additionalSettings'] = compact(settings)
    apps.append(entry)
url = 'https://apps.obtainium.imranr.dev/redirect?r=obtainium://apps/' + quote(compact(apps), safe=':/,$')
assert len(url) < 8000
readme = Path('README.md')
marker = '[install-all]: '
body, sep, old = readme.read_text().partition(marker)
assert sep and '\n' not in old.strip()
readme.write_text(body + marker + url + '\n')
