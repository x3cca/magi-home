package port;
import android.app.*;
import android.content.*;
import android.view.WindowManager;
/** Stand-ins for things Android 17 took away from the NERV staff app. */
public class N {
    public static void latest(Notification n, Context c, CharSequence t, CharSequence x, PendingIntent p) {
        n.contentIntent = p; n.extras.putCharSequence(Notification.EXTRA_TITLE, t); n.extras.putCharSequence(Notification.EXTRA_TEXT, x);
    }
    public static void alarm(AlarmManager m, int type, long at, PendingIntent p) {
        if (type == AlarmManager.RTC_WAKEUP) m.setAlarmClock(new AlarmManager.AlarmClockInfo(at, null), p);
        else m.setExactAndAllowWhileIdle(type, at, p);
    }
    public static void show(Activity a) {
        a.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED | WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON | WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
    }
    /** It sometimes closes a database in the middle of a transaction, which on current Android leaves the file locked for good. */
    public static void close(android.database.sqlite.SQLiteDatabase d) { while (d.isOpen() && d.inTransaction()) d.endTransaction(); d.close(); }
}
