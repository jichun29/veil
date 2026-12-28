package com.veil.rear;

import android.app.Activity;
import android.app.Dialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.StringReader;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicReference;

public class LogExport {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile boolean working = false;

    public static void ask(final Panel p) {
        if (p == null || p.isFinishing()) return;
        final String group = VeilConfig.qqGroup(p);
        String groupLine = group.length() > 0
                ? "\n\n当前 QQ 群号：" + group + "（导出后把日志文件发进群给管理员即可）"
                : "\n\nQQ 群号即将公布；现在可以把日志文件发给维护者，或先复制文本备用。";
        String msg = "会生成本地诊断日志文件，包含 Veil 运行日志、近期系统日志、手机型号与系统版本、APP 版本与当前预设。手机号、车架号、令牌等会自动隐去。"
                + "\n\n日志只保存在本机，由你主动发送给管理员，不再上传到任何服务器。" + groupLine;

        VeilUI.dialog(p, "上报日志", msg,
                "生成并分享日志文件", new Runnable() {
                    @Override public void run() { startExport(p, true); }
                },
                "仅复制日志文本", new Runnable() {
                    @Override public void run() { startExport(p, false); }
                },
                "取消", null);
    }

    private static void startExport(final Panel p, final boolean shareFile) {
        if (working) {
            VeilUI.toast(p, "正在生成日志，请稍候");
            return;
        }
        working = true;
        final Dialog progress = new Dialog(p);
        progress.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout box = new LinearLayout(p);
        box.setPadding(VeilUI.dp(p, 24), VeilUI.dp(p, 22), VeilUI.dp(p, 24), VeilUI.dp(p, 22));
        box.setBackground(VeilUI.bg(p, 0xFF1C1D22, 20f, 0x33FFFFFF));
        TextView t = new TextView(p);
        t.setText("正在生成日志，请稍候…");
        t.setTextSize(15f);
        t.setTextColor(Color.WHITE);
        box.addView(t);
        progress.setContentView(box);
        if (progress.getWindow() != null) {
            progress.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        }
        progress.setCancelable(false);
        try { progress.show(); } catch (Exception ignored) {}

        Thread worker = new Thread(new Runnable() {
            @Override public void run() {
                try {
                    final String content = buildReport(p);
                    if (!shareFile) {
                        MAIN.post(new Runnable() {
                            @Override public void run() {
                                try { progress.dismiss(); } catch (Exception ignored) {}
                                working = false;
                                String trimmed = content.length() > 120000 ? content.substring(content.length() - 120000) : content;
                                VeilUI.copy(p, trimmed, "日志文本已复制，可直接粘贴发给管理员");
                            }
                        });
                        return;
                    }
                    String ts = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date());
                    String name = "veil-log-" + ts + ".txt";
                    File dir = VeilLogProvider.dir(p);
                    if (!dir.exists()) dir.mkdirs();
                    final File file = new File(dir, name);
                    FileOutputStream fos = new FileOutputStream(file);
                    fos.write(content.getBytes("UTF-8"));
                    fos.close();

                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            try { progress.dismiss(); } catch (Exception ignored) {}
                            working = false;
                            shareFile(p, file);
                        }
                    });
                } catch (final Exception e) {
                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            try { progress.dismiss(); } catch (Exception ignored) {}
                            working = false;
                            VeilUI.toast(p, "生成日志失败：" + e.getMessage());
                        }
                    });
                }
            }
        }, "veil-log-export");
        worker.setDaemon(true);
        worker.start();
    }

    private static void shareFile(Activity a, File file) {
        Uri uri = Uri.parse("content://com.veil.app.logfiles/" + file.getName());
        try {
            Intent send = new Intent(Intent.ACTION_SEND);
            send.setType("text/plain");
            send.putExtra(Intent.EXTRA_STREAM, uri);
            send.putExtra(Intent.EXTRA_SUBJECT, "Veil 诊断日志 " + file.getName());
            send.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            Intent chooser = Intent.createChooser(send, "发送日志给群管理员或维护者");
            chooser.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_ACTIVITY_NEW_TASK);
            a.startActivity(chooser);
            VeilUI.toast(a, "日志已生成，请发给群管理员（群号在「我的 → QQ 交流群」查看）");
        } catch (Exception e) {
            try {
                ClipboardManager cm = (ClipboardManager) a.getSystemService(Context.CLIPBOARD_SERVICE);
                if (cm != null) cm.setPrimaryClip(ClipData.newPlainText("日志路径", file.getAbsolutePath()));
            } catch (Exception ignored) {}
            VeilUI.toast(a, "已保存日志文件：" + file.getAbsolutePath());
        }
    }

    private static String buildReport(Panel p) {
        StringBuilder sb = new StringBuilder();
        sb.append("Veil 诊断日志\n");
        sb.append("时间: ").append(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.getDefault()).format(new Date())).append('\n');
        try {
            PackageInfo pi = p.getPackageManager().getPackageInfo(p.getPackageName(), 0);
            sb.append("版本: ").append(pi.versionName).append(" (").append(pi.getLongVersionCode()).append(")\n");
        } catch (Exception ignored) {}
        sb.append("设备: ").append(Build.MANUFACTURER).append(' ').append(Build.MODEL)
                .append(" / Android ").append(Build.VERSION.RELEASE).append(" (API ").append(Build.VERSION.SDK_INT).append(")\n");
        try {
            PresetStore.Preset pr = p.activePreset();
            if (pr != null) sb.append("当前预设: ").append(pr.name).append(" (").append(pr.id).append(")\n");
        } catch (Exception ignored) {}
        sb.append("页面: ").append(p.pageName).append('\n');

        String appLog = "";
        try { appLog = Log.read(400000); } catch (Throwable ignored) {}
        sb.append("\n===== Veil 运行日志 =====\n").append(appLog == null ? "" : appLog).append('\n');

        String sysLog = readLogcat();
        sb.append("\n===== 近期系统日志 =====\n").append(sysLog).append('\n');

        String text = sb.toString();
        try { text = Redact.clean(text); } catch (Throwable ignored) {}
        return extraRedact(text);
    }

    private static String extraRedact(String s) {
        s = s.replaceAll("(?i)Bearer\\s+[A-Za-z0-9._\\-]{8,}", "Bearer ***");
        s = s.replaceAll("(?i)(token|password|passwd|secret|authorization)([\\s:=\"]+)([^\\s,;\"]{4,})", "$1$2***");
        s = s.replaceAll("(?<!\\d)1[3-9]\\d{9}(?!\\d)", "1**********");
        return s;
    }

    private static String readLogcat() {
        final AtomicReference<byte[]> buf = new AtomicReference<byte[]>(new byte[0]);
        final Process[] procRef = new Process[1];
        Thread reader = new Thread(new Runnable() {
            @Override public void run() {
                try {
                    Process proc = Runtime.getRuntime().exec(new String[]{"logcat", "-d", "-v", "threadtime", "-t", "1500"});
                    procRef[0] = proc;
                    ByteArrayOutputStream out = new ByteArrayOutputStream();
                    java.io.InputStream in = proc.getInputStream();
                    byte[] b = new byte[8192];
                    int n;
                    while ((n = in.read(b)) != -1) {
                        out.write(b, 0, n);
                        if (out.size() > 900000) break;
                    }
                    buf.set(out.toByteArray());
                    try { proc.getErrorStream().close(); } catch (Exception ignored) {}
                } catch (Exception ignored) {}
            }
        }, "veil-logcat-read");
        reader.setDaemon(true);
        reader.start();
        try { reader.join(7000); } catch (InterruptedException ignored) {}
        Process proc = procRef[0];
        if (reader.isAlive() && proc != null) {
            try { proc.destroyForcibly(); } catch (Exception ignored) {}
        }
        byte[] raw = buf.get();
        try {
            return new String(raw, "UTF-8");
        } catch (Exception e) {
            return "";
        }
    }
}
