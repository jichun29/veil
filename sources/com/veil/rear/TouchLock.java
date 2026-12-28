package com.veil.rear;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/* loaded from: classes.dex */
final class TouchLock {
    private static final long HOLD_MS = 650;
    static final String KEY = "touchLock";
    private static final long OPEN_MS = 10000;
    private static final long WAIT_MS = 1500;
    private long downAt;
    private float downX;
    private float downY;
    private final BooleanSupplier fresh;
    private boolean held;
    private boolean open;
    private final BooleanSupplier pin;
    private final Consumer<String> say;
    private View view;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable close = new Runnable() { // from class: com.veil.rear.TouchLock$$ExternalSyntheticLambda0
        @Override // java.lang.Runnable
        public final void run() {
            TouchLock.this.shut();
        }
    };
    private final Runnable opening = new Runnable() { // from class: com.veil.rear.TouchLock.1
        @Override // java.lang.Runnable
        public void run() {
            if (TouchLock.this.held) {
                if (!TouchLock.this.fresh.getAsBoolean()) {
                    if (SystemClock.uptimeMillis() - TouchLock.this.downAt < 2150) {
                        TouchLock.this.main.postDelayed(this, 40L);
                    }
                } else {
                    TouchLock.this.view.performHapticFeedback(0);
                    if (!TouchLock.this.pin.getAsBoolean()) {
                        TouchLock.this.unlock();
                    } else {
                        TouchLock.this.held = false;
                    }
                }
            }
        }
    };

    TouchLock(BooleanSupplier booleanSupplier, BooleanSupplier booleanSupplier2, Consumer<String> consumer) {
        this.pin = booleanSupplier2;
        this.fresh = booleanSupplier;
        this.say = consumer;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x005c, code lost:
    
        if (java.lang.Math.hypot(r7.getX() - r5.downX, r7.getY() - r5.downY) > 32.0d) goto L19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x00a6, code lost:
    
        return false;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    boolean allows(android.view.View r6, android.view.MotionEvent r7) {
        /*
            r5 = this;
            int r0 = r7.getActionMasked()
            if (r0 != 0) goto L2e
            boolean r1 = r5.open
            int r2 = r7.getDeviceId()
            java.lang.StringBuilder r3 = new java.lang.StringBuilder
            r3.<init>()
            java.lang.String r4 = "down open="
            java.lang.StringBuilder r3 = r3.append(r4)
            java.lang.StringBuilder r1 = r3.append(r1)
            java.lang.String r3 = " device="
            java.lang.StringBuilder r1 = r1.append(r3)
            java.lang.StringBuilder r1 = r1.append(r2)
            java.lang.String r1 = r1.toString()
            java.lang.String r2 = "VeilLock"
            com.veil.rear.Log.i(r2, r1)
        L2e:
            boolean r1 = r5.open
            r2 = 1
            if (r1 == 0) goto L3b
            boolean r1 = r5.held
            if (r1 != 0) goto L3b
            r5.used()
            return r2
        L3b:
            r1 = 0
            switch(r0) {
                case 0: goto L7f;
                case 1: goto L5f;
                case 2: goto L40;
                case 3: goto L5f;
                case 4: goto L3f;
                case 5: goto L5f;
                default: goto L3f;
            }
        L3f:
            goto La6
        L40:
            boolean r6 = r5.open
            if (r6 != 0) goto La6
            float r6 = r7.getX()
            float r2 = r5.downX
            float r6 = r6 - r2
            double r2 = (double) r6
            float r6 = r7.getY()
            float r7 = r5.downY
            float r6 = r6 - r7
            double r6 = (double) r6
            double r6 = java.lang.Math.hypot(r2, r6)
            r2 = 4629700416936869888(0x4040000000000000, double:32.0)
            int r6 = (r6 > r2 ? 1 : (r6 == r2 ? 0 : -1))
            if (r6 > 0) goto L5f
            goto La6
        L5f:
            boolean r6 = r5.held
            if (r6 == 0) goto L6e
            boolean r6 = r5.open
            if (r6 != 0) goto L6e
            java.util.function.Consumer<java.lang.String> r6 = r5.say
            java.lang.String r7 = "长按解锁后再操作"
            r6.accept(r7)
        L6e:
            r6 = 5
            if (r0 != r6) goto L75
            boolean r6 = r5.open
            if (r6 != 0) goto L77
        L75:
            r5.held = r1
        L77:
            android.os.Handler r6 = r5.main
            java.lang.Runnable r7 = r5.opening
            r6.removeCallbacks(r7)
            goto La6
        L7f:
            r5.view = r6
            r5.held = r2
            float r6 = r7.getX()
            r5.downX = r6
            float r6 = r7.getY()
            r5.downY = r6
            long r6 = android.os.SystemClock.uptimeMillis()
            r5.downAt = r6
            android.os.Handler r6 = r5.main
            java.lang.Runnable r7 = r5.opening
            r6.removeCallbacks(r7)
            android.os.Handler r6 = r5.main
            java.lang.Runnable r7 = r5.opening
            r2 = 650(0x28a, double:3.21E-321)
            r6.postDelayed(r7, r2)
        La6:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.TouchLock.allows(android.view.View, android.view.MotionEvent):boolean");
    }

    void unlock() {
        this.open = true;
        this.say.accept("已解锁");
        used();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void shut() {
        if (this.open) {
            this.open = false;
            Log.i("VeilLock", "locked");
            this.say.accept("已锁定");
        }
    }

    private void used() {
        this.main.removeCallbacks(this.close);
        this.main.postDelayed(this.close, OPEN_MS);
    }

    void reset() {
        this.held = false;
        this.open = false;
        this.main.removeCallbacksAndMessages(null);
    }

    boolean open() {
        return this.open;
    }
}
