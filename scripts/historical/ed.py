def sub(s,a,b,n=1):
    assert s.count(a)==n,(s.count(a),a[:80]); return s.replace(a,b)
f='java/port/Icon.java'; s=open(f).read()
s=sub(s,'return fine(pick(d, a, c)); }','''
        Drawable q = fine(pick(d, a, c));
        if (q instanceof Sharp) try { ((Sharp) q).at(Drawer.icon, Drawer.icon); } catch (Throwable t) { }     // here, off the main thread, so that the drawer opens at once
        return q;
    }''')
s=sub(s,'        Bitmap at;\n','''        final java.util.concurrent.ConcurrentHashMap<Integer, Bitmap> made = new java.util.concurrent.ConcurrentHashMap<Integer, Bitmap>();
        Bitmap at(int w, int h) {
            Bitmap b = getBitmap();
            if (b == null || w < 1 || h < 1 || w >= b.getWidth() || h >= b.getHeight()) return null;
            Bitmap z = made.get(w << 16 | h);
            if (z == null) { z = shrink(b, w, h); if (made.size() > 2) made.clear(); made.put(w << 16 | h, z); }
            return z;
        }
''')
a=s.index('            Rect r = getBounds(); Bitmap b = getBitmap();'); b=s.index('            c.drawBitmap(at, null',a)
s=s[:a]+'            Rect r = getBounds(); Bitmap at = at(r.width(), r.height());\n            if (at == null) { super.draw(c); return; }\n'+s[b:]
s=sub(s,'cl(14.5f - o))','cl(15 - o))').replace('LOOK = 2','LOOK = 3')
open(f,'w').write(s)
f='java/port/W.java'; s=open(f).read()
s=sub(s,'        android.graphics.Rect r = d.copyBounds();\n        d = Icon.fine(d);\n','        d = Icon.fine(d);\n        android.graphics.Rect r = d.copyBounds();\n')
s=sub(s,'            icon.setBounds(x, y, x + s, y + s);\n            icon.draw(c);','            Rect old = icon.copyBounds();\n            icon.setBounds(x, y, x + s, y + s);\n            icon.draw(c);\n            icon.setBounds(old);')
open(f,'w').write(s)
