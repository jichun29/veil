package com.veil.rear;

import android.content.Context;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.function.Consumer;
import moe.shizuku.api.BinderContainer;
import moe.shizuku.server.IRemoteProcess;
import moe.shizuku.server.IShizukuApplication;
import moe.shizuku.server.IShizukuService;

/* loaded from: classes.dex */
final class Shizuku {
    static final String MANAGER_PKG = "moe.shizuku.privileged.api";
    private static final int REQUEST_CODE = 7101;
    private static volatile IBinder binder;
    private static volatile boolean granted;
    private static volatile IRemoteProcess keepAlive;
    private static volatile OutputStream keepAliveIn;
    private static IRemoteProcess lines;
    private static volatile Listener listener;
    private static volatile IShizukuService service;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final IShizukuApplication.Stub CALLBACK = new IShizukuApplication.Stub() { // from class: com.veil.rear.Shizuku.1
        @Override // moe.shizuku.server.IShizukuApplication
        public void bindApplication(Bundle bundle) {
            if (bundle != null) {
                Shizuku.granted = bundle.getBoolean("shizuku:attach-reply-permission-granted", Shizuku.granted);
            }
            Shizuku.changed();
        }

        @Override // moe.shizuku.server.IShizukuApplication
        public void dispatchRequestPermissionResult(int i, Bundle bundle) {
            if (i == Shizuku.REQUEST_CODE && bundle != null) {
                Shizuku.granted = bundle.getBoolean("shizuku:request-permission-reply-allowed", false);
                Shizuku.changed();
            }
        }

        @Override // moe.shizuku.server.IShizukuApplication
        public void showPermissionConfirmation(int i, int i2, String str, int i3) {
        }
    };
    private static final Object LINES = new Object();

    interface Listener {
        void onShizukuChanged();
    }

    private Shizuku() {
    }

    static OutputStream touchPipe(Context context, int i) throws Exception {
        return new ParcelFileDescriptor.AutoCloseOutputStream(service.newProcess(helperCommand(context, "touch", String.valueOf(i)), null, null).getOutputStream());
    }

    static IBinder shellBinder() {
        return binder;
    }

    static IRemoteProcess spawn(Context context, String... strArr) throws Exception {
        return service.newProcess(helperCommand(context, strArr), null, null);
    }

    static void setListener(Listener listener2) {
        listener = listener2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void changed() {
        Log.i("VeilShizuku", "alive " + (binder != null) + " granted " + granted);
        MAIN.post(new Runnable() { // from class: com.veil.rear.Shizuku$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                Shizuku.lambda$changed$0();
            }
        });
    }

    static /* synthetic */ void lambda$changed$0() {
        Listener listener2 = listener;
        if (listener2 != null) {
            listener2.onShizukuChanged();
        }
    }

    static boolean installed(Context context) {
        try {
            context.getPackageManager().getPackageInfo(MANAGER_PKG, 0);
            return true;
        } catch (PackageManager.NameNotFoundException e) {
            return false;
        }
    }

    static boolean alive() {
        IBinder iBinder = binder;
        return iBinder != null && iBinder.pingBinder();
    }

    static boolean granted() {
        if (!alive()) {
            return false;
        }
        if (granted) {
            return true;
        }
        try {
            granted = service.checkSelfPermission();
        } catch (Throwable th) {
        }
        return granted;
    }

