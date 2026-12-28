package com.veil.rear;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.app.Dialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.os.PowerManager;
import android.os.SystemClock;
import android.provider.Settings;
import android.text.InputFilter;
import android.util.Base64;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.TreeMap;
import java.util.concurrent.Callable;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class LogReport {
    private static final String API = "https://git.jichun29.cc.cd/api/v1/repos/jichun29/veil-logs/contents/logs";
    private static final int LOG = 800000;
    private static final int LOGCAT = 350000;
    private static final int SYSTEM = 150000;

    private static String upload(String str, JSONObject jSONObject) throws Exception {
        String encodeToString = Base64.encodeToString(new JSONObject().put("code", str != null ? str.trim() : "").put("payload", jSONObject).toString().getBytes(StandardCharsets.UTF_8), 2);
        String str2 = "logs/" + new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date()) + "-" + Long.toHexString(System.nanoTime()) + ".json";
        byte[] bytes = new JSONObject().put("content", encodeToString).put("message", "log " + str2).toString().getBytes(StandardCharsets.UTF_8);
        Log.i("VeilReport", "sending " + (bytes.length / 1024) + " KB");
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(RepoConfig.API + "/repos/" + RepoConfig.OWNER + "/" + RepoConfig.REPO + "/contents/" + str2).openConnection();
        httpURLConnection.setInstanceFollowRedirects(false);
        httpURLConnection.setConnectTimeout(10000);
        httpURLConnection.setReadTimeout(60000);
        httpURLConnection.setDoOutput(true);
        httpURLConnection.setRequestMethod("PUT");
        httpURLConnection.setRequestProperty("Content-Type", "application/json; charset=utf-8");
        httpURLConnection.setRequestProperty("Accept", "application/json");
        httpURLConnection.setRequestProperty("Authorization", "token " + RepoConfig.TOKEN);
        httpURLConnection.setFixedLengthStreamingMode(bytes.length);
        OutputStream outputStream = httpURLConnection.getOutputStream();
        outputStream.write(bytes);
        outputStream.close();
        int responseCode = httpURLConnection.getResponseCode();
        if (responseCode == 201) {
            Told told = new Told("上报失败，日志仓库返回 " + responseCode);
            httpURLConnection.disconnect();
            throw told;
        }
        InputStream inputStream = httpURLConnection.getInputStream();
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[4096];
        while (true) {
            int read = inputStream.read(bArr);
            if (read == -1) {
                inputStream.close();
                String substring = new JSONObject(new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8)).getJSONObject("commit").getString("sha").substring(0, 8);
                httpURLConnection.disconnect();
                return substring;
            }
            byteArrayOutputStream.write(bArr, 0, read);
        }
    }

    private LogReport() {
    }

    static void ask(final Panel panel) {
        final Ui ui = new Ui(panel);
        LinearLayout col = ui.col();
        final Dialog sheet = panel.sheet(col, "上报日志");
        ui.add(col, ui.sub("会发送 Veil 的运行日志、手机型号和系统版本、Veil 的设置，以及投屏相关的系统日志，用来排查问题。车架号、手机号、车牌和登录信息会先隐去。\n\n上报后会得到一个日志码，凭它可以在仓库 logs/ 目录里找到这次记录。"), 6);
        final EditText area = ui.area("遇到了什么问题（可不填）", "", 2);
        area.setTextSize(16.0f);
        area.setFilters(new InputFilter[]{new InputFilter.LengthFilter(200)});
        ui.add(col, area, 12);
        Objects.requireNonNull(sheet);
        TextView button = ui.button("取消", 0, null, new LogReport$$ExternalSyntheticLambda1(sheet));
        final TextView button2 = ui.button("上报", 1, null, null);
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.LogReport$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LogReport.lambda$ask$2(Ui.this, button2, area, panel, sheet, view);
            }
        });
        panel.sheetRow(col, button, button2);
        sheet.show();
    }

    static /* synthetic */ void lambda$ask$2(final Ui ui, final TextView textView, final EditText editText, final Panel panel, final Dialog dialog, View view) {
        ui.enable(textView, false);
        ui.enable(editText, false);
        textView.setText("正在上报…");
        final String trim = editText.getText().toString().trim();
        final Context applicationContext = panel.getApplicationContext();
        final JSONObject state = state(panel);
        final String castPackage = panel.castPackage();
        new Thread(new Runnable() { // from class: com.veil.rear.LogReport$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                LogReport.lambda$ask$1(trim, applicationContext, castPackage, state, panel, dialog, ui, textView, editText);
            }
        }, "log-report").start();
    }

    static /* synthetic */ void lambda$ask$1(String str, Context context, String str2, JSONObject jSONObject, final Panel panel, final Dialog dialog, final Ui ui, final TextView textView, final EditText editText) {
        final String message;
        final String str3;
        String upload;
        String str4 = null;
        try {
            Log.i("VeilReport", "asked for: " + str);
            upload = upload(License.saved(context), collect(context, str, str2, jSONObject));
        } catch (Exception e) {
            e = e;
        }
        try {
            Log.i("VeilReport", "sent as " + upload);
            message = null;
            str3 = upload;
        } catch (Exception e2) {
            e = e2;
            str4 = upload;
            Log.w("VeilReport", "not sent", e);
            message = e instanceof Told ? e.getMessage() : "连不上服务器，请检查网络后重试";
            str3 = str4;
            panel.handler.post(new Runnable() { // from class: com.veil.rear.LogReport$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    LogReport.lambda$ask$0(Panel.this, str3, dialog, ui, message, textView, editText);
                }
            });
        }
        panel.handler.post(new Runnable() { // from class: com.veil.rear.LogReport$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                LogReport.lambda$ask$0(Panel.this, str3, dialog, ui, message, textView, editText);
            }
        });
    }

    static /* synthetic */ void lambda$ask$0(Panel panel, String str, Dialog dialog, Ui ui, String str2, TextView textView, EditText editText) {
        if (panel.isDestroyed() || panel.isFinishing()) {
            return;
        }
        if (str != null) {
            dialog.dismiss();
            show(panel, ui, str);
        } else {
            Toast.makeText(panel, str2, 1).show();
            textView.setText("重试");
            ui.enable(textView, true);
            ui.enable(editText, true);
        }
    }

    private static void show(final Panel panel, Ui ui, final String str) {
        LinearLayout col = ui.col();
        Dialog sheet = panel.sheet(col, "上报成功");
        TextView bold = ui.bold(str, 44.0f, -1184279);
        bold.setLetterSpacing(0.15f);
        bold.setGravity(17);
        bold.setTextIsSelectable(true);
        ui.add(col, bold, 14);
        ui.add(col, ui.sub("这是提交记录，可在仓库 logs/ 目录查看。"), 10);
        TextView button = ui.button("复制日志码", 0, null, new Runnable() { // from class: com.veil.rear.LogReport$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                LogReport.lambda$show$3(Panel.this, str);
            }
        });
        Objects.requireNonNull(sheet);
        panel.sheetRow(col, button, ui.button("完成", 1, null, new LogReport$$ExternalSyntheticLambda1(sheet)));
        sheet.show();
    }

    static /* synthetic */ void lambda$show$3(Panel panel, String str) {
        ((ClipboardManager) panel.getSystemService(ClipboardManager.class)).setPrimaryClip(ClipData.newPlainText("Veil 日志码", str));
        Toast.makeText(panel, "已复制 " + str, 0).show();
    }

    private static JSONObject state(Panel panel) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("cast", panel.stateLine()).put("inputBlocked", panel.inputBlocked).put("card", panel.boundCarWidgetId()).put("unlocked", License.unlocked).put("trial", Trial.open(panel)).put("licence", License.problem).put("guard", Shizuku.keepAliveRunning());
        } catch (RuntimeException | JSONException e) {
            Log.w("VeilReport", "state", e);
        }
        return jSONObject;
    }

    private static JSONObject collect(Context context, String str, String str2, JSONObject jSONObject) throws Exception {
        JSONObject put = new JSONObject().put("note", Redact.clean(str)).put("reportedAt", System.currentTimeMillis());
        PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
        put.put("app", new JSONObject().put("package", context.getPackageName()).put("version", packageInfo.versionName).put("versionCode", packageInfo.versionCode).put("target", str2).put("targetVersion", version(context, str2)).put("installed", time(packageInfo.firstInstallTime)).put("updated", time(packageInfo.lastUpdateTime)));
        put.put("device", new JSONObject().put("model", Build.MODEL).put("brand", Build.BRAND).put("device", Build.DEVICE).put("display", Build.DISPLAY).put("sdk", Build.VERSION.SDK_INT));
        boolean granted = Shizuku.granted();
        put.put("state", jSONObject.put("shizuku", !Shizuku.installed(context) ? "没有安装" : !Shizuku.alive() ? "没有运行" : granted ? "已授权" : "没有授权").put("shizukuVersion", version(context, "moe.shizuku.privileged.api")).put("overlay", Settings.canDrawOverlays(context)).put("battery", ((PowerManager) context.getSystemService(PowerManager.class)).isIgnoringBatteryOptimizations(context.getPackageName())));
        put.put("settings", settings(context));
        put.put("exits", exits(context));
        put.put("log", Redact.clean(Log.read(LOG)));
        if (granted) {
            put.put("system", Redact.clean(shell(system(context.getPackageName(), str2), SYSTEM)));
            put.put("logcat", Redact.clean(shell(logcat(context.getPackageName(), str2), LOGCAT)));
        }
        return put;
    }

    private static String version(Context context, String str) {
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(str, 0);
            return packageInfo.versionName + " (" + packageInfo.versionCode + ")";
        } catch (Exception e) {
            return "";
        }
    }

    private static String time(long j) {
        return new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US).format(new Date(j));
    }

    private static JSONObject settings(Context context) throws Exception {
        SharedPreferences sharedPreferences = context.getSharedPreferences("published", 0);
        JSONObject jSONObject = new JSONObject();
        for (Map.Entry entry : new TreeMap(sharedPreferences.getAll()).entrySet()) {
            String str = (String) entry.getKey();
            String valueOf = String.valueOf(entry.getValue());
            if (str.startsWith("pin")) {
                if (str.equals("pinHash")) {
                    jSONObject.put("pin", "on");
                }
            } else {
                jSONObject.put(str, valueOf.length() > 400 ? "… " + valueOf.length() + " 字" : Redact.clean(valueOf));
            }
        }
        return jSONObject;
    }

    private static JSONArray exits(Context context) {
        JSONArray jSONArray = new JSONArray();
        try {
            for (ApplicationExitInfo applicationExitInfo : ((ActivityManager) context.getSystemService(ActivityManager.class)).getHistoricalProcessExitReasons(null, 0, 12)) {
                jSONArray.put(time(applicationExitInfo.getTimestamp()) + " " + applicationExitInfo.getProcessName() + " reason " + applicationExitInfo.getReason() + " status " + applicationExitInfo.getStatus() + " importance " + applicationExitInfo.getImportance() + " " + Redact.clean(applicationExitInfo.getDescription()));
            }
        } catch (RuntimeException e) {
            jSONArray.put(e.toString());
        }
        return jSONArray;
    }

    private static String system(String str, String str2) {
        String str3 = "'" + (str + "|" + str2).replace(".", "[.]") + "'";
        return "t(){ echo; echo \"== $*\"; }; t properties; for p in persist.security.adbinput ro.mi.os.version.name ro.mi.os.version.incremental ro.build.version.release ro.product.model; do echo \"$p=$(getprop $p)\"; done; t power; dumpsys battery | grep -E 'level|temperature|powered'; dumpsys power | grep -E 'mWakefulness=|mIsPowerSaveMode|mBatterySaver'; echo low_power=$(settings get global low_power); for a in " + str + " " + str2 + "; do t app $a; echo pid $(pidof $a); echo bucket $(am get-standby-bucket $a); dumpsys deviceidle whitelist | grep -F \",$a,\"; cmd appops get $a | cut -c1-160 | grep -vE 'ACCESS|CAMERA|AUDIO|READ_|WRITE_' | head -40; done; t displays; dumpsys display | grep -E '^  Display [0-9]|mBaseDisplayInfo|mCurrentLayerStack' | cut -c1-420 | head -40; t layers; dumpsys SurfaceFlinger --list | grep -E 'Task=[0-9]+#|Display [0-9]+ name|TaskDisplayArea|Transition|WindowedMag|Leaf:|AppZoom|OneHanded|like' | cut -c1-160 | head -90; t activities; dumpsys activity activities | grep -E '^Display #|topResumed|ResumedActivity|'" + str3 + " | cut -c1-260 | head -120; t services; dumpsys activity services " + str + " | grep -E 'ServiceRecord|isForeground|startRequested|restart' | cut -c1-200 | head -30; t widgets; dumpsys appwidget | grep -E " + str3 + " | cut -c1-260 | head -60; t processes; ps -A -o PID,PPID,USER,STAT,ETIME,NAME | grep -E " + str3 + "'|app_process|shizuku' | head -40";
    }

    private static String logcat(String str, String str2) {
        return "logcat -d -v threadtime -b main,system,crash | grep -E ' (Veil|Lynk|Lynx|PresetStore|SideBackground|UnlockPreviews|LoopVideo|AndroidRuntime)[A-Za-z]* *:|" + str.replace(".", "[.]") + "|rear display|SubScreen|(ActivityTaskManager|ActivityManager|AppWidgetService[A-Za-z]*|WindowManager|ProcessManager[A-Za-z]*|AutoStart[A-Za-z]*|PowerKeeper[A-Za-z.]*|GreezeManager[A-Za-z]*) *:.*" + str2.replace(".", "[.]") + "' | grep -vE ' [VDI] AndroidRuntime' | cut -c1-600 | tail -n 4000";
    }

    private static String shell(final String str, int i) {
        FutureTask futureTask = new FutureTask(new Callable() { // from class: com.veil.rear.LogReport$$ExternalSyntheticLambda0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                String output;
                output = Shizuku.output("sh", "-c", str);
                return output;
            }
        });
        Thread thread = new Thread(futureTask, "log-shell");
        thread.setDaemon(true);
        thread.start();
        try {
            long elapsedRealtime = SystemClock.elapsedRealtime();
            String str2 = (String) futureTask.get(15L, TimeUnit.SECONDS);
            Log.i("VeilReport", (str2.length() / 1024) + " KB from the shell in " + (SystemClock.elapsedRealtime() - elapsedRealtime) + " ms");
            return str2.length() > i ? str2.substring(str2.length() - i) : str2;
        } catch (Exception e) {
            return "没有读到：" + String.valueOf(e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Told extends IOException {
        Told(String str) {
            super(str);
        }
    }
}
