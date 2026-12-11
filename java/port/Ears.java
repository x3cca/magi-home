package port;
import android.app.Notification;
import android.media.session.*;
import android.service.notification.*;
import java.util.*;

/** Lets the tape-player widget see what's playing. Being listed as a listener is what opens up media sessions; those of
 *  other profiles (such as Private Space) only show up as the player handle inside their media notification, so pick that
 *  out. Nothing else in any notification is looked at. */
public class Ears extends NotificationListenerService {
    static final Map<String, MediaSession.Token> players = new LinkedHashMap<>();
    void see(StatusBarNotification n) {
        Object t = n.getNotification().extras.get(Notification.EXTRA_MEDIA_SESSION);
        if (t instanceof MediaSession.Token) synchronized (players) { players.put(n.getKey(), (MediaSession.Token) t); }
    }
    public void onListenerConnected() {
        synchronized (players) { players.clear(); }
        try { for (StatusBarNotification n : getActiveNotifications()) see(n); } catch (RuntimeException e) { }
    }
    public void onNotificationPosted(StatusBarNotification n) { try { see(n); } catch (RuntimeException e) { } }
    public void onNotificationRemoved(StatusBarNotification n) { synchronized (players) { players.remove(n.getKey()); } }
    public void onListenerDisconnected() { synchronized (players) { players.clear(); } }
}
