package com.veil.rear;

import android.content.Context;
import com.veil.license.PhoneHooks;
import com.veil.license.Progress;
import java.io.IOException;

/* loaded from: classes.dex */
final class License {
    static final String TEST = "licenseTest";
    private static volatile long next;
    static volatile boolean unlocked = true;
    static volatile boolean locked = false;
    private static volatile boolean enforced = false;
    private static volatile boolean busy = false;
    static final String API = "";
    static volatile String problem = API;

    private License() {
    }

    static String activate(Context context, String str) {
        return API;
    }

    static boolean busy() {
        return false;
    }

    private static String check(Context context, String str, boolean z) {
        return API;
    }

    static String identity() throws Exception {
        return API;
    }

    static void maintain(Context context) {
    }

    static boolean ok() {
        return true;
    }

    static boolean refused() {
        return false;
    }

    static void resume(Context context, boolean z) {
    }

    static String saved(Context context) {
        return API;
    }

    /* renamed from: com.veil.rear.License$1, reason: invalid class name */
    class AnonymousClass1 extends PhoneHooks {
        AnonymousClass1() {
        }

        @Override // com.veil.license.PhoneHooks
        protected String readSerial(Progress progress) throws Exception {
            if (!Shizuku.granted()) {
                throw new IOException("Shizuku 未授权");
            }
            String output = Shizuku.output("getprop", "ro.serialno");
            return output.isEmpty() ? Shizuku.output("getprop", "ro.boot.serialno") : output;
        }
    }
}