    static synchronized void onBinder(Context context, IBinder iBinder) {
        synchronized (Shizuku.class) {
            if (iBinder != null) {
                if (iBinder.pingBinder()) {
                    binder = iBinder;
                    service = IShizukuService.Stub.asInterface(iBinder);
                    try {
                        iBinder.linkToDeath(new IBinder.DeathRecipient() { // from class: com.veil.rear.Shizuku$$ExternalSyntheticLambda2
                            @Override // android.os.IBinder.DeathRecipient
                            public final void binderDied() {
                                Shizuku.lambda$onBinder$1();
                            }
                        }, 0);
                    } catch (Throwable th) {
                    }
                    try {
                        Bundle bundle = new Bundle();
                        bundle.putInt("shizuku:attach-api-version", 13);
                        bundle.putString("shizuku:attach-package-name", context.getPackageName());
                        service.attachApplication(CALLBACK, bundle);
                    } catch (Throwable th2) {
                        try {
                            service.attachApplicationV11(CALLBACK, context.getPackageName());
                        } catch (Throwable th3) {
                        }
                    }
                    try {
                        granted = service.checkSelfPermission();
                    } catch (Throwable th4) {
                    }
                    changed();
                    KeepAlive.resume(context);
                }
            }
        }
    }

    static /* synthetic */ void lambda$onBinder$1() {
        binder = null;
        service = null;
        granted = false;
        keepAlive = null;
        changed();
    }

    static boolean connect(Context context) {
        if (alive()) {
            return true;
        }
        try {
            Bundle call = context.getContentResolver().call(Uri.parse("content://moe.shizuku.privileged.api.shizuku"), "getBinder", (String) null, (Bundle) null);
            if (call != null) {
                call.setClassLoader(BinderContainer.class.getClassLoader());
                BinderContainer binderContainer = (BinderContainer) call.getParcelable("moe.shizuku.privileged.api.intent.extra.BINDER");
                if (binderContainer != null) {
                    onBinder(context, binderContainer.binder);
                }
            }
        } catch (Throwable th) {
        }
        return alive();
    }

    static String requestPermission(Context context) {
        if (!installed(context)) {
            return "未安装 Shizuku";
        }
        if (!connect(context)) {
            return "Shizuku 未运行，请先在 Shizuku 中启动服务";
        }
        if (granted()) {
            return null;
        }
        try {
            service.requestPermission(REQUEST_CODE);
            return "已发起授权，请在弹窗中选择「始终允许」";
        } catch (Throwable th) {
            return "授权请求失败：" + th.getMessage();
        }
    }

    static final class Result {
        final int code;
        final String out;

        Result(int i, String str) {
            this.code = i;
            this.out = str;
        }

