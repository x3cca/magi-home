package port;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.app.job.*;
import android.appwidget.*;
import android.content.*;
import android.os.PersistableBundle;
import android.util.Log;

/** A freshly installed widget can receive its first update before Android
 *  moves it out of the never-used standby bucket. Retry when eligible. */
public final class KStart extends JobService {
    private static final int JOB = 701;
    private static final int MAX_TRIES = 3;
    private static final String LOCATION_PKG = "jp.co.evangelion.locationreceiver";
    private static final String WEATHER_PKG = "jp.co.evangelion.evaweather";
    private static final String LOCATION_UPDATE =
            "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_UPDATE_ACTION";
    private static final String WEATHER_UPDATE =
            "jp.co.evangelion.evaweather.EvaWeatherService.MY_UPDATE_ACTION";
    private static final String LOCATION_ALARM =
            "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_ALARM_ACTION";
    private static final String WEATHER_ALARM =
            "jp.co.evangelion.evaweather.EvaWeatherService.MY_ALARM_ACTION";

    private static boolean start(Context c, Intent intent) {
        // Location registers its screen/network receiver only on a
        // null-action start, so an update start must register first or
        // a cold start never creates that receiver in this process.
        // Weather registers on every start, so it needs no extra start.
        if (intent.getAction() != null && intent.getComponent() != null &&
                LOCATION_PKG.equals(c.getPackageName()) && isLocationWidget(c, intent)) {
            Intent register = new Intent(intent);
            register.setAction(null);
            try { c.startService(register); } catch (RuntimeException ignored) {}
        }
        try {
            // For target SDK 25 Android can silently return null on denial.
            return c.startService(intent) != null;
        } catch (IllegalStateException denied) {
            return false;
        }
    }

    private static ComponentName boundProvider(Context c) {
        AppWidgetManager manager = AppWidgetManager.getInstance(c);
        for (AppWidgetProviderInfo info : manager.getInstalledProviders()) {
            if (c.getPackageName().equals(info.provider.getPackageName()) &&
                    manager.getAppWidgetIds(info.provider).length > 0) return info.provider;
        }
        return null;
    }

    private static boolean isLocationWidget(Context c, Intent intent) {
        String pkg = c.getPackageName();
        if (!LOCATION_PKG.equals(pkg) && !WEATHER_PKG.equals(pkg)) return false;
        ComponentName component = intent.getComponent();
        return component == null || pkg.equals(component.getPackageName());
    }

    /** Provider onEnabled starts Location/Weather with a null action, which
     *  the services treat as register-only: no update and no alarm timer.
     *  Only prompt and job retries get the update action, on a copy (or
     *  on the intent this job itself parsed), so a normal null-action
     *  start still only registers and updates are not duplicated. */
    static void normalize(Context c, Intent intent) {
        if (intent == null || intent.getAction() != null || !isLocationWidget(c, intent)) return;
        intent.setAction(LOCATION_PKG.equals(c.getPackageName()) ? LOCATION_UPDATE : WEATHER_UPDATE);
    }

    private static Intent normalizedCopy(Context c, Intent intent) {
        Intent copy = new Intent(intent);
        normalize(c, copy);
        return copy;
    }

    private static String alarmAction(Context c, Intent intent) {
        String action = intent.getAction();
        if (action != null && action.endsWith("MY_UPDATE_ACTION"))
            return action.substring(0, action.length() - "MY_UPDATE_ACTION".length()) + "MY_ALARM_ACTION";
        if (action != null && action.endsWith("MY_ALARM_ACTION")) return action;
        return LOCATION_PKG.equals(c.getPackageName()) ? LOCATION_ALARM : WEATHER_ALARM;
    }

