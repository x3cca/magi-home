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

    static boolean needsSetup(Context c) { return missing(c) != null; }

    static void show(Context c, Intent service, ComponentName provider, boolean permission) {
        String pkg = c.getPackageName();
        String label = PHONE.equals(pkg) ? "Phone number" : WEATHER.equals(pkg) ? "Weather" : "Location";
        if (!permission) label = c.getApplicationInfo().loadLabel(c.getPackageManager()).toString();
        RemoteViews views = new RemoteViews(pkg, android.R.layout.simple_list_item_1);
        int text = android.R.id.text1;
        views.setTextViewText(text, (permission ? "Tap to set up" : "Tap to start") + "\n" + label);
        views.setInt(text, "setMaxLines", 2);
        views.setTextColor(text, 0xffffa650);
        views.setInt(text, "setBackgroundColor", 0xff101719);
        views.setTextViewTextSize(text, android.util.TypedValue.COMPLEX_UNIT_SP, 13);
        Intent setup = new Intent(c, KSetup.class).putExtra("service", service);
        views.setOnClickPendingIntent(text, PendingIntent.getActivity(c, 0, setup,
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT));
        AppWidgetManager.getInstance(c).updateAppWidget(provider, views);
    }

    protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (state != null) return;
        String permission = missing(this);
        if (permission == null) { refresh(); return; }
        if (getPreferences(0).getBoolean("denied", false) &&
                !shouldShowRequestPermissionRationale(permission)) {
            startActivityForResult(new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                    Uri.parse("package:" + getPackageName())), 2);
            return;
        }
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
        if (missing(this) == null && service != null && service.getComponent() != null &&
                getPackageName().equals(service.getComponent().getPackageName())) {
            if (LOCATION.equals(getPackageName()) || WEATHER.equals(getPackageName())) D.where(this);
            KStart.request(this, service);
        }
        finish();
    }
}