        boolean ok() {
            return this.code == 0 && this.out.contains("OK:");
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static String output(String... strArr) throws IOException {
        Log.i("VeilShell", brief(String.join(" ", strArr), 60));
        IRemoteProcess iRemoteProcess = null;
        try {
            iRemoteProcess = service.newProcess(strArr, null, null);
            return readAll(iRemoteProcess.getInputStream()).trim();
        } catch (Throwable th) {
            try {
                throw new IOException("Shizuku 命令失败", th);
            } finally {
                if (iRemoteProcess != null) {
                    try {
                        iRemoteProcess.destroy();
                    } catch (Throwable th2) {
                    }
                }
            }
        }
    }

    private static String brief(String str, int i) {
        String replace = str.replace('\n', ' ');
        if (replace.length() <= i) {
            return replace;
        }
        return replace.substring(0, i) + "…";
    }

    static Result helper(Context context, String... strArr) {
        String str;
        IRemoteProcess iRemoteProcess = null;
        try {
            iRemoteProcess = service.newProcess(helperCommand(context, strArr), null, null);
            long elapsedRealtime = SystemClock.elapsedRealtime();
            Result result = new Result(iRemoteProcess.waitFor(), (readAll(iRemoteProcess.getInputStream()) + readAll(iRemoteProcess.getErrorStream())).trim());
            long elapsedRealtime2 = SystemClock.elapsedRealtime() - elapsedRealtime;
            String brief = brief(String.join(" ", strArr), 200);
            int i = result.code;
            String brief2 = brief(result.out, 400);
            if (elapsedRealtime2 < 1500) {
                str = "";
            } else {
                str = " (" + ((elapsedRealtime2 / 100) / 10.0f) + " s)";
            }
            Log.i("VeilShell", brief + " → " + i + " " + brief2 + str);
            return result;
        } catch (Throwable th) {
            try {
                Log.w("VeilShell", brief(String.join(" ", strArr), 200) + " → " + String.valueOf(th));
                Result result2 = new Result(-1, "ERR:" + String.valueOf(th));
                if (iRemoteProcess != null) {
                    try {
                        iRemoteProcess.destroy();
                    } catch (Throwable th2) {
                    }
                }
                return result2;
            } finally {
                if (iRemoteProcess != null) {
                    try {
                        iRemoteProcess.destroy();
                    } catch (Throwable th3) {
                    }
                }
            }
        }
    }

    static boolean helperUntil(Context context, String str, long j, String... strArr) {
        return helperLine(context, str, j, strArr) != null;
    }

    static void helperLines(Context context, Consumer<String> consumer, String... strArr) {
        IRemoteProcess newProcess;
        try {
            synchronized (LINES) {
                if (lines != null) {
                    try {
                        lines.destroy();
                    } catch (Throwable th) {
                    }
                }
                newProcess = service.newProcess(helperCommand(context, strArr), null, null);
                lines = newProcess;
            }
            try {
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new ParcelFileDescriptor.AutoCloseInputStream(newProcess.getInputStream()), StandardCharsets.UTF_8));
                while (true) {
                    try {
                        String readLine = bufferedReader.readLine();
                        if (readLine == null) {
                            bufferedReader.close();
                            try {
                                newProcess.destroy();
                                return;
                            } catch (Throwable th2) {
                                return;
                            }
                        }
                        consumer.accept(readLine);
                    } finally {
                    }
                }
            } catch (Throwable th3) {
                try {
                    newProcess.destroy();
                } catch (Throwable th4) {
                }
                throw th3;
            }
        } catch (Throwable th5) {
            Log.w("Veil", "helper lines", th5);
        }
    }

