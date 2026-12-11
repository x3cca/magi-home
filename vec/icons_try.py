import sys; sys.path.insert(0,'vec'); from vec2 import *
o=Image.new('RGB',(3*400,2*400),(60,20,20))
for k,n in enumerate(('gmail','magi','num3','weather','magic5','e_book')):
    p=load('apkres/res/drawable-xhdpi-v4/%s.png'%n); m=build(p); i=unprem(render(m,4)); o.paste(i,(k%3*400+8,k//3*400+8),i); print(n,len(m['inks']),flush=True)
o.save('/tmp/z.png')
