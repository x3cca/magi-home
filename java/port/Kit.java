package port;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONObject;

/** The widgets, NERV Staff and the memo pad are apps of their own. When some are missing, offer to fetch them from
 *  the project's GitHub releases and install them, one confirmation each (Android asks the user for every app). */
public class Kit {
    static final String REPO = "x3cca/magi-home";
    /** release file name, package (after jp.co.evangelion.), name: keep in step with obtainium.py */
    static final String[][] APPS = {
        {"NervStaff", "nervagentapps", "NERV Staff"},
        {"MemoPad", "memopad", "MAGI Memo Pad"},
        {"AnalogClock", "analogclock", "Clock"},
        {"EvaDigitalClockWidget", "digitalclock", "Date / Time"},
        {"EvaCalendarWidget", "calendar", "Calendar"},
        {"BatteryReceiver", "batteryreceiver", "Battery"},
        {"EvaCPUWidget", "cpucounter", "CPU"},
        {"EvaMemoryWidget", "memorycounter", "Memory"},
        {"EvaStorageCounterWidget", "storagecounter", "Storage"},
        {"EvaAntennaLevelWidget", "antennareceiver", "Antenna Level"},
        {"EvaDetectEarphoneWidget", "earphonedetector", "Earphone"},
        {"EvaDetectUSBWidget", "usbdetector", "USB"},
        {"EvaGoogle", "googletoolbar", "Google Search"},
        {"EvaNewsReceiver", "evanewsreceiver", "News"},
        {"EvaWeather", "evaweather", "Weather"},
        {"LocationReceiver", "locationreceiver", "Location"},
        {"EvaUserPhoneNoWidget", "telephonenumber", "Phone Number"},
        {"magiUniqueId", "uniquenumber", "MAGI Unique ID"},
    };
    static final String DONE = "jp.co.evangelion.nervhome.KIT_DONE";
    /** asked once per start of the launcher, and never while an install is running ("Don't ask again" skips those apps for good) */
    static boolean asked, busy;

    /** Apps the user said not to ask about again (by package), kept across restarts. Another app going missing later is
     *  still offered, and only that one. */
    static SharedPreferences prefs(Context c) { return c.getSharedPreferences("port.kit", Context.MODE_PRIVATE); }
    static Set<String> declined(Context c) { return new HashSet<String>(prefs(c).getStringSet("declined", new HashSet<String>())); }

    static List<String[]> missing(Context c) {
        List<String[]> m = new ArrayList<String[]>();
        PackageManager pm = c.getPackageManager();
        Set<String> no = declined(c);
        for (String[] a : APPS) {
            if (no.contains(a[1])) continue;
            try { pm.getPackageInfo("jp.co.evangelion." + a[1], 0); } catch (PackageManager.NameNotFoundException e) { m.add(a); }
        }
        return m;
    }

    static void decline(Context c, List<String[]> m) {
        Set<String> no = declined(c);
        for (String[] x : m) no.add(x[1]);
        prefs(c).edit().putStringSet("declined", no).apply();
    }

