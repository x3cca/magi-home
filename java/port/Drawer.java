package port;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.TextView;
import jp.co.evangelion.nervhome.extended.drawer.MagiDrawer;

/** App drawer grid: 4 across (8 unfolded), and as many rows as fit above the dock. */
public class Drawer {
    public static int cols = 4, rowH = 223, per = 20;
    static int icon = 126;
    static final int DOCK = 0x7f09001f;
    /** Called as the drawer is measured, before its pages are. */
    public static void fit(MagiDrawer d, int ws, int hs) {
        int w = View.MeasureSpec.getSize(ws), h = View.MeasureSpec.getSize(hs);
        if (w == 0 || h == 0) return;
        float dp = d.getResources().getDisplayMetrics().density;
        View dock = d.getRootView().findViewById(DOCK);
        int below = dock != null && dock.getHeight() > 0 ? dock.getHeight() : Math.round(57 * dp);
        int c = W.wide(w, h) ? 8 : 4;
        icon = Math.round(Math.min(54 * dp, w / c * 0.5f));
        int room = h - 32 - below - Math.round(14 * dp), r = Math.max(1, (int) (room / Math.max(icon + 46 * dp, 1)));
        int rh = room / r;
        if (c == cols && r * c == per && rh == rowH) return;
        cols = c; per = r * c; rowH = rh;
        d.portFit();
    }
    public static int pages(int n) { return Math.max(1, (n + per - 1) / per); }
    /** Left edge of the row of n page dots, centred. */
    public static int dots(View v, int n) { return Math.max(0, (v.getWidth() - (41 * n - 15)) / 2); }
    public static void cell(TextView t) {
        float dp = t.getResources().getDisplayMetrics().density;
        t.setHeight(rowH);
        t.setIncludeFontPadding(false);
        t.setCompoundDrawablePadding(Math.round(5 * dp));
        t.setPadding(Math.round(3 * dp), Math.max(0, (rowH - icon - Math.round(40 * dp)) / 2), Math.round(3 * dp), 0);
        t.setEllipsize(android.text.TextUtils.TruncateAt.END);
    }
    public static void icon(Drawable d) { d.setBounds(0, 0, icon, icon); }
}
