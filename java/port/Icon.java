package port;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.graphics.*;
import android.graphics.drawable.*;

/** Other apps' icons, redrawn like the launcher's own: green line art with a brown contour on a dark plate. */
public class Icon {
    /** Worked out at N x N, then halved; all the measurements below are for 256. */
    static final int N = 512, OUT = 256, LOOK = 3, GREEN = 0xff84d904, PLATE = 0xff1f2610, ORANGE = 0xffff7800, BROWN = 0xff8a4a00;
    /** Plain phone functions have a drawing of their own in the launcher. */
    static final String[][] OWN = {
        {"dialer", "phone_appli"}, {".contacts", "phone_book"}, {"messaging", "message"}, {"com.android.calendar", "calender"}, {"android.calendar", "calender"},
        {"grapheneos.camera", "camera"}, {"googlecamera", "camera"}, {"calculator", "calculator"}, {"deskclock", "alarm"}, {"gallery3d", "photo_gallary"},
        {"android.settings", "setting"}, {"android.vending", "play_store"}, {"android.youtube", "youtube"}, {"android.gm", "gmail"}, {"apps.maps", "map"},
        {"vanadium", "blowser"}, {"documentsui", "folder"}, {"grapheneos.apps", "android_market"} };

    public static Drawable theme(Drawable d, ActivityInfo a, Context c) { 
        Drawable q = fine(pick(d, a, c));
        if (q instanceof Sharp) try { ((Sharp) q).at(Drawer.icon, Drawer.icon); } catch (Throwable t) { }     // here, off the main thread, so that the drawer opens at once
        return q;
    }
    static final java.util.WeakHashMap<Bitmap, java.lang.ref.WeakReference<Sharp>> sharp = new java.util.WeakHashMap<Bitmap, java.lang.ref.WeakReference<Sharp>>();
    /** The same icon, but shrunk cleanly. */
    public static synchronized Drawable fine(Drawable d) {
        if (!(d instanceof BitmapDrawable) || d instanceof Sharp) return d;
        Bitmap b = ((BitmapDrawable) d).getBitmap();
        if (b == null || b.getConfig() != Bitmap.Config.ARGB_8888) return d;
        java.lang.ref.WeakReference<Sharp> r = sharp.get(b); Sharp s = r == null ? null : r.get();
        if (s == null) { s = new Sharp(b); s.setBounds(d.copyBounds()); sharp.put(b, new java.lang.ref.WeakReference<Sharp>(s)); }
        return s;
    }
    /** The phone shrinks a picture by skipping some of it, which leaves edges ragged; average it down to the exact size instead. */
    static class Sharp extends BitmapDrawable {
        final java.util.concurrent.ConcurrentHashMap<Integer, Bitmap> made = new java.util.concurrent.ConcurrentHashMap<Integer, Bitmap>();
        Bitmap at(int w, int h) {
            Bitmap b = getBitmap();
            if (b == null || w < 1 || h < 1 || w >= b.getWidth() || h >= b.getHeight()) return null;
            Bitmap z = made.get(w << 16 | h);
            if (z == null) { z = shrink(b, w, h); if (made.size() > 2) made.clear(); made.put(w << 16 | h, z); }
            return z;
        }
        Sharp(Bitmap b) { super(android.content.res.Resources.getSystem(), b); setFilterBitmap(true); }
        public void draw(Canvas c) {
            Rect r = getBounds(); Bitmap at = at(r.width(), r.height());
            if (at == null) { super.draw(c); return; }
            c.drawBitmap(at, null, r, getPaint());
        }
    }
    static Bitmap shrink(Bitmap b, int w, int h) {
        int W = b.getWidth(), H = b.getHeight(); int[] p = new int[W * H]; b.getPixels(p, 0, W, 0, 0, W, H);
        float[] a = new float[W * H * 4];
        for (int i = 0; i < p.length; i++) { float k = p[i] >>> 24; a[i * 4] = k; k /= 255; for (int j = 0; j < 3; j++) a[i * 4 + 1 + j] = (p[i] >> 16 - 8 * j & 255) * k; }
        a = turn(turn(a, W, H, w), H, w, h);      // each pass resizes rows and swaps rows for columns
        int[] q = new int[w * h];
        for (int i = 0; i < q.length; i++) { float k = Math.max(0, Math.min(255, a[i * 4])); int o = Math.round(k);
            for (int j = 0; j < 3; j++) o = o << 8 | Math.max(0, Math.min(255, k < 1 ? 0 : Math.round(a[i * 4 + 1 + j] * 255 / k))); q[i] = o; }
        Bitmap z = Bitmap.createBitmap(q, w, h, Bitmap.Config.ARGB_8888); z.setDensity(0); return z;
    }
    /** Resize the rows of a W x H picture to n points, smoothly (Mitchell), and transpose it. */
    static float[] turn(float[] a, int W, int H, int n) {
        float[] o = new float[n * H * 4]; float z = W / (float) n;
        for (int x = 0; x < n; x++) {
            float m = (x + .5f) * z; int i0 = Math.max(0, (int) (m - 2 * z)), i1 = Math.min(W - 1, (int) (m + 2 * z)); float[] k = new float[i1 - i0 + 1]; float sum = 0;
            for (int i = i0; i <= i1; i++) sum += k[i - i0] = kernel(Math.abs(i + .5f - m) / z);
            for (int y = 0; y < H; y++) { int t = (x * H + y) * 4;
                for (int i = i0; i <= i1; i++) { float f = k[i - i0] / sum; int s = (y * W + i) * 4; o[t] += a[s] * f; o[t + 1] += a[s + 1] * f; o[t + 2] += a[s + 2] * f; o[t + 3] += a[s + 3] * f; } }
        }
        return o;
    }
    static float kernel(float x) { return x < 1 ? (7 * x * x * x - 12 * x * x + 16 / 3f) / 6 : x < 2 ? (-7 / 3f * x * x * x + 12 * x * x - 20 * x + 32 / 3f) / 6 : 0; }
    static Drawable pick(Drawable d, ActivityInfo a, Context c) {
        if (d == null) return d;
        try {
            String p = a.packageName;
            if (p.startsWith("jp.co.")) return d;
            for (String[] o : OWN) if (p.contains(o[0])) {
                int id = c.getResources().getIdentifier(o[1], "drawable", c.getPackageName());
                if (id != 0) return c.getResources().getDrawable(id);
            }
            // drawn once, then kept until the app is updated (which moves its files)
            java.io.File dir = new java.io.File(c.getCacheDir(), "icons"), f = new java.io.File(dir, Long.toHexString((a.applicationInfo.sourceDir + a.name).hashCode() & 0xffffffffL) + "_" + LOOK + ".png");
            Bitmap b = f.exists() ? BitmapFactory.decodeFile(f.getPath()) : null;
            if (b == null) {
                b = draw(glyph(d));
                String[] old = dir.list(); if (old != null && old.length > 400) for (String x : old) new java.io.File(dir, x).delete();
                dir.mkdirs();
                java.io.FileOutputStream w = new java.io.FileOutputStream(f);
                try { b.compress(Bitmap.CompressFormat.PNG, 100, w); } finally { w.close(); }
            }
            b.setDensity(0);
            return new BitmapDrawable(c.getResources(), b);
        } catch (Throwable t) { android.util.Log.w("NERV", "icon " + a.packageName, t); return d; }
    }

