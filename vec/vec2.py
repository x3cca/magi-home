import sys,os,json,io,glob; sys.path.insert(0,'vec'); from vec import *
import vec as V, resvg_py, cv2, uharfbuzz as hb
from fontTools.ttLib import TTFont
from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen
PAL=dict(OR=(255,120,0),YE=(255,173,0),GR=(132,217,4),RE=(223,8,19))
# ---------- svg helpers
def svgcov(body,w,h,s):
    svg=f'<svg xmlns="http://www.w3.org/2000/svg" width="{w*s}" height="{h*s}" viewBox="0 0 {w} {h}" fill="#fff">{body}</svg>'
    return np.array(Image.open(io.BytesIO(bytes(resvg_py.svg_to_bytes(svg_string=svg)))).convert("RGBA"))[...,3].astype(np.float32)/255
def P(d): return f'<path fill-rule="evenodd" d="{d}"/>' if d else ''
def down(p,s): h,w=p.shape[:2]; return p.reshape((h//s,s,w//s,s)+p.shape[2:]).mean((1,3))
def svgrgba(body,w,h,s):
    svg=f'<svg xmlns="http://www.w3.org/2000/svg" width="{w*s}" height="{h*s}" viewBox="0 0 {w} {h}">{body}</svg>'
    return prem(np.array(Image.open(io.BytesIO(bytes(resvg_py.svg_to_bytes(svg_string=svg)))).convert('RGBA')))
# ---------- text
FN={k:f'apk/assets/HelveticaNeueLTPro-{k}.otf' for k in ('Bd','BdCn','Cn','Md','Roman','LtCn')}
_f={}
def font(k):
    if k not in _f:
        b=open(FN[k],'rb').read(); _f[k]=(TTFont(FN[k]),hb.Font(hb.Face(b)))
    return _f[k]
def textpath(k,s,size,x,y,track=0,kern=True):
    tt,hf=font(k); buf=hb.Buffer(); buf.add_str(s); buf.guess_segment_properties(); hb.shape(hf,buf,{'kern':kern,'liga':False})
    upm=hf.face.upem; sc=size/upm; gs=tt.getGlyphSet(); pen=SVGPathPen(gs,ntos=lambda v:'%.3f'%v); cx=x
    for i,p in zip(buf.glyph_infos,buf.glyph_positions):
        g=tt.getGlyphName(i.codepoint); gs[g].draw(TransformPen(pen,(sc,0,0,-sc,cx+p.x_offset*sc,y))); cx+=p.x_advance*sc+track
    return pen.getCommands(),cx-x
def fit(T,s,fonts,lo,hi,step=0.5):
    h,w=T.shape; best=(-1,)
    for k in fonts:
        size=lo
        while size<=hi:
            pad=2; d,adv=textpath(k,s,size,pad,round(size)+pad); tw=int(adv)+2*pad+2; th=int(size*1.35)+2*pad
            if tw<w and th<h:
                c=down(svgcov(P(d),tw,th,4),4).astype(np.float32)
                r=cv2.matchTemplate(T.astype(np.float32),c,cv2.TM_CCOEFF_NORMED); box=cv2.boxFilter(T.astype(np.float32),-1,(tw,th),normalize=False,anchor=(0,0),borderType=cv2.BORDER_CONSTANT)[:r.shape[0],:r.shape[1]]; r=np.where(np.isfinite(r)&(abs(r)<=1.01)&(box>c.sum()*.5),r,-1); _,v,_,(mx,my)=cv2.minMaxLoc(r)
                if v>best[0]: best=(v,k,size,mx+pad,my+pad+round(size))
            size+=step
    v,k,size,x,y=best
    # subpixel refinement on a window
    _,adv=textpath(k,s,size,0,0); x0=max(0,int(x-4)); x1=min(w,int(x+adv+5)); y0=max(0,int(y-size-2)); y1=min(h,int(y+size*.4+2)); win=T[y0:y1,x0:x1]
    def score(q):
        d,_=textpath(k,s,q[0],q[1]-x0,q[2]-y0,q[3]); c=down(svgcov(P(d),x1-x0,y1-y0,4),4)
        a=c-c.mean(); b=win-win.mean(); return (a*b).sum()/np.sqrt((a*a).sum()*(b*b).sum()+1e-9)
    q=[size,x,y,0.]; cur=score(q); st=[0.3,0.4,0.4,0.15]
    for _ in range(5):
        moved=True
        while moved:
            moved=False
            for i in range(4):
                for sg in (1,-1):
                    n=list(q); n[i]+=sg*st[i]; v=score(n)
                    if v>cur+1e-5: q,cur,moved=n,v,True
        st=[z/2 for z in st]
    d,_=textpath(k,s,q[0],q[1],q[2],q[3])
    return cur,k,q,d
# ---------- axis-aligned bars
def hbars(T,minlen):
    """find bars whose coverage is constant along x. returns rects and mask of consumed pixels"""
    h,w=T.shape; run=np.zeros((h,w),bool)
    for y in range(h):
        x=0
        while x<w:
            if T[y,x]<0.1: x+=1; continue
            e=x
            while e<w and abs(T[y,e]-T[y,x])<0.035: e+=1
            if e-x>=minlen: run[y,x:e]=True
            x=max(e,x+1)
    lab,n=nd.label(run,structure=[[0,1,0],[0,1,0],[0,1,0]]) # placeholder
    # group rows: same start/end (±1)
    segs=[]
    for y in range(h):
        x=0
        while x<w:
            if run[y,x]:
                e=x
                while e<w and run[y,e] and abs(T[y,e]-T[y,x])<0.035: e+=1
                segs.append((y,x,e)); x=e
            else: x+=1
    used=set(); rects=[]; mask=np.zeros((h,w),bool)
    bykey={}
    for i,(y,a,b) in enumerate(segs): bykey.setdefault(y,[]).append(i)
    for i,(y,a,b) in enumerate(segs):
        if i in used: continue
        grp=[i]; used.add(i); yy=y
        while True:
            nx=[j for j in bykey.get(yy+1,[]) if j not in used and abs(segs[j][1]-a)<=1 and abs(segs[j][2]-b)<=1]
            if not nx: break
            grp.append(nx[0]); used.add(nx[0]); yy+=1
        if len(grp)>4: continue
        cov=[float(np.median(T[segs[j][0],segs[j][1]:segs[j][2]])) for j in grp]
        mx=max(cov); dom=grp[cov.index(mx)]
        # must be isolated above & below over most of its length, otherwise it is part of a bigger shape
        def edge(yq): return 0 if yq<0 or yq>=h else (T[yq,a+1:b-1]>0.1).mean()
        if edge(segs[grp[0]][0]-1)>0.5 or edge(segs[grp[-1]][0]+1)>0.5: continue
        op=1.0
        if mx<0.8:
            op=mx if len(grp)>1 or mx<0.45 else 1.0
        c=[v/op for v in cov]
        top=segs[grp[0]][0]; bot=segs[grp[-1]][0]+1
        if len(grp)==1:
            th=max(0.6,min(1,c[0])); y0=top+.5-th/2; y1=y0+th
        else: y0=top+(1-min(1,c[0])); y1=bot-(1-min(1,c[-1]))
        dy,da,db=segs[dom]
        l=T[dy,da-1]/mx if da>0 else 0; r=T[dy,db]/mx if db<w else 0
        x0=da-(min(1,l) if l<0.97 and (da<2 or T[dy,da-2]<0.1) else 0); x1=db+(min(1,r) if r<0.97 and (db+1>=w or T[dy,db+1]<0.1) else 0)
        rects.append([x0,y0,x1,y1,op])
        mask[top:bot,max(0,da-1 if x0<da else da):db+1 if x1>db else db]=True
    return rects,mask
def bars(T,minh=9,minv=6):
    R,M=hbars(T,minh); T2=np.where(M,0,T)
    Rv,Mv=hbars(T2.T,minv); Mv=Mv.T; out=list(R)
    for x0,y0,x1,y1,op in Rv:  # transposed: x is y
        a,b,c,d=y0,x0,y1,x1
        for (hx0,hy0,hx1,hy1,ho) in R:   # meet the horizontals
            if hx0-1.2<=a and c<=hx1+1.2 and abs(ho-op)<.1:
                if abs(hy1-b)<1.3: b=hy0
                if abs(hy0-d)<1.3: d=hy1
        out.append([a,b,c,d,op])
    return out,M|Mv
def rectp(r): return 'M%.3f %.3fH%.3fV%.3fH%.3fZ'%(r[0],r[1],r[2],r[3],r[0])
def ink_paths2(t,keep):
    """trace ink pixels; keep = pixels handled elsewhere (bars) that may only be overlapped"""
    rest=np.where(keep,0,t); near=nd.binary_dilation(rest>0.08,structure=np.ones((3,3)),iterations=1)
    t2=np.where(keep&~near,0,t); lab,n=nd.label(t2>0.04,structure=np.ones((3,3))); out={}
    for i,sl in enumerate(nd.find_objects(lab),1):
        m=lab[sl]==i; v=t2[sl]*m
        if not (m&~keep[sl]).any(): continue
        if m.sum()<2 and v.max()<0.3: continue
        a=np.quantile(v[m],0.93); a=1.0 if a>0.7 else max(1,round(a*16))/16
        thin=not nd.binary_opening(v>0.5*a,structure=np.ones((3,3))).any()
        z=np.zeros_like(t); z[sl]=np.minimum(1,v/a)
        out.setdefault((a,thin),np.zeros_like(t)); out[(a,thin)]+=z
    res=[]
    for (a,thin),mm in out.items():
        u=up(mm)
        if thin: u=nd.gaussian_filter(u,UP*.45)
        lm=nd.maximum_filter(u,size=int(UP*1.8)|1); lm=nd.uniform_filter(lm,UP)
        res.append((a,paths(u/np.clip(lm,0.35 if thin else 0.5,1)>=0.5)))
    return res
# ---------- main decomposition
def snap(c):
    if c[3]<40: return None
    q=c[:3]*255/c[3]
    for k,v in PAL.items():
        if abs(q-np.array(v)).max()<=9: return k
def decompose(p,extra=()):
    fl,ik=flats_inks(p); names=[]; F=[]
    for c in fl:
        k=snap(c)
        if k: names.append(k)
        else: F.append(c)
    other=[]
    for c in ik:
        k=snap(c)
        if k: names.append(k)
        else: other.append(c)
    names=list(dict.fromkeys(names))
    if not F: F=[np.zeros(4)]
    if (p[...,3]<2).mean()>.02 and all(f[3]>0 for f in F): F.append(np.zeros(4))
    inks=[np.array(PAL[n]+(255,),float) for n in names]+other
    return F,inks,names+['#%d'%i for i in range(len(other))]
def solve2(p,F,inks):
    h,w,_=p.shape; K=len(F); N=len(inks); F=np.array(F); d=np.stack([abs(p-f).max(-1) for f in F]); lab=d.argmin(0); pure=d.min(0)<=3
    near=np.stack([nd.distance_transform_edt(~(pure&(lab==k))) if (pure&(lab==k)).any() else np.full((h,w),99.) for k in range(K)])
    nk=near<=np.maximum(2.5,near.min(0)+1.5)
    R=np.full((N,K,h,w),1e9); TT=np.zeros((N,K,h,w))
    for i,I in enumerate(inks):
        for k in range(K):
            v=I-F[k]; t=np.clip(((p-F[k])@v)/(v@v),0,1); TT[i,k]=t
            R[i,k]=np.where(nk[k],abs(F[k]+t[...,None]*v-p).max(-1)+.02*near[k],1e9)
    fm=np.full((h,w),1e9)
    for k in range(K):
        for j in range(k+1,K):
            v=F[j]-F[k]; t=np.clip(((p-F[k])@v)/(v@v),0,1); r=np.where(nk[k]&nk[j],abs(F[k]+t[...,None]*v-p).max(-1),1e9); fm=np.where((abs(v).max()>60),np.minimum(fm,r),fm)
    ri=R.min(1) if N else np.zeros((0,h,w))   # best residual per ink
    for i in range(N):
        oth=np.min([ri[j] for j in range(N) if j!=i],axis=0) if N>1 else np.full((h,w),1e9)
        tb=np.take_along_axis(TT[i],R[i].argmin(0)[None],0)[0]
        seed=(~pure)&(ri[i]<6)&(tb>.4)&(oth>ri[i]+8)&(fm>6)
        dist=nd.distance_transform_edt(~seed) if seed.any() else np.full((h,w),20.)
        R[i]+=.6*np.minimum(dist,20)
    W=np.zeros((K,h,w)); T=np.zeros((N,h,w))
    bR=np.full((h,w),1e9); bk=np.zeros((h,w),int); bt=np.zeros((h,w)); bi=np.full((h,w),-1); bj=np.zeros((h,w),int)
    for i in range(N):
        for k in range(K):
            m=R[i,k]<bR; bR[m]=R[i,k][m]; bk[m]=k; bi[m]=i; bt[m]=TT[i,k][m]
    for k in range(K):
        for j in range(k+1,K):
            v=F[j]-F[k]; t=np.clip(((p-F[k])@v)/(v@v),0,1); r=np.where(nk[k]&nk[j],abs(F[k]+t[...,None]*v-p).max(-1)+2,1e9)
            m=r<bR; bR[m]=r[m]; bk[m]=k; bj[m]=j; bi[m]=-2; bt[m]=t[m]
    for k in range(K):
        W[k][pure&(lab==k)]=1; m=~pure&(bk==k); W[k][m]=np.where(bi[m]==-2,1-bt[m],1)
        m=~pure&(bi==-2)&(bj==k); W[k][m]+=bt[m]
    for i in range(N): m=~pure&(bi==i); T[i][m]=bt[m]
    return W,T
def flat_rect(Wk):
    """is this flat a plain rectangle / full cover?"""
    return None
def build(p,texts=(),log=None,nobars=False,split=False):
    h,w,_=p.shape; F,inks,names=decompose(p); W,T=solve2(p,F,inks); m=dict(w=w,h=h,flats=[],inks=[])
    for c,d in zip(F,flat_paths(W)): m['flats'].append((list(map(float,c)),d))
    tx={}
    for s,ink,fonts,lo,hi in texts:
        if ink not in names: log and log(f'  no ink {ink} for {s}'); continue
        i=names.index(ink); v,k,q,d=fit(T[i],s,fonts,lo,hi)
        log and log('  %-28s %.3f %s size %.2f at %.1f,%.1f track %.2f'%(s,v,k,q[0],q[1],q[2],q[3]))
        if v<0.8: continue
        c=down(svgcov(P(d),w,h,4),4); z=nd.binary_dilation(c>.02,structure=np.ones((3,3)))
        op=float(np.quantile(T[i][c>.7],.8)) if (c>.7).any() else 1.; op=1. if op>.75 else op
        T[:, z]=0; tx.setdefault(i,[]).append((op,d))
    for i,t in enumerate(T):
        R,keep=([],np.zeros_like(t,bool)) if nobars else bars(t)
        L=[]
        if split and names[i]=='OR':
            br=nd.binary_dilation(t>.62,structure=np.ones((3,3)))&(t>.1); lab,n=nd.label(br)
            fa=np.where(keep,0,np.minimum(t,.45)); L+=[(.3,d) for a,d in ink_paths2(fa/.45,np.zeros_like(keep))]; t=np.where(br,t,0)
        L+=ink_paths2(t,keep); g={}
        for r in R: g.setdefault(round(r[4],2),[]).append(r)
        for op,rs in g.items(): L.append((op,[rectp(r) for r in rs]))
        m['inks'].append((list(map(float,inks[i])),L+tx.get(i,[])))
    return m
def covs(d,w,h,s):
    if isinstance(d,list): return svgcov(''.join(f'<path d="{q}"/>' for q in d),w,h,s)
    return svgcov(P(d),w,h,s) if d else np.zeros((h*s,w*s))
def render(m,s):
    w,h=m['w'],m['h']; base=np.zeros((h*s,w*s,4),np.float32); tot=np.zeros((h*s,w*s),np.float32)
    for c,d in m['flats']:
        a=np.ones((h*s,w*s)) if d is None else covs(d,w,h,s); base+=a[...,None]*np.array(c,np.float32); tot+=a
    base/=np.maximum(tot,1e-3)[...,None]
    if m.get('under'): o=svgrgba(m['under'],w,h,s); base=base*(1-o[...,3:]/255)+o
    ts=np.zeros((h*s,w*s)); acc=np.zeros_like(base)
    for c,l in m['inks']:
        t=np.zeros((h*s,w*s))
        for a,d in l: t=np.maximum(t,a*covs(d,w,h,s))
        acc+=t[...,None]*np.array(c,np.float32); ts+=t
    return base*(1-np.minimum(ts,1))[...,None]+acc/np.maximum(ts,1)[...,None]
def unprem(p):
    a=p[...,3:]; q=p.copy(); q[...,:3]=np.where(a>0,p[...,:3]*255/np.maximum(a,1e-6),0); return Image.fromarray(q.clip(0,255).round().astype('uint8'),'RGBA')
# ---------- radial images
def radial(T):
    """best centre + ring list [(r,thickness)] of a concentric coverage map"""
    h,w=T.shape; yy,xx=np.mgrid[:h,:w]+.5
    def prof(c,bw=.25):
        r=np.hypot(xx-c[0],yy-c[1]); b=(r/bw).astype(int); s=np.bincount(b.ravel(),T.ravel()); n=np.bincount(b.ravel()); return s/np.maximum(n,1),n
    def score(c): q,n=prof(c); return (q*q*n).sum()
    c=[(T*xx).sum()/T.sum(),(T*yy).sum()/T.sum()]; cur=score(c); st=.5
    while st>.01:
        mv=False
        for dx,dy in ((st,0),(-st,0),(0,st),(0,-st)):
            n=[c[0]+dx,c[1]+dy]; v=score(n)
            if v>cur: c,cur,mv=n,v,True
        if not mv: st/=2
    q,n=prof(c); q=nd.gaussian_filter1d(q,1.2); pk=[i for i in range(1,len(q)-1) if q[i]>=q[i-1] and q[i]>q[i+1] and q[i]>.2]
    out=[]
    for j,i in enumerate(pk):
        a=(pk[j-1]+i)//2 if j else max(0,i-8); b=(pk[j+1]+i)//2 if j+1<len(pk) else min(len(q),i+9)
        z=q[a:b]; rr=(np.arange(a,b)+.5)*.25; out.append((float((z*rr).sum()/z.sum()),float(z.sum()*.25)))
    return c,out
