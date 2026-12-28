package com.veil.rear;

import android.app.Activity;
import android.app.Dialog;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.TextView;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.concurrent.ExecutorService;

public class VeilUpdate {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile boolean fetching = false;
    private static volatile long lastAutoStartMs = 0L;
    private static Dialog showingDialog = null;

    public static void check(final Activity activity, Ui ui, ExecutorService executor, final Runnable callback) {
        start(activity, false, executor);
    }

    public static void checkManual(final Activity activity) {
        start(activity, true, null);
    }

    private static void start(final Activity activity, final boolean manual, ExecutorService executor) {
        if (activity == null) return;
        long now = System.currentTimeMillis();
        if (!manual) {
            if (activity instanceof Panel) {
                try {
                    android.content.SharedPreferences sp = ((Panel) activity).prefs;
                    if (sp != null && !sp.getBoolean("setupDone", false)) return;
                } catch (Exception ignored) {}
            }
            if (now - lastAutoStartMs < 3 * 60 * 1000L) return;
            lastAutoStartMs = now;
        } else if (fetching) {
            VeilUI.toast(activity, "正在检查更新，请稍候");
            return;
        }
        if (fetching) return;
        fetching = true;

        Runnable task = new Runnable() {
            @Override public void run() {
                try {
                    final JSONObject json = fetch();
                    final String qq = json.optString("qq_group", null);
                    if (qq != null) {
                        VeilConfig.saveQqGroup(activity, qq);
                    }

                    PackageManager pm = activity.getPackageManager();
                    PackageInfo pi = pm.getPackageInfo(activity.getPackageName(), 0);
                    final long localCode = pi.getLongVersionCode();
                    final String localName = pi.versionName == null ? "" : pi.versionName;

                    final long remoteCode = json.optLong("versionCode", 0);
                    final String remoteName = json.optString("versionName", String.valueOf(remoteCode));
                    String url = json.optString("download_url", "");
                    final String downloadUrl = url.trim().length() == 0 ? VeilConfig.DOWNLOAD_URL : url.trim();
                    String notes = json.optString("release_notes", "");
                    if (notes.trim().length() == 0) notes = json.optString("notes", "");
                    final String relNotes = notes == null || notes.trim().length() == 0
                            ? "优化界面与使用体验，建议更新到最新版本。" : notes.trim();

                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            fetching = false;
                            refreshGroupCard(activity);
                            if (activity.isFinishing() || activity.isDestroyed()) return;
                            if (remoteCode > localCode) {
                                if (showingDialog != null && showingDialog.isShowing()) return;
                                String msg = relNotes + "\n\n新版本：v" + remoteName + "（当前 v" + localName + "）"
                                        + "\n点击「立即更新」前往夸克网盘下载安装包，下载后覆盖安装即可。";
                                showingDialog = VeilUI.dialog(activity,
                                        "发现新版本 v" + remoteName, msg,
                                        "立即更新", new Runnable() {
                                            @Override public void run() { openDownload(activity, downloadUrl); }
                                        },
                                        null, null,
                                        "以后再说", null);
                            } else if (manual) {
                                VeilUI.toast(activity, "当前已是最新版本（v" + localName + "）");
                            }
                        }
                    });
                } catch (Exception e) {
                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            fetching = false;
                            if (manual && !activity.isFinishing() && !activity.isDestroyed()) {
                                VeilUI.toast(activity, "检查更新失败，请检查网络后重试");
                            }
                        }
                    });
                }
            }
        };

        if (executor != null) {
            try { executor.execute(task); return; } catch (Exception ignored) {}
        }
        Thread t = new Thread(task, "veil-update-check");
        t.setDaemon(true);
        t.start();
    }

    private static void refreshGroupCard(Activity a) {
        try {
            if (a instanceof Panel) {
                View v = ((Panel) a).homeBody.findViewWithTag("veil_group_sub");
                if (v instanceof TextView) ((TextView) v).setText(VeilSupport.groupSubtitle(a));
            }
        } catch (Exception ignored) {}
    }

    private static void openDownload(Activity a, String url) {
        VeilUI.openUrl(a, url);
    }

    private static JSONObject fetch() throws Exception {
        String urlStr = VeilConfig.VERSION_URL + "?t=" + System.currentTimeMillis();
        HttpURLConnection conn = (HttpURLConnection) new URL(urlStr).openConnection();
        try {
            conn.setConnectTimeout(6000);
            conn.setReadTimeout(6000);
            conn.setUseCaches(false);
            conn.setRequestProperty("Cache-Control", "no-cache");
            conn.setRequestProperty("Accept", "application/json");
            int code = conn.getResponseCode();
            if (code != 200) throw new Exception("HTTP " + code);
            InputStream in = conn.getInputStream();
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[2048];
            int n;
            int total = 0;
            while ((n = in.read(buf)) != -1) {
                out.write(buf, 0, n);
                total += n;
                if (total > 65536) break;
            }
            in.close();
            return new JSONObject(new String(out.toByteArray(), "UTF-8"));
        } finally {
            conn.disconnect();
        }
    }
}