    /** Stop a Location/Weather service left running before setup was revoked
     *  or its widget went away, and cancel its alarm timer directly: with no
     *  bound widget there is no prompt to show, and onDestroy may never run
     *  (the providers kill the process on teardown). */
    private static void stopTimer(Context c, Intent intent) {
        if (!isLocationWidget(c, intent) || intent.getComponent() == null) return;
        try { c.stopService(new Intent(intent)); } catch (RuntimeException ignored) {}
        try {
            Intent alarm = new Intent();
            alarm.setComponent(intent.getComponent());
            alarm.setAction(alarmAction(c, intent));
            PendingIntent pending = PendingIntent.getService(c, 0, alarm, 0);
            AlarmManager alarms = (AlarmManager)c.getSystemService(Context.ALARM_SERVICE);
            if (alarms != null) alarms.cancel(pending);
        } catch (RuntimeException ignored) {}
    }

    private static void schedule(Context c, Intent intent, int tries) {
        JobScheduler jobs = (JobScheduler)c.getSystemService(Context.JOB_SCHEDULER_SERVICE);
        PersistableBundle extras = new PersistableBundle();
        extras.putString("intent", intent.toUri(0));
        extras.putInt("tries", tries);
        // One service per package. Coalesce onEnabled and onUpdate.
        JobInfo.Builder builder = new JobInfo.Builder(JOB, new ComponentName(c, KStart.class))
            .setExtras(extras);
        if (tries == 0) builder.setOverrideDeadline(0);
        else builder.setMinimumLatency(15000).setOverrideDeadline(60000);
        if (jobs.schedule(builder.build()) != JobScheduler.RESULT_SUCCESS)
            Log.w("port.KStart", "Could not schedule " + intent.getComponent());
    }

    public static void request(Context c, Intent intent) {
        JobScheduler jobs = (JobScheduler)c.getSystemService(Context.JOB_SCHEDULER_SERVICE);
        if (KSetup.needsSetup(c)) {
            // Permission is checked first: a service kept alive before the
            // permission was revoked must not keep its timer running.
            jobs.cancel(JOB);
            stopTimer(c, intent);
            Intent retry = normalizedCopy(c, intent);
            ComponentName provider = boundProvider(c);
            if (provider != null) KSetup.show(c, retry, provider, KSetup.setupKind(c));
            // No bound widget yet (onEnabled can precede binding): retry
            // briefly instead of dropping the prompt on the floor.
            else schedule(c, retry, 0);
            return;
        }
        if (start(c, intent)) {
            jobs.cancel(JOB);
            return;
        }
        if (K.on != null) return;
        Intent retry = normalizedCopy(c, intent);
        ComponentName provider = boundProvider(c);
        if (provider != null) KSetup.show(c, retry, provider, 0);
        // Schedule even with no bound provider yet: the retry job rechecks
        // binding, and onUpdate will re-request if binding wins the race.
        schedule(c, retry, 0);
    }

    public boolean onStartJob(JobParameters params) {
        try {
            Intent intent = Intent.parseUri(params.getExtras().getString("intent"), 0);
            if (intent.getComponent() == null ||
                !getPackageName().equals(intent.getComponent().getPackageName())) return false;
            normalize(this, intent);
            int tries = params.getExtras().getInt("tries", 0);
            ComponentName provider = boundProvider(this);
            // Recheck setup before the K.on early return: a service kept
            // alive before its permission was revoked is running, but its
            // next update must show the prompt and stop its timer instead.
            if (KSetup.needsSetup(this)) {
                stopTimer(this, intent);
                if (provider != null) KSetup.show(this, intent, provider, KSetup.setupKind(this));
                else if (tries < MAX_TRIES) schedule(this, intent, tries + 1);
                return false;
            }
            if (K.on != null) return false;
            if (provider == null) {
                if (tries < MAX_TRIES) schedule(this, intent, tries + 1);
                return false;
            }
            if (!start(this, intent)) {
                // Bounded retry like the branches above: jobFinished(true)
                // would let the system reschedule without a try limit.
                if (tries < MAX_TRIES) schedule(this, intent, tries + 1);
                return false;
            }
        } catch (java.net.URISyntaxException e) {
            Log.w("port.KStart", "Invalid widget service intent", e);
        }
        return false;
    }

    public boolean onStopJob(JobParameters params) { return true; }
}
