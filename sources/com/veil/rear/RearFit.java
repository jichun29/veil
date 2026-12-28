package com.veil.rear;

/* loaded from: classes.dex */
final class RearFit {
    static final int CAMERA = 296;
    static final int DPI = 450;
    static final int H = 572;
    private static final float REM = 28.125f;
    static final int VISIBLE = 608;
    static final int W = 904;
    final int camera;
    final float factor;
    final int height;
    final int width;

    RearFit(int i, int i2, int i3) {
        this.width = i;
        this.height = i2;
        this.camera = i3;
        this.factor = Math.min((i - i3) / 608.0f, i2 / 572.0f);
    }

    float rem() {
        return Math.min(1.0f, this.factor) * REM;
    }

    boolean max() {
        return this.width >= 960 && this.height >= 590;
    }

    float dockSide() {
        return max() ? 0.9f : 0.0f;
    }

    float dockUp() {
        return max() ? 0.25f : 0.0f;
    }

    float icon() {
        return max() ? 0.86f : 1.0f;
    }

    int dpi() {
        return Math.round(Math.min(1.0f, this.factor) * 450.0f);
    }

    float[] bounds(int i, int i2, float f, float f2, float f3, float f4, float f5, float f6, float f7) {
        float f8;
        float f9;
        float f10 = i;
        float f11 = this.width - (this.factor * f10);
        float f12 = i2;
        float f13 = (this.height - (this.factor * f12)) / 2.0f;
        float f14 = (f12 * this.factor) + f13;
        if (i >= VISIBLE && i2 >= H) {
            float f15 = (this.width - this.camera) - (this.factor * 608.0f);
            float f16 = (((f4 * f) + f2) - f10) * this.factor;
            f9 = 0.0f;
            f11 -= Math.min(Math.max(0.0f, f15) / 2.0f, Math.max(0.0f, f16));
            f8 = Math.min(f11, this.camera);
            f14 = this.height;
        } else {
            f8 = f11;
            f9 = f13;
        }
        return new float[]{f11 + (f2 * this.factor), f13 + (f3 * this.factor), f4 * f * this.factor, f5 * f * this.factor, f8, f9, this.width, f14, f6, f7};
    }

    static float centred(float f, float f2, float f3, float f4) {
        return Math.min(0.0f, Math.max(f3 - f4, (f3 / 2.0f) - (((f + f2) / 2.0f) * f4)));
    }

    float baseX(float f) {
        return 904.0f - ((this.width - f) / this.factor);
    }

    float baseY(float f) {
        return (f - ((this.height - (this.factor * 572.0f)) / 2.0f)) / this.factor;
    }
}
