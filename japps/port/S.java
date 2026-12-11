package port;
import android.content.Context;
import android.graphics.Color;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.util.*;
/** English subtitles for Maya's calls: assets/calls.txt, "clip name|line". */
public class S {
    static Map<String, String> lines;
    static String line(Context c, String clip) {
        if (lines == null) {
            Map<String, String> m = new HashMap<String, String>();
            try {
                BufferedReader r = new BufferedReader(new InputStreamReader(c.getAssets().open("calls.txt"), "UTF-8"));
                for (String s; (s = r.readLine()) != null; ) { int i = s.indexOf('|'); if (i > 0 && !s.startsWith("#")) m.put(s.substring(0, i).trim(), s.substring(i + 1).trim()); }
                r.close();
            } catch (IOException e) { android.util.Log.e("port.S", "calls.txt", e); }
            lines = m;
        }
        return lines.get(clip);
    }
    static FrameLayout frame(View v) {
        if (v instanceof FrameLayout) return (FrameLayout) v;
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) { FrameLayout f = frame(((ViewGroup) v).getChildAt(i)); if (f != null) return f; }
        return null;
    }
    /** screen is the box the call picture sits in; a new picture takes the old subtitle away with it. */
    public static void show(View screen, String clip) {
        try {
            FrameLayout f = frame(screen); if (f == null) return;
            String s = line(f.getContext(), clip);
            TextView t = (TextView) f.findViewWithTag("port.S");
            if (s == null) return;
            if (s.length() == 0) { if (t != null) t.setVisibility(View.GONE); return; }
            float d = f.getResources().getDisplayMetrics().density;
            if (t == null) {
                t = new TextView(f.getContext()); t.setTag("port.S");
                t.setTextSize(15); t.setTextColor(Color.WHITE); t.setGravity(Gravity.CENTER); t.setBackgroundColor(0xcc000000);
                int p = (int) (8 * d); t.setPadding(p, p / 2, p, p / 2);
                FrameLayout.LayoutParams l = new FrameLayout.LayoutParams(-2, -2, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
                l.leftMargin = l.rightMargin = p; l.bottomMargin = (int) (56 * d);
                f.addView(t, l);
            }
            t.setText(s); t.setVisibility(View.VISIBLE); t.bringToFront();
        } catch (RuntimeException e) { android.util.Log.e("port.S", clip, e); }
    }
    /** A picture button sized by its picture: let it fill its row instead (its picture is a nine-patch, see nswide.py). */
    public static void fill(View v) {
        if (!(v instanceof ImageView) || ((ImageView) v).getDrawable() == null) return;
        ImageView i = (ImageView) v; android.graphics.drawable.Drawable d = i.getDrawable();
        i.setImageDrawable(null); i.setBackground(d);
        ViewGroup.LayoutParams l = i.getLayoutParams(); if (l != null) { l.width = ViewGroup.LayoutParams.MATCH_PARENT; i.setLayoutParams(l); }
    }
    /** The name pop-up stayed put under the keyboard, hiding its Register button: let the keyboard shrink its window. */
    public static void ime(android.app.Dialog d) {
        if (d.getWindow() != null) d.getWindow().setSoftInputMode(android.view.WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        // its backdrop kept its shape, so the shorter window narrowed it and its side lines crossed the name boxes: fill instead
        View bg = d.findViewById(0x7f070029);
        if (bg instanceof ImageView) {
            ((ImageView) bg).setScaleType(ImageView.ScaleType.FIT_XY);
            ViewGroup.LayoutParams l = bg.getLayoutParams(); l.width = l.height = ViewGroup.LayoutParams.MATCH_PARENT; bg.setLayoutParams(l);
        }
    }
    /** The top-right labels sat flush against the screen edge. */
    public static void edge(android.app.Activity a) {
        View v = a.findViewById(0x7f070018); if (v == null) return;
        int p = (int) (8 * a.getResources().getDisplayMetrics().density);
        v.setPadding(v.getPaddingLeft(), v.getPaddingTop(), v.getPaddingRight() + p, v.getPaddingBottom());
        View g = a.findViewById(0x7f070014);   // the first one in the tree is main.xml's full-screen grid
        if (g instanceof ImageView && ((ImageView) g).getDrawable() instanceof android.graphics.drawable.BitmapDrawable)
            ((ImageView) g).setImageDrawable(new Grid(((android.graphics.drawable.BitmapDrawable) ((ImageView) g).getDrawable()).getBitmap()));
    }
    /** The background grid (4 columns over the 4 tabs, then the tab strip). On a wide screen, repeat the columns instead of stretching them, so the squares keep their shape; the tab strip stays one piece over the 4 tabs. */
    static class Grid extends android.graphics.drawable.Drawable {
        final android.graphics.Bitmap b; final android.graphics.Paint p = new android.graphics.Paint(android.graphics.Paint.FILTER_BITMAP_FLAG);
        Grid(android.graphics.Bitmap b) { this.b = b; }
        @Override public void draw(android.graphics.Canvas c) {
            android.graphics.Rect r = getBounds(); int w = b.getWidth(), h = b.getHeight(), cut = h * 2140 / 2460;
            if (r.isEmpty()) return;
            float tall = (float) r.width() / r.height() / ((float) w / h);   // how many times too wide the picture would be stretched
            int n = Math.max(1, Math.round(tall)), y = r.top + (int) ((long) r.height() * cut / h);
            for (int k = 0; k < n; k++)
                c.drawBitmap(b, new android.graphics.Rect(0, 0, w, cut), new android.graphics.Rect(r.left + r.width() * k / n, r.top, r.left + r.width() * (k + 1) / n, y), p);
            c.drawBitmap(b, new android.graphics.Rect(0, cut, w, h), new android.graphics.Rect(r.left, y, r.right, r.bottom), p);
        }
        @Override public void setAlpha(int a) { p.setAlpha(a); }
        @Override public void setColorFilter(android.graphics.ColorFilter f) { p.setColorFilter(f); }
        @Override public int getOpacity() { return android.graphics.PixelFormat.TRANSLUCENT; }
    }
}
