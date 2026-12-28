package com.veil.rear;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.DashPathEffect;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import java.io.IOException;
import java.io.InputStream;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
final class UnlockPreviews {
    private static final float CAR_WIDTH = 0.66f;
    static final String CAST_VIDEO = "unlock-3d.mp4";
    private static final float FLOOR = 0.76f;
    static final int H = 286;
    static final int W = 452;
    static final String CAST = "3D 投屏";
    static final String[] ORDER = {CAST, "充电时切换背景", "更换背景", "官方卡片配置", "更换车图", "调整车图大小", "车头翻转"};

    UnlockPreviews() {
    }

    static Map<String, Bitmap> draw(Context context, Bitmap bitmap, String str, List<Bitmap> list) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        try {
            InputStream open = context.getAssets().open("unlock-3d.webp");
            try {
                linkedHashMap.put(CAST, BitmapFactory.decodeStream(open));
                if (open != null) {
                    open.close();
                }
            } finally {
            }
        } catch (IOException e) {
            Log.w("UnlockPreviews", "3d", e);
        }
        Bitmap blank = blank();
        sunset(new Canvas(blank));
        car(new Canvas(blank), bitmap, 1.0f, false, null);
        linkedHashMap.put("更换背景", blank);
        if (bitmap != null) {
            Bitmap plain = plain(context);
            Paint paint = new Paint(2);
            paint.setColorFilter(new ColorMatrixColorFilter(new ColorMatrix(new float[]{0.28f, 0.42f, 0.1f, 0.0f, 6.0f, 0.04f, 0.07f, 0.02f, 0.0f, 0.0f, 0.05f, 0.09f, 0.03f, 0.0f, 2.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f})));
            car(new Canvas(plain), bitmap, 1.0f, false, paint);
            linkedHashMap.put("更换车图", plain);
            Bitmap plain2 = plain(context);
            Canvas canvas = new Canvas(plain2);
            car(canvas, bitmap, 1.25f, false, null);
            Paint paint2 = new Paint(1);
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeWidth(2.5f);
            paint2.setColor(-855638017);
            paint2.setPathEffect(new DashPathEffect(new float[]{9.0f, 7.0f}, 0.0f));
            canvas.drawRoundRect(place(bitmap, 0.8f), 8.0f, 8.0f, paint2);
            canvas.drawRoundRect(place(bitmap, 1.25f), 8.0f, 8.0f, paint2);
            linkedHashMap.put("调整车图大小", plain2);
            Bitmap plain3 = plain(context);
            car(new Canvas(plain3), bitmap, 1.0f, true, null);
            linkedHashMap.put("车头翻转", plain3);
        }
        Bitmap blank2 = blank();
        Canvas canvas2 = new Canvas(blank2);
        canvas2.drawBitmap(Backlight.scene(true, true), (Rect) null, new RectF(0.0f, 0.0f, 452.0f, 286.0f), new Paint(2));
        car(canvas2, bitmap == null ? null : Backlight.shade(bitmap, true), 1.0f, false, null);
        Paint paint3 = new Paint(1);
        paint3.setColor(-218103809);
        paint3.setTextSize(25.0f);
        canvas2.drawText("充电中", 28.0f, 48.0f, paint3);
        linkedHashMap.put("充电时切换背景", blank2);
        if (bitmap != null && !list.isEmpty()) {
            Bitmap plain4 = plain(context);
            card(new Canvas(plain4), bitmap, str, list);
            linkedHashMap.put("官方卡片配置", plain4);
        }
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        for (String str2 : ORDER) {
            if (linkedHashMap.get(str2) != null) {
                linkedHashMap2.put(str2, (Bitmap) linkedHashMap.get(str2));
            }
        }
        return linkedHashMap2;
    }

    private static void card(Canvas canvas, Bitmap bitmap, String str, List<Bitmap> list) {
        char c;
        Paint paint = new Paint(3);
        float f = 40.0f;
        RectF rectF = new RectF(24.0f, 40.0f, 428.0f, 246.0f);
        paint.setColor(-14013133);
        canvas.drawRoundRect(rectF, 26.0f, 26.0f, paint);
        paint.setColor(-1);
        paint.setTextSize(40.0f);
        canvas.drawText(str, rectF.left + 24.0f, rectF.top + 62.0f, paint);
        canvas.drawBitmap(bitmap, (Rect) null, new RectF((rectF.right - 20.0f) - 165.0f, (rectF.top + 104.0f) - ((bitmap.getHeight() * 165.0f) / bitmap.getWidth()), rectF.right - 20.0f, rectF.top + 104.0f), paint);
        if (!str.isEmpty()) {
            float measureText = paint.measureText(str);
            paint.setTextSize(20.0f);
            canvas.drawText("km", rectF.left + 32.0f + measureText, rectF.top + 62.0f, paint);
        }
        Paint paint2 = new Paint(2);
        paint2.setColorFilter(new PorterDuffColorFilter(-1, PorterDuff.Mode.SRC_IN));
        int min = Math.min(4, list.size());
        float width = rectF.width() / min;
        float f2 = rectF.bottom - 48.0f;
        int i = 0;
        while (i < min) {
            Bitmap bitmap2 = list.get(i);
            float f3 = rectF.left + ((i + 0.5f) * width);
            float max = f / Math.max(bitmap2.getWidth(), bitmap2.getHeight());
            canvas.drawBitmap(bitmap2, (Rect) null, new RectF(f3 - ((bitmap2.getWidth() * max) / 2.0f), f2 - ((bitmap2.getHeight() * max) / 2.0f), ((bitmap2.getWidth() * max) / 2.0f) + f3, ((bitmap2.getHeight() * max) / 2.0f) + f2), paint2);
            if (i != min - 1) {
                c = 2;
            } else {
                Paint paint3 = new Paint(1);
                paint3.setStyle(Paint.Style.STROKE);
                paint3.setStrokeWidth(2.5f);
                paint3.setColor(-855638017);
                c = 2;
                paint3.setPathEffect(new DashPathEffect(new float[]{9.0f, 7.0f}, 0.0f));
                canvas.drawRoundRect(new RectF(f3 - 34.0f, f2 - 34.0f, f3 + 34.0f, 34.0f + f2), 14.0f, 14.0f, paint3);
            }
            i++;
            f = 40.0f;
        }
    }

    private static Bitmap blank() {
        return Bitmap.createBitmap(W, H, Bitmap.Config.ARGB_8888);
    }

    private static Bitmap plain(Context context) {
        Bitmap cover = SideBackground.DEFAULT.cover(context, W, H, true);
        return cover == null ? blank() : cover;
    }

    private static RectF place(Bitmap bitmap, float f) {
        float f2 = f * 298.32f;
        return new RectF((452.0f - f2) / 2.0f, 217.36f - ((bitmap.getHeight() * f2) / bitmap.getWidth()), (f2 + 452.0f) / 2.0f, 217.36f);
    }

    private static void car(Canvas canvas, Bitmap bitmap, float f, boolean z, Paint paint) {
        if (bitmap == null) {
            return;
        }
        canvas.save();
        if (z) {
            canvas.scale(-1.0f, 1.0f, 226.0f, 0.0f);
        }
        RectF place = place(bitmap, f);
        if (paint == null) {
            paint = new Paint(2);
        }
        canvas.drawBitmap(bitmap, (Rect) null, place, paint);
        canvas.restore();
    }

    private static void sunset(Canvas canvas) {
        Paint paint = new Paint(1);
        paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, 171.6f, new int[]{-13950128, -7717010, -1013414}, (float[]) null, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, 0.0f, 452.0f, 171.6f, paint);
        paint.setShader(new RadialGradient(325.44f, 171.6f, 143.0f, new int[]{-7512, 1728032880, 16756848}, new float[]{0.2f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, 0.0f, 452.0f, 171.6f, paint);
        paint.setShader(new LinearGradient(0.0f, 171.6f, 0.0f, 286.0f, -9749930, -15264993, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, 171.6f, 452.0f, 286.0f, paint);
    }
}
