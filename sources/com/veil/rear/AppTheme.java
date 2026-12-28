package com.veil.rear;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.function.Function;

/* loaded from: classes.dex */
final class AppTheme {
    private static final int GALAXY = -12943368;
    private static final int LYNK = -14749242;
    private static final int LYNK_LIGHT = -16749471;
    private static final Map<String, Integer> icons = new ConcurrentHashMap();

    private AppTheme() {
    }

    static int accent(Context context) {
        return accent(context, pkg(context));
    }

    static int accent(final Context context, String str) {
        return "com.lynkco.customer".equals(str) ? LYNK : "com.geelygalaxy.customer".equals(str) ? GALAXY : icons.computeIfAbsent(str, new Function() { // from class: com.veil.rear.AppTheme$$ExternalSyntheticLambda0
            @Override // java.util.function.Function
            public final Object apply(Object obj) {
                Integer valueOf;
                valueOf = Integer.valueOf(AppTheme.fromIcon(context, (String) obj));
                return valueOf;
            }
        }).intValue();
    }

    static int accentOnLight(Context context) {
        int accent = accent(context);
        if (accent == LYNK) {
            return LYNK_LIGHT;
        }
        float[] fArr = new float[3];
        Color.colorToHSV(accent, fArr);
        for (int i = 0; i < 12 && Color.luminance(Color.HSVToColor(fArr)) > 0.16f; i++) {
            fArr[2] = fArr[2] * 0.9f;
        }
        return Color.HSVToColor(fArr);
    }

    static int onAccent(Context context) {
        return Color.luminance(accent(context)) > 0.3f ? -16375525 : -1;
    }

    private static String pkg(Context context) {
        Panel panel = Panel.active;
        return panel != null ? panel.castPackage() : context instanceof Panel ? ((Panel) context).castPackage() : "com.lynkco.customer";
    }

    private static int fromIcon(Context context, String str) {
        try {
            Drawable applicationIcon = context.getPackageManager().getApplicationIcon(str);
            Bitmap createBitmap = Bitmap.createBitmap(48, 48, Bitmap.Config.ARGB_8888);
            applicationIcon.setBounds(0, 0, 48, 48);
            applicationIcon.draw(new Canvas(createBitmap));
            int[] iArr = new int[2304];
            createBitmap.getPixels(iArr, 0, 48, 0, 0, 48, 48);
            float[] fArr = new float[18];
            float[] fArr2 = new float[18];
            float[] fArr3 = new float[18];
            float[] fArr4 = new float[3];
            for (int i = 0; i < 2304; i++) {
                int i2 = iArr[i];
                if (Color.alpha(i2) >= 200) {
                    Color.colorToHSV(i2, fArr4);
                    if (fArr4[1] >= 0.35f && fArr4[2] >= 0.3f) {
                        int min = Math.min(17, (int) (fArr4[0] / 20.0f));
                        fArr[min] = fArr[min] + 1.0f;
                        fArr2[min] = fArr2[min] + fArr4[0];
                        fArr3[min] = fArr3[min] + fArr4[1];
                    }
                }
            }
            int i3 = 0;
            for (int i4 = 1; i4 < 18; i4++) {
                if (fArr[i4] > fArr[i3]) {
                    i3 = i4;
                }
            }
            return fArr[i3] < 60.0f ? LYNK : Color.HSVToColor(new float[]{fArr2[i3] / fArr[i3], Math.min(0.8f, fArr3[i3] / fArr[i3]), 0.95f});
        } catch (Exception e) {
            return LYNK;
        }
    }
}
