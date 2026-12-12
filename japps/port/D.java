package port;
import android.Manifest;
import android.content.Context;
import android.content.pm.PackageManager;
import android.location.*;
import android.provider.Settings;
import android.net.Uri;
import android.os.*;
import android.os.storage.*;
import android.telephony.*;
import java.io.*;
import java.net.*;
import java.util.*;
import org.json.*;
/** Live data for the widgets, where Android or the original servers no longer provide it. */
public class D {
    // ---- storage: a real SD card, or nothing --------------------------
    /** Root of a removable card, or null. */
    public static File card() {
        try {
            Context c = (Context) Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
            StorageManager m = (StorageManager) c.getSystemService("storage");
            for (StorageVolume v : m.getStorageVolumes())
                if (v.isRemovable() && "mounted".equals(v.getState())) return v.getDirectory();
        } catch (Throwable t) {}
        return null;
    }
    public static boolean hasCard() { return card() != null; }
    // ---- phone --------------------------------------------------------
    /** Eleven characters for the 3/4/4 digit slots. */
    public static String phone(TelephonyManager m) {
        String s = null;
        try { s = m.getLine1Number(); } catch (SecurityException e) {}
        s = s == null ? "" : s.replaceAll("[^0-9]", "");
        if (s.isEmpty() || s.matches("0+")) return "N/A        ";
        if (s.length() == 11 && s.charAt(0) == '1') s = s.substring(1);
        if (s.length() == 10) return s.substring(0, 3) + " " + s.substring(3);
        while (s.length() < 11) s = " " + s;
        return s.substring(s.length() - 11);
    }
    /** Bars, 0-4. */
    public static int bars(Context c) {
        try {
            SignalStrength s = ((TelephonyManager) c.getSystemService("phone")).getSignalStrength();
            return s == null ? 0 : s.getLevel();
        } catch (RuntimeException e) { return 0; }
    }
    // ---- CPU: /proc/stat is off limits to apps, so estimate load from how fast the cores are clocked
    static double user, sys, idle; static long last; static Random rnd = new Random();
    static long num(String f) throws IOException {
        BufferedReader r = new BufferedReader(new FileReader(f));
        try { return Long.parseLong(r.readLine().trim()); } finally { r.close(); }
    }
    public static String stat() {
        double load = 0; int n = 0;
        for (int i = 0; i < Runtime.getRuntime().availableProcessors(); i++) try {
            String d = "/sys/devices/system/cpu/cpu" + i + "/cpufreq/";
            double lo = num(d + "cpuinfo_min_freq"), hi = num(d + "cpuinfo_max_freq"), now = num(d + "scaling_cur_freq");
            load += Math.max(0, Math.min(1, (now - lo) / (hi - lo))); n++;
        } catch (Exception e) {}
        load = n == 0 ? .05 : .02 + .96 * load / n;
        long t = SystemClock.elapsedRealtime(); double dt = last == 0 ? 1000 : Math.max(100, t - last); last = t;
        user += dt * load * .68; sys += dt * load * .32; idle += dt * (1 - load);
        return "cpu  " + (int) user + " 0 " + (int) sys + " " + (int) idle + " 0 0 0 0 0 0\n";
    }
    // ---- location -----------------------------------------------------
    static Location got; static long asked = -1000000;
    /** System Location master switch; isLocationEnabled on API 28+, older fallback. */
    public static boolean locationOff(Context c) {
        try {
            LocationManager m = (LocationManager) c.getSystemService("location");
            if (m == null) return false;
            if (Build.VERSION.SDK_INT >= 28) return !m.isLocationEnabled();
            try {
                if (Settings.Secure.getInt(c.getContentResolver(), Settings.Secure.LOCATION_MODE,
                        Settings.Secure.LOCATION_MODE_OFF) == Settings.Secure.LOCATION_MODE_OFF)
                    return true;
            } catch (RuntimeException e) {}
            return m.getProviders(true).isEmpty();
        } catch (RuntimeException e) { return false; }
    }
    /** A fix older than this is not current for the GPS readout: never render it as one. */
    static final long FRESH = 300000;
    /** Weather sends only coordinates rounded to 0.1 degree and refreshes every
        30 minutes, so a fix stays usable for the forecast for up to two hours.
        This wider limit is for Weather alone; the GPS readout keeps FRESH. */
    static final long SKY_FRESH = 7200000;
    /** Age in ms by elapsed time when carried, else wall time; -1 when null or future-dated. */
    static long age(Location l) {
        if (l == null) return -1;
        long e = l.getElapsedRealtimeNanos();
        if (e > 0) {
            long d = SystemClock.elapsedRealtimeNanos() - e;
            return d >= 0 ? d / 1000000L : -1;
        }
        long a = System.currentTimeMillis() - l.getTime();
        return a >= 0 ? a : -1;
    }
    static boolean fresh(Location l, long limit) {
        long a = age(l);
        return a >= 0 && a <= limit;
    }
    static boolean fresh(Location l) { return fresh(l, FRESH); }
    /** Store an async fix only when it is current when it lands; each caller
        then applies its own limit (FRESH for GPS, SKY_FRESH for Weather), so a
        fix landed at one Weather tick is still consumable at the next ones. */
    static void landed(Location l) { if (fresh(l) && (!fresh(got) || newer(l, got))) got = l; }
    /** True when l is strictly newer than o: elapsed time decides when both carry it, else wall time. */
    static boolean newer(Location l, Location o) {
        if (o == null) return true;
        long le = l.getElapsedRealtimeNanos(), oe = o.getElapsedRealtimeNanos();
        if (le > 0 && oe > 0 && le != oe) return le > oe;
        return l.getTime() > o.getTime();
    }
    /** GPS readout fix: current within FRESH. */
    public static Location where(Context c) { return locate(c, FRESH); }
    /** Best fix within maxAge, or null. Past halfway through maxAge (or with
        none) an async refresh is requested below while a usable fix is still
        returned, so prefetching never loses the data already in hand. An async
        fix lands in `got` and surfaces at the caller's next timer tick; a
        30-minute Weather tick therefore consumes it while it is still within
        SKY_FRESH, instead of finding it aged out under the GPS limit. */
    static Location locate(Context c, long maxAge) {
        // Approximate access alone is enough; without any location permission,
        // or with the master switch off, a cached fix may be indefinitely stale
        // and must neither be shown nor sent. Only a fix within maxAge returns.
        boolean fine = c.checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION) == PackageManager.PERMISSION_GRANTED;
        if (!fine && c.checkSelfPermission(Manifest.permission.ACCESS_COARSE_LOCATION) != PackageManager.PERMISSION_GRANTED)
            return null;
        if (locationOff(c)) return null;
        final LocationManager m = (LocationManager) c.getSystemService("location");
        if (m == null) return null;
        Location best = fresh(got, maxAge) ? got : null;
        try {
            for (String p : m.getAllProviders()) try {
                Location l = m.getLastKnownLocation(p);
                if (fresh(l, maxAge) && (best == null || l.getTime() > best.getTime())) best = l;
            } catch (RuntimeException e) {}
        } catch (RuntimeException e) {}
        // A getAllProviders() failure keeps any usable cached fix in `best`
        // and still falls through to the async request below.
        long now = SystemClock.elapsedRealtime();
        // Halfway prefetch: for GPS that is 2.5 minutes into the 5-minute
        // validity; for Weather, an hour into the two hours, well before the
        // 30-minute ticks that consume the result would let it expire.
        // The gps provider needs precise access, so coarse-only never asks it.
        if ((best == null || age(best) > maxAge / 2) && now - asked > 120000) {
            asked = now;
            try {
                List<String> on = m.getProviders(true);
                for (String p : fine ? new String[]{"fused", "gps", "network"} : new String[]{"fused", "network"}) {
                    if (!on.contains(p)) continue;
                    try {
                        if (Build.VERSION.SDK_INT >= 30) {
                            // getCurrentLocation and getMainExecutor need API 30/28;
                            // the SDK check covers both.
                            m.getCurrentLocation(p, null, c.getMainExecutor(), new java.util.function.Consumer<Location>() {
                                public void accept(Location l) { landed(l); }
                            });
                        } else {
                            // Pre-API30 fallback: one single update per provider,
                            // delivered once and then unregistered by the system.
                            // No Looper of the calling thread is assumed.
                            m.requestSingleUpdate(p, new LocationListener() {
                                public void onLocationChanged(Location l) { landed(l); }
                                public void onStatusChanged(String provider, int status, Bundle extras) {}
                                public void onProviderEnabled(String provider) {}
                                public void onProviderDisabled(String provider) {}
                                public void onFlushComplete() {}
                            }, Looper.getMainLooper());
                        }
                    } catch (RuntimeException e) {}
                }
            } catch (RuntimeException e) {}
        }
        return best;
    }
    static String dms(double v, String pos, String neg) {
        if (v == 0) return "--";
        long s = Math.round(Math.abs(v) * 3600);
        return s / 3600 + "°" + s / 60 % 60 + "'" + s % 60 + "\"" + (v < 0 ? neg : pos);
    }
    /** Text size for a coordinate: a little smaller when it has three-digit degrees. */
    public static float fit(String s) { return s.length() > 10 ? 25 : 28; }
    public static String lat(double v) { return dms(v, "N", "S"); }
    public static String lon(double v) { return dms(v, "E", "W"); }
    // ---- news ---------------------------------------------------------
    /** The Evangelion news site is still there; only https, and only this feed carries dates. */
    public static String feed(String u) { return u.replace("http:", "https:").replace("/feed/rss", "/feed/"); }
    // ---- weather ------------------------------------------------------
    static Location sky;
    /** Weather position: within SKY_FRESH, not the GPS readout's FRESH. */
    public static int area(Context c) { sky = locate(c, SKY_FRESH); return sky == null ? 0 : 1; }
    static int code(int w) {           // WMO weather code -> the widget's own
        if (w <= 1) return 100;
        if (w == 2) return 101;
        if (w == 3) return 200;
        if (w <= 48) return 209;
        if (w == 65 || w == 82) return 306;
        if (w <= 67 || w >= 80 && w <= 82) return 300;
        if (w == 75 || w == 86) return 405;
        if (w <= 77 || w == 85) return 400;
        return 350;
    }
    /** Forecast in the format the original weather server used. Asks Open-Meteo, giving it the position only to the nearest 0.1 degree (about 10 km). */
    public static byte[] sky() {
        // No position within SKY_FRESH (the same age limit area() used):
        // send nothing. This also covers the system Location switch being
        // off, since locate() then returns null and area() clears sky.
        if (!fresh(sky, SKY_FRESH)) return null;
        HttpURLConnection h = null;
        try {
            String at = String.format(Locale.US, "latitude=%.1f&longitude=%.1f", sky.getLatitude(), sky.getLongitude());
            h = (HttpURLConnection) new URL("https://api.open-meteo.com/v1/forecast?" + at + "&daily=weather_code,temperature_2m_max,temperature_2m_min,wind_direction_10m_dominant&timezone=auto&forecast_days=4").openConnection();
            h.setConnectTimeout(6000); h.setReadTimeout(6000);
            BufferedReader r = new BufferedReader(new InputStreamReader(h.getInputStream(), "UTF-8"));
            StringBuilder b = new StringBuilder(); for (String l; (l = r.readLine()) != null; ) b.append(l);
            JSONObject d = new JSONObject(b.toString()).getJSONObject("daily");
            JSONArray w = d.getJSONArray("weather_code");
            String[] t = {"today", "tomorrow", "weekly1", "weekly2"};
            StringBuilder x = new StringBuilder("<weather><point>-</point><update>-</update>");
            for (int i = 0; i < 4; i++) {
                x.append("<weatherdata type=\"" + t[i] + "\"><weather>" + code(w.getInt(i)) + "</weather>");
                if (i == 0) {
                    int dir = (int) Math.round(d.getJSONArray("wind_direction_10m_dominant").optDouble(0, 0) / 45) % 8 * 2;
                    x.append("<temphi>" + Math.round(d.getJSONArray("temperature_2m_max").getDouble(0)) + "</temphi><templo>"
                        + Math.round(d.getJSONArray("temperature_2m_min").getDouble(0)) + "</templo><wind>" + (dir == 0 ? 16 : dir) + "</wind>");
                }
                x.append("</weatherdata>");
            }
            return x.append("</weather>").toString().getBytes("UTF-8");
        } catch (Exception e) { android.util.Log.w("EvaWeather", e); return null; }
        finally { if (h != null) h.disconnect(); }
    }
}
