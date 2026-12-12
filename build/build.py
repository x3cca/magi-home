import zipfile,struct,subprocess,sys,os
W=os.path.dirname(os.path.dirname(os.path.abspath(__file__))); VER=['--replace-version','--version-code',os.environ['VCODE'],'--version-name',os.environ['VNAME']] if os.environ.get('VNAME') else []   # repo root (this file lives in build/); build_all.sh (via build/ver.sh) sets the version
r=lambda *a: subprocess.run(a,check=True,cwd=W)
r('tools/prebuilt/linux/aapt2','link','--manifest','AndroidManifest.xml','-I','tools/prebuilt/android-framework.jar','-o','man.apk',*VER)
m=zipfile.ZipFile(W+'/man.apk').read('AndroidManifest.xml')
for a,b in ((0x01080093,0x7f020067),(0x01030005,0x7f0e0005)):
    a=struct.pack('<I',a); assert m.count(a)==1,(a,m.count(a)); m=m.replace(a,struct.pack('<I',b))
r('java','-jar','tools/smali.jar','a','-j','1','-a','15','-o','classes.dex','smali')
src=zipfile.ZipFile(W+'/apps/MAGIHome-release.apk'); out=zipfile.ZipFile(W+'/unsigned.apk','w')
ns={}; exec(open(W+'/build/patches.py').read(),ns); PATCH=ns['PATCH']   # no silent fallback: a missing patches.py is a broken build, not an unpatched one
def arsc640(d):
    d=bytearray(d); n=0; ids={}
    def walk(p,e,names):
        nonlocal n
        while p<e:
            t,hs,sz=struct.unpack_from('<HHI',d,p)
            if t==0x0200:
                q=p+struct.unpack_from('<I',d,p+12+256)[0]; cnt,=struct.unpack_from('<I',d,q+8); u8=struct.unpack_from('<I',d,q+16)[0]&256; st,=struct.unpack_from('<I',d,q+20); nm=[]
                for k in range(cnt):
                    s=q+st+struct.unpack_from('<I',d,q+28+4*k)[0]
                    if u8: nm.append(d[s+2:s+2+d[s+1]].decode())
                    else: l,=struct.unpack_from('<H',d,s); nm.append(d[s+2:s+2+2*l].decode('utf-16le'))
                walk(p+hs,p+sz,nm)
            if t==0x0201 and names[d[p+8]-1]=='drawable':
                o=p+20+14
                if struct.unpack_from('<H',d,o)[0]==320: struct.pack_into('<H',d,o,640); n+=1
            p+=sz
    walk(struct.unpack_from('<H',d,2)[0],len(d),None); assert n==1,n; return bytes(d)
for i in src.infolist():
    if i.filename.startswith('META-INF/'): continue
    d=src.read(i)
    if i.filename=='AndroidManifest.xml': d=m
    if i.filename in PATCH: d=PATCH[i.filename](d)
    hi=W+'/hires/'+os.path.basename(i.filename)
    if i.filename.startswith('res/drawable-xhdpi/') and os.path.exists(hi): d=open(hi,'rb').read()
    if i.filename=='resources.arsc': d=arsc640(d)
    out.writestr(i.filename,d,zipfile.ZIP_STORED if i.filename=='resources.arsc' else i.compress_type)
for b,_,fs in os.walk(W+'/extra'):
    for f in fs: out.write(os.path.join(b,f),os.path.relpath(os.path.join(b,f),W+'/extra'))
out.write(W+'/classes.dex','classes.dex',zipfile.ZIP_DEFLATED); out.close()
