package jp.co.evangelion.memopad;
import android.app.*;
import android.appwidget.AppWidgetManager;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.os.Bundle;
import android.text.*;
import android.util.TypedValue;
import android.view.*;
import android.view.inputmethod.InputMethodManager;
import android.widget.*;

/** The memo widget's editor, redrawn in the style of the launcher's own screens. Notes stay where the original kept them. */
public class MemoPadActivity extends Activity {
    static final int OR = 0xffff7800, YE = 0xffffad00, GR = 0xff84d904, LEAF = 0xff1f2610, BROWN = 0xff8a4a00, WINE = 0xe6300000, DEEP = 0xff3a1200;
    int id = -1; int[] ids = {}; EditText edit; String gone; boolean busy;
    Typeface bold, cond; float d; final java.util.ArrayList<View> redraw = new java.util.ArrayList<View>();

    Typeface font(String n, Typeface other) {
        try { return Typeface.createFromAsset(createPackageContext("jp.co.evangelion.nervhome", 0).getAssets(), "HelveticaNeueLTPro-" + n + ".otf"); }
        catch (Throwable e) { return other; }
    }
    float px(float v) { return v * d; }
    SharedPreferences prefs() { return getSharedPreferences("memo_000" + id, 0); }

    @Override public void onCreate(Bundle b) {
        super.onCreate(b);
        requestWindowFeature(Window.FEATURE_NO_TITLE);
        d = getResources().getDisplayMetrics().density;
        bold = font("Bd", Typeface.DEFAULT_BOLD); cond = font("Cn", Typeface.create("sans-serif-condensed", 0));
        Window w = getWindow();
        w.setStatusBarColor(0xff000000); w.setNavigationBarColor(0xff000000);
        w.setBackgroundDrawable(new ColorDrawable(0xff000000));
        w.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE | WindowManager.LayoutParams.SOFT_INPUT_STATE_HIDDEN);
        setContentView(build());
        take(getIntent());
    }
    @Override protected void onNewIntent(Intent i) { super.onNewIntent(i); save(); setIntent(i); take(i); }
    void take(Intent i) {
        try { ids = AppWidgetManager.getInstance(this).getAppWidgetIds(new ComponentName(this, MemoPadProvider.class)); } catch (Throwable e) { }
        int n = i.getIntExtra("awi", -1);
        if (n < 0) n = i.getIntExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, -1);
        if (n < 0) n = ids.length > 0 ? ids[0] : 0;
        open(n);
    }
    void open(int n) {
        id = n; gone = null; busy = true;
        String s = prefs().getString("text", "");
        edit.setText(s.equals("Memo") ? "" : s);
        edit.setSelection(edit.length());
        busy = false; refresh();
    }
    int index() { for (int k = 0; k < ids.length; k++) if (ids[k] == id) return k; return 0; }
    void refresh() { for (View v : redraw) v.invalidate(); }

    void save() {
        if (id < 0) return;
        String s = edit.getText().toString(); SharedPreferences p = prefs(); SharedPreferences.Editor e = p.edit().putString("text", s);
        if (!s.equals(p.getString("text", ""))) e.putLong("time", System.currentTimeMillis());
        e.commit();
        if (id > 0) {
            RemoteViews r = new RemoteViews(getPackageName(), 0x7f030001);
            r.setTextViewText(0x7f070005, s);
            Intent i = new Intent(getApplicationContext(), MemoPadActivity.class).setFlags(0x10200000).putExtra("awi", id);
            r.setOnClickPendingIntent(0x7f070005, PendingIntent.getActivity(getApplicationContext(), id, i, PendingIntent.FLAG_UPDATE_CURRENT));
            AppWidgetManager.getInstance(this).updateAppWidget(id, r);
            setResult(RESULT_OK, new Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id));
        }
    }
    @Override protected void onPause() { super.onPause(); save(); }

    // ---- actions
    void act(int k) {
        android.content.ClipboardManager c = (android.content.ClipboardManager) getSystemService(CLIPBOARD_SERVICE); String s = edit.getText().toString();
        if (k == 0) {
            if (gone != null) { String t = gone; gone = null; busy = true; edit.setText(t); edit.setSelection(t.length()); busy = false; }
            else if (s.length() > 0) { busy = true; edit.setText(""); busy = false; gone = s; }
        } else if (k == 1) {
            if (s.length() > 0) { c.setPrimaryClip(ClipData.newPlainText("Memo", s)); Toast.makeText(this, "Copied", Toast.LENGTH_SHORT).show(); }
        } else if (k == 2) {
            if (s.length() > 0) startActivity(Intent.createChooser(new Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, s), "Memo"));
        } else {
            ((InputMethodManager) getSystemService(INPUT_METHOD_SERVICE)).hideSoftInputFromWindow(edit.getWindowToken(), 0);
            save(); finish();
        }
        refresh();
    }

    // ---- drawing
    Paint line(int c, float w) { Paint p = new Paint(Paint.ANTI_ALIAS_FLAG); p.setStyle(Paint.Style.STROKE); p.setColor(c); p.setStrokeWidth(px(w)); p.setStrokeJoin(Paint.Join.ROUND); p.setStrokeCap(Paint.Cap.ROUND); return p; }
    Paint fill(int c) { Paint p = new Paint(Paint.ANTI_ALIAS_FLAG); p.setColor(c); return p; }
    Paint text(int c, float sp, Typeface f) { Paint p = fill(c); p.setTypeface(f); p.setTextSize(TypedValue.applyDimension(2, sp, getResources().getDisplayMetrics())); p.setSubpixelText(true); return p; }
    static int fade(int c, float a) { return c & 0xffffff | Math.round((c >>> 24) * a) << 24; }
    static Path cut(float l, float t, float r, float b, float k) {
        Path p = new Path(); p.moveTo(l + k, t); p.lineTo(r - k, t); p.lineTo(r, t + k); p.lineTo(r, b - k); p.lineTo(r - k, b); p.lineTo(l + k, b); p.lineTo(l, b - k); p.lineTo(l, t + k); p.close(); return p;
    }

    /** The wireframe the launcher and Maya draw behind everything. */
    class Grid extends LinearLayout {
        View bar;
        Grid() { super(MemoPadActivity.this); setOrientation(VERTICAL); setWillNotDraw(false); }
        @Override protected void onMeasure(int w, int h) {
            int bh = Math.round(px(MeasureSpec.getSize(h) < px(600) ? 46 : 92));
            if (bar.getLayoutParams().height != bh) bar.getLayoutParams().height = bh;
            super.onMeasure(w, h);
        }
        @Override protected void onDraw(Canvas c) {
            int w = getWidth(), h = getHeight(), n = w > px(560) ? 8 : 4; float s = w / (float) n, t = s * 4 / 3;
            Paint faint = line(fade(OR, .45f), .7f), cross = line(OR, 1.6f);
            for (int y = 0; y * t < h + t; y++) for (int x = 0; x <= n; x++) {
                float X = x * s, Y = y * t + px(4);
                c.drawLine(X + s * .17f, Y, X + s * .83f, Y, faint); c.drawLine(X, Y + t * .17f, X, Y + t * .83f, line(fade(OR, .22f), .7f));
                c.drawLine(X + s * .08f, Y + t * .08f, X + s * .92f, Y + t * .92f, faint);
                c.drawLine(X - px(5), Y, X + px(5), Y, cross); c.drawLine(X, Y - px(5), X, Y + px(5), cross);
            }
        }
    }
    class Head extends View {
        Head() { super(MemoPadActivity.this); redraw.add(this); setOnClickListener(new OnClickListener() { public void onClick(View v) { if (ids.length > 1) { save(); open(ids[(index() + 1) % ids.length]); } } }); }
        @Override protected void onDraw(Canvas c) {
            float h = getHeight(), w = getWidth(); c.drawRect(0, 0, w, h, fill(0xff000000));
            Paint y = fill(YE); c.drawRect(px(4), h * .26f, px(8.5f), h * .74f, y); c.drawRect(px(10.5f), h * .26f, px(15), h * .74f, y);
            Paint t = text(YE, 19, bold); float base = h / 2 - (t.ascent() + t.descent()) / 2; c.drawText("Memo", px(21), base, t);
            if (ids.length > 1) c.drawText((index() + 1) + " / " + ids.length + "  ▸", px(21) + t.measureText("Memo") + px(12), base, text(OR, 15, bold));
            String s = edit.getText().toString(); int lines = s.length() == 0 ? 0 : s.split("\n", -1).length;
            Paint g = text(GR, 13, cond); g.setTextAlign(Paint.Align.RIGHT); g.setLetterSpacing(.06f);
            c.drawText(String.format("LINE %03d   CHAR %04d", lines, s.length()), w - px(10), h / 2 - px(2), g);
            long when = prefs().getLong("time", 0);
            Paint o = text(fade(OR, .85f), 11, cond); o.setTextAlign(Paint.Align.RIGHT); o.setLetterSpacing(.04f);
            c.drawText("LAST UPDATE  " + (when == 0 ? "----.--.-- --:--" : new java.text.SimpleDateFormat("yyyy.MM.dd HH:mm").format(new java.util.Date(when))), w - px(10), h / 2 + px(13), o);
            c.drawRect(0, h - px(1.2f), w, h, fill(OR));
        }
    }
    /** Same plate as the widget: wine panel, ticks, cut-corner frame. */
    class Plate extends Drawable {
        public void draw(Canvas c) {
            Rect r = getBounds(); float w = r.width(), h = r.height();
            c.drawRect(0, 0, w, h, fill(WINE)); c.drawRect(px(.5f), px(.5f), w - px(.5f), h - px(.5f), line(0xff541414, 1));
            float l = px(13), t = px(13), R = w - l, B = h - t, k = px(9), g = px(4);
            c.drawPath(cut(l, t, R, B, k), line(OR, 1.3f)); c.drawPath(cut(l + g, t + g, R - g, B - g, k * .8f), fill(DEEP));
            Paint p = fill(OR); float a = px(8), th = px(1.3f);
            for (float y : new float[]{t + px(3), B - px(3)}) { c.drawRect(l - a - px(2), y, l - px(2), y + th, p); c.drawRect(R + px(2), y, R + a + px(2), y + th, p); }
            for (float x : new float[]{l, l + px(5), R - px(6), R - px(1)}) { c.drawRect(x, B + px(3), x + th, B + px(10), p); c.drawRect(x, t - px(10), x + th, t - px(3), p); }
        }
        public void setAlpha(int a) { } public void setColorFilter(ColorFilter f) { } public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }
    class Pad extends EditText {
        Paint rule = line(fade(OR, .16f), .8f);
        Pad() { super(MemoPadActivity.this); }
        @Override protected void onDraw(Canvas c) {
            float lh = getLineHeight(), y0 = getExtendedPaddingTop(); int top = getScrollY();
            for (float y = y0 + lh; y < top + getHeight(); y += lh) if (y > top + y0) c.drawLine(getPaddingLeft(), y, getWidth() - getPaddingRight(), y, rule);
            super.onDraw(c);
        }
    }
    class Key extends View {
        final int k; Key(int n) {
            super(MemoPadActivity.this); k = n; redraw.add(this); setContentDescription(name()); setClickable(true);
            setOnClickListener(new OnClickListener() { public void onClick(View v) { v.performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY); act(k); } });
        }
        String name() { return k == 0 ? (gone != null ? "Undo" : "Clear") : new String[]{"", "Copy", "Share", "OK"}[k]; }
        @Override protected void drawableStateChanged() { super.drawableStateChanged(); invalidate(); }
        Path icon() {
            Path p = new Path();   // 48 x 48
            if (k == 0 && gone != null) { p.moveTo(9, 18); p.lineTo(32, 18); p.cubicTo(42, 18, 42, 36, 32, 36); p.lineTo(15, 36); p.moveTo(17, 9); p.lineTo(8, 18); p.lineTo(17, 27); }
            else if (k == 0) { p.moveTo(8, 13); p.lineTo(40, 13); p.moveTo(18, 12); p.lineTo(18, 7); p.lineTo(30, 7); p.lineTo(30, 12); p.moveTo(12, 18); p.lineTo(14, 42); p.lineTo(34, 42); p.lineTo(36, 18); p.moveTo(20, 21); p.lineTo(21, 36); p.moveTo(28, 21); p.lineTo(27, 36); }
            else if (k == 1) { p.moveTo(16, 8); p.lineTo(40, 8); p.lineTo(40, 34); p.moveTo(8, 14); p.lineTo(33, 14); p.lineTo(33, 42); p.lineTo(8, 42); p.lineTo(8, 19); p.moveTo(14, 23); p.lineTo(27, 23); p.moveTo(14, 29); p.lineTo(27, 29); p.moveTo(14, 35); p.lineTo(22, 35); }
            else if (k == 2) { p.moveTo(24, 31); p.lineTo(24, 7); p.moveTo(15, 15); p.lineTo(24, 6); p.lineTo(33, 15); p.moveTo(14, 22); p.lineTo(9, 22); p.lineTo(9, 42); p.lineTo(39, 42); p.lineTo(39, 22); p.lineTo(34, 22); }
            else { p.moveTo(7, 25); p.lineTo(19, 38); p.lineTo(41, 11); }
            return p;
        }
        @Override protected void onDraw(Canvas c) {
            float w = getWidth(), h = getHeight(), m = px(4), l = m, t = m, r = w - m, b = h - m; boolean on = isPressed(), small = h < px(60);
            int back = on ? 0xff3d4d12 : LEAF;
            c.drawRect(l, t, r, b, fill(back)); c.drawRect(l, t, r, b, line(OR, 1.3f));
            Paint o = fill(OR);
            for (float x : new float[]{l, r}) for (float y : new float[]{t, b}) c.drawRect(x - px(3), y - px(1), x + px(3), y + px(1), o);
            if (small) { Paint q = text(GR, 15, bold); q.setTextAlign(Paint.Align.CENTER); c.drawText(name(), w / 2, h / 2 - (q.ascent() + q.descent()) / 2, q); return; }
            c.drawRect(l + px(5), t + px(6), l + px(6.5f), t + px(16), o); c.drawRect(r - px(6.5f), t + px(6), r - px(5), t + px(16), o);
            Paint q = text(YE, 12, bold); c.drawText(name(), l + px(9), t + px(15), q);
            float s = Math.min(w - px(30), b - t - px(34)) / 48; Matrix x = new Matrix(); x.setScale(s, s); x.postTranslate(w / 2 - 24 * s, t + px(21));
            Path p = icon(); p.transform(x);
            c.drawPath(p, line(BROWN, 8.2f)); c.drawPath(p, line(back, 6.4f)); c.drawPath(p, line(GR, 2.2f));
            for (int i = -1; i < 2; i++) { float X = w / 2 + i * px(4); c.drawRect(X - px(1.1f), b - px(8), X + px(1.1f), b - px(6), fill(GR)); c.drawRect(X - px(1.1f), b - px(5.5f), X + px(1.1f), b - px(3), o); c.drawRect(X - px(.7f), b - px(3), X + px(.7f), b, fill(BROWN)); }
        }
    }

    View build() {
        Grid g = new Grid(); LinearLayout bar = new LinearLayout(this);
        edit = new Pad();
        edit.setBackground(null); edit.setGravity(Gravity.TOP); edit.setTypeface(cond); edit.setTextSize(22); edit.setTextColor(0xffff9a3c);
        edit.setHint("Tap to write"); edit.setHintTextColor(fade(OR, .55f)); edit.setHighlightColor(fade(GR, .4f)); edit.setLineSpacing(0, 1.18f);
        edit.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE | InputType.TYPE_TEXT_FLAG_CAP_SENTENCES);
        edit.setImeOptions(android.view.inputmethod.EditorInfo.IME_FLAG_NO_EXTRACT_UI); edit.setVerticalScrollBarEnabled(true);
        try { GradientDrawable cur = new GradientDrawable(); cur.setColor(GR); cur.setSize(Math.round(px(2)), 0); EditText.class.getMethod("setTextCursorDrawable", Drawable.class).invoke(edit, cur);
            for (String n : new String[]{"", "Left", "Right"}) { Drawable h = (Drawable) EditText.class.getMethod("getTextSelectHandle" + n).invoke(edit); if (h != null) { h = h.mutate(); h.setTint(GR); EditText.class.getMethod("setTextSelectHandle" + n, Drawable.class).invoke(edit, h); } } } catch (Throwable e) { }
        edit.setPadding(Math.round(px(12)), Math.round(px(8)), Math.round(px(12)), Math.round(px(8)));
        edit.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence s, int a, int b, int c) { } public void onTextChanged(CharSequence s, int a, int b, int c) { }
            public void afterTextChanged(Editable e) { if (!busy) gone = null; refresh(); }
        });
        FrameLayout plate = new FrameLayout(this); plate.setBackground(new Plate());
        FrameLayout.LayoutParams in = new FrameLayout.LayoutParams(-1, -1); in.setMargins(Math.round(px(17)), Math.round(px(17)), Math.round(px(17)), Math.round(px(17))); plate.addView(edit, in);
        g.addView(new Head(), new LinearLayout.LayoutParams(-1, Math.round(px(52))));
        LinearLayout.LayoutParams mid = new LinearLayout.LayoutParams(-1, 0, 1); mid.setMargins(Math.round(px(6)), Math.round(px(8)), Math.round(px(6)), Math.round(px(6))); g.addView(plate, mid);
        for (int k = 0; k < 4; k++) bar.addView(new Key(k), new LinearLayout.LayoutParams(0, -1, 1));
        bar.setPadding(Math.round(px(2)), 0, Math.round(px(2)), 0);
        g.bar = bar; g.addView(bar, new LinearLayout.LayoutParams(-1, Math.round(px(92))));
        return g;
    }
}
