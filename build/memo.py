"""New manifest (label, launcher entry) for the memo app, then the usual widget build with the new editor laid over the old class"""
import wman,sys,os,re,struct,subprocess,zipfile,glob,shutil
m=open('w/MemoPad-release.xml').read()
m=re.sub(r'android:label="[^"]*"', 'android:label="MAGI Memo Pad"', m)
m=m.replace('android:screenOrientation="portrait">','android:screenOrientation="unspecified" android:launchMode="singleTask" android:configChanges="orientation|screenSize|smallestScreenSize|screenLayout|keyboardHidden|density" android:theme="@android:style/Theme.DeviceDefault.NoActionBar">\n<intent-filter><action android:name="android.intent.action.MAIN"/><category android:name="android.intent.category.LAUNCHER"/></intent-filter>')
open('w/memo.xml','w').write(m)
subprocess.run(['tools/prebuilt/linux/aapt2','link','--manifest','w/memo.xml','-I','tools/prebuilt/android-framework.jar','-o','w/m.apk']+wman.VER,check=True)
d=bytearray(zipfile.ZipFile('w/m.apk').read('AndroidManifest.xml'))
for pid,v in((0x01080093,0x7f020003),(0x01080033,0x7f040000)):
    q=d.find(b'\x08\0\0\x01'+struct.pack('<I',pid)); assert q>=0; d[q+4:q+8]=struct.pack('<I',v)
src='w/un/MemoPad-release.apk'; z=zipfile.ZipFile(src); o=zipfile.ZipFile('w/m2.apk','w')
for i in z.infolist(): o.writestr(i.filename,bytes(d) if i.filename=='AndroidManifest.xml' else z.read(i),i.compress_type)
o.close(); os.replace('w/m2.apk',src)
sys.argv=['x','vector','MemoPad']; sys.path.insert(0,'build'); import wbuild2 as B
old=shutil.copytree
def ct(a,b):
    shutil.copytree=old; r=old(a,b)
    if a.endswith('MemoPad-release'): os.remove(b+'/jp/co/evangelion/memopad/MemoPadActivity.smali')
    return r
run=B.subprocess.run
def go(c,**k):
    if 'a' in c: [shutil.copy(x,'w/tmp/jp/co/evangelion/memopad/') for x in glob.glob('asm/jp/co/evangelion/memopad/*.smali')]
    return run(c,**k)
shutil.copytree=ct; B.subprocess.run=go; B.build(src)
