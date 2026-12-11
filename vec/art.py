"""vector artwork for every widget drawable -> vec/v/<app>/<name>.json ; renders later"""
import sys; sys.path.insert(0,'vec'); from vec2 import *

OR,YE,GR,RE='#ff7800','#ffad00','#84d904','#df0813'
L=lambda s,ink='YE':(s,ink,('Bd',),9.5,13.5)
TEXT={
'AnalogClock/bg':[L('Clock')],'BatteryReceiver/bg':[L('Battery')],
'EvaAntennaLevelWidget/antenna_level_back':[L('Antenna Level'),('LEVEL.','OR',('Roman','Md'),16,26)],
'EvaCalendarWidget/calender':[L('Calendar')],
'EvaCPUWidget/cpu_back2':[L('CPU'),('USER','GR',('Cn',),9,14),('SYSTEM','YE',('Cn',),9,14),('IDLE','YE',('Cn',),9,14)]+[('%',i,('Md','Bd','Cn','BdCn'),7,15) for i in('GR','YE','YE')],
'EvaDetectEarphoneWidget/earphone_back':[L('EarPhone'),('EarPhone','OR',('Roman','Md'),22,34)],
'EvaDetectEarphoneWidget/earphone_on':[('Connected','GR',('Bd',),14,22)],
'EvaDetectEarphoneWidget/earphone_off':[('Unconnected','GR',('Bd',),14,22)],
'EvaDetectUSBWidget/usb_back':[L('USB'),('USB','OR',('Roman','Md'),28,44)],
'EvaDetectUSBWidget/usb_on':[('Connected','GR',('Bd',),14,22)],
'EvaDetectUSBWidget/usb_off':[('Unconnected','GR',('Bd',),14,22)],
'EvaDigitalClockWidget/date_time_back':[L('Date / Time')],
'EvaGoogle/google1':[L('Google')],'EvaGoogle/google2':[L('Voice Search')],
'EvaMemoryWidget/memory_back':[L('Memory'),('Active','OR',('Bd',),14,22),('Free','OR',('Bd',),14,22)],
'EvaNewsReceiver/bg':[L('News'),('NEWS','OR',('Bd',),18,30),('News Source by Eva Commu','OR',('Bd',),9,13)],
'EvaStorageCounterWidget/background':[L('Storage')],
'EvaStorageCounterWidget/label_int':[('Main Unit','OR',('BdCn',),22,34),('Free Space / Total Capacity','OR',('Bd',),6,10)],
'EvaStorageCounterWidget/label_ext':[('SD Card','OR',('BdCn',),22,34),('Free Space / Total Capacity','OR',('Bd',),6,10)],
'EvaUserPhoneNoWidget/user_phone_no_back':[L('User Phone No.')],
'EvaWeather/background':[L('Weather'),('HIGHS','OR',('BdCn',),9,16),('LOWS','OR',('BdCn',),9,16)]+[(c,'OR',('BdCn','Cn','Bd'),5,9) for c in 'NWES'],
'LocationReceiver/location_back':[L('Location')]+[(s,'OR',('BdCn',),14,24) for s in ('Latitude','Longitude','Error Range','Altitude')],
'MemoPad/memo_bg':[L('Memo')],
'magiUniqueId/home_kakidashi_statistic_back':[L('Unique No.'),('SH06D NERV','OR',('BdCn',),30,50),('EVANGELION Android','YE',('Md','Bd'),9,13),('NERV MODEL','YE',('Md','Bd'),9,13)],
}
def ring(cx,cy,r,th,c): return f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="none" stroke="{c}" stroke-width="{th}"/>'
def disc(cx,cy,r,c,o=1): return f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="{c}" fill-opacity="{o}"/>'
SVG={}   # (body)
RR=[35,37.5,40,42.5,45,47.5,52.5,55,57.5,60,62.5,65]
def clock(n):
    greens={0:None}
    return lambda g: ''.join(ring(81.5,89,r,1.3,GR if r==g else OR) for r in RR)
SVG['AnalogClock/base_circle']=disc(81.5,89,30,'#1f280f')+ring(81.5,89,30,1.3,GR)+f'<path fill="{GR}" d="M81 62h1v6h-1zM81 110h1v6h-1z"/>'
SVG['LocationReceiver/location_circle_base']=disc(31.05,30.52,30.24,'#340000')+ring(31.05,30.52,30.24,1.35,OR)
SVG['LocationReceiver/location_circle_anim']=disc(30,30,29.4,'#1f280f')+ring(30,30,29.4,1.3,GR)
SVG['LocationReceiver/location_circle_center']=disc(30,30,4.2,GR)
for n,(cx,cy,r,dot) in {1:(31,30.5,10.2,1),2:(30.5,30.5,15,1),3:(30.5,30.2,19.75,1),4:(31,30.5,25.2,1),5:(30.5,30.5,30.2,1)}.items():
    SVG[f'LocationReceiver/location_circle{n}']=disc(cx,cy,r,'#1f280f')+ring(cx,cy,r,1.3,GR)+disc(cx,cy,4.2,GR)
