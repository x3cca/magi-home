import subprocess,numpy as np,sys
w,h=270,606
p=subprocess.run(['ffmpeg','-v','quiet','-i','r.mp4','-map','0:v:0','-vf',f'scale={w}:{h}','-fps_mode','passthrough','-f','rawvideo','-pix_fmt','gray','-'],capture_output=True).stdout
t=[float(x) for x in subprocess.run("ffprobe -v error -select_streams v:0 -show_entries frame=pts_time -of csv=p=0 r.mp4",shell=True,capture_output=True,text=True).stdout.replace(',','').split()]
f=np.frombuffer(p,np.uint8).reshape(-1,h,w).astype(int); d=np.abs(np.diff(f[:,40:540],axis=0)).mean((1,2)); m=f[:,40:540].mean((1,2))
# flag: frame that differs from both neighbours more than they differ from one another
for i in range(1,len(f)-1):
    ab=np.abs(f[i,40:540]-f[i-1,40:540]).mean(); bc=np.abs(f[i+1,40:540]-f[i,40:540]).mean(); ac=np.abs(f[i+1,40:540]-f[i-1,40:540]).mean()
    if min(ab,bc)>1.15*ac and ac<min(ab,bc) and min(ab,bc)>.6: print('BLINK',i,'%.3f'%t[i],'%.2f %.2f %.2f'%(ab,bc,ac))
for i in range(1,len(d)):
    if d[i]>2.5*max(d[i-1],.6): print('jump',i+1,'%.3f'%t[i+1],'%.2f after %.2f'%(d[i],d[i-1]),'gap %.0fms'%(1000*(t[i+1]-t[i])))
