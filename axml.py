import zipfile,struct,sys
d=zipfile.ZipFile(sys.argv[1]).read(sys.argv[2])
n,=struct.unpack_from('<I',d,16);fl,ss=struct.unpack_from('<II',d,24);base=8+ss;S=[]
for i in range(n):
    p=base+struct.unpack_from('<I',d,36+4*i)[0]
    if fl&256:
        p+=2 if d[p]&128 else 1;p+=2 if d[p]&128 else 1;S.append(d[p:d.index(0,p)].decode('utf8','replace'))
    else:
        l,=struct.unpack_from('<H',d,p);S.append(d[p+2:p+2+2*l].decode('utf-16le','replace'))
p=8;ids=[]
while p<len(d):
    t,h,s=struct.unpack_from('<HHI',d,p)
    if t==0x180: ids=struct.unpack_from('<%dI'%((s-8)//4),d,p+8)
    if t==0x102:
        nm,=struct.unpack_from('<I',d,p+20);c,=struct.unpack_from('<H',d,p+28);o=[]
        for k in range(c):
            _,a,raw,_,_,ty,v=struct.unpack_from('<IIIHBBI',d,p+36+20*k)
            o.append('%s=%s'%(S[a],S[raw] if raw!=0xffffffff else hex(v)))
        print('<'+S[nm],' '.join(o))
    if t==0x103: print('</')
    p+=s
