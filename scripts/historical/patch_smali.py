import re
p='smali/jp/co/evangelion/nervhome/a/f.smali'; s=open(p).read()
new='''.method public static final a(Landroid/content/res/Resources;I)Ljp/co/evangelion/nervhome/a/f;
    .registers 5
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v1, 0x0
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;
    move-result-object v1
    const/4 v2, 0x0
    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object v0
    invoke-static {v0}, Ljp/co/evangelion/nervhome/a/f;->a(Landroid/graphics/Bitmap;)Ljp/co/evangelion/nervhome/a/f;
    move-result-object v0
    return-object v0
.end method'''
s,n=re.subn(r'\.method public static final a\(Landroid/content/res/Resources;I\).*?\.end method',lambda m:new,s,flags=re.S); assert n==1; open(p,'w').write(s)
