package jp.co.evangelion.nervhome.selector.a;
import android.animation.*;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Choreographer;

/** Replaces the launcher's blocking 24 fps loops with display-rate animation. */
public class PortAnim {
    public static boolean busy;
    static final java.util.ArrayList<Runnable> then = new java.util.ArrayList<>();
    interface Step { void at(float t); void end(); }

    static void run(final long ms, final Step s) {
        busy = true;
        final long[] from = {SystemClock.uptimeMillis()}; 
        Choreographer.getInstance().postFrameCallback(new Choreographer.FrameCallback() {
            public void doFrame(long ns) {
                if (s instanceof Turn && (s != turn || turn.held)) return;
                float t = Math.max(0, SystemClock.uptimeMillis() - from[0]) / (float) ms;
                if (t < 1) {
                    try { s.at(t); } catch (RuntimeException e) { t = 1; }
                }
                if (t < 1) { Choreographer.getInstance().postFrameCallback(this); return; }
                busy = false;
                try { s.end(); } finally { Runnable[] q = then.toArray(new Runnable[0]); then.clear(); for (Runnable r : q) r.run(); }
            }
        });
    }
    /** Run r once the running animation finishes (or now). */
    public static void after(Runnable r) { if (busy) then.add(r); else r.run(); }

    static boolean ui() { return Looper.myLooper() == Looper.getMainLooper(); }

    static final int TURN_MS = 245;
    static Turn turn;
    static final class Turn implements Step {
        final d model;
        final int from, to;
        final float start, target, go;
        final e mode;
        final a cb;
        boolean sorted, held;
        float angle, anchor, speed;
        long last;

        Turn(d model, int from, int to, float start, e mode, a cb, float speed) {
            this.model = model; this.from = from; this.to = to; this.mode = mode; this.cb = cb;
            this.start = angle = start;
            int k = from - to;
            if (Math.abs(k) > 3) k -= Integer.signum(k) * 7;
            target = k * STEP;
            go = Math.abs(target - start) < .01f ? 0 : Math.max(.7f, Math.min(3, speed * TURN_MS / (target - start)));
        }
        void draw(float value) {
            angle = value;
            cb.a(model.a(from, angle, mode));
        }
        public void at(float t) {
            if (!sorted && t > .5f) { sorted = true; model.b(to); }
            float u = 1 - t;
            draw(start + (target - start) * (go * t * u * u + t * t * (3 - 2 * t)));
        }
        public void end() {
            turn = null;
            model.b(to);
            draw(target);
            cb.a();
        }
        // Convert the current pose to degrees relative to the destination. Adjacent
        // spreads can contain different numbers of pages, but occupy equal arcs.
        float relative() {
            float offset = angle / scale(from, angle) - target / scale(from, target);
            return offset * scale(to, offset);
        }
    }

    static int scale(int page, float angle) {
        return port.W.steps(page, 7, angle < 0 ? 1 : -1);
    }

    public static boolean grab() {
        if (turn == null || turn.mode != e.a) return false;
        turn.held = true;
        turn.anchor = turn.angle / scale(turn.from, turn.angle);
        turn.last = SystemClock.uptimeMillis();
        return true;
    }

    public static void drag(float degrees) {
        Turn t = turn;
        if (t == null || !t.held) return;
        float pos = t.anchor + degrees;
        float angle = pos * scale(t.from, pos);
        long now = SystemClock.uptimeMillis(), dt = now - t.last;
        if (dt > 0 && angle != t.angle) {
            t.speed = dt > 80 ? 0 : (angle - t.angle) / dt;
            t.last = now;
        }
        t.draw(angle);
    }

    /** Page turn. Returns false on the auto-rotate worker. */
    public static boolean page(d m, int from, int to, float start, e mode, a cb) {
        if (!ui()) return false;
        float speed = port.W.speed();
        if (turn != null && turn.held && turn.model == m) {
            start = turn.relative();
            speed = SystemClock.uptimeMillis() - turn.last > 80 ? 0 :
                    turn.speed * scale(from, start) / scale(turn.from, turn.angle);
        }
        turn = new Turn(m, from, to, start, mode, cb, speed);
        run(Math.abs(turn.target - start) < .01f ? 1 : TURN_MS, turn);
        return true;
    }

