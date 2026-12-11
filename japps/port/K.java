package port;
import android.app.Service;
import android.content.*;
import android.os.*;
/** Android takes a service that has been quiet for half an hour for abandoned and freezes its app, so the widget stops
 *  updating. Binding to it counts as using it, and unlike starting it again has no effect on the widget. */
public class K {
    static final Handler h = new Handler(Looper.getMainLooper());
    static Service on; static Runnable r;
    public static void keep(final Service s) {
        if (on == s) return;
        if (r != null) h.removeCallbacks(r);
        on = s;
        h.postDelayed(r = new Runnable() { public void run() {
            ServiceConnection c = new ServiceConnection() {
                public void onServiceConnected(ComponentName n, IBinder b) {} public void onServiceDisconnected(ComponentName n) {}
            };
            try { s.bindService(new Intent(s, s.getClass()), c, Context.BIND_AUTO_CREATE); } catch (RuntimeException e) {}
            try { s.unbindService(c); } catch (RuntimeException e) {}
            h.postDelayed(this, 600000);
        } }, 600000);
    }
    public static void stop(Service s) { if (on == s) { h.removeCallbacks(r); on = null; r = null; } }
}
