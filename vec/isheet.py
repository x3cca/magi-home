import sys; from PIL import Image
L=sys.argv[1:]; W=3; o=Image.new('RGB',(W*600,(len(L)+W-1)//W*300),(60,20,20))
for k,n in enumerate(L):
    x,y=k%W*600,k//W*300; a=Image.open('apkres/res/drawable-xhdpi-v4/%s.png'%n).convert('RGBA').resize((288,288),0); b=Image.open('vec/icons/%s.png'%n); o.paste(a,(x+4,y+4),a); o.paste(b,(x+302,y+4),b)
o.save('/tmp/z.png')
