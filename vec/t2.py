import sys; sys.path.insert(0,'vec'); from vec2 import *
A='wres/%s-release/res/drawable-hdpi-v4/%s.png'
for n in (0,3,11):
    p=load(A%('AnalogClock','circle%d'%n)); F,I,N=decompose(p); W,T=solve2(p,F,I); print(n,N)
    c,r=radial(T.sum(0)); print([round(x,2) for x in c],[(round(a,2),round(b,2)) for a,b in r])
    for nm,t in zip(N,T): 
        if nm=='GR': print('green',radial(t))
p=load(A%('AnalogClock','base_circle')); F,I,N=decompose(p); W,T=solve2(p,F,I); print(N,radial(T[0]),bars(T[0])[0],[rgba(f) for f in F],W.sum((1,2)))
for f in ('1','2','3','4','5','_base','_anim','_center'):
    p=load(A%('LocationReceiver','location_circle'+f)); F,I,N=decompose(p); W,T=solve2(p,F,I); print(f,p.shape,[rgba(x) for x in F],N,[radial(t) for t in T])
for f,c in (('EvaWeather','background'),('EvaMemoryWidget','memory_back')):
    im=Image.open(A%(f,c)).convert('RGBA'); a=np.array(im)
    cx=295 if f=='EvaWeather' else 462; print(f); 
    for y in range(24,90,2): print(y,[tuple(int(v) for v in a[y,x]) for x in (cx,cx+1,cx+15)])
