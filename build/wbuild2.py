"""wbuild2.py vector|sharp [app...] : take the ported widgets in w/un, swap in 2x artwork + crisp text -> w/un_<mode>"""
import sys,os,io,re,struct,zipfile,subprocess,shutil,glob,json,zlib
sys.path[:0]=['vec','build']
import live,hashlib
def tools():
    """the drawing code is heavy and only needed for artwork not already in drawn/"""
    global np,Image,ImageFilter,A
    import numpy as np, art as A
    from PIL import Image,ImageFilter
MODE=sys.argv[1]; ONLY=sys.argv[2:]
OUT='w/un_'+MODE; os.makedirs(OUT,exist_ok=True)
def lanczos(b,sharp=True):
    tools()
    im=Image.open(io.BytesIO(b)).convert('RGBA'); a=A.prem(np.array(im)).astype(np.float32); w,h=im.size
    ch=[Image.fromarray(a[...,i]).resize((w*2,h*2),Image.LANCZOS) for i in range(4)]
    q=np.stack([np.array(c) for c in ch],-1)
    if sharp: q=q+.8*(q-np.stack([np.array(c.filter(ImageFilter.GaussianBlur(1.4))) for c in ch],-1)) if False else q+.8*(q-A.nd.gaussian_filter(q,(1.2,1.2,0)))
    q=q.clip(0,255); q[...,:3]=np.minimum(q[...,:3],q[...,3:]); return A.unprem(q)
def png(im,extra=None):
    o=io.BytesIO(); im.save(o,'PNG',optimize=True); d=o.getvalue()
    if extra: d=d[:33]+extra+d[33:]
    return d
def nine(b):
    p=8; c=b''
    while p<len(b):
        n,t=struct.unpack_from('>I4s',b,p); 
        if t==b'npTc':
            d=bytearray(b[p+8:p+8+n]); nx,ny,nc=d[1],d[2],d[3]
            for o in [12,16,20,24]+[32+4*i for i in range(nx+ny)]: struct.pack_into('>I',d,o,struct.unpack_from('>I',d,o)[0]*2)
            c=struct.pack('>I4s',n,b'npTc')+bytes(d); c+=struct.pack('>I',zlib.crc32(c[4:]))
        p+=12+n
    return c
def artwork(app,fn,b):
    """2x picture; kept in drawn/ under a name made from what it was drawn from, so a clean checkout needs no drawing tools"""
    n=os.path.basename(fn)[:-4]; j='vec/v/%s__%s.json'%(app,n); src=b+(open(j,'rb').read() if MODE=='vector' and os.path.exists(j) else b'')
    c='drawn/%s__%s.%s.png'%(app,n,hashlib.sha256(src).hexdigest()[:10])
    if MODE!='vector': tools(); return draw(app,fn,b)
    if not os.path.exists(c): tools(); d=draw(app,fn,b); os.makedirs('drawn',exist_ok=True); open(c,'wb').write(d)
    return open(c,'rb').read()
def draw(app,fn,b):
    n=os.path.basename(fn)[:-4]
    if b'npTc' in b[:600]: return png(lanczos(b,False),nine(b))
    j='vec/v/%s__%s.json'%(app,n)
    if MODE=='vector' and os.path.exists(j): return png(A.unprem(A.rend(json.load(open(j)),2)))
    return png(lanczos(b))
def arsc(d):
    d=bytearray(d); 
    def walk(p,e):
        while p<e:
            t,hs,sz=struct.unpack_from('<HHI',d,p)
            if False: pass
            if t==0x0200: walk(p+hs,p+sz)
            if t==0x0201:
                o=p+20+14; den=struct.unpack_from('<H',d,o)[0]
                if den==240: struct.pack_into('<H',d,o,480)
                elif den==0 and struct.unpack_from('<B',d,p+8)[0]==DRAW[0]: struct.pack_into('<H',d,o,320)
            p+=sz
    n=struct.unpack_from('<H',d,2)[0]
    walk(n,len(d)); return bytes(d)
def axml(d):
    """px sizes were meant for 320 dpi: make them dp/2"""
    if d[:2]!=b'\x03\0': return d,0
    d=bytearray(d); p=8; k=0
    while p<len(d):
        t,hs,sz=struct.unpack_from('<HHI',d,p)
        if t==0x102:
            c=struct.unpack_from('<H',d,p+28)[0]
            for i in range(c):
                q=p+36+20*i; ty=d[q+15]; v=struct.unpack_from('<I',d,q+16)[0]
                if ty==5 and v&15==0 and v>>8:
                    m=v>>8; m=m-(1<<24) if m&0x800000 else m; f=m*[1,1/128,1/32768,1/8388608][(v>>4)&3]/2
                    struct.pack_into('<I',d,q+16,((int(round(f*128))&0xffffff)<<8)|0x11); k+=1
        p+=sz
    return bytes(d),k
