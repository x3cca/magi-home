import subprocess,numpy as np,sys
w,h=270,606; m=sys.argv[1]
p=subprocess.run(['ffmpeg','-v','quiet','-i',m,'-map','0:v:0','-vf',f'scale={w}:{h}','-fps_mode','passthrough','-f','rawvideo','-pix_fmt','gray','-'],capture_output=True).stdout
f=np.frombuffer(p,np.uint8).reshape(-1,h,w).astype(int)[:,40:540]; m_=f.mean((1,2)); d=np.abs(np.diff(f,axis=0)).mean((1,2))
print(' '.join('%d:%.1f/%.1f'%(i+1,m_[i+1],d[i]) for i in range(len(d)) if .12<d[i]<2.0 ))
