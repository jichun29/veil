package com.veil.rear;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

/* loaded from: classes.dex */
final class CastSaver {
    static final String AUTO_STATIC = "saverStatic";
    private static final int ENOUGH_PERCENT = 30;
    static final String HALF_RATE = "saver30";
    private static final long IDLE_MS = 30000;
    static final String LOW = "saverLow";
    private static final int LOW_PERCENT = 20;
    private static final long REFRESH_EVERY_MS = 300000;
    private static final long REFRESH_FOR_MS = 8000;
    static final String REST = "saverRest";
    private long framesThen;
    private int looks;
    private final Panel panel;
    private boolean resting;
    private long wokenAt;
    private final Handler main = new Handler(Looper.getMainLooper());
    long lastWakeMs = -1;
    private final Runnable rest = new Runnable() { // from class: com.veil.rear.CastSaver$$ExternalSyntheticLambda0
        @Override // java.lang.Runnable
        public final void run() {
            CastSaver.this.rest();
        }
    };
    private final Runnable refresh = new Runnable() { // from class: com.veil.rear.CastSaver$$ExternalSyntheticLambda1
        @Override // java.lang.Runnable
        public final void run() {
            CastSaver.this.m32lambda$new$0$comveilrearCastSaver();
        }
    };
    private final Runnable watch = new Runnable() { // from class: com.veil.rear.CastSaver.1
        @Override // java.lang.Runnable
        public void run() {
            if (CastSaver.this.wokenAt == 0) {
                return;
            }
            long elapsedRealtime = SystemClock.elapsedRealtime() - CastSaver.this.wokenAt;
            CastGpuView castGpuView = CastSaver.this.panel.video;
            if (castGpuView != null && castGpuView.frames > CastSaver.this.framesThen) {
                CastSaver.this.lastWakeMs = elapsedRealtime;
                CastSaver.this.wokenAt = 0L;
                Log.i("VeilSaver", "picture back after " + elapsedRealtime + " ms");
                return;
            }
            if (castGpuView != null) {
                CastSaver castSaver = CastSaver.this;
                int i = castSaver.looks + 1;
                castSaver.looks = i;
                if (i % 8 == 0) {
                    castGpuView.lookForFrame();
                }
            }
            if (CastSaver.this.looks % 100 == 0 && CastSaver.this.panel.castDraws()) {
                Log.w("VeilSaver", "no new picture after " + elapsedRealtime + " ms, connecting again");
                CastSaver.this.panel.drawCast(false);
                CastSaver.this.panel.drawCast(true);
            }
            CastSaver.this.main.postDelayed(this, 30L);
        }
    };
    private final BroadcastReceiver battery = new BroadcastReceiver() { // from class: com.veil.rear.CastSaver.2
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            CastSaver.this.battery(intent);
        }
    };

    /* renamed from: lambda$new$0$com-veil-rear-CastSaver, reason: not valid java name */
    /* synthetic */ void m32lambda$new$0$comveilrearCastSaver() {
        if (this.resting) {
            if (rearOff()) {
                again();
            } else {
                wake(REFRESH_FOR_MS);
            }
        }
    }

    CastSaver(Panel panel) {
        this.panel = panel;
        panel.getApplicationContext().registerReceiver(this.battery, new IntentFilter("android.intent.action.BATTERY_CHANGED"));
    }

    void close() {
        ended();
        this.panel.getApplicationContext().unregisterReceiver(this.battery);
    }

    private boolean rearOff() {
        return !this.panel.rearOn();
    }

    boolean resting() {
        return this.resting;
    }

    boolean fresh() {
        return !this.resting && this.wokenAt == 0;
    }

    private boolean on() {
        return this.panel.prefs.getBoolean(REST, true);
    }

    void active() {
        this.main.removeCallbacks(this.rest);
        this.main.removeCallbacks(this.refresh);
        if (!this.resting) {
            if (on()) {
                this.main.postDelayed(this.rest, 30000L);
                return;
            }
            return;
        }
        wake(30000L);
    }

    void started() {
        await();
        active();
    }

    void ended() {
        this.resting = false;
        this.wokenAt = 0L;
        this.main.removeCallbacksAndMessages(null);
    }

    boolean touched() {
        boolean z = !this.resting && this.wokenAt == 0;
        active();
        return z;
    }

    void rearChanged(boolean z) {
        if (this.panel.castDraws()) {
            if (z) {
                if (this.resting) {
                    active();
                }
            } else {
                this.main.removeCallbacks(this.rest);
                rest();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void rest() {
        if (this.resting || !this.panel.castDraws()) {
            return;
        }
        if (on() || !this.panel.rearOn()) {
            this.resting = true;
            this.wokenAt = 0L;
            this.panel.drawCast(false);
            Log.i("VeilSaver", "resting");
            again();
        }
    }

    private void again() {
        this.main.removeCallbacks(this.refresh);
        this.main.postDelayed(this.refresh, REFRESH_EVERY_MS);
    }

    private void await() {
        this.resting = false;
        this.looks = 0;
        this.wokenAt = SystemClock.elapsedRealtime();
        this.framesThen = this.panel.video == null ? 0L : this.panel.video.frames;
        this.main.removeCallbacks(this.watch);
        this.main.post(this.watch);
    }

    private void wake(long j) {
        await();
        this.panel.drawCast(true);
        this.main.removeCallbacks(this.rest);
        if (on()) {
            this.main.postDelayed(this.rest, j);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void battery(Intent intent) {
        int intExtra = intent.getIntExtra("scale", 100);
        int intExtra2 = intent.getIntExtra("level", -1);
        if (intExtra2 < 0 || intExtra <= 0) {
            return;
        }
        int i = (intExtra2 * 100) / intExtra;
        boolean z = intent.getIntExtra("plugged", 0) != 0;
        if (this.panel.prefs.getBoolean(AUTO_STATIC, false)) {
            if (z || i >= ENOUGH_PERCENT || !this.panel.prefs.getBoolean(LOW, true)) {
                this.panel.saveByMode(false, i);
                return;
            }
            return;
        }
        if (z || i > LOW_PERCENT || !this.panel.prefs.getBoolean(LOW, true)) {
            return;
        }
        this.panel.saveByMode(true, i);
    }

    void restNow() {
        this.main.removeCallbacks(this.rest);
        rest();
    }
}
