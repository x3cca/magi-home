import sys,os,json,io,hashlib; sys.path.insert(0,'vec'); from vec import *
import resvg_py
from multiprocessing import Pool
def cov(d,w,h,s):
    if d is None: return np.ones((h*s,w*s))
    if not d: return np.zeros((h*s,w*s))
    svg=f'<svg xmlns="http://www.w3.org/2000/svg" width="{w*s}" height="{h*s}" viewBox="0 0 {w} {h}"><path fill="#fff" fill-rule="evenodd" d="{d}"/></svg>'
    return np.array(Image.open(io.BytesIO(bytes(resvg_py.svg_to_bytes(svg_string=svg)))).convert('RGBA'))[...,3]/255.
def trace(f):
    p=load(f); h,w,_=p.shape; fl,ik=flats_inks(p)
    if len(fl)>7 or len(ik)>5: return dict(w=w,h=h,bad=f'{len(fl)} flats {len(ik)} inks')
    W,T=solve(p,fl,ik)
    # ink pixels carry no flat info of their own: let the nearest flat own them
    return dict(w=w,h=h,flats=[(list(map(float,c)),d) for c,d in zip(fl,flat_paths(W))],inks=[(list(map(float,c)),ink_paths(t)) for c,t in zip(ik,T)])
def render(m,s):
    w,h=m['w'],m['h']; base=np.zeros((h*s,w*s,4)); tot=np.zeros((h*s,w*s))
    for c,d in m['flats']:
        a=cov(d,w,h,s); base+=a[...,None]*np.array(c); tot+=a
    base/=np.maximum(tot,1e-3)[...,None]
    out=base; ts=np.zeros((h*s,w*s)); acc=np.zeros_like(base)
    for c,l in m['inks']:
        t=np.zeros((h*s,w*s))
        for a,d in l: t=np.maximum(t,a*cov(d,w,h,s))
        acc+=t[...,None]*np.array(c); ts+=t
    k=np.maximum(ts,1)[...,None]; out=base*(1-np.minimum(ts,1))[...,None]+acc/k
    return out
def unprem(p):
    a=p[...,3:]; q=p.copy(); q[...,:3]=np.where(a>0,p[...,:3]*255/np.maximum(a,1e-6),0); return Image.fromarray(q.clip(0,255).round().astype('uint8'),'RGBA')
def down(p,s): h,w,_=p.shape; return p.reshape(h//s,s,w//s,s,4).mean((1,3))
def job(f):
    o='vec/m/'+f.replace('/','__')+'.json'
    if os.path.exists(o): return f,json.load(open(o)).get('err')
    try:
        m=trace(f)
        if 'bad' not in m:
            e=abs(down(render(m,4),4)-load(f)).max(-1); m['err']=[float(e.mean()),float(np.quantile(e,.99))]
        else: m['err']=m['bad']
    except Exception as x: m=dict(err=repr(x),bad=repr(x))
    json.dump(m,open(o,'w')); return f,m['err']
if __name__=='__main__':
    os.makedirs('vec/m',exist_ok=True)
    with Pool(4) as P:
        for f,e in P.imap_unordered(job,[l.strip() for l in open(sys.argv[1])]): print(f,e,flush=True)
