import subprocess,sys; from PIL import Image
# sheet.py mp4 f0 f1 tileW cols x0 y0 x1 y1 (540x1212 space)
m,a,b,tw,c=sys.argv[1],*map(int,sys.argv[2:6]); box=tuple(map(int,sys.argv[6:10])) or (0,0,540,1212)
p=subprocess.run(['ffmpeg','-v','quiet','-i',m,'-map','0:v:0','-vf',f"select='between(n,{a},{b})',scale=540:1212",'-fps_mode','passthrough','-f','rawvideo','-pix_fmt','rgb24','-'],capture_output=True).stdout
n=len(p)//(540*1212*3); th=tw*(box[3]-box[1])//(box[2]-box[0]); W=Image.new('RGB',((tw+4)*c,(th+4)*((n+c-1)//c)))
for i in range(n): W.paste(Image.frombytes('RGB',(540,1212),p[i*540*1212*3:(i+1)*540*1212*3]).crop(box).resize((tw,th)),(i%c*(tw+4),i//c*(th+4)))
W.save('nshots/v.png')
