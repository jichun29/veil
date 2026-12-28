package com.veil.rear;

import android.app.Activity;
import android.app.ActivityOptions;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Toast;

/* loaded from: classes.dex */
public class OpenLynk extends Activity {
    static final String LYNK = "com.lynkco.customer";

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        View view = new View(this);
        view.setBackgroundColor(-16777216);
        setContentView(view);
        final String stringExtra = getIntent().getStringExtra("app");
        if (stringExtra == null) {
            stringExtra = LYNK;
        }
        Panel panel = Panel.active;
        ShellDisplay castForShortcut = panel == null ? null : panel.castForShortcut(stringExtra);
        if (!LYNK.equals(stringExtra) && castForShortcut == null) {
            openNormally(stringExtra);
        } else {
            final String valueOf = String.valueOf(castForShortcut != null ? castForShortcut.id : -1);
            new Thread(new Runnable() { // from class: com.veil.rear.OpenLynk$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    OpenLynk.this.m104lambda$onCreate$1$comveilrearOpenLynk(stringExtra, valueOf);
                }
            }, "open-cast-app").start();
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0031, code lost:
    
        if (com.veil.rear.Shizuku.helperUntil(getApplicationContext(), "OK:lent", 8000, "lend", r6, com.veil.rear.KeepAlive.hidden(r4) ? "hide" : "show") != false) goto L17;
     */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0048, code lost:
    
        r6 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x0046, code lost:
    
        if (com.veil.rear.Shizuku.helperUntil(getApplicationContext(), "OK:fresh", 4000, "fresh", r5) != false) goto L17;
     */
    /* renamed from: lambda$onCreate$1$com-veil-rear-OpenLynk, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m104lambda$onCreate$1$comveilrearOpenLynk(final java.lang.String r5, java.lang.String r6) {
        /*
            r4 = this;
            boolean r0 = com.veil.rear.Shizuku.connect(r4)
            if (r0 == 0) goto L4a
            boolean r0 = com.veil.rear.Shizuku.granted()
            if (r0 == 0) goto L4a
            java.lang.String r0 = "com.lynkco.customer"
            boolean r0 = r0.equals(r5)
            if (r0 == 0) goto L34
            android.content.Context r0 = r4.getApplicationContext()
            boolean r1 = com.veil.rear.KeepAlive.hidden(r4)
            if (r1 == 0) goto L21
            java.lang.String r1 = "hide"
            goto L23
        L21:
            java.lang.String r1 = "show"
        L23:
            java.lang.String r2 = "lend"
            java.lang.String[] r6 = new java.lang.String[]{r2, r6, r1}
            java.lang.String r1 = "OK:lent"
            r2 = 8000(0x1f40, double:3.9525E-320)
            boolean r6 = com.veil.rear.Shizuku.helperUntil(r0, r1, r2, r6)
            if (r6 == 0) goto L4a
            goto L48
        L34:
            android.content.Context r6 = r4.getApplicationContext()
            java.lang.String r0 = "fresh"
            java.lang.String[] r0 = new java.lang.String[]{r0, r5}
            java.lang.String r1 = "OK:fresh"
            r2 = 4000(0xfa0, double:1.9763E-320)
            boolean r6 = com.veil.rear.Shizuku.helperUntil(r6, r1, r2, r0)
            if (r6 == 0) goto L4a
        L48:
            r6 = 1
            goto L4b
        L4a:
            r6 = 0
        L4b:
            com.veil.rear.OpenLynk$$ExternalSyntheticLambda1 r0 = new com.veil.rear.OpenLynk$$ExternalSyntheticLambda1
            r0.<init>()
            r4.runOnUiThread(r0)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.OpenLynk.m104lambda$onCreate$1$comveilrearOpenLynk(java.lang.String, java.lang.String):void");
    }

    /* renamed from: lambda$onCreate$0$com-veil-rear-OpenLynk, reason: not valid java name */
    /* synthetic */ void m103lambda$onCreate$0$comveilrearOpenLynk(boolean z, String str) {
        if (z && LYNK.equals(str)) {
            finish();
        } else {
            openNormally(str);
        }
        overridePendingTransition(0, 0);
    }

    private void openNormally(String str) {
        Intent launchIntentForPackage;
        try {
            launchIntentForPackage = getPackageManager().getLaunchIntentForPackage(str);
        } catch (RuntimeException e) {
            Toast.makeText(this, "无法打开应用，请检查是否已安装", 0).show();
        }
        if (launchIntentForPackage != null) {
            startActivity(launchIntentForPackage.addFlags(268435456), ActivityOptions.makeBasic().setLaunchDisplayId(0).toBundle());
            finish();
            return;
        }
        throw new ActivityNotFoundException();
    }
}
