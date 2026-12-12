package port;
import android.content.*;
import android.graphics.*;
import android.media.*;
import android.media.session.*;
import android.os.SystemClock;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.*;
import java.io.InputStream;
import java.util.*;

/** The NERV tape-deck music widget, rebuilt from the original player's artwork (344x354 @2x). */
public class Tape extends View implements Runnable {
    static final Map<String, Bitmap> art = new HashMap<>();
    final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    final TextPaint tp = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    final AudioManager am; final MediaSessionManager sm;
    final Map<MediaSession.Token, MediaController> known = new HashMap<>();
    MediaController mc; boolean playing, needsSetup; float angle; long last; int down = -1;
    float sx = 1, sy = 1, ox, oy;

    public Tape(Context c) {
        super(c);
        am = (AudioManager) c.getSystemService(Context.AUDIO_SERVICE);
        sm = (MediaSessionManager) c.getSystemService(Context.MEDIA_SESSION_SERVICE);
        tp.setColor(0xff84d904); tp.setTypeface(Typeface.SANS_SERIF);
    }
    Bitmap img(String n) {
        Bitmap b = art.get(n);
        if (b == null) try (InputStream in = getContext().getAssets().open("tape/" + n + ".png")) {
            art.put(n, b = BitmapFactory.decodeStream(in));
        } catch (java.io.IOException e) { throw new RuntimeException(e); }
        return b;
    }
    boolean deck() { return W.cw > 0 && Math.abs(getWidth() - 2 * W.cw) < W.cw / 2 && Math.abs(getHeight() - 2 * W.ch) < W.ch / 2; }

    protected void onAttachedToWindow() { super.onAttachedToWindow(); if (getParent() instanceof View) ((View) getParent()).setPadding(0, 0, 0, 0); run(); }
    protected void onDetachedFromWindow() { super.onDetachedFromWindow(); removeCallbacks(this); }
    protected void onWindowVisibilityChanged(int v) { super.onWindowVisibilityChanged(v); removeCallbacks(this); if (v == VISIBLE) run(); }
    public void run() {
        removeCallbacks(this);
        if (!isAttachedToWindow() || getWindowVisibility() != VISIBLE) return;
        mc = null;
        needsSetup = false;
        try {
            for (MediaController m : sm.getActiveSessions(new ComponentName(getContext(), Ears.class))) {
                if (mc == null) mc = m;
                if (on(m)) { mc = m; break; }
            }
        } catch (SecurityException e) { needsSetup = true; }
        if (mc == null || !on(mc)) {
            List<MediaSession.Token> l; synchronized (Ears.players) { l = new ArrayList<>(Ears.players.values()); }
            known.keySet().retainAll(l);
            for (MediaSession.Token k : l) {
                MediaController m = known.get(k);
                if (m == null) known.put(k, m = new MediaController(getContext(), k));
                try { if (on(m)) { mc = m; break; } if (mc == null && m.getMetadata() != null) mc = m; } catch (RuntimeException e) { }
            }
        }
        playing = mc != null ? on(mc) : am.isMusicActive();
        invalidate();
        postDelayed(this, 1000);
    }
    static boolean on(MediaController m) { PlaybackState s = m.getPlaybackState(); return s != null && s.getState() == PlaybackState.STATE_PLAYING; }

    void im(Canvas c, String n, float x, float y) { Bitmap b = img(n); c.drawBitmap(b, null, new RectF(x, y, x + b.getWidth(), y + b.getHeight()), p); }
    void reel(Canvas c, String n, float cx, float cy, float r, float a) {
        c.save(); c.rotate(a, cx, cy); c.drawBitmap(img(n), null, new RectF(cx - r, cy - r, cx + r, cy + r), p); c.restore();
    }
    static String mmss(long ms) { long s = Math.max(0, ms / 1000); return String.format(Locale.US, "%02d:%02d", s / 60, s % 60); }

