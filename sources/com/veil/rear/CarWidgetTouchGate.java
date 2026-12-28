package com.veil.rear;

/* loaded from: classes.dex */
final class CarWidgetTouchGate {
    static final long WINDOW_MS = 30000;
    private long limit;

    CarWidgetTouchGate() {
    }

    void enable(long j) {
        this.limit = j + 30000;
    }

    void disable() {
        this.limit = 0L;
    }

    boolean allows(long j, boolean z, boolean z2, boolean z3) {
        if (!z || !z2 || z3 || this.limit <= j) {
            disable();
            return false;
        }
        return true;
    }
}
