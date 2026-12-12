import sys,os,zipfile,struct,subprocess
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from xml.sax.saxutils import quoteattr
import wman
args=sys.argv[1:]; sys.argv=['x','vector','none']; sys.path.insert(0,'vec')
import wbuild2,nswide as wide
def ax(fn,d): return wide.layout(wbuild2.axml(d)[0],fn) if fn.startswith('res/layout') else d
def tr(fn,d):
    import en
    return en.asset(fn,d) if fn.startswith('assets/') else en.pool(d) if fn.startswith('res/layout') else d
D='apps/'; FW='tools/prebuilt/android-framework.jar'
SRC={'NervStaff-release':'w/NervStaff-port'}
PH={'icon':('@android:drawable/sym_def_app_icon',0x01080093),'theme':('@android:style/Theme',0x01030005),'resource':('@android:drawable/ic_menu_add',0x01080033)}
DROP={'uses-library','uses-sdk','supports-screens','compatible-screens','supports-gl-texture'}
OKATTR={'name','label','icon','theme','resource','value','permission','process','launchMode','screenOrientation','stateNotNeeded','clearTaskOnLaunch','authorities','configChanges','windowSoftInputMode','excludeFromRecents','noHistory','taskAffinity','scheme','host','mimeType','priority','enabled'}
os.makedirs('w/un_x',exist_ok=True)
import glob

names=args
skip=()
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
            elif n=='screenOrientation': s+=' android:screenOrientation="%s"'%('unspecified' if v==1 and 'Nerv' in apk else {0:'landscape',1:'portrait'}.get(v,'unspecified'))   # a fixed portrait gets squeezed to a narrow strip on the unfolded screen
            elif n=='launchMode': s+=' android:launchMode="%s"'%['standard','singleTop','singleTask','singleInstance'][v]
            elif n=='windowSoftInputMode': s+=' android:windowSoftInputMode="stateAlwaysHidden|adjustPan"'
            elif n=='configChanges': pass
            elif ty in(0x10,0x11): s+=' android:%s="%s"'%(n,hex(v) if ty==0x11 else v)
        if tag=='application': s+=' android:allowBackup="false"'
        out.append(s+'>')
        if tag=="manifest":
            out.append('<uses-sdk android:minSdkVersion="23" android:targetSdkVersion="25"/>')
            out += ['<uses-permission android:name="android.permission.%s"/>'%q for q in ('SYSTEM_ALERT_WINDOW','POST_NOTIFICATIONS')] if 'Nerv' in apk else []
    m='w/%s.xml'%b; open(m,'w').write('\n'.join(out))
    s=open(m).read().replace('"@0x7f080000"','"NERV Staff"').replace('"@0x7f080001"','"Alarm"') if 'Nerv' in apk else open(m).read(); open(m,'w').write(s)
    r=subprocess.run(['tools/prebuilt/linux/aapt2','link','--manifest',m,'-I',FW,'-o','w/m.apk']+wman.VER,capture_output=True,text=True)
    if r.returncode: print(b,r.stderr[:600]); continue
    d=bytearray(zipfile.ZipFile('w/m.apk').read('AndroidManifest.xml'))
    for k,(_,pid) in PH.items():
        pos=0; pat=b'\x08\0\0\x01'+struct.pack('<I',pid)
        for v in order[k]:
            q=d.find(pat,pos); assert q>=0,(b,k); d[q+4:q+8]=struct.pack('<I',v); pos=q+8
        assert d.find(pat,pos)<0,(b,k)
    if 'Nerv' in apk:
        sys.path.insert(0,'en'); import en,shutil
        shutil.rmtree('w/NervStaff-en',ignore_errors=True); shutil.copytree(SRC[b],'w/NervStaff-en'); SRC[b]='w/NervStaff-en'; en.smali(SRC[b])
    subprocess.run(['java','-jar','tools/smali.jar','a','-j','1','-a','24','-o','w/classes.dex',SRC.get(b,'w/'+b)],check=True,stderr=subprocess.DEVNULL)
    z=zipfile.ZipFile(D+apk); o=zipfile.ZipFile('w/un_x/%s.apk'%b,'w')
    for i in z.infolist():
        if i.filename.startswith('META-INF/'): continue
        hi='sr/out/'+os.path.basename(i.filename)
        if 'Nerv' in apk and os.path.exists(hi.replace('sr/','en/')): hi=hi.replace('sr/','en/')
        if 'Nerv' in apk and i.filename.startswith('res/drawable-hdpi/') and (os.path.exists(hi) or os.path.basename(i.filename)[:-4] in wide.MID): o.writestr(i.filename,wide.png(os.path.basename(i.filename)[:-4],open(hi,'rb').read() if os.path.exists(hi) else z.read(i)),0); continue
        if 'Nerv' in apk and i.filename=='resources.arsc': wbuild2.DRAW=[255]; o.writestr(i.filename,wbuild2.arsc(en.pool(z.read(i))),0); continue
        o.writestr(i.filename,bytes(d) if i.filename=='AndroidManifest.xml' else ax(i.filename,tr(i.filename,z.read(i)) if 'Nerv' in apk else z.read(i)),0 if i.filename=='resources.arsc' else i.compress_type)
    if 'Nerv' in apk: o.write('en/calls.txt','assets/calls.txt',8)
    o.write('w/classes.dex','classes.dex',8); o.close()
print(len(os.listdir('w/un_x')),'built')
