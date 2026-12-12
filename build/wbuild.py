import sys,os,zipfile,struct,subprocess
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from xml.sax.saxutils import quoteattr
import wman
D='apps/'; FW='tools/prebuilt/android-framework.jar'
PH={'icon':('@android:drawable/sym_def_app_icon',0x01080093),'theme':('@android:style/Theme',0x01030005),'resource':('@android:drawable/ic_menu_add',0x01080033),'label':('@android:string/untitled',0x0104000f)}
DROP={'uses-library','uses-sdk','supports-screens','compatible-screens','supports-gl-texture'}
OKATTR={'name','label','icon','theme','resource','value','permission','process','launchMode','screenOrientation','stateNotNeeded','clearTaskOnLaunch','authorities','configChanges','windowSoftInputMode','excludeFromRecents','noHistory','taskAffinity','scheme','host','mimeType','priority','enabled'}
os.makedirs('w/un',exist_ok=True)
import glob
for f in glob.glob('w/un/*'): os.remove(f)
names=[l.split()[0] for l in open('w/list.txt')]
skip=('MAGIHome','NervStaff','3DContents','attack_of','EvaDecomail')
for apk in names:
    if apk.startswith(skip): continue
    b=apk[:-4]; order={k:[] for k in PH}; out=[]; dropd=0
    for kind,tag,at in wman.parse(D+apk):
        if tag in DROP: continue
        if kind=='e': out.append('</%s>'%tag); continue
        s='<'+tag
        if tag=='manifest': s+=' xmlns:android="http://schemas.android.com/apk/res/android"'
        for n,ns,ty,v,st in at:
            if tag=='manifest':
                if n=='package': s+=' package=%s'%quoteattr(st)
                if n=='versionCode': s+=' android:versionCode="%d"'%v
                if n=='versionName' and st: s+=' android:versionName=%s'%quoteattr(st)
                continue
            if n not in OKATTR: continue
            if ty==1:
                if n in PH: s+=' android:%s="%s"'%(n,PH[n][0]); order[n].append(v)
                elif n in('label','value'): s+=' android:%s="@0x%08x"'%(n,v)
            elif ty==3: s+=' android:%s=%s'%(n,quoteattr(st))
            elif ty==0x12: s+=' android:%s="%s"'%(n,'true' if v else 'false')
            elif n=='screenOrientation': s+=' android:screenOrientation="%s"'%{0:'landscape',1:'portrait'}.get(v,'unspecified')
            elif ty in(0x10,0x11): s+=' android:%s="%s"'%(n,hex(v) if ty==0x11 else v)
        if tag=='application': s+=' android:allowBackup="false"'
        out.append(s+'>')
        if tag=='manifest': out.append('<uses-sdk android:minSdkVersion="23" android:targetSdkVersion="25"/>')
    if any(line.startswith('<service ') for line in out):
        out.insert(out.index('</application>'), '<activity android:name="port.KSetup" android:exported="false" android:excludeFromRecents="true" android:theme="@android:style/Theme.Translucent.NoTitleBar"/>')
        if b.startswith('LocationReceiver'):
            out.insert(1, '<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>')
        out.insert(out.index('</application>'), '<service android:name="port.KStart" android:permission="android.permission.BIND_JOB_SERVICE"/>')
    m='w/%s.xml'%b; open(m,'w').write('\n'.join(out))
    r=subprocess.run(['tools/prebuilt/linux/aapt2','link','--manifest',m,'-I',FW,'-o','w/m.apk']+wman.VER,capture_output=True,text=True)
    if r.returncode: print(b,r.stderr[:600]); continue
    d=bytearray(zipfile.ZipFile('w/m.apk').read('AndroidManifest.xml'))
    for k,(_,pid) in PH.items():
        pos=0; pat=b'\x08\0\0\x01'+struct.pack('<I',pid)
        for v in order[k]:
            q=d.find(pat,pos); assert q>=0,(b,k); d[q+4:q+8]=struct.pack('<I',v); pos=q+8
        assert d.find(pat,pos)<0,(b,k)
    subprocess.run(['java','-jar','tools/smali.jar','a','-j','1','-a','15','-o','w/classes.dex','w/'+b],check=True,stderr=subprocess.DEVNULL)
    z=zipfile.ZipFile(D+apk); o=zipfile.ZipFile('w/un/%s.apk'%b,'w')
    for i in z.infolist():
        if i.filename.startswith('META-INF/'): continue
        o.writestr(i.filename,bytes(d) if i.filename=='AndroidManifest.xml' else z.read(i),0 if i.filename=='resources.arsc' else i.compress_type)
    o.write('w/classes.dex','classes.dex',8); o.close()
print(len(os.listdir('w/un')),'built')
