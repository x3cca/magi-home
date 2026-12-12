package port;

import android.content.Context;
import android.content.Intent;

/** Services with a self-rescheduling alarm must not run before setup: show
 *  the setup prompt for the MY_UPDATE intent and let the caller stop. */
public final class KAccess {
    public static boolean guard(Context c, Class<?> service, String action) {
        if (!KSetup.needsSetup(c)) return false;
        Intent intent = new Intent(c, service);
        intent.setAction(action);
        KStart.request(c, intent);
        return true;
    }
}
