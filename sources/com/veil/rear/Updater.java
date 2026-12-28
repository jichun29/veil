package com.veil.rear;

import android.app.Activity;
import android.app.Dialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.concurrent.ExecutorService;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class Updater {
    private static final String BASE = "";
    private static final String ENDPOINT = "";

    static void check(Activity activity, Ui ui, ExecutorService executorService, Runnable runnable) {
    }

    private Updater() {
    }

    static void check(Activity activity, Ui ui, ExecutorService executorService) {
        check(activity, ui, executorService, new Runnable() { // from class: com.veil.rear.Updater$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                Updater.lambda$check$0();
            }
        });
    }

    static /* synthetic */ void lambda$check$0() {
    }

    static /* synthetic */ void lambda$check$2(int i, final Activity activity, final Runnable runnable, final Ui ui, final String str) {
        JSONObject fetch = fetch(i);
        if (fetch == null) {
            return;
        }
        final boolean optBoolean = fetch.optBoolean("required", false);
        boolean optBoolean2 = fetch.optBoolean("update_available", false);
        if (optBoolean || optBoolean2) {
            final String optString = fetch.optString("latest_name", "");
            final String optString2 = fetch.optString("release_notes", "");
            final String optString3 = fetch.optString("title", "");
            final String optString4 = fetch.optString("download_url", "");
            activity.runOnUiThread(new Runnable() { // from class: com.veil.rear.Updater$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    Updater.lambda$check$1(activity, optBoolean, runnable, ui, str, optString, optString3, optString2, optString4);
                }
            });
        }
    }

    static /* synthetic */ void lambda$check$1(Activity activity, boolean z, Runnable runnable, Ui ui, String str, String str2, String str3, String str4, String str5) {
        if (activity.isDestroyed() || activity.isFinishing()) {
            return;
        }
        if (z) {
            runnable.run();
        }
        show(activity, ui, z, str, str2, str3, str4, str5);
    }

    private static JSONObject fetch(int i) {
        Throwable th;
        HttpURLConnection httpURLConnection;
        try {
            httpURLConnection = (HttpURLConnection) new URL("" + i).openConnection();
            try {
                httpURLConnection.setConnectTimeout(6000);
                httpURLConnection.setReadTimeout(8000);
                httpURLConnection.setUseCaches(false);
                if (httpURLConnection.getResponseCode() != 200) {
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return null;
                }
                InputStream inputStream = httpURLConnection.getInputStream();
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[4096];
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read <= 0) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                }
                inputStream.close();
                JSONObject jSONObject = new JSONObject(byteArrayOutputStream.toString("UTF-8"));
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return jSONObject;
            } catch (Exception e) {
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return null;
            } catch (Throwable th2) {
                th = th2;
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                throw th;
            }
        } catch (Exception e2) {
            httpURLConnection = null;
        } catch (Throwable th3) {
            th = th3;
            httpURLConnection = null;
        }
    }

    private static int versionCode(Activity activity) {
        try {
            return (int) activity.getPackageManager().getPackageInfo(activity.getPackageName(), 0).getLongVersionCode();
        } catch (Exception e) {
            return 0;
        }
    }

    private static String versionName(Activity activity) {
        try {
            return activity.getPackageManager().getPackageInfo(activity.getPackageName(), 0).versionName;
        } catch (Exception e) {
            return "";
        }
    }

    private static void show(final Activity activity, final Ui ui, final boolean z, String str, String str2, String str3, String str4, final String str5) {
        String str6;
        int i = (str5 == null || str5.trim().isEmpty()) ? 0 : 1;
        final Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(1);
        LinearLayout col = ui.col();
        col.setPadding(ui.dp(26.0f), ui.dp(24.0f), ui.dp(26.0f), ui.dp(20.0f));
        col.setBackground(ui.round(-15921906, -14277079, 6.0f));
        LinearLayout row = ui.row();
        row.addView(new Crystal(activity, ui.dp(9.0f)));
        ui.addH(row, ui.mono(z ? "FORCE UPDATE" : "UPDATE", 11.0f, -2084821), 10);
        col.addView(row);
        if (str3 == null || str3.trim().isEmpty()) {
            str6 = z ? "需要更新后继续" : "有新版本";
        } else {
            str6 = str3.trim();
        }
        ui.add(col, ui.bold(str6, 22.0f, -1184279), 14);
        LinearLayout row2 = ui.row();
        row2.addView(ui.mono("v" + (str.isEmpty() ? "?" : str), 14.0f, -10987427));
        ui.addH(row2, ui.mono("→", 14.0f, -7500398), 10);
        ui.addH(row2, ui.mono("v" + (str2.isEmpty() ? "?" : str2), 15.0f, -1184279), 10);
        ui.add(col, row2, 8);
        if (str4 == null || str4.trim().isEmpty()) {
            ui.add(col, ui.text(z ? "当前版本已停止服务，请更新后继续使用。" : "建议更新到最新版本。", 15.0f, -7500398), 16);
        } else {
            TextView text = ui.text(str4.trim(), 15.0f, -7500398);
            text.setLineSpacing(0.0f, 1.35f);
            final ScrollView scrollView = new ScrollView(activity);
            scrollView.setOverScrollMode(2);
            scrollView.setVerticalScrollBarEnabled(false);
            scrollView.addView(text);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = ui.dp(16.0f);
            layoutParams.bottomMargin = ui.dp(4.0f);
            col.addView(scrollView, layoutParams);
            scrollView.getLayoutParams().height = -2;
            scrollView.post(new Runnable() { // from class: com.veil.rear.Updater$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    Updater.lambda$show$3(Ui.this, scrollView);
                }
            });
        }
        LinearLayout row3 = ui.row();
        row3.setGravity(8388629);
        row3.addView(ui.button(z ? "退出" : "以后", i ^ 1, new Runnable() { // from class: com.veil.rear.Updater$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                Updater.lambda$show$4(z, dialog, activity);
            }
        }));
        if (i != 0) {
            ui.addH(row3, ui.button(z ? "立即更新" : "更新", 1, new Runnable() { // from class: com.veil.rear.Updater$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    Updater.lambda$show$5(activity, str5, z, dialog);
                }
            }), 12);
        }
        ui.add(col, row3, 22);
        dialog.setContentView(col);
        dialog.setCancelable(!z);
        dialog.setCanceledOnTouchOutside(!z);
        if (z) {
            dialog.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.veil.rear.Updater$$ExternalSyntheticLambda3
                @Override // android.content.DialogInterface.OnKeyListener
                public final boolean onKey(DialogInterface dialogInterface, int i2, KeyEvent keyEvent) {
                    return Updater.lambda$show$6(activity, dialogInterface, i2, keyEvent);
                }
            });
        }
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setLayout(Math.min(activity.getResources().getDisplayMetrics().widthPixels - ui.dp(48.0f), ui.dp(400.0f)), -2);
            window.setDimAmount(z ? 0.82f : 0.68f);
            window.addFlags(2);
        }
        dialog.show();
    }

    static /* synthetic */ void lambda$show$3(Ui ui, ScrollView scrollView) {
        int dp = ui.dp(220.0f);
        if (scrollView.getHeight() > dp) {
            scrollView.getLayoutParams().height = dp;
            scrollView.requestLayout();
        }
    }

    static /* synthetic */ void lambda$show$4(boolean z, Dialog dialog, Activity activity) {
        if (!z) {
            dialog.dismiss();
        } else {
            dialog.dismiss();
            activity.finishAffinity();
        }
    }

    static /* synthetic */ void lambda$show$5(Activity activity, String str, boolean z, Dialog dialog) {
        open(activity, str);
        if (!z) {
            dialog.dismiss();
        }
    }

    static /* synthetic */ boolean lambda$show$6(Activity activity, DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
        if (i != 4) {
            return false;
        }
        dialogInterface.dismiss();
        activity.finishAffinity();
        return true;
    }

    private static void open(Activity activity, String str) {
        try {
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(str));
            intent.addFlags(268435456);
            activity.startActivity(intent);
        } catch (Exception e) {
        }
    }

    private static final class Crystal extends View {
        private final Paint paint;
        private final int s;

        Crystal(Activity activity, int i) {
            super(activity);
            this.paint = new Paint(1);
            this.s = i;
            setLayoutParams(new LinearLayout.LayoutParams(i, i));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Dots.crystal(canvas, 0.0f, 0.0f, this.s, -2084821, this.paint);
        }
    }
}
