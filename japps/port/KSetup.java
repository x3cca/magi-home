package port;

import android.Manifest;
import android.app.*;
import android.appwidget.AppWidgetManager;
import android.content.*;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import android.widget.RemoteViews;
import android.widget.TextView;

/** Each widget is a separate Android app. Ask only after a tap, in that app. */
public final class KSetup extends Activity {
    private static final String PHONE = "jp.co.evangelion.telephonenumber";
    private static final String LOCATION = "jp.co.evangelion.locationreceiver";
    private static final String WEATHER = "jp.co.evangelion.evaweather";

    private static String missing(Context c) {
        String pkg = c.getPackageName();
        String permission;
        if (PHONE.equals(pkg)) permission = Manifest.permission.READ_PHONE_STATE;
        else if (LOCATION.equals(pkg) || WEATHER.equals(pkg))
            permission = Manifest.permission.ACCESS_COARSE_LOCATION;
        else return null;
        return c.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED ? null : permission;
    }

    private boolean asked;

    /** Location and Weather also need the system Location master switch on,
     *  separately from their app permission. D.where returns null while it
     *  is off, so a Weather service left running could only show weather
     *  cached for its old position; prompt for the switch instead. */
    static boolean locationOff(Context c) {
        String pkg = c.getPackageName();
        return (LOCATION.equals(pkg) || WEATHER.equals(pkg)) && D.locationOff(c);
    }

    static boolean needsSetup(Context c) { return missing(c) != null || locationOff(c); }

    /** 0 tap to start, 1 missing permission, 2 permission granted but
     *  the system Location switch is off (distinct prompt). */
    static int setupKind(Context c) { return missing(c) == null && locationOff(c) ? 2 : 1; }

    static void show(Context c, Intent service, ComponentName provider, int kind) {
        String pkg = c.getPackageName();
        String label = PHONE.equals(pkg) ? "Phone number" : WEATHER.equals(pkg) ? "Weather" : "Location";
        if (kind == 0) label = c.getApplicationInfo().loadLabel(c.getPackageManager()).toString();
        RemoteViews views = new RemoteViews(pkg, android.R.layout.simple_list_item_1);
        int text = android.R.id.text1;
        views.setTextViewText(text, (kind == 0 ? "Tap to start" : kind == 2 ? "Tap to turn on Location" : "Tap to set up") + "\n" + label);
        views.setInt(text, "setMaxLines", 2);
        views.setTextColor(text, 0xffffa650);
        views.setInt(text, "setBackgroundColor", 0xff101719);
        views.setTextViewTextSize(text, android.util.TypedValue.COMPLEX_UNIT_SP, 13);
        Intent setup = new Intent(c, KSetup.class).putExtra("service", service);
        views.setOnClickPendingIntent(text, PendingIntent.getActivity(c, 0, setup,
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT));
        AppWidgetManager.getInstance(c).updateAppWidget(provider, views);
    }

    /** Minimal content so recreation (or the moment before the system
     *  dialog) never leaves a blank activity with nothing to tap. */
    private void showWaiting() {
        String pkg = getPackageName();
        String label = PHONE.equals(pkg) ? "Phone number" : WEATHER.equals(pkg) ? "Weather" : "Location";
        String text;
        if (!needsSetup(this)) {
            text = "Tap to start\n" +
                    getApplicationInfo().loadLabel(getPackageManager()).toString();
        } else {
            text = (locationOff(this) && missing(this) == null
                    ? "Tap to turn on Location" : "Tap to set up") + "\n" + label;
        }
        TextView view = new TextView(this);
        view.setText(text);
        setContentView(view);
    }

    protected void onSaveInstanceState(Bundle out) {
        super.onSaveInstanceState(out);
        out.putBoolean("asked", asked);
    }

    protected void onCreate(Bundle state) {
        super.onCreate(state);
        showWaiting();
        if (state != null && state.getBoolean("asked", false)) {
            // A permission or settings request was already launched before
            // this recreation. Re-issuing it would loop the dialog, and the
            // pending result is delivered to this instance and refreshes.
            // If setup completed meanwhile (e.g. in Settings), act now.
            asked = true;
            if (!needsSetup(this)) refresh();
            return;
        }
        String permission = missing(this);
        if (permission == null) {
            if (locationOff(this)) {
                asked = true;
                startActivityForResult(new Intent(Settings.ACTION_LOCATION_SOURCE_SETTINGS), 2);
                return;
            }
            refresh();
            return;
        }
        if (getPreferences(0).getBoolean("denied", false) &&
                !shouldShowRequestPermissionRationale(permission)) {
            asked = true;
            startActivityForResult(new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                    Uri.parse("package:" + getPackageName())), 2);
            return;
        }
        asked = true;
        requestPermissions(LOCATION.equals(getPackageName())
                ? new String[]{permission, Manifest.permission.ACCESS_FINE_LOCATION}
                : new String[]{permission}, 1);
    }

    public void onRequestPermissionsResult(int code, String[] names, int[] results) {
        super.onRequestPermissionsResult(code, names, results);
        getPreferences(0).edit().putBoolean("denied", missing(this) != null).apply();
        refresh();
    }

    protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        refresh();
    }

    private void refresh() {
        Intent service = getIntent().getParcelableExtra("service");
        if (service != null && service.getComponent() != null &&
                getPackageName().equals(service.getComponent().getPackageName())) {
            if (!needsSetup(this) &&
                    (LOCATION.equals(getPackageName()) || WEATHER.equals(getPackageName())))
                D.where(this);
            // Still missing permission or the system Location switch:
            // request re-shows the tap prompt instead of starting the service.
            KStart.request(this, service);
        }
        finish();
    }
}
