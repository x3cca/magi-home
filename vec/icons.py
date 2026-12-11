"""Sharp 2x (or more) versions of the launcher's 96x96 line icons. The icons are flat inks on a flat panel, so their
antialiasing says how much of each pixel every ink covers; find the smoothest hard-edged shape with that coverage."""
import sys,os,glob,json
import numpy as np, scipy.ndimage as nd
from PIL import Image
S=6; N=96
BG=np.array((31,40,15.)); GR=np.array((132,217,4.)); OR=np.array((255,120,0.)); RE=np.array((223,8,19.))
def solve(T,sig=.42,its=170):
    """T: coverage 0..1 (N,N) -> field (N*S,N*S), shape where > 0"""
    sg=sig*S; up=lambda a:np.repeat(np.repeat(a,S,0),S,1); dn=lambda a:a.reshape(N,S,N,S).mean((1,3))
    f=(nd.zoom(T,S,order=1,mode='nearest',grid_mode=True)-.5).astype(np.float32)*2; T=T.astype(np.float32)
    m=np.zeros_like(f); v=np.zeros_like(f)
    for i in range(its):
        k=3+9*min(1,i/(its*.7)); u=nd.gaussian_filter(f,sg,truncate=2.5); c=1/(1+np.exp(-np.clip(k*u,-30,30)))
        r=up(dn(c)-T); g=nd.gaussian_filter(r*k*(c*(1-c)+.02),sg,truncate=2.5)+.002*f
        m=.9*m+.1*g; v=.99*v+.01*g*g; a=.12*(1-.8*i/its)
        f-=a*(m/(1-.9**(i+1)))/(np.sqrt(v/(1-.99**(i+1)))+1e-3)
    return nd.gaussian_filter(f,sg,truncate=2.5),float(abs(dn(c)-T).max())
def inks(a):
    """per-pixel ink amounts (green, orange, red) over the panel, 0..1"""
    d=a[...,:3].astype(float)-BG; out=[]
    best=np.full(a.shape[:2],1e9); G=np.zeros(a.shape[:2]); O=G.copy(); Rr=G.copy()
    red=(abs(a[...,:3].astype(float)-RE).max(-1)<14).sum()>20
    for X in ([RE,OR] if red else [GR,OR]),:
        M=np.stack([X[0]-BG,X[1]-BG],1); t=d@np.linalg.pinv(M).T; t=np.maximum(t,0)
    for j in (0,1):   # where one ink would go negative, refit the other alone
        w=([RE,OR] if red else [GR,OR])[j]-BG; neg=t[...,1-j]<=.01; t[...,j]=np.where(neg,np.clip(d@w/(w@w),0,1),t[...,j])
    return np.clip(t[...,0],0,1),np.clip(t[...,1],0,1),red
FR=None
def frame(S):
    """panel and border drawn exactly: a rounded square"""
    yy,xx=(np.mgrid[:N*S,:N*S]+.5)/S
    def rr(x0,y0,x1,y1,r):
        qx=abs(xx-(x0+x1)/2)-(x1-x0)/2+r; qy=abs(yy-(y0+y1)/2)-(y1-y0)/2+r
        return np.clip(.5-S*(np.hypot(np.maximum(qx,0),np.maximum(qy,0))+np.minimum(np.maximum(qx,qy),0)-r),0,1)
    return rr
def icon(f,R):
    a=np.array(Image.open(f).convert('RGBA')); g,o,red=inks(a)
    al=a[...,3]/255.
    ys,xs=np.where(al>.5); x0,x1,y0,y1=xs.min(),xs.max()+1,ys.min(),ys.max()+1
    inner=np.zeros((N,N),bool); inner[y0+3:y1-3,x0+3:x1-3]=True; g=np.where(inner,g,0); oi=np.where(inner,o,0)
    col=np.zeros((N*S,N*S,3))+BG; info={}
    def put(c,color): col[:]=col*(1-c[...,None])+c[...,None]*color
    sh=lambda u,k=9: 1/(1+np.exp(-np.clip(k*u*S/2,-40,40)))
    # the plugs at the bottom: solid orange blocks, a green stub above, dim wires below
    lab,n=nd.label(oi>.7); rect=[]
    for i,sl in enumerate(nd.find_objects(lab),1):
        h,w=sl[0].stop-sl[0].start,sl[1].stop-sl[1].start
        if 2<=h<=5 and 2<=w<=5 and sl[0].start>N/2: rect.append((sl[1].start,sl[0].start,sl[1].stop,sl[0].stop))
    yy,xx=(np.mgrid[:N*S,:N*S]+.5)/S
    def box(x0,y0,x1,y1): return np.clip(S*np.minimum(np.minimum(xx-x0,x1-xx),np.minimum(yy-y0,y1-yy))+.5,0,1)
    boxes=[]
    for (a0,b0,a1,b1) in rect:
        # subpixel extent from neighbouring partial coverage
        l=oi[b0:b1,a0-1].mean(); r=oi[b0:b1,a1].mean(); t=oi[b0-1,a0:a1].mean(); b=oi[b1,a0:a1].mean()
        l,r,t=[q if q>.3 else 0 for q in (l,r,t)]
        boxes.append((a0-l,b0-t,a1+r,b1)); wire=oi[b1+1:y1-3,a0-1:a1+1]
        op=np.median(wire.max(1)) if wire.size else 0
        if op>.12:
            cv=np.median(oi[b1+1:y1-3,a0-1:a1+1],0)/op; on=np.where(cv>.1)[0]; xa=a0-1+on[0]+(1-cv[on[0]]); xb=a0-1+on[-1]+cv[on[-1]] if len(on)>1 else xa+cv[on[0]]
            put(op*box(xa,b1,xb,y1-1),OR)
        oi[b0-1 if t else b0:y1,max(0,a0-1):a1+1]=0
    # outline: one pixel wide at half strength
    op=.5
    to=np.clip(oi/op,0,1); u,e=solve(to,sig=.8); info['o']=e; put(op*sh(u),OR)
    u,e=solve(g,sig=.6); info['g']=e; put(sh(u),RE if red else GR)
    for b in boxes: put(box(*b),OR)
    rr=frame(S); bo=rr(x0,y0,x1,y1,4); bi=rr(x0+2,y0+2,x1-2,y1-2,2.2)
    put(bo*(1-bi),OR)
    out=np.dstack([col,bo*255]).clip(0,255)
    q=out; p=q.copy(); p[...,:3]*=p[...,3:]/255
    def box_down(s): z=p.reshape(N*s,S//s,N*s,S//s,4).mean((1,3)); z[...,:3]=np.where(z[...,3:]>0,z[...,:3]*255/np.maximum(z[...,3:],1e-6),0); return z.clip(0,255).round().astype('uint8')
    lo=box_down(1).astype(float); info['err']=float(abs(lo[...,:3]-a[...,:3])[4:-4,4:-4][inner[4:-4,4:-4]].mean())
    Image.fromarray(box_down(R)).save('vec/icons/%s.png'%os.path.basename(f)[:-4]); return info,(x0,y0,x1,y1),len(rect)
if __name__=='__main__':
    os.makedirs('vec/icons',exist_ok=True)
    for f in sorted(glob.glob('apkres/res/drawable-xhdpi-v4/*.png')):
        n=os.path.basename(f)[:-4]
        if len(sys.argv)>1 and n not in sys.argv[1:] or Image.open(f).size!=(96,96): continue
        print(n,*icon(f,3),flush=True)