    /** From the launcher's onCreate: a moment after it comes up, offer whatever is missing. */
    public static void offer(final Activity a) {
        if (asked || busy) return;
        new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
            public void run() {
                if (asked || busy || a.isFinishing() || a.isDestroyed()) return;
                final List<String[]> m = missing(a);
                if (m.isEmpty()) return;
                asked = true;
                StringBuilder s = new StringBuilder();
                for (String[] x : m) s.append("\n• ").append(x[2]);
                new AlertDialog.Builder(a)
                    .setTitle(m.size() == 1 ? "1 NERV app isn't installed" : m.size() + " NERV apps aren't installed")
                    .setMessage("The home screen's widgets and apps come separately:" + s
                        + "\n\nInstall them now? They download from the project's releases, and Android asks you to confirm each one.")
                    .setPositiveButton("Install", new android.content.DialogInterface.OnClickListener() {
                        public void onClick(android.content.DialogInterface d, int w) { start(a, m); }
                    })
                    .setNegativeButton("Later", null)
                    .setNeutralButton("Don't ask again", new android.content.DialogInterface.OnClickListener() {
                        public void onClick(android.content.DialogInterface d, int w) { decline(a, m); }
                    })
                    .show();
            }
        }, 3000);
    }

    static void start(final Activity a, final List<String[]> m) {
        final Context c = a.getApplicationContext();
        if (!c.getPackageManager().canRequestPackageInstalls()) {
            toast(c, "Allow MAGI Home to install apps, then come back: the install carries on");
            a.startActivity(new Intent(android.provider.Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:" + c.getPackageName())));
        }
        busy = true;
        new Thread(new Runnable() {
            public void run() {
                try { install(c, m); } finally { busy = false; }
            }
        }, "kit").start();
    }

    static void install(Context c, List<String[]> m) {
        // wait (up to 5 minutes) for the user to allow installs, if they were sent to settings
        for (int i = 0; i < 300 && !c.getPackageManager().canRequestPackageInstalls(); i++) sleep(1000);
        if (!c.getPackageManager().canRequestPackageInstalls()) { toast(c, "MAGI Home isn't allowed to install apps, so nothing was installed"); return; }
        Map<String, String> url;
        try { url = latest(); } catch (Exception e) {
            android.util.Log.w("port.Kit", e); toast(c, "Couldn't reach the project's releases: " + e.getMessage()); return;
        }
        final LinkedBlockingQueue<Integer> result = new LinkedBlockingQueue<Integer>();
        BroadcastReceiver r = new BroadcastReceiver() {
            public void onReceive(Context x, Intent i) {
                int st = i.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE);
                if (st == PackageInstaller.STATUS_PENDING_USER_ACTION) {
                    Intent confirm = i.getParcelableExtra(Intent.EXTRA_INTENT);
                    if (confirm != null) { confirm.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK); x.startActivity(confirm); }
                    return;
                }
                if (st != PackageInstaller.STATUS_SUCCESS) android.util.Log.w("port.Kit", "install: " + st + " " + i.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE));
                result.offer(st);
            }
        };
        c.registerReceiver(r, new IntentFilter(DONE));
        int ok = 0; List<String> failed = new ArrayList<String>();
        try {
            for (String[] a : m) {
                String u = url.get(a[0] + ".apk");
                if (u == null) { failed.add(a[2]); continue; }
                toast(c, "Installing " + a[2] + " (" + (ok + failed.size() + 1) + " of " + m.size() + ")");
                Integer st = null; result.clear();
                try { st = one(c, a, u, result); } catch (Exception e) { android.util.Log.w("port.Kit", a[0], e); }
                if (st != null && st == PackageInstaller.STATUS_SUCCESS) ok++; else failed.add(a[2]);
            }
        } finally { c.unregisterReceiver(r); }
        toast(c, (ok == 1 ? "Installed 1 app" : "Installed " + ok + " apps")
            + (failed.isEmpty() ? "" : "; not installed: " + android.text.TextUtils.join(", ", failed))
            + (ok > 0 ? ". Long-press the home screen to add widgets; open NERV Staff once so its alarms work." : ""));
    }

    /** Download one app and hand it to Android's installer; wait for the outcome (the user may take a while to confirm). */
    static Integer one(Context c, String[] a, String u, LinkedBlockingQueue<Integer> result) throws Exception {
        File f = new File(c.getCacheDir(), "kit.apk");
        HttpURLConnection h = (HttpURLConnection) new URL(u).openConnection();
        h.setConnectTimeout(15000); h.setReadTimeout(30000); h.setInstanceFollowRedirects(true);
        try {
            InputStream in = h.getInputStream(); OutputStream out = new FileOutputStream(f);
            byte[] b = new byte[65536]; for (int n; (n = in.read(b)) > 0; ) out.write(b, 0, n);
            out.close(); in.close();
        } finally { h.disconnect(); }
        PackageInstaller pi = c.getPackageManager().getPackageInstaller();
        PackageInstaller.SessionParams p = new PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL);
        p.setAppPackageName("jp.co.evangelion." + a[1]);
        int id = pi.createSession(p);
        PackageInstaller.Session s = pi.openSession(id);
        try {
            OutputStream o = s.openWrite("base.apk", 0, f.length());
            InputStream in = new java.io.FileInputStream(f);
            byte[] b = new byte[65536]; for (int n; (n = in.read(b)) > 0; ) o.write(b, 0, n);
            in.close(); s.fsync(o); o.close();
            Intent done = new Intent(DONE).setPackage(c.getPackageName());
            PendingIntent pend = PendingIntent.getBroadcast(c, id, done, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_MUTABLE);
            s.commit(pend.getIntentSender());
        } finally { s.close(); f.delete(); }
        return result.poll(10, TimeUnit.MINUTES);
    }

    /** Each app's newest download: a release only carries the apps that changed, so look back through older ones. */
    static Map<String, String> latest() throws Exception {
        HttpURLConnection h = (HttpURLConnection) new URL("https://api.github.com/repos/" + REPO + "/releases?per_page=100").openConnection();
        h.setConnectTimeout(15000); h.setReadTimeout(30000);
        h.setRequestProperty("Accept", "application/vnd.github+json");
        StringBuilder sb = new StringBuilder();
        try {
            if (h.getResponseCode() != 200) throw new java.io.IOException("GitHub answered " + h.getResponseCode());
            java.io.BufferedReader rd = new java.io.BufferedReader(new java.io.InputStreamReader(h.getInputStream(), "UTF-8"));
            for (String l; (l = rd.readLine()) != null; ) sb.append(l);
            rd.close();
        } finally { h.disconnect(); }
        JSONArray rs = new JSONArray(sb.toString());   // newest first
        Map<String, String> m = new HashMap<String, String>();
        for (int i = 0; i < rs.length(); i++) {
            JSONObject r = rs.getJSONObject(i);
            if (r.optBoolean("draft") || r.optBoolean("prerelease")) continue;
            JSONArray as = r.getJSONArray("assets");
            for (int j = 0; j < as.length(); j++) {
                JSONObject x = as.getJSONObject(j);
                if (!m.containsKey(x.getString("name"))) m.put(x.getString("name"), x.getString("browser_download_url"));
            }
        }
        return m;
    }

    static void toast(final Context c, final String s) {
        new Handler(Looper.getMainLooper()).post(new Runnable() { public void run() { Toast.makeText(c, s, Toast.LENGTH_LONG).show(); } });
    }
    static void sleep(long ms) { try { Thread.sleep(ms); } catch (InterruptedException e) { } }
}