    static int[] pixels(Bitmap b) { int[] p = new int[N * N]; b.getPixels(p, 0, N, 0, 0, N, N); return p; }
    /** Coverage of the icon's symbol, N x N, scaled to fill the plate. */
    static float[] glyph(Drawable d) throws Exception {
        Bitmap b = Bitmap.createBitmap(N, N, Bitmap.Config.ARGB_8888); Canvas k = new Canvas(b);
        float[] m = new float[N * N]; boolean line = false;
        if (d instanceof AdaptiveIconDrawable) {
            AdaptiveIconDrawable q = (AdaptiveIconDrawable) d; Drawable mono = null;
            if (android.os.Build.VERSION.SDK_INT >= 33) mono = (Drawable) AdaptiveIconDrawable.class.getMethod("getMonochrome").invoke(q);
            int o = -N / 5;
            if (mono != null) {
                mono = mono.mutate(); mono.setTint(-1); mono.setBounds(o, o, N - o, N - o); mono.draw(k); line = true;
                int[] p = pixels(b); for (int i = 0; i < p.length; i++) m[i] = (p[i] >>> 24) / 255f;
            } else {
                for (Drawable l : new Drawable[]{q.getBackground(), q.getForeground()}) if (l != null) { l.setBounds(o, o, N - o, N - o); l.draw(k); }
                apart(pixels(b), m, true);
            }
        } else {
            Rect r = d.copyBounds(); d.setBounds(0, 0, N, N); d.draw(k); d.setBounds(r);
            apart(pixels(b), m, false);
        }
        if (!line) m = blur(blur(m, 3), 3);
        return blur(centre(m), 1);
    }
    /** Tell the symbol from its background: what differs from the colour found round the edge. */
    static void apart(int[] p, float[] m, boolean whole) {
        int solid = 0; for (int v : p) if (v >>> 24 > 128) solid++;
        if (!whole && solid < N * N * .5f) { for (int i = 0; i < p.length; i++) m[i] = (p[i] >>> 24) / 255f; inner(p, m); return; }
        // the commonest colour among points on a ring well inside the shape
        java.util.HashMap<Integer, int[]> h = new java.util.HashMap<Integer, int[]>(); int[] top = null;
        for (int i = 0; i < 360; i++) for (float R : new float[]{.36f, .39f, .42f}) {
            int x = Math.round(N / 2 + N * R * (float) Math.cos(i * Math.PI / 180)), y = Math.round(N / 2 + N * R * (float) Math.sin(i * Math.PI / 180)), v = p[y * N + x];
            if (v >>> 24 < 200) continue;
            int key = (v >> 4) & 0xf0f0f; int[] e = h.get(key); if (e == null) h.put(key, e = new int[4]);
            e[0]++; e[1] += v >> 16 & 255; e[2] += v >> 8 & 255; e[3] += v & 255; if (top == null || e[0] > top[0]) top = e;
        }
        if (top == null) { for (int i = 0; i < p.length; i++) m[i] = (p[i] >>> 24) / 255f; return; }
        int r = top[1] / top[0], g = top[2] / top[0], bl = top[3] / top[0];
        float most = 1; float[] dist = new float[p.length];
        for (int i = 0; i < p.length; i++) {
            int v = p[i]; float dr = (v >> 16 & 255) - r, dg = (v >> 8 & 255) - g, db = (v & 255) - bl;
            dist[i] = v >>> 24 < 200 ? 0 : (float) Math.sqrt(.3f * dr * dr + .5f * dg * dg + .2f * db * db);
            int x = i % N - N / 2, y = i / N - N / 2; if (x * x + y * y < N * N * .16f && dist[i] > most) most = dist[i];
        }
        float t = Math.max(22, most * .42f);
        for (int i = 0; i < p.length; i++) m[i] = Math.max(0, Math.min(1, (dist[i] - t) / 14 + .5f));
    }
    /** A cut-out picture: keep dark lettering inside it as gaps, if there is much light and dark in it. */
    static void inner(int[] p, float[] m) {
        float lo = 255, hi = 0; for (int i = 0; i < p.length; i++) if (p[i] >>> 24 > 200) { float l = lum(p[i]); lo = Math.min(lo, l); hi = Math.max(hi, l); }
        if (hi - lo < 90) return;
        float mid = (lo + hi) / 2; int above = 0, n = 0; for (int v : p) if (v >>> 24 > 200) { n++; if (lum(v) > mid) above++; }
        boolean light = above * 2 < n;     // the rarer tone becomes the gap
        for (int i = 0; i < p.length; i++) if (p[i] >>> 24 > 128) { float s = Math.max(0, Math.min(1, (lum(p[i]) - mid) / 30 + .5f)); m[i] *= light ? 1 - s : s; }
    }
    static float lum(int v) { return .3f * (v >> 16 & 255) + .59f * (v >> 8 & 255) + .11f * (v & 255); }
    static float[] blur(float[] m, int r) { return run(run(m, r, 1), r, N); }
    /** Average along rows (step 1) or columns (step N). */
    static float[] run(float[] m, int r, int step) {
        float[] o = new float[m.length]; int other = step == 1 ? N : 1; float w = 1f / (2 * r + 1);
        for (int y = 0; y < N; y++) { float s = 0; int at = y * other;
            for (int x = 0; x < N; x++) { if (x == 0) for (int i = 0; i < r; i++) s += m[at + i * step];
                if (x + r < N) s += m[at + (x + r) * step]; if (x - r - 1 >= 0) s -= m[at + (x - r - 1) * step]; o[at + x * step] = s * w; } }
        return o;
    }
    /** Fit the symbol to the middle of the plate. */
    static float[] centre(float[] m) {
        int x0 = N, x1 = -1, y0 = N, y1 = -1;
        for (int y = 0; y < N; y++) for (int x = 0; x < N; x++) if (m[y * N + x] > .5f) { x0 = Math.min(x0, x); x1 = Math.max(x1, x); y0 = Math.min(y0, y); y1 = Math.max(y1, y); }
        if (x1 < x0) return m;
        float s = Math.max(.35f, Math.min(2.4f, N * .57f / Math.max(x1 - x0, y1 - y0))), cx = (x0 + x1) / 2f, cy = (y0 + y1) / 2f;
        float[] o = new float[m.length];
        for (int y = 0; y < N; y++) for (int x = 0; x < N; x++) {
            float u = (x - N / 2f) / s + cx, v = (y - N * .475f) / s + cy; int i = (int) Math.floor(u), j = (int) Math.floor(v);
            if (i < 0 || j < 0 || i >= N - 1 || j >= N - 1) continue;
            float a = u - i, b = v - j; int k = j * N + i;
            o[y * N + x] = (m[k] * (1 - a) + m[k + 1] * a) * (1 - b) + (m[k + N] * (1 - a) + m[k + N + 1] * a) * b;
        }
        return o;
    }

