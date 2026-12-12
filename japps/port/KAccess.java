package port;

import android.content.Context;
import android.content.Intent;

/** Services with a self-rescheduling alarm must not run before setup: show
 *  the setup prompt for the MY_UPDATE intent and let the caller stop.
 *  KStart.request also stops the target service and cancels its alarm
 *  timer, so the old timer ends even when no widget is bound to prompt on. */
public final class KAccess {
    public static boolean guard(Context c, Class<?> service, String action) {
        if (!KSetup.needsSetup(c)) return false;
        Intent intent = new Intent(c, service);
        intent.setAction(action);
        // A null action (provider onEnabled) would only register the
        // receiver; normalize Location/Weather to their update action.
        KStart.normalize(c, intent);
        KStart.request(c, intent);
        return true;
    }
}