def gring(p):
    """weather / memory: gradient annulus -> svg underlay, and paint the panel back over it"""
    h,w,_=p.shape; rgb=p[...,:3]; d=(rgb[...,0]-48)/84; g=rgb[...,1]/217
    m=(g>.05)&(abs(d-g)<.2); lab,n=nd.label(m,structure=np.ones((3,3))); obs=nd.find_objects(lab); best=None
    for i,sl in enumerate(obs,1):
        hh,ww=sl[0].stop-sl[0].start,sl[1].stop-sl[1].start
        if 30<hh<60 and abs(hh-ww)<=4 and (best is None or hh>best[0]): best=(hh,i)
    i=best[1]; yy,xx=np.mgrid[:h,:w]+.5; on=np.where(lab==i,g,0)
    ys,xs=np.where(lab==i); cx,cy=(xs.min()+xs.max()+1)/2,(ys.min()+ys.max()+1)/2
    def prof(cx,cy): 
        r=np.hypot(xx-cx,yy-cy); b=(r/.25).astype(int); return np.bincount(b.ravel(),on.ravel())/np.maximum(np.bincount(b.ravel()),1)
    cx,cy=max(((cx+dx,cy+dy) for dx in (-1,-.5,0,.5,1) for dy in (-1,-.5,0,.5,1)),key=lambda c:(prof(*c)**2*np.arange(len(prof(*c)))).sum())
    q=nd.gaussian_filter1d(prof(cx,cy),1.); pk=sorted(sorted([j for j in range(1,len(q)-1) if q[j]>=q[j-1] and q[j]>q[j+1]],key=lambda j:-q[j])[:2]); ri,ro=[(j+.5)*.25 for j in pk]
    rr=np.hypot(xx-cx,yy-cy); print('  gring',cx,cy,ri,ro,[round(float(v),2) for v in q[20:110:2]])
    p=p.copy(); 
    ink_or=(rr>ro+1.5)
    p[(rr<ro+1.6)&(rr>ri-1.6)]=np.array([52*236/255,0,0,236])
    body=f'<defs><linearGradient id="g" gradientUnits="userSpaceOnUse" x1="0" x2="0" y1="{cy-ro}" y2="{cy+ro}"><stop offset="0" stop-color="{GR}" stop-opacity=".52"/><stop offset="1" stop-color="{GR}" stop-opacity=".06"/></linearGradient></defs>'
    ann=f'M{cx-ro} {cy}a{ro} {ro} 0 1 0 {2*ro} 0a{ro} {ro} 0 1 0 {-2*ro} 0zM{cx-ri} {cy}a{ri} {ri} 0 1 0 {2*ri} 0a{ri} {ri} 0 1 0 {-2*ri} 0z'
    body+=f'<path fill="url(#g)" fill-rule="evenodd" d="{ann}"/><path fill="none" stroke="{GR}" stroke-opacity=".42" stroke-width="1.3" d="{ann}"/>'
    return p,body
SKIP={'ic_launcher','icon'}
SHARP={'arrow','denpa_table','green','orange','red','current','denpa','charge','mark','title_bar','memory_green_light','memory_number_line','cpu_green','cpu_orange','long_arrow','short_arrow','colon'}|{f'memory{i}' for i in range(1,14)}
PREV={'analogclock','battery','antenna','calendar_icon','cpu','earphone','usb','digitalclock','google','memory','news','storage','number','weather','location','unique_no','memo','bg_all','cpu_back','memory_bg'}
def key(f): q=f.split('/'); return q[1].replace('-release','')+'/'+q[-1][:-4]
def job(f):
    k=key(f); app,n=k.split('/'); log=[k]
    if n in SKIP or n in SHARP and not(app=='EvaStorageCounterWidget' or n=='green' and app=='EvaWeather') or n in PREV: return
    o='vec/v/'+k.replace('/','__')+'.json'
    try:
        im=Image.open(f); w,h=im.size
        if app=='AnalogClock' and n.startswith('circle'):
            p=load(f); F,I,N=decompose(p); W,T=solve2(p,F,I); g=None
            if 'GR' in N: g=radial(T[N.index('GR')])[1][0][0]; g=min(RR,key=lambda r:abs(r-g))
            SVG[k]=clock(0)(g); log.append(f'green {g}')
        if k in SVG: m=dict(w=w,h=h,svg=SVG[k])
        else:
            p=load(f); under=None
            if k in('EvaWeather/background','EvaMemoryWidget/memory_back'): p,under=gring(p)
            m=build(p,TEXT.get(k,()),log.append,split=k in('EvaDetectUSBWidget/usb_back','EvaDetectEarphoneWidget/earphone_back'))
            if under: m['under']=under
        json.dump(m,open(o,'w')); e=abs(down(rend(m,2),2)-load(f)).max(-1); log.append('  err %.2f q99 %.1f'%(e.mean(),np.quantile(e,.99)))
    except Exception as x:
        import traceback; log.append(traceback.format_exc())
    print('\n'.join(log),flush=True)
def rend(m,s): return svgrgba(m['svg'],m['w'],m['h'],s) if 'svg' in m else render(m,s)
if __name__=='__main__':
    os.makedirs('vec/v',exist_ok=True); fs=[l.strip() for l in open('vec/list.txt')]
    fs=[f for f in fs if 'ldpi' not in f and 'mdpi' not in f]
    if len(sys.argv)>1: fs=[f for f in fs if any(a in key(f) for a in sys.argv[1:])]
    for f in fs: job(f)
