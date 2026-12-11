"""Trace the NERV art (flat colours, 16-level antialiasing) into vector paths.
Every pixel is explained as  flat + t*(ink-flat).  Flats (panels) and ink coverage are traced separately."""
import numpy as np, potrace, sys
from PIL import Image
from scipy import ndimage as nd
from collections import Counter
UP=8
def prem(a): a=a.astype(float); a[...,:3]*=a[...,3:]/255; return a
def load(f): return prem(np.array(Image.open(f).convert('RGBA')))
def flats_inks(p):
    q=p.round().astype(int); h,w,_=q.shape
    key=(q[...,0]<<24)|(q[...,1]<<16)|(q[...,2]<<8)|q[...,3]
    same=np.ones((h,w),bool)
    pad=np.pad(key,1,mode='edge')
    for dy in (0,1,2):
        for dx in (0,1,2): same&=pad[dy:dy+h,dx:dx+w]==key
    cnt=Counter(key.ravel().tolist()); inn=Counter(key[same].ravel().tolist())
    col=lambda k: np.array([(k>>24)&255,(k>>16)&255,(k>>8)&255,k&255],float)
    flats=[]
    for k,n in inn.most_common():
        c=col(k)
        if n>=max(12,0.0012*h*w) and all(abs(c-f).max()>6 for f in flats): flats.append(c)
    if not flats: flats=[np.zeros(4)]
    cand=[(n,col(k)) for k,n in cnt.most_common() if n>=5 and all(abs(col(k)-f).max()>6 for f in flats)]
    inks=[]
    def mix(c,a,b):
        d=b-a; t=(c-a)@d/max(1e-9,d@d); return t,abs(a+t*d-c).max()
    ext=[c for _,c in cand]+flats
    for n,c in cand:
        ok=True
        for f in flats:
            for e in ext:
                if abs(e-c).max()<=3 or abs(e-f).max()<=8: continue
                t,r=mix(c,f,e)
                if r<7 and 0.02<t<0.985: ok=False;break
            if not ok: break
        if ok and all(abs(c-i).max()>10 for i in inks): inks.append(c)
    return flats,inks
def solve(p,flats,inks):
    h,w,_=p.shape; F=np.array(flats); K=len(flats)
    d=np.stack([abs(p-f).max(-1) for f in flats]); lab=d.argmin(0); pure=d.min(0)<=3
    near=np.stack([nd.distance_transform_edt(~(pure&(lab==k))) if (pure&(lab==k)).any() else np.full((h,w),1e9) for k in range(K)])
    W=np.zeros((K,h,w)); T=np.zeros((max(1,len(inks)),h,w))
    for k in range(K): W[k][pure&(lab==k)]=1
    ys,xs=np.where(~pure)
    for y,x in zip(ys,xs):
        c=p[y,x]; best=(1e18,)
        nk=[k for k in range(K) if near[k,y,x]<=max(2.5,near[:,y,x].min()+1.5)]
        for k in nk:
            for i,I in enumerate(inks):
                v=I-F[k]; t=np.clip((c-F[k])@v/(v@v),0,1); r=abs(F[k]+t*v-c).max()+0.02*near[k,y,x]
                if r<best[0]: best=(r,'i',k,i,t)
            for j in nk:
                if j<=k: continue
                v=F[j]-F[k]; t=np.clip((c-F[k])@v/(v@v),0,1); r=abs(F[k]+t*v-c).max()+1.0
                if r<best[0]: best=(r,'f',k,j,t)
        if len(best)==1: W[lab[y,x],y,x]=1; continue
        if best[1]=='i': W[best[2],y,x]=1; T[best[3],y,x]=best[4]
        else: W[best[2],y,x]=1-best[4]; W[best[3],y,x]=best[4]
    return W,T[:len(inks)]
def up(a):
    a=np.pad(a,2,mode='edge'); h,w=a.shape
    im=Image.fromarray(a.astype(np.float32)).resize((w*UP,h*UP),Image.BICUBIC)
    return np.array(im)[2*UP:-2*UP,2*UP:-2*UP]
def paths(mask,turd=10,amax=1.0,tol=0.35):
    if not mask.any(): return ''
    out=[]
    f=lambda q:'%.3f %.3f'%(q.x/UP,q.y/UP)
    for c in potrace.Bitmap(~mask).trace(turdsize=turd,alphamax=amax,opticurve=True,opttolerance=tol):
        s='M'+f(c.start_point)
        for g in c.segments:
            if g.is_corner: s+='L%sL%s'%(f(g.c),f(g.end_point))
            else: s+='C%s %s %s'%(f(g.c1),f(g.c2),f(g.end_point))
        out.append(s+'Z')
    return ''.join(out)
def ink_paths(t):
    lab,n=nd.label(t>0.04,structure=np.ones((3,3))); res={}
    if n==0: return []
    for i,sl in enumerate(nd.find_objects(lab),1):
        m=lab[sl]==i; v=t[sl]*m
        if m.sum()<2 and v.max()<0.3: continue
        a=np.quantile(v[m],0.93); a=1.0 if a>0.8 else max(1,round(a*16))/16
        res.setdefault(a,np.zeros_like(t)); res[a][sl]+=np.minimum(1,v/a)
    out=[]
    for a,mm in res.items():
        u=up(mm); lm=nd.maximum_filter(u,size=int(UP*1.8)|1); lm=nd.uniform_filter(lm,UP)
        out.append((a,paths(u/np.clip(lm,0.5,1)>=0.5)))
    return out
def flat_paths(W):
    if len(W)==1: return [None]
    U=np.stack([up(w) for w in W]); L=U.argmax(0)
    return [paths(L==k,turd=20,amax=0.9) for k in range(len(W))]
def rgba(c):
    a=c[3]/255
    r=(c[:3]/a if a>0 else c[:3]*0).clip(0,255).round().astype(int)
    return '#%02x%02x%02x'%tuple(r),round(a,3)
