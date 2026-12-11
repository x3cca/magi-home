"""English lettering for the few NERV Staff pictures that only had Japanese -> en/out/"""
import os,io
import numpy as np
from PIL import Image,ImageDraw,ImageFont
F='apkres/assets/HelveticaNeueLTPro-BdCn.otf'; os.makedirs('en/out',exist_ok=True)
def op(n): return Image.open('sr/out/%s.png'%n if os.path.exists('sr/out/%s.png'%n) else 'wres/NervStaff-release/res/drawable-hdpi-v4/%s.png'%n).convert('RGBA')
def put(n,box,text,size,left=False,ink0=None):
    """paint over the lettering in box (fractions of the picture) and letter it in the same colour"""
    im=op(n); W,H=im.size; a=np.array(im); x0,y0,x1,y1=int(box[0]*W),int(box[1]*H),int(box[2]*W),int(box[3]*H)
    r=a[y0:y1,x0:x1]; bg=np.median(r.reshape(-1,4),0); d=abs(r.astype(float)-bg).sum(-1); ink=np.array(ink0) if ink0 else np.median(r[d>.7*d.max()],0).astype(int)
    r[:]=bg.astype('uint8'); im=Image.fromarray(a)
    f=ImageFont.truetype(F,int(size*H)); g=Image.new('L',im.size); dr=ImageDraw.Draw(g)
    dr.text((x0 if left else (x0+x1)/2,(y0+y1)/2+size*H*.11),text,font=f,fill=255,anchor='lm' if left else 'mm')
    im.paste(tuple(ink),(0,0),g) if bg[3]>128 else im.alpha_composite(Image.composite(Image.new('RGBA',im.size,tuple(ink)),Image.new('RGBA',im.size,tuple(ink[:3])+(0,)),g))
    im.save('en/out/%s.png'%n); print(n,im.size,bg,ink)
for s in ('','_on'): put('setting_profile_change_bottun'+s,(.13,.16,.95,.84),'CHANGE PROFILE PHOTO',.5,True,None if s else (255,125,10,255))
for s in ('','_normal'): put('alarm_stop'+s,(.3,.15,.7,.85),'STOP ALARM',.52)
put('alarm_snooze',(.022,.84,.5,1),'RESUMES IN',.1,True)