    static String helperLine(Context context, final String str, long j, String... strArr) {
        String sb;
        try {
            final IRemoteProcess newProcess = service.newProcess(helperCommand(context, strArr), null, null);
            final BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new ParcelFileDescriptor.AutoCloseInputStream(newProcess.getInputStream()), StandardCharsets.UTF_8));
            final CountDownLatch countDownLatch = new CountDownLatch(1);
            final String[] strArr2 = {null};
            Thread thread = new Thread(new Runnable() { // from class: com.veil.rear.Shizuku$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    Shizuku.lambda$helperLine$2(bufferedReader, strArr2, str, countDownLatch, newProcess);
                }
            }, "helper-out");
            thread.setDaemon(true);
            thread.start();
            boolean await = countDownLatch.await(j, TimeUnit.MILLISECONDS);
            String join = String.join(" ", strArr);
            if (strArr2[0] != null) {
                sb = strArr2[0];
            } else {
                sb = (await ? new StringBuilder().append("ended without ").append(str) : new StringBuilder().append("no answer in ").append(j).append(" ms")).toString();
            }
            Log.i("VeilShell", join + " → " + sb);
            return strArr2[0];
        } catch (Throwable th) {
            Log.w("VeilShell", String.join(" ", strArr) + " → " + String.valueOf(th));
            return null;
        }
    }

    static /* synthetic */ void lambda$helperLine$2(BufferedReader bufferedReader, String[] strArr, String str, CountDownLatch countDownLatch, IRemoteProcess iRemoteProcess) {
        while (true) {
            try {
                String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    break;
                }
                if (strArr[0] == null && readLine.contains(str)) {
                    strArr[0] = readLine;
                    countDownLatch.countDown();
                }
            } catch (Throwable th) {
            }
        }
        countDownLatch.countDown();
        try {
            iRemoteProcess.waitFor();
            iRemoteProcess.destroy();
        } catch (Throwable th2) {
        }
    }

    static synchronized void startKeepAlive(Context context, int i, boolean z) {
        synchronized (Shizuku.class) {
            stopKeepAlive();
            try {
                final IRemoteProcess newProcess = service.newProcess(helperCommand(context, "guard", context.getPackageName(), String.valueOf(i), z ? "1" : "0"), null, null);
                keepAlive = newProcess;
                keepAliveIn = new ParcelFileDescriptor.AutoCloseOutputStream(newProcess.getOutputStream());
                Thread thread = new Thread(new Runnable() { // from class: com.veil.rear.Shizuku$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        Shizuku.lambda$startKeepAlive$3(IRemoteProcess.this);
                    }
                }, "guard-out");
                thread.setDaemon(true);
                thread.start();
            } catch (Throwable th) {
                Log.w("VeilGuard", "not started", th);
            }
        }
    }

    static /* synthetic */ void lambda$startKeepAlive$3(IRemoteProcess iRemoteProcess) {
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new ParcelFileDescriptor.AutoCloseInputStream(iRemoteProcess.getInputStream()), StandardCharsets.UTF_8));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    }
                    Log.i("VeilGuard", readLine);
                    if (keepAlive == iRemoteProcess && readLine.startsWith("LOG:picture_on_main")) {
                        Panel.pictureStrayed();
                    }
                } finally {
                }
            }
            bufferedReader.close();
        } catch (Throwable th) {
        }
        Log.i("VeilGuard", keepAlive == iRemoteProcess ? "guard ended by itself" : "guard ended");
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static synchronized void guardCommand(String str) {
        synchronized (Shizuku.class) {
            try {
                if (keepAliveIn != null) {
                    keepAliveIn.write((str + "\n").getBytes(StandardCharsets.UTF_8));
                    keepAliveIn.flush();
                }
            } catch (Throwable th) {
            }
        }
    }

    static synchronized boolean keepAliveRunning() {
        boolean z;
        synchronized (Shizuku.class) {
            z = false;
            try {
                if (keepAlive != null) {
                    if (keepAlive.alive()) {
                        z = true;
                    }
                }
            } catch (Throwable th) {
            }
        }
        return z;
    }

    static synchronized void stopKeepAlive() {
        synchronized (Shizuku.class) {
            IRemoteProcess iRemoteProcess = keepAlive;
            keepAlive = null;
            try {
                if (keepAliveIn != null) {
                    keepAliveIn.close();
                }
            } catch (Throwable th) {
            }
            keepAliveIn = null;
            if (iRemoteProcess != null) {
                try {
                    iRemoteProcess.destroy();
                } catch (Throwable th2) {
                }
            }
        }
    }

    private static String[] helperCommand(Context context, String... strArr) {
        String[] strArr2 = new String[strArr.length + 5];
        strArr2[0] = "sh";
        strArr2[1] = "-c";
        strArr2[2] = "export CLASSPATH=\"$1\"; shift; exec /system/bin/app_process /system/bin " + RearHelper.class.getName() + " \"$@\"";
        strArr2[3] = "_";
        strArr2[4] = context.getApplicationInfo().sourceDir;
        System.arraycopy(strArr, 0, strArr2, 5, strArr.length);
        return strArr2;
    }

    private static String readAll(ParcelFileDescriptor parcelFileDescriptor) {
        if (parcelFileDescriptor == null) {
            return "";
        }
        try {
            ParcelFileDescriptor.AutoCloseInputStream autoCloseInputStream = new ParcelFileDescriptor.AutoCloseInputStream(parcelFileDescriptor);
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[4096];
                while (true) {
                    int read = autoCloseInputStream.read(bArr);
                    if (read <= 0) {
                        String byteArrayOutputStream2 = byteArrayOutputStream.toString(StandardCharsets.UTF_8.name());
                        autoCloseInputStream.close();
                        return byteArrayOutputStream2;
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                }
            } finally {
            }
        } catch (Throwable th) {
            return "";
        }
    }
}
