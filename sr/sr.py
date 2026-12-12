"""Maya artwork x2 (Real-ESRGAN anime model on CPU) -> sr/out/<name>  (WebP inside a .png name; Android goes by content)"""
import sys,os,io,re,glob,struct,zipfile,time
sys.argv=[sys.argv[0],'vector','__none__']+sys.argv[1:]; sys.path[:0]=['vec','build']
import numpy as np, ncnn
from PIL import Image
import wbuild2 as B
net=ncnn.Net(); net.opt.num_threads=3; net.opt.use_vulkan_compute=False
net.load_param('sr/model/realesr-animevideov3-x2.param'); net.load_model('sr/model/realesr-animevideov3-x2.bin')
T,M=192,12
def up(rgb):
    h,w,_=rgb.shape; p=np.pad(rgb,((M,M),(M,M),(0,0)),'edge').astype(np.float32)/255; out=np.zeros((2*h,2*w,3),np.float32)
    for y in range(0,h,T):
        for x in range(0,w,T):
            t=p[y:min(y+T,h)+2*M,x:min(x+T,w)+2*M]; ex=net.create_extractor()
            ex.input('data',ncnn.Mat(np.ascontiguousarray(t.transpose(2,0,1))).clone()); o=np.array(ex.extract('output')[1]).transpose(1,2,0)
            o=o[2*M:o.shape[0]-2*M,2*M:o.shape[1]-2*M]; out[2*y:2*y+o.shape[0],2*x:2*x+o.shape[1]]=o
    return (out*255).clip(0,255)
def big(a): return np.kron(a,np.ones((2,2),a.dtype))
z=zipfile.ZipFile('apps/NervStaff-release.apk'); D='res/drawable-hdpi/'
def load(n): return np.array(Image.open(io.BytesIO(z.read(D+n+'.png'))).convert('RGBA'))
def save(n,q):
    im=Image.fromarray(q.round().astype(np.uint8),'RGBA')
    if q[...,3].min()>254: im=im.convert('RGB')
    im.save('sr/out/'+n+'.png','WEBP',quality=94,method=5,exact=False)
os.makedirs('sr/out',exist_ok=True); names=sorted(x[len(D):-4] for x in z.namelist() if x.startswith(D) and x.endswith('.png'))
only=sys.argv[3:]
for n in names:
    if only and n not in only or not only and os.path.exists('sr/out/'+n+'.png'): continue
    t0=time.time(); raw=z.read(D+n+'.png')
    if n.endswith('.9'): open('sr/out/'+n+'.png','wb').write(B.png(B.lanczos(raw,False),B.nine(raw))); continue
    a=load(n); al=a[...,3]; m=re.match(r'([ma]\d+)_([1-9])$',n)
    if not al.any(): save(n,np.zeros((2*a.shape[0],2*a.shape[1],4))); continue
    if m or re.match(r'[mac]\d+_0$|c\d_\d$',n) or (al>250).all():
        base=a.astype(np.float32)
        if m and D+m[1]+'_0.png' in z.namelist():
            g=load(m[1]+'_0').astype(np.float32); k=al[...,None]/255.
            if g.shape==a.shape: base=g*(1-k)+a*k
        rgb=base[...,:3].copy(); ys,xs=np.nonzero(al); y0,y1,x0,x1=max(0,ys.min()-24),min(a.shape[0],ys.max()+25),max(0,xs.min()-24),min(a.shape[1],xs.max()+25)
        if not(m): # partial frames: bleed the edge outwards rather than black
            idx=B.A.nd.distance_transform_edt(al<128,return_distances=False,return_indices=True); rgb=rgb[idx[0],idx[1]]
        o=np.zeros((2*a.shape[0],2*a.shape[1],4),np.float32); o[2*y0:2*y1,2*x0:2*x1,:3]=up(rgb[y0:y1,x0:x1])
        soft=((al>5)&(al<250)).mean()>.002
        o[...,3]=up(np.repeat(al[...,None],3,2))[...,0] if soft else big(al)
    else:
        pm=a[...,:3].astype(np.float32)*al[...,None]/255; c=up(pm); k=up(np.repeat(al[...,None],3,2)).mean(-1,keepdims=True)
        k=np.where(k<3,0,np.where(k>252,255,k)); c=np.minimum(c,k); o=np.concatenate([np.where(k>0,c*255/np.maximum(k,1),0).clip(0,255),k],-1)
    save(n,o); print(n,a.shape[:2],'%.1fs'%(time.time()-t0),os.path.getsize('sr/out/'+n+'.png')//1024,'K',flush=True)