    /** Exact distance (in 256ths of the icon) from each point to the nearest one where on[] == what. */
    static float[] dist(boolean[] on, boolean what) {
        float[] d = new float[N * N], f = new float[N], z = new float[N + 1]; int[] v = new int[N];
        for (int i = 0; i < d.length; i++) d[i] = on[i] == what ? 0 : 1e7f;
        for (int pass = 0; pass < 2; pass++) { int st = pass == 0 ? N : 1, ot = pass == 0 ? 1 : N;
            for (int l = 0; l < N; l++) { int at = l * ot, k = 0;
                for (int q = 0; q < N; q++) f[q] = d[at + q * st];
                v[0] = 0; z[0] = -1e9f; z[1] = 1e9f;
                for (int q = 1; q < N; q++) {
                    float s;
                    while ((s = ((f[q] + q * q) - (f[v[k]] + v[k] * v[k])) / (2 * (q - v[k]))) <= z[k]) k--;
                    v[++k] = q; z[k] = s; z[k + 1] = 1e9f;
                }
                k = 0;
                for (int q = 0; q < N; q++) { while (z[k + 1] < q) k++; float x = q - v[k]; d[at + q * st] = x * x + f[v[k]]; }
            } }
        for (int i = 0; i < d.length; i++) d[i] = (float) Math.sqrt(d[i]) * OUT / N;
        return d;
    }
    static int mix(int a, int b, float t) {
        t = Math.max(0, Math.min(1, t)); int o = 0xff;
        for (int s = 16; s >= 0; s -= 8) o = o << 8 | Math.round((a >> s & 255) * (1 - t) + (b >> s & 255) * t);
        return o;
    }
    static float cl(float x) { return Math.max(0, Math.min(1, x)); }
    static Bitmap draw(float[] m) {
        boolean[] on = new boolean[N * N]; for (int i = 0; i < m.length; i++) on[i] = m[i] > .5f;
        float[] in = dist(on, false), out = dist(on, true); int[] px = new int[N * N]; int low = 0;
        for (int i = 0; i < px.length; i++) {
            int c = PLATE;
            if (on[i]) c = mix(PLATE, GREEN, .22f + .78f * cl(9.5f - in[i]));
            else { float o = out[i], e = Math.min(cl(o - 10.5f), cl(15 - o)); if (e > 0) { c = mix(PLATE, BROWN, e); low = Math.max(low, i / N * OUT / N); } }
            px[i] = c;
        }
        Bitmap b = Bitmap.createBitmap(OUT, OUT, Bitmap.Config.ARGB_8888); Canvas k = new Canvas(b); Paint q = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        float f = 9; RectF r = new RectF(f, f, OUT - f, OUT - f);
        BitmapShader sh = new BitmapShader(Bitmap.createBitmap(px, N, N, Bitmap.Config.ARGB_8888), Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
        Matrix half = new Matrix(); half.setScale(OUT / (float) N, OUT / (float) N); sh.setLocalMatrix(half);
        q.setShader(sh);
        k.drawRoundRect(r, 8, 8, q); q.setShader(null);
        int y = Math.min(OUT - 36, low + 2);
        for (int i = -1; i <= 1; i++) { float x = OUT / 2 + i * 13;
            q.setColor(BROWN); k.drawRect(x - 2, y + 12, x + 2, OUT - f, q); q.setColor(GREEN); k.drawRoundRect(x - 3.5f, y - 2, x + 3.5f, y + 4, 2, 2, q); q.setColor(ORANGE); k.drawRect(x - 4, y + 6, x + 4, y + 13, q); }
        q.setColor(ORANGE); q.setStyle(Paint.Style.STROKE); q.setStrokeWidth(5.5f); k.drawRoundRect(r, 8, 8, q);
        return b;
    }
}