    /** Finger pixels to degrees of wheel. A swipe across two pages turns the wheel two places. */
    public static float deg(jp.co.evangelion.nervhome.selector.ScreenSelector s, int page) {
        float d = port.W.deg(s);
        return d * port.W.steps(page, 7, s.g < 0 ? 1 : -1);
    }
    static final float STEP = 51.42857f;
    /** Unfolded, the wheel holds the spreads: every other page card (each is a two-page picture), a quarter turn apart. */
    static boolean spreads(int p) { return port.W.two && port.W.left(port.W.rel(p)); }
    /** Where on the wheel (degrees) to put card q while turning away from page p. With spreads, cards travel with the
     *  wheel during the turn, so that the next one arrives exactly as the turn ends. Also sets how brightly it is lit. */
    public static float card(int q, int p, float turn, e mode) {
        float cam = -STEP * p + turn, a = -STEP * q;
        boolean hide = false;
        if (spreads(p)) {
            int r = port.W.rel(q);
            hide = !port.W.left(r);
            a = hide ? cam + 180 : cam - 90 * (port.W.slot(r) - port.W.slot(port.W.rel(p))) - turn * SLOT / (port.W.steps(p, 7, turn < 0 ? 1 : -1) * STEP);
        }
        float mx = zooming ? mix : mode == e.a ? 1 : 0;
        if (!spreads(p) && mx > 0) { float d = ((a - cam) % 360 + 540) % 360 - 180; a = cam + d + (behind(d) - d) * mx; }
        else if (spreads(p) && !hide && mx > 0) {
            float d = ((a - cam) % 360 + 540) % 360 - 180;
            if (Math.abs(d) < SLOT) a = cam + d + (Math.signum(d) * SLOT * bend(Math.abs(d) / SLOT) - d) * mx;
        }
        if (spreads(p) && !hide) a += 28 * (float) Math.sin(Math.toRadians(a - cam));   // swing the side pages further back, inside the frame
        float far = Math.abs(((a - cam) % 360 + 540) % 360 - 180);
        port.W.lit[q] = hide ? 0 : 1 - 0.45f * Math.min(1, far / 60);
        port.W.far[q] = hide ? 999 : far;
        return (a % 360 + 360) % 360;
    }
    /** Folded, the screen is too narrow to see pages spaced evenly round the wheel: bunch those that are away from the
     *  front up at the far side. Bends only at whole steps, where the pages come to rest. */
    static float behind(float d) {
        float s = Math.abs(d) / STEP; int i = Math.min(2, (int) s);
        return Math.signum(d) * (AT[i] + (AT[i + 1] - AT[i]) * (i == 0 ? bend(s) : s - i));
    }
    /** The front page is so near that a small turn carries it a long way: turn slowly there, so that it keeps to the finger. */
    static float bend(float s) { return s * (.2f + .8f * s * s); }
    /** Where the card of page p is seen once the wheel has turned: how far to the side (in scene units, at its resting distance), and how big. */
    public static float[] place(int p, float turn) {
        float[] lit = port.W.lit.clone(), far = port.W.far.clone();
        double off = Math.toRadians(card(p, p, turn, e.a) - (-STEP * p + turn));
        System.arraycopy(lit, 0, port.W.lit, 0, lit.length);
        System.arraycopy(far, 0, port.W.far, 0, far.length);
        float n = near(p, turn, Math.min(Math.abs(turn) % STEP, STEP - Math.abs(turn) % STEP), e.a), R = port.W.R;
        float big = (float) (.48 / (R + .48 + .01 * Math.min(20, n) - R * Math.cos(off)));
        return new float[] {SIDE * (float) (R * Math.sin(off)) * big, big};
    }
    static final int SIDE = -1;
    static final float[] AT = {0, 127, 157, 175};
    static final float SLOT = 90;
    /** Angle to the nearest card, for the little zoom as one swings past. */
    public static float near(int p, float turn, float was, e mode) {
        port.W.wheel = turn;
        if (!zooming) lastCam = turn - STEP * p;
        if (!spreads(p)) return soft(was);
        float t = Math.abs(turn) * SLOT / (port.W.steps(p, 7, turn < 0 ? 1 : -1) * STEP) % SLOT;
        return soft(Math.min(t, SLOT - t));
    }
    /** The camera draws back over the first 20 degrees: ease into that. */
    static float soft(float n) { float u = n / 20; return u >= 1 ? n : n * u * (3 - 2 * u); }

    static volatile boolean zooming;
    /** While zooming: 1 = at the page, 0 = out in the world view. */
    static volatile float mix;
    static volatile float lastCam;
    // Called while the camera and the front card are being placed; they rest at R + .48 / no lift by a page and R + 1.78 / .3 lift in the world view.
    public static float dist(float r) { return zooming ? port.W.R + 1.78f - 1.30f * mix : r; }
    public static float high(float y) { return zooming ? 0.15f * (1 - mix) : y; }
    public static float lift(float y) { return zooming ? y * (1 - mix) : y; }

    public static void zoom(final d m, final int page, final boolean out, final a cb) {
        // the world view may have been turning: carry on from there
        final float from = out ? 0 : ((lastCam + STEP * page) % 360 + 540) % 360 - 180;
        mix = out ? 1 : 0;
        zooming = true;
        m.b(page);
        run(420, new Step() {
            public void at(float t) {
                float u = 1 - t; t = 1 - u * u * u;
                mix = out ? 1 - t : t;
                port.W.dim = port.W.DIM * mix;
                m.a(page, from * (1 - t), e.b);
                cb.a(mix);
            }
            public void end() {
                port.W.dim = out ? 0 : port.W.DIM;
                mix = out ? 0 : 1;
                m.a(page, 0f, out ? e.b : e.a);
                zooming = false;
                m.b(page);
                m.a(page, 0f, out ? e.b : e.a);
                cb.a();
            }
        });
    }
}
