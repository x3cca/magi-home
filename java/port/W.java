package port;
import android.appwidget.*;
import android.content.res.Resources;
import android.graphics.*;
import android.graphics.drawable.Drawable;
import android.opengl.GLES20;
import android.os.*;
import android.view.*;

/** Geometry helpers for running the SH-06D launcher on modern / foldable displays. */
public class W {
    public static int cw, ch;          // cell pitch in px
    static float lastX;

    // ---- pages -------------------------------------------------------
    static boolean wide(int w, int h) { return h > 0 && w > h * 0.8f; }
    static boolean wide(View v) { return wide(v.getWidth(), v.getHeight()); }
    /** Width of one home page: the whole display, or half of it when it is near square (two pages visible). */
    public static int pw(View ws) { if (ws instanceof jp.co.evangelion.nervhome.Workspace) alone((jp.co.evangelion.nervhome.Workspace) ws); int w = ws.getWidth(); return wide(ws) ? w / 2 : w; }
    public static int pageSpec(int ws, int hs) {
        int w = View.MeasureSpec.getSize(ws), h = View.MeasureSpec.getSize(hs);
        two = wide(w, h);
        return two ? View.MeasureSpec.makeMeasureSpec(w / 2, View.MeasureSpec.EXACTLY) : ws;
    }
    /** Two pages are showing (set while measuring). */
    public static volatile boolean two;
    static final int HOME = 3;         // the middle page of seven, where the launcher starts: spreads pair up from here
    public static int rel(int k) { return Math.floorMod(k - HOME, 7); }
    /** Page reached by one swipe from page p (may run past either end; the caller wraps it). */
    public static int spin(int p, int dir) { return p + dir * steps(p, 7, dir); }
    /** Two at a time, seven pages make these spreads, counting from home: 0+1, 2+3, 4 by itself (it is the furthest away), 5+6. */
    static final int ALONE = 4;
    /** Is page k (counted from home) the left half of a spread? */
    public static boolean left(int r) { return r == 0 || r == 2 || r == 4 || r == 5; }
    /** Which quarter of the wheel the spread that begins with page r takes. */
    public static int slot(int r) { return r < 5 ? r / 2 : 3; }
    public static int align(int k) { return two && !left(rel(k)) ? k - 1 : k; }
    /** How many pages one swipe moves: 1 normally, a whole spread when two are showing. */
    public static int steps(int p, int n, int dir) {
        int r = rel(p);
        if (!two || !left(r) || dir > 0 && r == ALONE || dir < 0 && r == ALONE + 1) return 1;
        return 2;
    }
    /** Keep the page after the lone one out of sight (and reach) while the lone one is showing. */
    static java.lang.ref.WeakReference<View> watched;
    static void alone(final jp.co.evangelion.nervhome.Workspace ws) {
        if (watched != null && watched.get() == ws) return;
        watched = new java.lang.ref.WeakReference<View>(ws);
        ws.getViewTreeObserver().addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() { public boolean onPreDraw() {
            int n = ws.getChildCount();
            if (n != 7) return true;
            int p = ws.l(), off = two && p >= 0 && rel(p) == ALONE ? (p + 1) % n : -1;
            for (int i = 0; i < n; i++) ws.getChildAt(i).setTranslationY(i == off ? 100000 : 0);
            return true;
        } });
    }
    public static int turn(View ws, int k, int dir) {
        int n = ((ViewGroup) ws).getChildCount();
        return n == 0 ? k : k + dir * steps((k % n + n) % n, n, dir);
    }
    public static boolean far(View ws, int d) { return d > pw(ws) * (two ? 2 : 1); }
    public static void touch(MotionEvent e) { lastX = e.getX(); }
    public static int side(View ws) { return wide(ws) && lastX >= pw(ws) ? 1 : 0; }
    public static int dropX(View ws, int x) { return x - side(ws) * pw(ws); }
    public static int page(View ws, int p) { int n = ((ViewGroup) ws).getChildCount(); if (two && rel(p) == ALONE) return p; return ((p + side(ws)) % n + n) % n; }
    public static int pageOf(View ws, View child) {
        ViewParent p = child.getParent();
        return p instanceof View ? ((ViewGroup) ws).indexOfChild((View) p) : -1;
    }

    // ---- cells -------------------------------------------------------
    public static int cells(View cell, int wSpec, int hSpec, int bottom) {
        int w = View.MeasureSpec.getSize(wSpec), h = View.MeasureSpec.getSize(hSpec);
        cw = w / 4; ch = (h - bottom) / 6;
        if (!(cell.getBackground() instanceof Grid)) cell.setBackgroundDrawable(new Grid());
        return cw;
    }

    // ---- widgets -----------------------------------------------------
    static float dp() { return Resources.getSystem().getDisplayMetrics().density; }
    /** Convert provider dimensions to the footprint used for vacancy checks and storage. */
    public static int[] widgetSpan(View page, AppWidgetProviderInfo info, int paddedW, int paddedH) {
        float density = page.getResources().getDisplayMetrics().density;
        if (info.provider.getPackageName().startsWith("jp.co.evangelion.")) {
            // Bundled providers encode columns as 70n - 8 dp and rows as 73m - 9 dp.
            // Their host removes Android padding and scales the art to the chosen cells.
            return new int[] { Math.max(1, Math.round((info.minWidth / density + 8) / 70)),
                               Math.max(1, Math.round((info.minHeight / density + 9) / 73)) };
        }
        // Before the first measure, fall back to the original launcher's 80dp pitch.
        return new int[] { span(paddedW, cw, density), span(paddedH, ch, density) };
    }

    static int span(int pixels, int pitch, float density) {
        return Math.max(1, (int) Math.ceil(pixels / (pitch > 0 ? (double) pitch : 80 * density)));
    }

    /** Size an EVA widget was designed at (px) as w<<32|h, or 0 if this is some other widget. */
    public static long design(AppWidgetHostView v, int w, int h) {
        AppWidgetProviderInfo i = v.getAppWidgetInfo();
        if (i == null || cw == 0 || ch == 0 || !i.provider.getPackageName().startsWith("jp.co.evangelion.")) return 0;
        int n = Math.max(1, Math.round(w / (float) cw)), m = Math.max(1, Math.round(h / (float) ch));
        float d = v.getResources().getDisplayMetrics().density;
        if (v.getPaddingLeft() != 0 || v.getPaddingTop() != 0) v.setPadding(0, 0, 0, 0);
        return ((long) Math.round((90 * n - 8) * d) << 32) | Math.round((93 * m - 9) * d);
    }
    static final float STRETCH = 1.15f;
    public static void scale(AppWidgetHostView v, long des) {
        int dw = (int) (des >> 32), dh = (int) des, w = v.getWidth(), h = v.getHeight();
        float d = v.getResources().getDisplayMetrics().density, gap = cw * 8 / 90f;
        int m = Math.max(1, Math.round(h / (float) ch));
        float sx = (w - gap) / dw;
        float one = Math.min(ch - gap, 84 * d * (cw - gap) / (82 * d) * STRETCH);
        float sy = ((m - 1) * ch + one) / dh;
        float ox = (w - dw * sx) / 2, oy = (h - dh * sy) / 2;
        for (int k = 0; k < v.getChildCount(); k++) {
            View c = v.getChildAt(k);
            c.setPivotX(0); c.setPivotY(0); c.setScaleX(sx); c.setScaleY(sy);
            c.setTranslationX(ox + c.getLeft() * (sx - 1)); c.setTranslationY(oy + c.getTop() * (sy - 1));
        }
    }

    /** The launcher's grid artwork, redrawn to fit any cell size. */
    static class Grid extends Drawable {
        final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        public void draw(Canvas c) {
            Rect b = getBounds(); int w = b.width();
            float x = w / 4f, y = ch, s = x / 180f, u = y / 186f;
            for (int r = 0; r < 6; r++) for (int q = 0; q <= 4; q++) {
                float X = q * x, Y = r * y;
                p.setColor(0xffff7d08);
                p.setStrokeWidth(Math.max(1.5f, 1.2f * s));
                if (q < 4) {
                    c.drawLine(X + 14 * s, Y + 14 * u, X + 167 * s, Y + 172 * u, p);
                    p.setStrokeWidth(Math.max(1, s)); p.setColor(0xc0ff7d08);
                    c.drawLine(X + 30 * s, Y, X + 150 * s, Y, p);
                    p.setColor(0xc0ff7d08);
                    if (q > 0) c.drawLine(X, Y + 33 * u, X, Y + 153 * u, p);
                }
                p.setColor(0xffff7d08); p.setStrokeWidth(3 * s);
                c.drawLine(X - 9 * s, Y, X + 9 * s, Y, p);
                c.drawLine(X, Y - 9 * s, X, Y + 9 * s, p);
            }
        }
        public void setAlpha(int a) {} public void setColorFilter(ColorFilter f) {}
        public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /** App icon on a home page: centred on its plate, with the name between the plate's tick marks. (Drawn for 180x186 px originally.) */
    public static void item(View v, Canvas c, String label, Drawable icon, Paint p) {
        int w = v.getWidth(), h = v.getHeight();
        if (w <= 0 || h <= 0) return;
        if (label != null) {
            p.setTextSize(w * 14.5f / 180);
            p.setSubpixelText(true);
            CharSequence s = android.text.TextUtils.ellipsize(label, new android.text.TextPaint(p), w * 124 / 180f, android.text.TextUtils.TruncateAt.END);
            c.drawText(s, 0, s.length(), w * 28 / 180f, h * 33.5f / 186, p);
        }
        if (icon != null) {
            int s = Math.round(Math.min(w, h) * 0.6f), x = (w - s) / 2, y = Math.round(h * 0.53f) - s / 2;
            icon = Icon.fine(icon);
            Rect old = icon.copyBounds();
            icon.setBounds(x, y, x + s, y + s);
            icon.draw(c);
            icon.setBounds(old);
        }
    }

    /** Dock icon: the original squeezed each one into 90x90 and stretched it back. */
    public static Drawable dock(Drawable d, android.content.Context x) {
        if (d == null) return d;
        android.util.DisplayMetrics m = x.getResources().getDisplayMetrics();
        int s = Math.round(65.2f * m.density), i = Math.round(s * 0.76f), o = (s - i) / 2;
        Bitmap b = Bitmap.createBitmap(s, s, Bitmap.Config.ARGB_8888);
        d = Icon.fine(d);
        android.graphics.Rect r = d.copyBounds();
        d.setFilterBitmap(true);
        d.setBounds(o, o, o + i, o + i);
        d.draw(new Canvas(b));
        d.setBounds(r);
        android.graphics.drawable.BitmapDrawable q = new android.graphics.drawable.BitmapDrawable(x.getResources(), b);
        q.setFilterBitmap(true);
        return q;
    }

    // ---- 3D carousel -------------------------------------------------
    public static float deg(View sel) { return 50.4f / Math.max(1, sel.getWidth()); }
    /** Frustum height: the original was tuned for a 1230 px tall surface; keep that view angle. */
    public static float fit(int h) { return 1230f / Math.max(1, h); }

    /** How dark the scene behind the pages is (the original: .498 by a page, 0 in the world view). */
    public static final float DIM = 0;
    public static volatile float dim = DIM;
    static int uDim, uView, uFade;
    static float[] view; static final float[] big = new float[16];
    /** Carousel radius. The original 1.02 only keeps neighbouring pages off screen on a tall narrow display. */
    public static volatile float R = 1.02f;
    /** How brightly each page card is lit, 0 = not drawn. Pages away from the camera recede into the dark. */
    public static final float[] lit = {1, 1, 1, 1, 1, 1, 1};
    public static float surface(int w, int h) {
        float a = w / (float) Math.max(1, h);
        R = Math.max(1.02f, 0.84f * a / (0.777f - 0.317f * a));
        return fit(h);
    }
    public static void begin(int program, float[] v) {
        uDim = GLES20.glGetUniformLocation(program, "uDim"); uFade = GLES20.glGetUniformLocation(program, "uFade"); uView = GLES20.glGetUniformLocation(program, "uView");
        view = v;
        Trade tr = trade; if (tr != null) tr.gl();
        drawn++;
        float k = R / 1.02f;
        android.opengl.Matrix.scaleM(big, 0, v, 0, k, k, k);
        GLES20.glClearColor(0, 0, 0, dim);
        GLES20.glClear(GLES20.GL_COLOR_BUFFER_BIT | GLES20.GL_DEPTH_BUFFER_BIT);
    }
    /** 3D thread, at the end of each frame: during a swipe's start, finish drawing a frame that shows the picture and count it. */
    public static void end() {
        Trade tr = trade;
        if (tr != null && tr.out && !tr.over && tr.f0 >= 1) { GLES20.glFinish(); tr.up++; }
    }
    /** Each card's angle from the camera (degrees), set as the cards are placed. */
    public static final float[] far = new float[7];
    static int[] ord;
    /** Draw order. The original drew the page cards last, so far ones covered the globe's nearer lines: draw the cards
     *  away from the front first, behind the globe, and the one at the front (the page being seen) last, over it. */
    public static int[] order(int[] e) {
        if (ord == null || ord.length != e.length) ord = new int[e.length];
        int n = 0;
        for (int i : e) if (i >= 31 && i < 38 && far[i - 31] >= 26) ord[n++] = i;
        for (int i : e) if (i < 31 || i >= 38) ord[n++] = i;
        for (int i : e) if (i >= 31 && i < 38 && far[i - 31] < 26) ord[n++] = i;
        return ord;
    }
    public static boolean obj(int i) {
        boolean card = i >= 31;
        float l = card && i < 38 ? lit[i - 31] : 1f;
        if (l == 0) return false;
        GLES20.glUniformMatrix4fv(uView, 1, false, card ? view : big, 0);
        GLES20.glUniform1f(uFade, card && i - 31 == front ? fade : 1f);
        GLES20.glUniform1f(uDim, card ? l : 1f - dim);
        GLES20.glBlendFuncSeparate(card ? GLES20.GL_ONE : GLES20.GL_SRC_ALPHA, GLES20.GL_ONE_MINUS_SRC_ALPHA,
                GLES20.GL_ONE, GLES20.GL_ONE_MINUS_SRC_ALPHA);
        return true;
    }
    /** Upright on the cover screen; no lock on the inner screen, or Android letterboxes the app. */
    static void orient(android.app.Activity a) {
        Rect r = a.getWindowManager().getMaximumWindowMetrics().getBounds();
        int o = Math.min(r.width(), r.height()) / a.getResources().getDisplayMetrics().density < 600 ? 1 : -1;
        if (a.getRequestedOrientation() != o) a.setRequestedOrientation(o);
    }
    static android.hardware.display.DisplayManager.DisplayListener fold;
    public static void create(final android.app.Activity a) {
        rate(a); orient(a);
        trade = null; fade = 1; away = false; held = false; still = null; stillOn = null; landNext = null; stale = 0; glRef = null;
        android.hardware.display.DisplayManager m = (android.hardware.display.DisplayManager) a.getSystemService("display");
        if (fold != null) m.unregisterDisplayListener(fold);
        fold = new android.hardware.display.DisplayManager.DisplayListener() {
            public void onDisplayAdded(int i) {} public void onDisplayRemoved(int i) {}
            public void onDisplayChanged(int i) { if (i == 0 && !a.isDestroyed()) { orient(a); rate(a); } }
        };
        m.registerDisplayListener(fold, new android.os.Handler(android.os.Looper.getMainLooper()));
    }
    /** Ask for the fastest refresh rate the display (and the user's settings) allow. */
    public static void rate(android.app.Activity a) {
        float best = 0;
        for (Display.Mode m : a.getWindowManager().getDefaultDisplay().getSupportedModes()) best = Math.max(best, m.getRefreshRate());
        WindowManager.LayoutParams l = a.getWindow().getAttributes();
        if (l.preferredRefreshRate != best) { l.preferredRefreshRate = best; a.getWindow().setAttributes(l); }
    }

    // ---- handing over between the live page and its picture in the 3D scene -----------------------------
    static final Handler ui = new Handler(Looper.getMainLooper());
    /** The live pages are hidden (or about to be): a swipe or preview is under way. */
    public static volatile boolean away;
    static ViewTreeObserver.OnPreDrawListener still;
    static jp.co.evangelion.nervhome.Workspace stillOn;
    static final int FADE = 50;
    /** How visible the picture of page `front` is while it trades places with the live page. */
    public static volatile float fade = 1;
    public static volatile int front = -1;
    static java.lang.ref.WeakReference<jp.co.evangelion.nervhome.selector.ScreenSelector> glRef;
    static jp.co.evangelion.nervhome.selector.ScreenSelector gl(View v) {
        jp.co.evangelion.nervhome.selector.ScreenSelector s = glRef == null ? null : glRef.get();
        if (s == null || !s.isAttachedToWindow()) {
            s = find(v.getRootView());
            glRef = s == null ? null : new java.lang.ref.WeakReference<>(s);
        }
        return s;
    }
    static jp.co.evangelion.nervhome.selector.ScreenSelector find(View v) {
        if (v instanceof jp.co.evangelion.nervhome.selector.ScreenSelector) return (jp.co.evangelion.nervhome.selector.ScreenSelector) v;
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) {
            jp.co.evangelion.nervhome.selector.ScreenSelector s = find(((ViewGroup) v).getChildAt(i));
            if (s != null) return s;
        }
        return null;
    }
    /** Trade the live page (a = its opacity) for its picture, keeping their combined look steady: panels are about 92% opaque, lettering wholly. */
    static void mix(ViewGroup ws, float a) {
        for (int i = 0; i < ws.getChildCount(); i++) ws.getChildAt(i).setAlpha(a);
        fade = part(a);
        jp.co.evangelion.nervhome.selector.ScreenSelector s = gl(ws);
        if (s != null) s.requestRender();
    }
    static float part(float a) { return Math.max(0, Math.min(1, (1 - .075f / (1 - .925f * a)) / .925f)); }
    /** One trade at a time. The 3D thread sets the pace: the live page only fades as far as the picture has really been drawn. */
    static volatile Trade trade;
    static abstract class Trade implements Choreographer.FrameCallback {
        final jp.co.evangelion.nervhome.Workspace ws; final boolean out; final long ms, t0 = SystemClock.uptimeMillis(); boolean over;
        static final float LEAD = .3f;
        /** GL frames the page and its picture are both up when a swipe starts. The two are drawn by different threads, so an overlap guards against a gap; but they stack, and their panels are see-through, so an overlap looks darker. */
        static int OVER = 1;
        volatile float t, seen; volatile int frames, up; int ends, ready; long last;
        float f0;   // the picture's fade this 3D frame was begun with
        volatile boolean shown;        // the live page has been drawn: the first time, its pictures take a while to load
        Trade(jp.co.evangelion.nervhome.Workspace ws, boolean out, long ms) {
            if (trade != null) trade.finish();
            this.ws = ws; this.out = out; this.ms = ms;
            if (!out) mix(ws, .02f);
            trade = this; shown = out;
            if (!out) { ws.invalidate(); ws.getViewTreeObserver().registerFrameCommitCallback(new Runnable() { int n; public void run() {
                if (n++ > 0) { shown = true; return; }
                final Runnable r = this;
                ui.post(new Runnable() { public void run() { if (over || !Trade.this.ws.isAttachedToWindow()) { shown = true; return; } Trade.this.ws.invalidate(); Trade.this.ws.getViewTreeObserver().registerFrameCommitCallback(r); } });
            } }); }
            Choreographer.getInstance().postFrameCallback(this);
        }
        /** 3D thread, at the start of each frame. */
        void gl() {
            long n = SystemClock.uptimeMillis();
            if (out) { frames++; f0 = fade; return; }
            // don't get ahead of the live page if it stalls (its widgets all redraw when the minute changes), or neither would be showing
            if (shown && frames++ >= 2) t = Math.min(Math.min(1, seen + .2f), t + Math.min(.16f, (n - last) / (float) ms));
            last = n;
            // whichever is coming in leads a little: an overlap hardly shows, a gap does
            float x = Math.max(0, (t - LEAD) / (1 - LEAD));
            fade = 1 - x * (float) Math.sqrt(x);
        }
        public void doFrame(long ns) {
            if (over) return;
            long now = SystemClock.uptimeMillis(); float t = this.t; seen = t;
            if (out) {
                // a straight swap, the picture going up beneath the live page first: the two reach the screen at
                // slightly different times, so cross-fading them while they move leaves ghosts
                if (frames >= ready) fade = 1;
                // hide the live page only once a 3D frame showing the picture has really been drawn: one that had only
                // begun could reach the screen after the page had gone (on a slow frame), leaving neither for a frame
                if (up >= OVER || now - t0 > 300) { finish(); return; }
                jp.co.evangelion.nervhome.selector.ScreenSelector s = W.gl(ws);
                if (s != null) s.requestRender();
                Choreographer.getInstance().postFrameCallback(this);
                return;
            }
            t = Math.min(1, t / (1 - LEAD));
            float a = Math.max(.02f, t);
            for (int i = 0; i < ws.getChildCount(); i++) ws.getChildAt(i).setAlpha(a);
            if (this.t >= 1 && t >= 1 && ends++ > 0 || now - t0 > 700) { finish(); return; }
            jp.co.evangelion.nervhome.selector.ScreenSelector s = W.gl(ws);
            if (s != null) s.requestRender();
            Choreographer.getInstance().postFrameCallback(this);
        }
        void finish() {
            if (over) return;
            over = true; if (trade == this) trade = null;
            if (out) fade = 1;
            done();
            for (int i = 0; i < ws.getChildCount(); i++) ws.getChildAt(i).setAlpha(1);
            if (!out) ui.postDelayed(new Runnable() { public void run() { if (trade == null && !primed) fade = 1; } }, 60);
        }
        abstract void done();
    }

    /** Called by Workspace.c(Z): pages shown or hidden right now. */
    public static void pages(View v, boolean show) {
        away = !show;
        unstill();
        if (trade != null && !trade.over) { Trade t = trade; if (t.out) { t.over = true; trade = null; fade = 1; held = false; for (int i = 0; i < t.ws.getChildCount(); i++) t.ws.getChildAt(i).setAlpha(1); } else t.finish(); }
        if (show && landNext != null) { Runnable r = landNext; landNext = null; landed(v, r); }
    }
    static void unstill() {
        if (still == null) return;
        stillOn.getViewTreeObserver().removeOnPreDrawListener(still);
        for (int i = 0; i < stillOn.getChildCount(); i++) { View c = stillOn.getChildAt(i); c.setTranslationX(0); c.setScaleX(1); c.setScaleY(1); }
        still = null; stillOn = null;
    }
    /** A finger is down: get the 3D scene to have the page's picture ready, but not showing, in case a swipe follows. */
    static boolean primed; static volatile int drawn; static int drawn0;
    public static void down(final jp.co.evangelion.nervhome.Workspace ws, MotionEvent e) {
        int k = e.getActionMasked();
        if (k == MotionEvent.ACTION_DOWN) {
            if (away || trade != null || jp.co.evangelion.nervhome.selector.a.PortAnim.busy) return;
            final jp.co.evangelion.nervhome.selector.ScreenSelector s = gl(ws);
            if (s == null || s.b != jp.co.evangelion.nervhome.selector.a.e.a) return;
            primed = true; drawn0 = drawn; front = ws.l(); fade = 0;
            s.a(front, true);
            for (int i = 1; i < 3; i++) ui.postDelayed(new Runnable() { public void run() { if (primed) s.requestRender(); } }, 9 * i);
        } else if ((k == MotionEvent.ACTION_UP || k == MotionEvent.ACTION_CANCEL) && primed) {
            primed = false;
            if (away || trade != null) return;
            jp.co.evangelion.nervhome.selector.ScreenSelector s = gl(ws);
            if (s != null) s.a(front, false);
            fade = 1;
        }
    }
    /** Set from the start of a swipe until its page is off the screen. */
    static boolean held;
    static void letGo() {
        final Choreographer c = Choreographer.getInstance();
        c.postFrameCallback(new Choreographer.FrameCallback() { int n; public void doFrame(long ns) {
            if (trade != null && trade.out) return;             // another swipe has begun: it will see to it
            if (n++ < 2) c.postFrameCallback(this); else held = false;
        } });
    }
    /** Start of a swipe: put the page's picture up in its place. The live page moves just as its picture does until then. */
    public static void hide(final jp.co.evangelion.nervhome.Workspace ws) {
        if (trade != null && trade.out) return;
        boolean ready = primed && drawn - drawn0 >= 2 || trade != null;
        if (trade != null) trade.finish();
        if (!away) { wheel = 0; first = true; }
        primed = false; away = true;
        held = true;
        unstill();
        front = ws.l();
        fade = 0;
        final int x0 = ws.getScrollX();
        stillOn = ws;
        still = new ViewTreeObserver.OnPreDrawListener() { public boolean onPreDraw() { follow(ws, x0); return true; } };
        ws.getViewTreeObserver().addOnPreDrawListener(still);
        jp.co.evangelion.nervhome.selector.ScreenSelector s = gl(ws);
        if (s != null && s.b == jp.co.evangelion.nervhome.selector.a.e.a) s.a(front, true);
        new Trade(ws, true, 0) { void done() { ws.c(false); letGo(); } }.ready = ready ? 0 : 2;
        for (int i = 0, n = ws.getChildCount(); i < n; i++) ws.getChildAt(i).setAlpha(i == front || two && i == (front + 1) % n ? 1 : 0);
    }
    /** How far the wheel has been turned from the page it was at, in degrees. */
    public static float wheel;
    /** Pages always face the camera, so a turn just slides and shrinks them: do the same to the live one. */
    static void follow(View v, int x0) {
        ViewGroup ws = (ViewGroup) v;
        int d = ws.getScrollX() - x0;
        float[] at = jp.co.evangelion.nervhome.selector.a.PortAnim.place(front, wheel);
        float x = at[0] * ws.getHeight() / .82f;
        for (int i = 0; i < ws.getChildCount(); i++) {
            View c = ws.getChildAt(i);
            c.setPivotX(ws.getWidth() / 2f - (c.getLeft() - x0)); c.setPivotY(ws.getHeight() / 2f - c.getTop());
            c.setScaleX(at[1]); c.setScaleY(at[1]); c.setTranslationX(d + x);
        }
    }
    /** Called as the finger turns the wheel: keep track of how fast. */
    static float speed, lastTurn, slop, was; static long lastAt; static boolean first;
    public static float turn(float a) {
        // a swipe only counts as one once the finger has gone a little way: don't jump that far
        if (first) { first = false; slop = a; was = a; }
        // while the page and its picture are trading places, keep both still: they are drawn by different threads, so moving
        // they'd be a frame out of step and the page would be seen double. Carry on from there once the page has gone.
        if (held) slop += a - was;
        was = a;
        a -= slop;
        long n = SystemClock.uptimeMillis(), ms = n - lastAt;
        if (ms > 0) {
            float v = (a - lastTurn) / ms;
            speed = ms > 80 ? 0 : speed + (v - speed) * Math.min(1, ms / 24f);
            lastAt = n; lastTurn = a;
        }
        return a;
    }
    /** Degrees a millisecond the wheel was turning when let go. */
    public static float speed() { return SystemClock.uptimeMillis() - lastAt > 80 ? 0 : speed; }
    /** The live page is back: trade the picture for it, then run r (which hides the picture). */
    public static void landed(View v, final Runnable r) {
        jp.co.evangelion.nervhome.Workspace ws = (jp.co.evangelion.nervhome.Workspace) v;
        front = ws.l();
        new Trade(ws, false, 140) { void done() { r.run(); } };
    }
    static Runnable landNext;
    /** Coming out of the world view; the live page is put back next. */
    public static void land(final jp.co.evangelion.nervhome.selector.ScreenSelector s, final int page) {
        final Runnable r = new Runnable() { public void run() { s.a(page); } };
        landNext = r;
        ui.postDelayed(new Runnable() { public void run() { if (landNext == r) { landNext = null; r.run(); } } }, 300);
    }
    /** Going to the world view: trade the live page for its picture, then go. */
    public static void world(final jp.co.evangelion.nervhome.Launcher a, final jp.co.evangelion.nervhome.Workspace ws, final jp.co.evangelion.nervhome.selector.ScreenSelector s) {
        if (jp.co.evangelion.nervhome.selector.a.PortAnim.busy || away || trade != null) return;
        away = true;
        front = ws.l(); fade = 0;
        s.a(front, true);
        new Trade(ws, true, FADE) { void done() { a.portI(); } }.ready = 2;
    }
    static int stale;
    static java.lang.ref.WeakReference<jp.co.evangelion.nervhome.Workspace> wsRef;
    static final Runnable fresh = new Runnable() {
        public void run() {
            jp.co.evangelion.nervhome.Workspace ws = wsRef == null ? null : wsRef.get();
            if (ws == null || !ws.isAttachedToWindow() || ws.getWindowVisibility() != View.VISIBLE) { stale = 0; return; }
            if (away || jp.co.evangelion.nervhome.selector.a.PortAnim.busy) { ui.postDelayed(this, 500); return; }
            int k = Integer.numberOfTrailingZeros(stale);
            stale &= ~(1 << k);
            if (k < ws.getChildCount()) new jp.co.evangelion.nervhome.ck(ws, k).run();
            if (stale != 0) ui.postDelayed(this, 60);
        }
    };
    /** A widget changed: redo the picture of the page it is on, when nothing is moving. */
    public static void dirty(View w) {
        View v = w;
        while (v.getParent() instanceof View) {
            View p = (View) v.getParent();
            if (p instanceof jp.co.evangelion.nervhome.Workspace) {
                wsRef = new java.lang.ref.WeakReference<>((jp.co.evangelion.nervhome.Workspace) p);
                boolean idle = stale == 0;
                stale |= 1 << ((ViewGroup) p).indexOfChild(v);
                if (idle) ui.postDelayed(fresh, 350);
                return;
            }
            v = p;
        }
    }
    /** Smooth minification for page pictures, which are drawn small when far away. */
    /** The wheel's sonar art, redrawn at 2048 px (vec/globe.py): read from res/raw so it isn't density-scaled. */
    public static android.graphics.Bitmap hd(android.content.res.Resources r, int id) {
        android.graphics.BitmapFactory.Options o = new android.graphics.BitmapFactory.Options(); o.inScaled = false;
        return android.graphics.BitmapFactory.decodeStream(r.openRawResource(id), null, o);
    }
    /** The wheel's node labels, redrawn at 4x (vec/joints.py) into assets/hd/<name>.png; the old art if one is missing. */
    public static android.graphics.Bitmap jt(android.content.res.Resources r, int id) {
        try {
            java.io.InputStream in = r.getAssets().open("hd/" + r.getResourceEntryName(id) + ".png");
            try { android.graphics.Bitmap b = android.graphics.BitmapFactory.decodeStream(in); if (b != null) return b; } finally { in.close(); }
        } catch (Exception e) { android.util.Log.w("port.W", "no hd label " + id, e); }
        return android.graphics.BitmapFactory.decodeResource(r, id);
    }
    // The long-press "Add to Home screen" menu was the Android 2 dialog (black title band, forced white list):
    // a dark panel with an orange frame, orange title and items, like the rest of the launcher.
    static final int MENU_OR = 0xffff9b18;
    public static android.app.AlertDialog.Builder menuTitle(android.app.AlertDialog.Builder b, CharSequence s) {
        android.content.Context c = b.getContext(); float d = c.getResources().getDisplayMetrics().density;
        android.widget.TextView t = new android.widget.TextView(c);
        t.setText(s); t.setTextColor(MENU_OR); t.setTextSize(20); t.setTypeface(Typeface.DEFAULT_BOLD);
        t.setPadding((int) (20 * d), (int) (16 * d), (int) (20 * d), (int) (10 * d));
        return b.setCustomTitle(t);
    }
    public static void menu(android.app.AlertDialog a) {
        float d = a.getContext().getResources().getDisplayMetrics().density;
        android.graphics.drawable.GradientDrawable g = new android.graphics.drawable.GradientDrawable();
        g.setColor(0xf2140a04); g.setStroke(Math.max(2, (int) (2 * d)), 0xfff65f08);
        if (a.getWindow() != null) a.getWindow().setBackgroundDrawable(g);
    }
    public static void menuItem(android.widget.TextView t) { t.setTextColor(MENU_OR); }
    public static void mip() {
        for (int i = 0; i < 8 && GLES20.glGetError() != 0; i++) { }   // a stale error must not read as this one failing
        GLES20.glGenerateMipmap(GLES20.GL_TEXTURE_2D);
        int e = GLES20.glGetError();
        if (e != 0) android.util.Log.w("port.W", "no mipmaps: GL error " + e);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MIN_FILTER, e == 0 ? GLES20.GL_LINEAR_MIPMAP_LINEAR : GLES20.GL_LINEAR);
    }
    /** A page that isn't showing can hold a widget frozen part way through a slide; draw it where it will end up. */
    static void settle(View v) {
        if (v.getAnimation() != null) v.clearAnimation();
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) settle(((ViewGroup) v).getChildAt(i));
    }
    static boolean hidden(View page) { return !page.isShown() || !page.getGlobalVisibleRect(new Rect()); }

    public static Bitmap snap(View page) {
        ViewGroup ws = page.getParent() instanceof ViewGroup ? (ViewGroup) page.getParent() : null;
        int w = page.getWidth(), h = page.getHeight();
        if (w <= 0 || h <= 0) return Bitmap.createBitmap(4, 8, Bitmap.Config.ARGB_8888);
        boolean two = ws != null && wide(ws) && w < ws.getWidth();
        float s = Math.min(1f, (two ? 1600f : 2400f) / h);
        if (hidden(page)) settle(page);
        Bitmap bm = Bitmap.createBitmap((int) ((two ? 2 * w : w) * s), (int) (h * s), Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bm);
        c.scale(s, s);
        page.draw(c);
        if (two) {
            if (rel(ws.indexOfChild(page)) == ALONE) return bm;
            View nb = ws.getChildAt((ws.indexOfChild(page) + 1) % ws.getChildCount());
            c.translate(w, 0); nb.draw(c);
        }
        return bm;
    }
}