R=r'(/range)? (\{[^}]*\}), '
def smali(s):
    s=re.sub(r'invoke-static'+R+r'Landroid/graphics/Bitmap;->createBitmap\(IILandroid/graphics/Bitmap\$Config;\)',r'invoke-static\1 \2, Lport/T;->bmp(IILandroid/graphics/Bitmap$Config;)',s)
    s=re.sub(r'invoke-static'+R+r'Landroid/graphics/Bitmap;->createBitmap\(Landroid/graphics/Bitmap;IIII(Landroid/graphics/Matrix;Z)?\)',lambda m:'invoke-static%s %s, Lport/T;->crop(Landroid/graphics/Bitmap;IIII%s)'%(m[1] or '',m[2],m[3] or ''),s)
    s=re.sub(r'(invoke-direct \{(\w+), \w+\}, Landroid/graphics/Canvas;-><init>\(Landroid/graphics/Bitmap;\)V)',r'\1\n\n    invoke-static {\2}, Lport/T;->scale(Landroid/graphics/Canvas;)V',s)
    for a,b in(('getWidth','w'),('getHeight','h')):
        s=re.sub(r'invoke-virtual (\{\w+\}), Landroid/graphics/Bitmap;->%s\(\)I'%a,r'invoke-static \1, Lport/T;->%s(Landroid/graphics/Bitmap;)I'%b,s)
        s=re.sub(r'invoke-virtual (\{\w+\}), Landroid/graphics/Canvas;->%s\(\)I'%a,r'invoke-static \1, Lport/T;->c%s(Landroid/graphics/Canvas;)I'%b,s)
    s=re.sub(r'invoke-virtual'+R+r'Landroid/graphics/Canvas;->drawBitmap\(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;\)',lambda m:'invoke-static%s %s, Lport/T;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)'%(m[1] or '',m[2]),s)
    s=re.sub(r'Landroid/graphics/BitmapFactory;->decodeResource\(',r'Lport/T;->dec(',s)
    return s
def build(f):
    b=os.path.basename(f)[:-4]; app=b.replace('-release',''); t='w/tmp'; shutil.rmtree(t,ignore_errors=True); shutil.copytree('w/'+b,t)
    n=0
    needs_start=False; needs_access=False
    for q in glob.glob(t+'/jp/**/*.smali',recursive=True):
        s=open(q).read(); z=live.fix(app,q,smali(s))
        if 'Lport/KStart;->request' in z: needs_start=True
        if 'Lport/KAccess;->guard' in z: needs_access=True; needs_start=True
        if z!=s: n+=1; open(q,'w').write(z)
    os.makedirs(t+'/port',exist_ok=True)
    for x in glob.glob('asm/port/[TDK]*.smali'):
        if not needs_start and x.endswith(('/KStart.smali','/KSetup.smali')): continue
        if not needs_access and x.endswith('/KAccess.smali'): continue
        shutil.copy(x,t+'/port/')
    if os.path.exists('w/classes.dex'): os.remove('w/classes.dex')
    r=subprocess.run(['java','-Xmx300m','-jar','tools/smali.jar','a','-j','1','-a','24','-o','w/classes.dex',t],check=True,capture_output=True,text=True)
    assert os.path.exists('w/classes.dex') and 'Error' not in r.stdout+r.stderr,(r.stdout+r.stderr)[:2000]
    z=zipfile.ZipFile(f); o=zipfile.ZipFile('%s/%s.apk'%(OUT,b),'w'); px=0
    global DRAW; DRAW=[255]
    if app=='magiUniqueId': DRAW=[drawable_id(z.read('resources.arsc'))]
    for i in z.infolist():
        d=z.read(i); fn=i.filename; ct=i.compress_type
        if fn=='classes.dex': d=open('w/classes.dex','rb').read()
        elif fn=='resources.arsc': d=arsc(d); ct=0
        elif fn.endswith('.png') and ('drawable-hdpi' in fn or app=='magiUniqueId' and '/drawable/' in fn): d=artwork(app,fn,d); ct=0
        elif fn.endswith('.xml') and fn.startswith('res/layout'):
            if app=='EvaNewsReceiver' and 'textview' in fn: d=d.replace(b'\x08\0\0\5\0\x16\0\0',b'\x08\0\0\5\0\x13\0\0')   # two lines fit
            d,k=axml(d); px+=k
        o.writestr(fn,d,ct)
    o.close(); print(b,'smali',n,'px dims',px,os.path.getsize('%s/%s.apk'%(OUT,b))//1024,'KB',flush=True)
def drawable_id(d):
    # type-string pool of the package -> index of "drawable"
    p=struct.unpack_from('<H',d,2)[0]
    while p<len(d):
        t,hs,sz=struct.unpack_from('<HHI',d,p)
        if t==0x0200:
            tp=p+struct.unpack_from('<I',d,p+8+4+256)[0]; nstr,_,fl,ss=struct.unpack_from('<IIII',d,tp+8)
            for i in range(nstr):
                q=tp+ss+struct.unpack_from('<I',d,tp+28+4*i)[0]
                if fl&256: q+=2; e=d.index(0,q); s=d[q:e].decode()
                else: l=struct.unpack_from('<H',d,q)[0]; s=d[q+2:q+2+2*l].decode('utf-16le')
                if s=='drawable': return i+1
        p+=sz
if __name__=='__main__':
    for f in sorted(glob.glob('w/un/*.apk')):
        if not ONLY or any(x in f for x in ONLY): build(f)
