package com.veil.rear;

import android.app.KeyguardManager;
import android.content.Context;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.widget.FrameLayout;
import com.veil.license.LicenseClient;

/* loaded from: classes.dex */
final class CarWidgetControlView extends FrameLayout {
    private final Runnable expired;
    private final Runnable expiry;
    private final CarWidgetTouchGate gate;

    CarWidgetControlView(Context context, Runnable runnable) {
        super(context);
        this.gate = new CarWidgetTouchGate();
        this.expiry = new Runnable() { // from class: com.veil.rear.CarWidgetControlView$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                CarWidgetControlView.this.disable();
            }
        };
        this.expired = runnable;
        setFilterTouchesWhenObscured(true);
        setDescendantFocusability(393216);
        setImportantForAccessibility(4);
    }

    private boolean unlocked() {
        KeyguardManager keyguardManager = (KeyguardManager) getContext().getSystemService(KeyguardManager.class);
        return (keyguardManager == null || keyguardManager.isKeyguardLocked() || keyguardManager.isDeviceLocked()) ? false : true;
    }

    boolean enableTouch() {
        if (!isAttachedToWindow() || !hasWindowFocus() || !unlocked()) {
            return false;
        }
        this.gate.enable(SystemClock.elapsedRealtime());
        removeCallbacks(this.expiry);
        postDelayed(this.expiry, LicenseClient.RETRY_MS);
        return true;
    }

    void disable() {
        this.gate.disable();
        removeCallbacks(this.expiry);
        cancelPendingInputEvents();
        this.expired.run();
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (!this.gate.allows(SystemClock.elapsedRealtime(), unlocked(), isShown() && hasWindowFocus(), (motionEvent.getFlags() & 3) != 0)) {
            disable();
            return true;
        }
        if (motionEvent.getPointerCount() == 1) {
            return super.dispatchTouchEvent(motionEvent);
        }
        disable();
        return true;
    }

    @Override // android.view.View
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (!z) {
            disable();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        disable();
        super.onDetachedFromWindow();
    }
}
