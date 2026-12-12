import texture2ddecoder as t,struct,numpy as np
from PIL import Image
for n in ('polytope','soner','soner_up','soner_down'):
    d=open(f'raw/{n}.pvr','rb').read();h,w=struct.unpack_from('<II',d,4)
    im=Image.frombytes('RGBA',(w,h),t.decode_pvrtc(d[52:],w,h,False),'raw','BGRA'); im.save(f'png/{n}_pvr.png')
    p=Image.open(f'png/{n}.png').convert('RGBA'); a=np.asarray(im).astype(int);b=np.asarray(p).astype(int)
    print(n,'diff',abs(a-b).mean(),'flip',abs(a[::-1]-b).mean(),'alpha',np.unique(a[...,3])[:8],np.unique(b[...,3])[:8],len(np.unique(b[...,3])))
    bg=Image.new('RGBA',(w*2,h),(0,90,0,255)); bg.alpha_composite(im,(0,0));bg.alpha_composite(p,(w,0)); bg.resize((512,256)).save(f'png/{n}_cmp.png')
W=Image.new('RGB',(512,1024))
for i,n in enumerate(('polytope','soner','soner_up','soner_down')): W.paste(Image.open(f'png/{n}_cmp.png').convert('RGB'),(0,256*i))
W.save('png/cmp.png')
