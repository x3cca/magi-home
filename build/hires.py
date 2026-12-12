"""Doubles the launcher's xhdpi drawables -> hires/ ; build.py swaps them in and calls the folder 640 dpi"""
import sys; sys.argv=['x','vector','__none__']; sys.path[:0]=['vec','build']
import os,io,glob,struct,zlib
from PIL import Image
import wbuild2 as B
os.makedirs('hires',exist_ok=True)
for f in sorted(glob.glob('apkres/res/drawable-xhdpi-v4/*')):
    b=os.path.basename(f); ic='vec/icons/'+b; raw=None
    import zipfile
    raw=zipfile.ZipFile('apps/MAGIHome-release.apk').read('res/drawable-xhdpi/'+b.replace('i.png','i.ch.png') if b=='i.png' else 'res/drawable-xhdpi/'+b)
    if os.path.exists(ic):
        im=Image.open(ic).convert('RGBA'); o=io.BytesIO(); im.resize((288,288),Image.LANCZOS).save(o,'PNG',optimize=True); d=o.getvalue()
    elif b.endswith('.9.png'): d=B.png(B.lanczos(raw,False),B.nine(raw))
    else: d=B.png(B.lanczos(raw)); print('resized',b)
    open('hires/'+('i.ch.png' if b=='i.png' else b),'wb').write(d)