    protected void onDraw(Canvas c) {
        if (!deck()) return;
        float d = getResources().getDisplayMetrics().density, gap = W.cw * 8 / 90f;
        sx = (getWidth() - gap) / 344f;
        float one = Math.min(W.ch - gap, 84 * (W.cw - gap) / 82 * W.STRETCH);
        sy = (W.ch + one) / 354f; ox = gap / 2; oy = (getHeight() - 354 * sy) / 2;
        c.save(); c.translate(ox, oy); c.scale(sx, sy);
        im(c, "music_widget_bg", 0, 0);
        long now = SystemClock.uptimeMillis();
        if (playing) { if (last > 0) angle = (angle + Math.min(100, now - last) * 0.09f) % 360; last = now; } else last = 0;
        reel(c, "tape_empty_1", 14 + 77, 28 + 77, 77, -angle);
        reel(c, "tape_full_1", 176 + 77, 28 + 77, 77, -angle);
        reel(c, "mini_tape", 140, 194, 16, -angle * 2); reel(c, "mini_tape", 204, 194, 16, -angle * 2);
        long pos = -1, dur = -1; String title = "";
        if (mc != null) {
            PlaybackState s = mc.getPlaybackState(); MediaMetadata m = mc.getMetadata();
            if (m != null) {
                dur = m.getLong(MediaMetadata.METADATA_KEY_DURATION);
                CharSequence t = m.getText(MediaMetadata.METADATA_KEY_TITLE), a = m.getText(MediaMetadata.METADATA_KEY_ARTIST);
                title = t == null ? "" : a == null ? t.toString() : t + " / " + a;
            }
            if (s != null && s.getPosition() >= 0) {
                pos = s.getPosition();
                if (on(mc)) pos += (long) ((SystemClock.elapsedRealtime() - s.getLastPositionUpdateTime()) * s.getPlaybackSpeed());
                if (dur > 0) pos = Math.min(pos, dur);
            }
        }
        im(c, "music_time_bg", 62, 184); im(c, "music_time_bg", 228, 184);
        tp.setTextAlign(Paint.Align.CENTER); tp.setTextSize(16); tp.setTextScaleX(1);
        c.drawText(pos < 0 ? "--:--" : mmss(pos), 89, 200, tp);
        c.drawText(pos < 0 || dur <= 0 ? "--:--" : "-" + mmss(dur - pos), 255, 200, tp);
        im(c, "music_title_bg", 16, 224);
        tp.setTextAlign(Paint.Align.LEFT); tp.setTextSize(27); tp.setTextScaleX(0.6f);
        if (needsSetup) {
            tp.setColor(0xffffa650);
            title = "TAP TO SET UP MUSIC";
        }
        c.drawText(TextUtils.ellipsize(title.isEmpty() ? (playing ? "PLAYING" : "NO SIGNAL") : title, tp, 284, TextUtils.TruncateAt.END).toString(), 30, 255, tp);
        tp.setColor(0xff84d904);
        im(c, down == 0 ? "e_pre_push" : "e_pre_normal", 14, 282);
        im(c, (playing ? "e_pause" : "e_play") + (down == 1 ? "_push" : "_normal"), 121.5f, 282);
        im(c, down == 2 ? "e_next_push" : "e_next_normal", 229, 282);
        c.restore();
        if (playing && c.isHardwareAccelerated()) postInvalidateOnAnimation();
    }

    int hit(MotionEvent e) {
        float x = (e.getX() - ox) / sx, y = (e.getY() - oy) / sy;
        if (y > 272) return Math.max(0, Math.min(2, (int) ((x - 4) / 112)));
        return y > 218 ? 3 : 4;
    }
    public boolean onTouchEvent(MotionEvent e) {
        if (!deck()) return false;
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN: down = hit(e); break;
            case MotionEvent.ACTION_CANCEL: down = -1; break;
            case MotionEvent.ACTION_UP:
                int h = hit(e), w = down; down = -1;
                if (h == w && e.getEventTime() - e.getDownTime() < ViewConfiguration.getLongPressTimeout()) tap(h);
        }
        invalidate();
        return true;
    }
    void key(int k) {
        am.dispatchMediaKeyEvent(new KeyEvent(KeyEvent.ACTION_DOWN, k)); am.dispatchMediaKeyEvent(new KeyEvent(KeyEvent.ACTION_UP, k));
    }
    void tap(int h) {
        try {
            if (h < 3) {
                if (mc != null) {
                    MediaController.TransportControls t = mc.getTransportControls();
                    if (h == 0) t.skipToPrevious(); else if (h == 2) t.skipToNext(); else if (playing) t.pause(); else t.play();
                } else key(h == 0 ? KeyEvent.KEYCODE_MEDIA_PREVIOUS : h == 2 ? KeyEvent.KEYCODE_MEDIA_NEXT : KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE);
                postDelayed(this, 250);
            } else if (needsSetup) {
                if (android.os.Build.VERSION.SDK_INT >= 30) {
                    Intent detail = new Intent(android.provider.Settings.ACTION_NOTIFICATION_LISTENER_DETAIL_SETTINGS)
                            .putExtra(android.provider.Settings.EXTRA_NOTIFICATION_LISTENER_COMPONENT_NAME,
                                    new ComponentName(getContext(), Ears.class).flattenToString());
                    try { go(detail); return; } catch (ActivityNotFoundException ignored) { }
                }
                android.widget.Toast.makeText(getContext(), "Enable notification access for NERV music widget",
                        android.widget.Toast.LENGTH_LONG).show();
                go(new Intent("android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"));
            } else {
                android.app.PendingIntent a = mc == null ? null : mc.getSessionActivity();
                if (a != null) try { a.send(getContext(), 0, null, null, null, null, android.app.ActivityOptions.makeBasic().setPendingIntentBackgroundActivityStartMode(android.app.ActivityOptions.MODE_BACKGROUND_ACTIVITY_START_ALLOWED).toBundle()); return; } catch (android.app.PendingIntent.CanceledException e) { }
                Intent i = mc == null ? null : getContext().getPackageManager().getLaunchIntentForPackage(mc.getPackageName());
                go(i != null ? i : Intent.makeMainSelectorActivity(Intent.ACTION_MAIN, Intent.CATEGORY_APP_MUSIC));
            }
        } catch (RuntimeException x) { }
    }
    void go(Intent i) { getContext().startActivity(i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)); }
}
