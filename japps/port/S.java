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
}
