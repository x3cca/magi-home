import zipfile,struct,sys,os
# build_all.sh (via ver.sh) sets these to stamp a version into the apps
VER=['--replace-version','--version-code',os.environ['VCODE'],'--version-name',os.environ['VNAME']] if os.environ.get('VNAME') else []
def parse(path):
    d=zipfile.ZipFile(path).read('AndroidManifest.xml')
    n,=struct.unpack_from('<I',d,16);fl,ss=struct.unpack_from('<II',d,24);base=8+ss;S=[]
    for i in range(n):
        p=base+struct.unpack_from('<I',d,36+4*i)[0]
        if fl&256:
            p+=2 if d[p]&128 else 1;p+=2 if d[p]&128 else 1;S.append(d[p:d.index(0,p)].decode())
        else:
            l,=struct.unpack_from('<H',d,p);S.append(d[p+2:p+2+2*l].decode('utf-16le'))
    ev=[];p=8
    while p<len(d):
        t,h,s=struct.unpack_from('<HHI',d,p)
        if t==0x102:
            nm,=struct.unpack_from('<I',d,p+20);c,=struct.unpack_from('<H',d,p+28);at=[]
            for k in range(c):
                ns,a,raw,_,_,ty,v=struct.unpack_from('<IIIHBBI',d,p+36+20*k)
                at.append((S[a],ns!=0xffffffff,ty,v,S[v] if ty==3 else None))
            ev.append(('s',S[nm],at))
        if t==0x103: ev.append(('e',S[struct.unpack_from('<I',d,p+20)[0]],None))
        p+=s
    return ev
if __name__=='__main__':
    for f in sys.argv[1:]:
        try: ev=parse(f)
        except Exception as e: continue
        m=[x for x in ev if x[0]=='s']; pk=[a[4] for a in m[0][2] if a[0]=='package'][0]
        if pk.startswith('jp.co.evangelion'):
            print(f.split('/')[-1],pk,[a[4] for x in m if x[1]=='uses-permission' for a in x[2]],[a[4] for x in m if x[1]=='uses-library' for a in x[2]])
