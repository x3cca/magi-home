package port;

import android.app.job.*;
import android.appwidget.*;
import android.content.*;
import android.os.PersistableBundle;
import android.util.Log;

/** A freshly installed widget can receive its first update before Android
 * moves it out of the never-used standby bucket. Retry when eligible. */
public final class KStart extends JobService {
    private static final int JOB = 701;

    private static boolean start(Context c, Intent intent) {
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

    public static void request(Context c, Intent intent) {
        if (KSetup.needsSetup(c)) {
            ComponentName provider = boundProvider(c);
            if (provider != null) KSetup.show(c, intent, provider, KSetup.setupKind(c));
            return;
        }
        JobScheduler jobs = (JobScheduler)c.getSystemService(Context.JOB_SCHEDULER_SERVICE);
        if (start(c, intent)) {
            jobs.cancel(JOB);
            return;
        }
        if (K.on != null) return;
        ComponentName provider = boundProvider(c);
        if (provider == null) return;
        KSetup.show(c, intent, provider, 0);
        PersistableBundle extras = new PersistableBundle();
        extras.putString("intent", intent.toUri(0));
        // One service per package. Coalesce onEnabled and onUpdate.
        JobInfo job = new JobInfo.Builder(JOB, new ComponentName(c, KStart.class))
            .setExtras(extras).setOverrideDeadline(0).build();
        if (jobs.schedule(job) != JobScheduler.RESULT_SUCCESS)
            Log.w("port.KStart", "Could not schedule " + intent.getComponent());
    }

    public boolean onStartJob(JobParameters params) {
        try {
            Intent intent = Intent.parseUri(params.getExtras().getString("intent"), 0);
            if (intent.getComponent() == null ||
                !getPackageName().equals(intent.getComponent().getPackageName())) return false;
            ComponentName provider = boundProvider(this);
            if (provider == null || K.on != null) return false;
            if (KSetup.needsSetup(this)) {
                KSetup.show(this, intent, provider, KSetup.setupKind(this));
            } else if (!start(this, intent)) {
                jobFinished(params, true);
                return true;
            }
        } catch (java.net.URISyntaxException e) {
            Log.w("port.KStart", "Invalid widget service intent", e);
        }
        return false;
    }

    public boolean onStopJob(JobParameters params) { return true; }
}
