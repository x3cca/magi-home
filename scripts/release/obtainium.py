"""obtainium.py : writes obtainium.json, the list of apps to import into Obtainium"""
import json,os
ROOT=os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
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
json.dump({'apps':out},open(ROOT+'/obtainium.json','w'),indent=1)

# GitHub strips custom schemes from README links. Serve the import from Pages.
from pathlib import Path
Path(ROOT+'/docs/obtainium.json').write_bytes(Path(ROOT+'/obtainium.json').read_bytes())
