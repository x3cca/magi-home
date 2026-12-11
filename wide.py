import subprocess,numpy as np
from PIL import Image
w,h=520,540
r=subprocess.run(['ffmpeg','-v','error','-i','r.mp4','-map','0:v:0','-vf',f'scale={w}:{h}','-fps_mode','passthrough','-f','rawvideo','-pix_fmt','rgb24','-'],capture_output=True); print(r.stderr[:300]); p=r.stdout
F=np.frombuffer(p,np.uint8).reshape(-1,h,w,3); f=F.mean(-1)[:,40:480]
m=f.mean((1,2)); d=np.abs(np.diff(f,axis=0)).mean((1,2)); print(len(F))
for i in range(1,len(f)-1):
    ab,bc,ac=d[i-1],d[i],np.abs(f[i+1]-f[i-1]).mean()
    if min(ab,bc)>1.15*ac and min(ab,bc)>.6: print('BLINK',i,ab,bc,ac)
print(' '.join('%d:%.1f/%.1f'%(i+1,m[i+1],d[i]) for i in range(len(d)) if .5<d[i]<4))
k=list(range(0,len(F),max(1,len(F)//28)))[:28]; W=Image.new('RGB',(7*262,4*272))
for i,j in enumerate(k): W.paste(Image.fromarray(F[j]).resize((260,270)),(i%7*262,i//7*272))
W.save('nshots/v.png')
