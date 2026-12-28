package com.veil.rear;

import android.app.ActivityManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.drawable.Icon;
import android.os.IBinder;
import android.os.PowerManager;
import com.veil.rear.Shizuku;
import java.util.ArrayList;
import java.util.Arrays;

/* loaded from: classes.dex */
public final class KeepAlive extends Service {
    private static final String HIDE = "hideRecents";
    private static final String ON = "keepAlive";
    private static final long RETRY_MS = 60000;
    private static final String STOP = "stop";
    private static final String TAG = "VeilKeep";
    private static final String UNFROZEN = "MILLET_NO_RESTRICT_APP";
    private static final String WANTED = "castWanted";
    private static boolean resuming;

    static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("published", 0);
    }

    static boolean enabled(Context context) {
        return prefs(context).getBoolean(ON, false);
    }

    static boolean hidden(Context context) {
        return prefs(context).getBoolean(HIDE, true);
    }

    static void wanted(Context context, boolean z) {
        prefs(context).edit().putBoolean(WANTED, z).apply();
    }

    static boolean wanted(Context context) {
        return prefs(context).getBoolean(WANTED, false);
    }

    static void start(Context context) {
        if (enabled(context)) {
            try {
                context.startForegroundService(new Intent(context, (Class<?>) KeepAlive.class));
            } catch (RuntimeException e) {
                Log.w(TAG, "start", e);
            }
        }
    }

    static void stop(Context context) {
        context.stopService(new Intent(context, (Class<?>) KeepAlive.class));
    }

    static void allow(Context context, boolean z) {
        String packageName = context.getPackageName();
        Shizuku.Result helper = Shizuku.helper(context, "sh", "-c", "dumpsys deviceidle whitelist " + (z ? "+" : "-") + packageName + "; for o in RUN_IN_BACKGROUND RUN_ANY_IN_BACKGROUND 10008; do cmd appops set " + packageName + " $o " + (z ? "allow" : "default") + "; done" + (z ? "; am set-standby-bucket " + packageName + " active" : ""));
        Log.i(TAG, "allow " + z + " " + helper.code + " " + helper.out);
    }

    static boolean online(Context context, String str) {
        return ((PowerManager) context.getSystemService(PowerManager.class)).isIgnoringBatteryOptimizations(str);
    }

    static synchronized void letWork(Context context, String str) {
        synchronized (KeepAlive.class) {
            letOpen(context, str);
            SharedPreferences prefs = prefs(context);
            String string = prefs.getString("onlineApp", "");
            if (!string.isEmpty() && !string.equals(str) && Shizuku.helper(context, "dumpsys", "deviceidle", "whitelist", "-" + string).code == 0) {
                prefs.edit().remove("onlineApp").commit();
                string = "";
            }
            if (string.isEmpty() && !online(context, str)) {
                prefs.edit().putString("onlineApp", str).commit();
                Shizuku.helper(context, "dumpsys", "deviceidle", "whitelist", "+" + str);
            }
            Shizuku.Result helper = Shizuku.helper(context, "settings", "get", "system", UNFROZEN);
            if (helper.code == 0 && !helper.out.isEmpty() && !helper.out.equals("null")) {
                String string2 = prefs.getString("unfrozenApp", "");
                String str2 = helper.out;
                if (string2.equals(str)) {
                    string2 = "";
                }
                String swap = swap(str2, string2, str);
                if (!swap.equals(helper.out)) {
                    boolean equals = swap(helper.out, "", str).equals(helper.out);
                    if (Shizuku.helper(context, "settings", "put", "system", UNFROZEN, swap).code == 0) {
                        prefs.edit().putString("unfrozenApp", equals ? "" : str).commit();
                    }
                }
            }
            Log.i(TAG, "work " + str + " online " + online(context, str) + " unfrozen " + prefs.getString("unfrozenApp", ""));
        }
    }

    static synchronized void letOpen(Context context, String str) {
        synchronized (KeepAlive.class) {
            SharedPreferences prefs = prefs(context);
            String string = prefs.getString("popupApp", "");
            if (!string.isEmpty() && !string.equals(str) && Shizuku.helper(context, "cmd", "appops", "set", string, "10021", "ignore").code == 0) {
                prefs.edit().remove("popupApp").commit();
            }
            if (Shizuku.helper(context, "cmd", "appops", "get", str, "10021").out.contains("ignore")) {
                prefs.edit().putString("popupApp", str).commit();
                Log.i(TAG, "popup " + str + " " + Shizuku.helper(context, "cmd", "appops", "set", str, "10021", "allow").code);
            }
        }
    }

    static synchronized void shutPopup(Context context) {
        synchronized (KeepAlive.class) {
            SharedPreferences prefs = prefs(context);
            String string = prefs.getString("popupApp", "");
            if (string.isEmpty()) {
                return;
            }
            int i = Shizuku.helper(context, "cmd", "appops", "set", string, "10021", "ignore").code;
            if (i == 0) {
                prefs.edit().remove("popupApp").commit();
            }
            Log.i(TAG, "popup " + string + " taken back " + i);
        }
    }

    static String swap(String str, String str2, String str3) {
        ArrayList arrayList = new ArrayList(Arrays.asList(str.trim().split("\\s*,\\s*")));
        boolean z = !str2.isEmpty() && arrayList.remove(str2);
        if (!arrayList.contains(str3)) {
            z = arrayList.add(str3);
        }
        return z ? String.join(", ", arrayList) : str;
    }

    static void permissions(Context context) {
        if (prefs(context).getBoolean("permissionsGiven", false)) {
            return;
        }
        String packageName = context.getPackageName();
        Shizuku.Result helper = Shizuku.helper(context, "sh", "-c", "for o in 10017 10020 10021 SYSTEM_ALERT_WINDOW; do cmd appops set " + packageName + " $o allow; done; appwidget grantbind --package " + packageName + " --user 0; echo OK:given");
        if (helper.ok()) {
            prefs(context).edit().putBoolean("permissionsGiven", true).apply();
        }
        Log.i(TAG, "permissions " + helper.code + " " + helper.out);
    }

    static void applyHidden(Context context) {
        for (ActivityManager.AppTask appTask : ((ActivityManager) context.getSystemService(ActivityManager.class)).getAppTasks()) {
            try {
                ComponentName componentName = appTask.getTaskInfo().baseActivity;
                if (componentName == null || !Screen.class.getName().equals(componentName.getClassName())) {
                    appTask.setExcludeFromRecents(hidden(context));
                }
            } catch (RuntimeException e) {
                Log.w(TAG, "recents", e);
            }
        }
    }

    static synchronized void resume(Context context) {
        synchronized (KeepAlive.class) {
            final Context applicationContext = context.getApplicationContext();
            if (!resuming && Panel.active == null && enabled(applicationContext) && prefs(applicationContext).getBoolean(WANTED, false)) {
                resuming = true;
                new Thread(new Runnable() { // from class: com.veil.rear.KeepAlive$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        KeepAlive.lambda$resume$0(applicationContext);
                    }
                }, "cast-resume").start();
            }
        }
    }

    static /* synthetic */ void lambda$resume$0(Context context) {
        for (int i = 0; i < 20; i++) {
            try {
                Thread.sleep(500L);
                if (Panel.active != null) {
                    synchronized (KeepAlive.class) {
                        resuming = false;
                    }
                    return;
                } else {
                    if (i >= 6 && Shizuku.connect(context) && Shizuku.granted()) {
                        break;
                    }
                }
            } catch (InterruptedException e) {
                synchronized (KeepAlive.class) {
                    resuming = false;
                    return;
                }
            } catch (Throwable th) {
                synchronized (KeepAlive.class) {
                    resuming = false;
                    throw th;
                }
            }
        }
        long currentTimeMillis = System.currentTimeMillis();
        if (Shizuku.granted() && Math.abs(currentTimeMillis - prefs(context).getLong("resumedAt", 0L)) >= RETRY_MS && prefs(context).getBoolean(WANTED, false)) {
            prefs(context).edit().putLong("resumedAt", currentTimeMillis).commit();
            Shizuku.Result helper = Shizuku.helper(context, "am", "start", "--display", "0", "-f", "0x10010000", "-n", context.getPackageName() + "/" + Panel.class.getName(), "--ez", "quiet", "true");
            Log.i(TAG, "resume " + helper.code + " " + helper.out);
            synchronized (KeepAlive.class) {
                resuming = false;
            }
            return;
        }
        synchronized (KeepAlive.class) {
            resuming = false;
        }
    }

    @Override // android.app.Service
    public void onDestroy() {
        Log.i(TAG, "service ended");
        super.onDestroy();
    }

    @Override // android.app.Service
    public void onTaskRemoved(Intent intent) {
        Log.i(TAG, "task removed from the recents");
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        Log.i(TAG, "service " + (intent == null ? "restarted by the system" : intent.getAction() == null ? "start" : intent.getAction()));
        ((NotificationManager) getSystemService(NotificationManager.class)).createNotificationChannel(new NotificationChannel("cast", "背屏投屏", 1));
        try {
            startForeground(1, new Notification.Builder(this, "cast").setSmallIcon(getResources().getIdentifier("ic_trunk", "drawable", getPackageName())).setContentTitle("Veil 正在投屏").setContentIntent(PendingIntent.getActivity(this, 0, new Intent(this, (Class<?>) Panel.class), 67108864)).setOngoing(true).addAction(new Notification.Action.Builder((Icon) null, "停止投屏", PendingIntent.getService(this, 1, new Intent(this, (Class<?>) KeepAlive.class).setAction(STOP), 67108864)).build()).build(), 1073741824);
        } catch (RuntimeException e) {
            Log.w(TAG, "foreground", e);
        }
        Panel panel = Panel.active;
        if (intent != null && STOP.equals(intent.getAction())) {
            if (panel == null) {
                wanted(this, false);
                stopSelf();
                return 2;
            }
            panel.userStop();
            return 2;
        }
        if (panel == null) {
            resume(this);
        }
        return 1;
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }
}
