package com.veil.rear;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;

/* loaded from: classes.dex */
final class Backlight {
    private static final Shader.TileMode CLAMP = Shader.TileMode.CLAMP;

    Backlight() {
    }

    static Bitmap scene(boolean z, boolean z2) {
        int i = z ? 226 : 904;
        int i2 = z ? 143 : 572;
        Bitmap createBitmap = Bitmap.createBitmap(i, i2, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        canvas.scale(i / 904.0f, i2 / 572.0f);
        Paint paint = new Paint(5);
        if (z2) {
            charging(canvas, paint);
            return createBitmap;
        }
        paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, 572.0f, -14868701, -15723750, CLAMP));
        canvas.drawPaint(paint);
        canvas.save();
        canvas.translate(578.0f, 357.0f);
        canvas.scale(1.22f, 0.96f);
        paint.setShader(new RadialGradient(0.0f, 0.0f, 361.0f, new int[]{-2035460, -4467993, -8218700, -11970962, -14012355, 1580068}, new float[]{0.0f, 0.23f, 0.46f, 0.67f, 0.84f, 1.0f}, CLAMP));
        canvas.drawPaint(paint);
        canvas.restore();
        paint.setShader(new LinearGradient(0.0f, 279.0f, 0.0f, 572.0f, new int[]{1844277, 404497461, 1948001333, -652730319, -15722973, -16184042, -15920868}, new float[]{0.0f, 0.1f, 0.22f, 0.35f, 0.49f, 0.72f, 1.0f}, CLAMP));
        canvas.drawRect(0.0f, 279.0f, 904.0f, 572.0f, paint);
        canvas.save();
        canvas.translate(578.0f, 372.0f);
        canvas.scale(1.0f, 0.32f);
        paint.setShader(new RadialGradient(0.0f, 0.0f, 330.0f, 1212505469, 4545917, CLAMP));
        canvas.drawPaint(paint);
        canvas.restore();
        canvas.save();
        canvas.translate(578.0f, 405.0f);
        canvas.scale(1.0f, 0.105f);
        paint.setShader(new RadialGradient(0.0f, 0.0f, 300.0f, -1341913327, 263953, CLAMP));
        canvas.drawPaint(paint);
        canvas.restore();
        return createBitmap;
    }

    private static void charging(Canvas canvas, Paint paint) {
        canvas.drawColor(-16184047);
        canvas.save();
        canvas.translate(568.0f, 300.0f);
        canvas.scale(1.36f, 1.0f);
        paint.setShader(new RadialGradient(0.0f, 0.0f, 330.0f, new int[]{-9248626, -10103162, -11484029, -12867976, -13994658, -14856378, -15453648, -16051690, -16184047}, new float[]{0.0f, 0.14f, 0.27f, 0.4f, 0.53f, 0.66f, 0.78f, 0.92f, 1.0f}, CLAMP));
        canvas.drawPaint(paint);
        canvas.restore();
        paint.setShader(new LinearGradient(0.0f, 368.0f, 0.0f, 572.0f, new int[]{-15907786, -16110552, -16312293, -16379883, -16249065}, new float[]{0.0f, 0.13f, 0.32f, 0.5f, 1.0f}, CLAMP));
        canvas.drawRect(0.0f, 368.0f, 904.0f, 572.0f, paint);
        paint.setShader(new LinearGradient(0.0f, 0.0f, 904.0f, 0.0f, new int[]{-16315632, -1878586608, 461584, 461584, 1611074320}, new float[]{0.0f, 0.28f, 0.48f, 0.85f, 1.0f}, CLAMP));
        canvas.drawRect(0.0f, 368.0f, 904.0f, 572.0f, paint);
        canvas.save();
        canvas.translate(574.0f, 411.0f);
        canvas.scale(1.0f, 0.1f);
        paint.setShader(new RadialGradient(0.0f, 0.0f, 270.0f, new int[]{-268303097, -1342044921, 132359}, new float[]{0.0f, 0.6f, 1.0f}, CLAMP));
        canvas.drawPaint(paint);
        canvas.restore();
    }

    static Bitmap shade(Bitmap bitmap, boolean z) {
        char c;
        float f;
        int i;
        char c2;
        int argb;
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int i2 = width * height;
        int[] iArr = new int[i2];
        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        int[] iArr2 = new int[256];
        int i3 = 0;
        for (int i4 = (height * 45) / 100; i4 < (height * 68) / 100; i4++) {
            for (int i5 = (width * 36) / 100; i5 < (width * 64) / 100; i5++) {
                int i6 = iArr[(i4 * width) + i5];
                if (Color.alpha(i6) >= 220) {
                    int luma = (int) luma(i6);
                    iArr2[luma] = iArr2[luma] + 1;
                    i3++;
                }
            }
        }
        int i7 = 2;
        int i8 = i3 / 2;
        int i9 = 0;
        while (true) {
            c = 255;
            if (i9 >= 255 || i8 <= iArr2[i9]) {
                break;
            }
            i8 -= iArr2[i9];
            i9++;
        }
        float max = Math.max(18.0f, i9);
        int[] iArr3 = new int[i2];
        int i10 = 0;
        while (i10 < width) {
            int i11 = 0;
            while (i11 < height && Color.alpha(iArr[(i11 * width) + i10]) < 160) {
                i11++;
            }
            int i12 = 0;
            while (i12 < height) {
                int i13 = (i12 * width) + i10;
                int i14 = iArr[i13];
                int alpha = Color.alpha(i14);
                if (alpha == 0) {
                    f = max;
                    char c3 = c;
                    i = i7;
                    c2 = c3;
                } else {
                    float f2 = height;
                    float f3 = i12 / f2;
                    float luma2 = luma(i14);
                    float luma3 = i12 > i7 ? luma(iArr[i13 - (width * 3)]) : luma2;
                    float f4 = i12 - i11;
                    float max2 = Math.max(0.0f, 1.0f - (Math.abs(f4 - 1.0f) / (0.021f * f2)));
                    float max3 = Math.max(0.0f, 1.0f - (f4 / (f2 * 0.11f)));
                    float luma4 = luma2 - ((luma3 + (i12 + 3 < height ? luma(iArr[(width * 3) + i13]) : luma2)) * 0.5f);
                    float clamp = clamp((0.72f - f3) / 0.54f);
                    float f5 = clamp * clamp * (3.0f - (clamp * 2.0f));
                    float f6 = (f3 - 0.3f) / 0.065f;
                    float clamp2 = clamp((f3 - 0.28f) * 9.0f) * clamp((0.85f - f3) * 10.0f);
                    float f7 = (((0.07f * f5) + 0.135f) * luma2 * (1.0f - clamp2)) + (((40.0f * luma2) / (max + luma2)) * clamp2);
                    float max4 = Math.max(-9.0f, Math.min(26.0f, luma4 * 0.16f));
                    float f8 = f7 + max4 + (((78.0f * max2) + (25.0f * max3) + ((1.0f / ((f6 * f6) + 1.0f)) * luma2 * 0.08f)) * f5);
                    f = max;
                    float max5 = Math.max(0.0f, f8);
                    if (f3 > 0.88f) {
                        alpha = (int) (alpha * Math.min(1.0f, (1.0f - f3) * 10.0f));
                    }
                    if (z) {
                        float max6 = (f7 * 0.1f) + (Math.max(0.0f, max4) * 0.45f) + (f5 * ((max2 * 95.0f) + (max3 * 16.0f)));
                        if (Color.red(i14) > 90 && ((float) Color.red(i14)) > ((float) Math.max(Color.green(i14), Color.blue(i14))) * 1.8f) {
                            argb = Color.argb(alpha, (Color.red(i14) * 3) / 5, Color.green(i14) / 3, Color.blue(i14) / 3);
                            i = 2;
                        } else {
                            i = 2;
                            argb = Color.argb(alpha, Math.min(255, (int) (0.42f * max6)), Math.min(255, ((int) max6) + 2), Math.min(255, ((int) (max6 * 0.62f)) + 2));
                        }
                        iArr3[i13] = argb;
                        c2 = 255;
                    } else {
                        i = 2;
                        c2 = 255;
                        iArr3[i13] = Color.argb(alpha, Math.min(255, ((int) (0.89f * max5)) + 8), Math.min(255, ((int) (0.97f * max5)) + 10), Math.min(255, ((int) (max5 * 1.07f)) + 15));
                    }
                }
                i12++;
                max = f;
                int i15 = i;
                c = c2;
                i7 = i15;
            }
            i10++;
            c = c;
            i7 = i7;
        }
        return Bitmap.createBitmap(iArr3, width, height, Bitmap.Config.ARGB_8888);
    }

    private static float clamp(float f) {
        return Math.max(0.0f, Math.min(1.0f, f));
    }

    private static float luma(int i) {
        return (Color.red(i) + (Color.green(i) * 2) + Color.blue(i)) * 0.25f;
    }
}
