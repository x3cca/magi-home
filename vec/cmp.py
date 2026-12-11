import sys,glob; sys.path.insert(0,'vec'); from vec2 import *; import art as A
# rows: lanczos 4x | vector 4x
rows=[]
for f in sys.argv[2:]:
    f=glob.glob('wres/'+f)[0]
    im=Image.open(f).convert('RGBA'); w,h=im.size
    m=json.load(open('vec/v/'+A.key(f).replace('/','__')+'.json'))
    if 'bad' in m: print(f,m['bad']); continue
    s=2; L=im.resize((w*s,h*s),Image.LANCZOS); V=unprem(A.rend(m,s))
    c=Image.new('RGBA',(w*s*2+10,h*s+10),(60,60,90,255)); 
    for x,i in ((0,L),(w*s+10,V)): c.paste(Image.new('RGB',i.size,(10,10,30)),(x,0)); c.alpha_composite(i,(x,0))
    rows.append(c)
W=max(r.width for r in rows); H=sum(r.height for r in rows); o=Image.new('RGB',(W,H),(60,60,90)); y=0
for r in rows: o.paste(r,(0,y)); y+=r.height
o.save(sys.argv[1]); print(o.size)
