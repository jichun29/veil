package com.veil.rear;

import android.content.Context;
import android.content.SharedPreferences;

/* loaded from: classes.dex */
final class Trial {
    private static final long ASK_MS = 3600000;
    private static final String ENDS = "trialEnds";
    private static final long RETRY_MS = 60000;
    private static final String SEEN = "trialSeen";
    private static volatile boolean busy;
    private static volatile long next;
    private static volatile boolean test;

    private Trial() {
    }

    private static long ask(String str) throws Exception {
        return 0L;
    }

    static long ends(Context context) {
        return 0L;
    }

    static void maintain(Context context, Runnable runnable) {
    }

    static boolean open(Context context) {
        return true;
    }

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("frame", 0);
    }

    static boolean running(Context context) {
        return true;
    }

    static void set(Context context, long j) {
    }
}
