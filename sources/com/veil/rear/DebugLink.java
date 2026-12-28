package com.veil.rear;

import android.app.AlertDialog;
import android.app.KeyguardManager;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.DialogInterface;
import android.hardware.display.DisplayManager;
import android.net.ConnectivityManager;
import android.net.LinkAddress;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Build;
import android.os.Handler;
import android.os.PersistableBundle;
import android.security.keystore.KeyGenParameterSpec;
import android.util.Base64;
import android.widget.TextView;
import com.veil.rear.Shizuku;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import java.security.KeyPairGenerator;
import java.security.KeyStore;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Objects;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.KeyManagerFactory;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLServerSocket;
import javax.net.ssl.SSLSocket;
import org.json.JSONArray;
import org.json.JSONObject;
import org.lsposed.hiddenapibypass.library.BuildConfig;

/* loaded from: classes.dex */
final class DebugLink implements AutoCloseable {
    private static final int PORT = 18947;
    private volatile Socket client;
    private volatile boolean closed;
    private AlertDialog dialog;
    private volatile HkSession hk;
    private volatile String pairing;
    private final Panel panel;
    private volatile ServerSocket server;
    private volatile String token;

    private String target(int i) {
        return i == 0 ? "foreground" : this.panel.castPackage();
    }

    DebugLink(Panel panel) {
        this.panel = panel;
    }

