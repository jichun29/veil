package com.veil.rear;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Looper;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public final class DebugControl extends BroadcastReceiver {
    public static final String ACTION = "com.veil.app.DEBUG";

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, final Intent intent) {
        String str;
        if (intent == null || !ACTION.equals(intent.getAction())) {
            return;
        }
        final Panel panel = Panel.active;
        if (panel == null || panel.closed) {
            setResultCode(404);
            setResultData("{\"ok\":false,\"error\":\"Veil panel is not running\"}");
            return;
        }
        if (Looper.myLooper() == Looper.getMainLooper()) {
            str = panel.handleDebugCommand(intent);
        } else {
            final String[] strArr = new String[1];
            final CountDownLatch countDownLatch = new CountDownLatch(1);
            panel.handler.post(new Runnable() { // from class: com.veil.rear.DebugControl$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    DebugControl.lambda$onReceive$0(strArr, panel, intent, countDownLatch);
                }
            });
            try {
                countDownLatch.await(3L, TimeUnit.SECONDS);
            } catch (InterruptedException e) {
            }
            str = strArr[0] == null ? "{\"ok\":false,\"error\":\"timeout\"}" : strArr[0];
        }
        setResultCode(200);
        setResultData(str);
        Log.i("LynxDebug", str);
    }

    static /* synthetic */ void lambda$onReceive$0(String[] strArr, Panel panel, Intent intent, CountDownLatch countDownLatch) {
        try {
            strArr[0] = panel.handleDebugCommand(intent);
        } finally {
            countDownLatch.countDown();
        }
    }
}
