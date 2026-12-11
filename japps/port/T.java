package port;
import android.content.res.Resources;
import android.graphics.*;
/** Widgets paint text into bitmaps sized for the SH-06D's 320 dpi screen. Paint them at twice that, tagged 640 dpi. */
public class T {
    static final int S = 2, D = 640;
    public static Bitmap bmp(int w, int h, Bitmap.Config c) { Bitmap b = Bitmap.createBitmap(w * S, h * S, c); b.setDensity(D); return b; }
    public static void scale(Canvas c) { c.scale(S, S); }
    public static int w(Bitmap b) { return b.getWidth() / S; }
    public static int h(Bitmap b) { return b.getHeight() / S; }
    public static int cw(Canvas c) { return c.getWidth() / S; }
    public static int ch(Canvas c) { return c.getHeight() / S; }
    public static Bitmap crop(Bitmap b, int x, int y, int w, int h) { return Bitmap.createBitmap(b, x * S, y * S, w * S, h * S); }
    public static Bitmap crop(Bitmap b, int x, int y, int w, int h, Matrix m, boolean f) { return Bitmap.createBitmap(b, x * S, y * S, w * S, h * S, m, f); }
    public static void draw(Canvas c, Bitmap b, float x, float y, Paint p) {
        Paint q = p == null ? new Paint() : new Paint(p); q.setFilterBitmap(true);
        c.drawBitmap(b, null, new RectF(x, y, x + b.getWidth() / (float) S, y + b.getHeight() / (float) S), q);
    }
    public static Bitmap dec(Resources r, int id) { return dec(r, id, null); }
    public static Bitmap dec(Resources r, int id, BitmapFactory.Options o) {
        if (o == null) o = new BitmapFactory.Options();
        if (o.inScaled) o.inTargetDensity = D;
        return BitmapFactory.decodeResource(r, id, o);
    }
}