    /* renamed from: lambda$start$0$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m43lambda$start$0$comveilrearDebugLink(boolean z) {
        if (z) {
            relay();
        } else {
            listen();
        }
    }

    void start(final boolean z) {
        new Thread(new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                DebugLink.this.m43lambda$start$0$comveilrearDebugLink(z);
            }
        }, "RearDebug").start();
    }

    private void relay() {
        Handler handler;
        Runnable runnable;
        try {
            try {
                this.hk = new HkSession();
                this.pairing = this.hk.code();
                this.panel.handler.post(new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        DebugLink.this.m39lambda$relay$1$comveilrearDebugLink();
                    }
                });
                int i = 0;
                while (!this.closed) {
                    if (active()) {
                        try {
                            this.hk.poll(this);
                            i = 0;
                        } catch (Exception e) {
                            if (this.closed) {
                                break;
                            }
                            i++;
                            if (i == 2) {
                                this.panel.handler.post(new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda5
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        DebugLink.this.m40lambda$relay$2$comveilrearDebugLink();
                                    }
                                });
                            }
                            Thread.sleep(2500L);
                        }
                    } else {
                        Thread.sleep(1500L);
                    }
                }
                handler = this.panel.handler;
                runnable = new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda6
                    @Override // java.lang.Runnable
                    public final void run() {
                        DebugLink.this.close();
                    }
                };
            } catch (Exception e2) {
                handler = this.panel.handler;
                runnable = new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda6
                    @Override // java.lang.Runnable
                    public final void run() {
                        DebugLink.this.close();
                    }
                };
            }
            handler.post(runnable);
        } catch (Throwable th) {
            this.panel.handler.post(new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    DebugLink.this.close();
                }
            });
            throw th;
        }
    }

    /* renamed from: lambda$relay$1$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m39lambda$relay$1$comveilrearDebugLink() {
        if (this.closed) {
            return;
        }
        this.panel.debugButtonText("开发者远程协助 · 待配对");
        show();
    }

    /* renamed from: lambda$relay$2$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m40lambda$relay$2$comveilrearDebugLink() {
        if (this.closed) {
            return;
        }
        this.panel.status.setText("连接异常，正在重试");
    }

    boolean active() {
        return (this.closed || !Shizuku.granted() || ((KeyguardManager) this.panel.getSystemService(KeyguardManager.class)).isDeviceLocked()) ? false : true;
    }

    private InetAddress wifi() throws Exception {
        ConnectivityManager connectivityManager = (ConnectivityManager) this.panel.getSystemService(ConnectivityManager.class);
        for (Network network : connectivityManager.getAllNetworks()) {
            NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(network);
            LinkProperties linkProperties = connectivityManager.getLinkProperties(network);
            if (networkCapabilities != null && linkProperties != null && networkCapabilities.hasTransport(1)) {
                for (LinkAddress linkAddress : linkProperties.getLinkAddresses()) {
                    if ((linkAddress.getAddress() instanceof Inet4Address) && linkAddress.getAddress().isSiteLocalAddress()) {
                        return linkAddress.getAddress();
                    }
                }
            }
        }
        throw new IOException("请连接局域网 Wi-Fi");
    }

    private SSLContext tls(InetAddress inetAddress) throws Exception {
        KeyStore keyStore = KeyStore.getInstance("AndroidKeyStore");
        keyStore.load(null);
        if (keyStore.containsAlias("rear-debug-tls")) {
            keyStore.deleteEntry("rear-debug-tls");
        }
        KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("EC", "AndroidKeyStore");
        keyPairGenerator.initialize(new KeyGenParameterSpec.Builder("rear-debug-tls", 12).setDigests("NONE", "SHA-256", "SHA-384", "SHA-512").build());
        keyPairGenerator.generateKeyPair();
        KeyManagerFactory keyManagerFactory = KeyManagerFactory.getInstance(KeyManagerFactory.getDefaultAlgorithm());
        keyManagerFactory.init(keyStore, null);
        SSLContext sSLContext = SSLContext.getInstance("TLS");
        sSLContext.init(keyManagerFactory.getKeyManagers(), null, null);
        byte[] digest = MessageDigest.getInstance("SHA-256").digest(keyStore.getCertificate("rear-debug-tls").getEncoded());
        byte[] bArr = new byte[16];
        new SecureRandom().nextBytes(bArr);
        this.token = Base64.encodeToString(bArr, 11);
        this.pairing = inetAddress.getHostAddress() + " " + Base64.encodeToString(digest, 11).substring(0, 16) + " " + this.token;
        return sSLContext;
    }

    void show() {
        if (this.closed || this.pairing == null || this.panel.isFinishing() || this.panel.isDestroyed()) {
            return;
        }
        if (this.dialog == null || !this.dialog.isShowing()) {
            AlertDialog.Builder title = new AlertDialog.Builder(this.panel).setTitle("开发者远程协助");
            if (this.hk != null) {
                TextView textView = new TextView(this.panel);
                textView.setText(this.pairing);
                textView.setTextSize("已连接".equals(this.pairing) ? 20.0f : 36.0f);
                textView.setGravity(17);
                textView.setPadding(0, this.panel.dp(20), 0, this.panel.dp(14));
                title.setView(textView);
            } else {
                title.setMessage(this.pairing).setPositiveButton("复制", new DialogInterface.OnClickListener() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda12
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        DebugLink.this.m41lambda$show$3$comveilrearDebugLink(dialogInterface, i);
                    }
                });
            }
            this.dialog = title.setNegativeButton("关闭协助", new DialogInterface.OnClickListener() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda13
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    DebugLink.this.m42lambda$show$4$comveilrearDebugLink(dialogInterface, i);
                }
            }).setNeutralButton("收起", (DialogInterface.OnClickListener) null).create();
            this.dialog.getWindow().addFlags(8192);
            this.dialog.show();
        }
    }

    /* renamed from: lambda$show$3$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m41lambda$show$3$comveilrearDebugLink(DialogInterface dialogInterface, int i) {
        ClipData newPlainText = ClipData.newPlainText("连接码", this.pairing);
        PersistableBundle persistableBundle = new PersistableBundle();
        persistableBundle.putBoolean("android.content.extra.IS_SENSITIVE", true);
        newPlainText.getDescription().setExtras(persistableBundle);
        ((ClipboardManager) this.panel.getSystemService(ClipboardManager.class)).setPrimaryClip(newPlainText);
    }

    /* renamed from: lambda$show$4$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m42lambda$show$4$comveilrearDebugLink(DialogInterface dialogInterface, int i) {
        close();
    }

    boolean trusted(byte[] bArr) throws Exception {
        final CompletableFuture completableFuture = new CompletableFuture();
        this.panel.handler.post(new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                DebugLink.this.m44lambda$trusted$5$comveilrearDebugLink(completableFuture);
            }
        });
        boolean z = false;
        if (!((Boolean) completableFuture.get(3L, TimeUnit.SECONDS)).booleanValue() || !active()) {
            return false;
        }
        DataInputStream dataInputStream = new DataInputStream(this.panel.getAssets().open("desktop.der"));
        try {
            byte[] bArr2 = new byte[91];
            dataInputStream.readFully(bArr2);
            if (dataInputStream.read() == -1) {
                if (MessageDigest.isEqual(bArr2, bArr)) {
                    z = true;
                }
            }
            dataInputStream.close();
            return z;
        } catch (Throwable th) {
            try {
                dataInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    /* renamed from: lambda$trusted$5$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m44lambda$trusted$5$comveilrearDebugLink(CompletableFuture completableFuture) {
        completableFuture.complete(Boolean.valueOf(this.panel.shown && this.dialog != null && this.dialog.isShowing()));
    }

    void paired(final String str) {
        this.pairing = str;
        this.panel.handler.post(new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                DebugLink.this.m38lambda$paired$6$comveilrearDebugLink(str);
            }
        });
    }

    /* renamed from: lambda$paired$6$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m38lambda$paired$6$comveilrearDebugLink(String str) {
        if (this.closed) {
            return;
        }
        this.panel.debugButtonText("开发者远程协助 · " + ("已连接".equals(str) ? str : "待配对"));
        if (this.dialog != null) {
            this.dialog.dismiss();
        }
        if ("已连接".equals(str) || !this.panel.shown) {
            return;
        }
        show();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void listen() {
        Handler handler;
        Runnable runnable;
        SSLServerSocket sSLServerSocket;
        SSLSocket sSLSocket;
        Socket socket = null;
        Object[] objArr = 0;
        Object[] objArr2 = 0;
        Object[] objArr3 = 0;
        try {
            try {
                InetAddress wifi = wifi();
                sSLServerSocket = (SSLServerSocket) tls(wifi).getServerSocketFactory().createServerSocket(PORT, 3, wifi);
            } catch (Exception e) {
                final String message = e instanceof IOException ? e.getMessage() : "TLS 初始化失败";
                handler = this.panel.handler;
                runnable = new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        DebugLink.this.m37lambda$listen$8$comveilrearDebugLink(message);
                    }
                };
            }
            try {
                this.server = sSLServerSocket;
                if (this.closed) {
                    if (sSLServerSocket != null) {
                        sSLServerSocket.close();
                    }
                    return;
                }
                this.panel.handler.post(new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        DebugLink.this.m36lambda$listen$7$comveilrearDebugLink();
                    }
                });
                while (true) {
                    if (this.closed) {
                        break;
                    }
                    try {
                        try {
                            sSLSocket = (SSLSocket) sSLServerSocket.accept();
                        } catch (Exception e2) {
                            if (sSLServerSocket.isClosed()) {
                                this.client = null;
                                break;
                            }
                        }
                        try {
                            this.client = sSLSocket;
                            if (sSLSocket.getInetAddress().isSiteLocalAddress() && active()) {
                                sSLSocket.setSoTimeout(5000);
                                serve(sSLSocket);
                                if (sSLSocket != null) {
                                    sSLSocket.close();
                                }
                                this.client = null;
                            }
                            if (sSLSocket != null) {
                                sSLSocket.close();
                            }
                        } catch (Throwable th) {
                            if (sSLSocket != null) {
                                try {
                                    sSLSocket.close();
                                } catch (Throwable th2) {
                                    th.addSuppressed(th2);
                                }
                            }
                            throw th;
                        }
                    } finally {
                        this.client = null;
                    }
                }
                if (sSLServerSocket != null) {
                    sSLServerSocket.close();
                }
                handler = this.panel.handler;
                final Object[] objArr4 = objArr2 == true ? 1 : 0;
                runnable = new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        DebugLink.this.m37lambda$listen$8$comveilrearDebugLink(objArr4);
                    }
                };
                handler.post(runnable);
            } catch (Throwable th3) {
                if (sSLServerSocket != null) {
                    try {
                        sSLServerSocket.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                }
                throw th3;
            }
        } finally {
            Handler handler2 = this.panel.handler;
            final Object[] objArr5 = objArr == true ? 1 : 0;
            handler2.post(new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    DebugLink.this.m37lambda$listen$8$comveilrearDebugLink(objArr5);
                }
            });
        }
    }

    /* renamed from: lambda$listen$7$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m36lambda$listen$7$comveilrearDebugLink() {
        if (this.closed) {
            return;
        }
        this.panel.debugButtonText("开发者远程协助 · 已开启");
        show();
    }

    /* renamed from: lambda$listen$8$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m37lambda$listen$8$comveilrearDebugLink(String str) {
        if (!this.closed && str != null) {
            this.panel.status.setText("协助未启动 · " + str);
        }
        close();
    }

    private void serve(Socket socket) throws Exception {
        InputStream inputStream = socket.getInputStream();
        StringBuilder sb = new StringBuilder();
        while (sb.length() < 2048) {
            int read = inputStream.read();
            if (read < 0) {
                return;
            }
            sb.append((char) read);
            if (read == 10 && sb.toString().endsWith("\r\n\r\n")) {
                break;
            }
        }
        String[] split = sb.toString().split("\r\n");
        boolean z = false;
        for (String str : split) {
            if (MessageDigest.isEqual(str.getBytes(StandardCharsets.UTF_8), ("Authorization: Bearer " + this.token).getBytes(StandardCharsets.UTF_8))) {
                z = true;
            }
        }
        if (!z || !active()) {
            send(socket, 403, "text/plain", "配对失败".getBytes(StandardCharsets.UTF_8));
            return;
        }
        try {
            if (!split[0].startsWith("GET ")) {
                throw new IOException();
            }
            String str2 = split[0].split(" ")[1];
            byte[] dispatch = dispatch(str2);
            String str3 = str2.startsWith("/screen/") ? "image/png" : "application/json";
            if (active()) {
                send(socket, 200, str3, dispatch);
            }
        } catch (Exception e) {
            send(socket, 409, "text/plain", "请确认目标屏正在显示前台应用或背屏，且 Shizuku 已授权".getBytes(StandardCharsets.UTF_8));
        }
    }

    byte[] dispatch(String str) throws Exception {
        if (!active()) {
            throw new IOException();
        }
        if (!str.matches("/(info|tree/[0-9]{1,6}|capture/[0-9]{1,6}|launch/[0-9]{1,6}|button/[0-9]{1,6}/[a-z][a-z0-9_]{0,47}|screen/[0-9]{1,6}|sh/[A-Za-z0-9_=-]{1,21000})")) {
            throw new IOException();
        }
        if (str.startsWith("/sh/")) {
            return shell(new String(Base64.decode(str.substring(4), 8), StandardCharsets.UTF_8));
        }
        if (str.equals("/info")) {
            JSONArray put = new JSONArray().put(0);
            if (((DisplayManager) this.panel.getSystemService(DisplayManager.class)).getDisplay(1) != null) {
                put.put(1);
            }
            ShellDisplay shellDisplay = this.panel.virtual;
            if (shellDisplay != null) {
                put.put(shellDisplay.id);
            }
            return new JSONObject().put("model", Build.MODEL).put("brand", Build.BRAND).put("device", Build.DEVICE).put("manufacturer", Build.MANUFACTURER).put("sdkInt", Build.VERSION.SDK_INT).put(BuildConfig.BUILD_TYPE, Build.VERSION.RELEASE).put("displays", put).put("target", "foreground").toString().getBytes(StandardCharsets.UTF_8);
        }
        int parseInt = Integer.parseInt(str.split("/")[2]);
        ShellDisplay shellDisplay2 = this.panel.virtual;
        if (parseInt != 0 && parseInt != 1 && (shellDisplay2 == null || shellDisplay2.id != parseInt)) {
            throw new IOException("虚拟屏已变更，请重新连接");
        }
        if (str.startsWith("/tree/") || str.startsWith("/capture/")) {
            return helper(str.startsWith("/capture/") ? "debug-capture" : "debug-tree", parseInt).getBytes(StandardCharsets.UTF_8);
        }
        if (str.startsWith("/launch/")) {
            if (shellDisplay2 == null || parseInt != shellDisplay2.id || !"com.lynkco.customer".equals(this.panel.castPackage())) {
                throw new IOException();
            }
            return confirm(shellDisplay2).getBytes(StandardCharsets.UTF_8);
        }
        return Base64.decode(helper("debug-screen", parseInt), 0);
    }

    private byte[] shell(String str) throws Exception {
        if (!active()) {
            throw new IOException();
        }
        Shizuku.Result helper = Shizuku.helper(this.panel, "sh", "-c", str);
        String str2 = helper.out == null ? "" : helper.out;
        if (str2.length() > 200000) {
            str2 = str2.substring(0, 200000) + "\n…（已截断）";
        }
        return new JSONObject().put("code", helper.code).put("out", str2).toString().getBytes(StandardCharsets.UTF_8);
    }

    private static void send(Socket socket, int i, String str, byte[] bArr) throws Exception {
        OutputStream outputStream = socket.getOutputStream();
        outputStream.write(("HTTP/1.1 " + i + " " + (i == 200 ? "OK" : "Error") + "\r\nCache-Control: no-store\r\nContent-Type: " + str + "\r\nContent-Length: " + bArr.length + "\r\nConnection: close\r\n\r\n").getBytes(StandardCharsets.UTF_8));
        outputStream.write(bArr);
        outputStream.flush();
    }

    private String helper(String str, int i) throws Exception {
        Shizuku.Result helper = Shizuku.helper(this.panel, str, String.valueOf(i), target(i));
        if (helper.out.startsWith("FAIL:")) {
            throw new IOException(helper.out.substring(5));
        }
        if (!helper.ok() || !helper.out.startsWith("OK:")) {
            throw new IOException("手机采集进程未就绪，请检查授权");
        }
        return helper.out.substring(3);
    }

    private String confirm(final ShellDisplay shellDisplay) throws Exception {
        final CompletableFuture completableFuture = new CompletableFuture();
        this.panel.handler.post(new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                DebugLink.this.m34lambda$confirm$11$comveilrearDebugLink(shellDisplay, completableFuture);
            }
        });
        return new JSONObject().put("submitted", ((Boolean) completableFuture.get(18L, TimeUnit.SECONDS)).booleanValue()).toString();
    }

    /* renamed from: lambda$confirm$11$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m34lambda$confirm$11$comveilrearDebugLink(final ShellDisplay shellDisplay, final CompletableFuture completableFuture) {
        if (!active() || !this.panel.shown || this.panel.virtual != shellDisplay || this.panel.isDestroyed() || this.panel.isFinishing() || completableFuture.isDone()) {
            completableFuture.complete(false);
            return;
        }
        final AlertDialog create = new AlertDialog.Builder(this.panel).setTitle("开发者远程协助").setMessage("是否在虚拟屏重新打开爱车页面？").setNegativeButton("拒绝", (DialogInterface.OnClickListener) null).setPositiveButton("允许一次", new DialogInterface.OnClickListener() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda8
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                DebugLink.this.m35lambda$confirm$9$comveilrearDebugLink(shellDisplay, completableFuture, dialogInterface, i);
            }
        }).create();
        create.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda9
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                completableFuture.complete(false);
            }
        });
        create.show();
        Handler handler = this.panel.handler;
        Objects.requireNonNull(create);
        handler.postDelayed(new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                create.dismiss();
            }
        }, 15000L);
    }

    /* renamed from: lambda$confirm$9$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m35lambda$confirm$9$comveilrearDebugLink(ShellDisplay shellDisplay, CompletableFuture completableFuture, DialogInterface dialogInterface, int i) {
        if (!active() || !this.panel.shown || this.panel.virtual != shellDisplay || completableFuture.isDone()) {
            return;
        }
        this.panel.launch();
        completableFuture.complete(true);
    }

    @Override // java.lang.AutoCloseable
    public void close() {
        if (this.closed) {
            return;
        }
        this.closed = true;
        if (this.dialog != null) {
            this.dialog.dismiss();
        }
        if (this.panel.debug == this) {
            this.panel.debug = null;
            this.panel.debugButtonText("开发者远程协助");
        }
        new Thread(new Runnable() { // from class: com.veil.rear.DebugLink$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                DebugLink.this.m33lambda$close$12$comveilrearDebugLink();
            }
        }, "RearDebugClose").start();
    }

    /* renamed from: lambda$close$12$com-veil-rear-DebugLink, reason: not valid java name */
    /* synthetic */ void m33lambda$close$12$comveilrearDebugLink() {
        if (this.hk != null) {
            this.hk.close();
        }
        try {
            if (this.server != null) {
                this.server.close();
            }
        } catch (Exception e) {
        }
        try {
            if (this.client != null) {
                this.client.close();
            }
        } catch (Exception e2) {
        }
    }
}
