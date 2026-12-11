import sys; sys.path.insert(0,'vec'); from vec import *
for f in sys.argv[1:]:
    p=load(f); fl,ik=flats_inks(p); print(f.split('/')[-1],p.shape[:2],'flats',[rgba(c) for c in fl],'inks',[rgba(c) for c in ik])
