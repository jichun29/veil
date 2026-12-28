package com.veil.rear;

import android.appwidget.AppWidgetHostView;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/* loaded from: classes.dex */
final class CarWidgetPhoto {
    CarWidgetPhoto() {
    }

    static String[] rule(String str) {
        for (String[] strArr : CarWidgetPhotoData.ROWS) {
            if (strArr[0].equals(str)) {
                return strArr;
            }
        }
        return null;
    }

    static boolean matches(String str, String str2) {
        return (str == null || !str.equals(str2) || rule(str2) == null) ? false : true;
    }

    static Bitmap read(AppWidgetHostView appWidgetHostView) {
        return read(appWidgetHostView, false);
    }

    static Bitmap read(AppWidgetHostView appWidgetHostView, boolean z) {
        Bitmap render;
        CarWidgetProfile forProvider = appWidgetHostView == null ? null : CarWidgetProfile.forProvider(appWidgetHostView.getAppWidgetInfo());
        String[] rule = forProvider == null ? null : rule(forProvider.pkg);
        if (rule == null || appWidgetHostView.getWidth() <= 0 || appWidgetHostView.getHeight() <= 0) {
            return null;
        }
        try {
            Resources resourcesForApplication = appWidgetHostView.getContext().getPackageManager().getResourcesForApplication(forProvider.pkg);
            for (String str : rule[2].split("\\|")) {
                if (!named(appWidgetHostView, resourcesForApplication, forProvider.pkg, str).isEmpty()) {
                    return null;
                }
            }
            if (!rule[3].isEmpty() && named(appWidgetHostView, resourcesForApplication, forProvider.pkg, rule[3]).size() != 1) {
                return null;
            }
            ArrayList arrayList = new ArrayList();
            if (!rule[1].isEmpty()) {
                for (String str2 : rule[1].split("\\|")) {
                    for (View view : named(appWidgetHostView, resourcesForApplication, forProvider.pkg, str2)) {
                        if ((view instanceof ImageView) && usable((ImageView) view) && !arrayList.contains(view)) {
                            arrayList.add((ImageView) view);
                        }
                    }
                }
            } else {
                collectOwnerPhotos(appWidgetHostView, resourcesForApplication, arrayList, 0, appWidgetHostView.getWidth(), appWidgetHostView.getHeight());
            }
            if (arrayList.size() != 1 || (render = render((ImageView) arrayList.get(0), z)) == null) {
                return null;
            }
            if (rule[1].isEmpty()) {
                if (!hasClearCorner(render)) {
                    return null;
                }
            }
            return render;
        } catch (PackageManager.NameNotFoundException | RuntimeException e) {
            return null;
        }
    }

    private static List<View> named(View view, Resources resources, String str, String str2) {
        ArrayList arrayList = new ArrayList(2);
        if (str2.isEmpty()) {
            return arrayList;
        }
        int identifier = resources.getIdentifier(str2, "id", str);
        if (identifier != 0) {
            named(view, identifier, arrayList, 0);
        }
        return arrayList;
    }

    private static void named(View view, int i, List<View> list, int i2) {
        if (view.getVisibility() != 0 || i2 > 25 || list.size() > 1) {
            return;
        }
        if (view.getId() == i) {
            list.add(view);
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i3 = 0; i3 < viewGroup.getChildCount(); i3++) {
                named(viewGroup.getChildAt(i3), i, list, i2 + 1);
            }
        }
    }

    static boolean looksLikeCar(String str, int i, int i2, int i3, int i4) {
        if (i3 > 0 && i4 > 0) {
            double d = i;
            double d2 = i3;
            if (d >= 0.22d * d2) {
                double d3 = i2;
                double d4 = i4;
                if (d3 >= 0.17d * d4 && d >= 0.97d * d3 && d <= 4.5d * d3 && (d < d2 * 0.94d || d3 < d4 * 0.83d)) {
                    String lowerCase = str.toLowerCase(Locale.ROOT);
                    if (!lowerCase.contains("car") && !lowerCase.contains("vehicle") && !lowerCase.contains("model")) {
                        return false;
                    }
                    String[] strArr = {"bg", "background", "default", "nocar", "no_car", "placeholder", "fail", "error", "logo", "shadow", "mask", "icon", "lock", "window", "door", "charge", "battery", "refresh", "setting", "loading", "qr", "location", "fun", "progress", "name", "warning", "plate"};
                    for (int i5 = 0; i5 < 27; i5++) {
                        if (lowerCase.contains(strArr[i5])) {
                            return false;
                        }
                    }
                    return true;
                }
            }
        }
        return false;
    }

    private static void collectOwnerPhotos(View view, Resources resources, List<ImageView> list, int i, int i2, int i3) {
        if (view.getVisibility() != 0 || i > 25 || list.size() > 1) {
            return;
        }
        if ((view instanceof ImageView) && view.getId() != -1 && usable((ImageView) view)) {
            try {
                if (looksLikeCar(resources.getResourceEntryName(view.getId()), view.getWidth(), view.getHeight(), i2, i3)) {
                    list.add((ImageView) view);
                }
            } catch (Resources.NotFoundException e) {
            }
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i4 = 0; i4 < viewGroup.getChildCount(); i4++) {
                collectOwnerPhotos(viewGroup.getChildAt(i4), resources, list, i + 1, i2, i3);
            }
        }
    }

    private static boolean usable(ImageView imageView) {
        return imageView.getAlpha() > 0.0f && imageView.getDrawable() != null && imageView.getWidth() >= 20 && imageView.getHeight() >= 12;
    }

    private static Bitmap render(ImageView imageView, boolean z) {
        Bitmap bitmap;
        Drawable drawable = imageView.getDrawable();
        if (z && (drawable instanceof BitmapDrawable) && (bitmap = ((BitmapDrawable) drawable).getBitmap()) != null && !bitmap.isRecycled()) {
            return bitmap.copy(Bitmap.Config.ARGB_8888, false);
        }
        Rect copyBounds = drawable.copyBounds();
        int width = copyBounds.width();
        int height = copyBounds.height();
        if (width < 20 || height < 12 || width > height * 6 || height > width * 2) {
            return null;
        }
        float min = z ? 1.0f : Math.min(1.0f, Math.min(420.0f / width, 220.0f / height));
        Bitmap createBitmap = Bitmap.createBitmap(Math.max(1, Math.round(width * min)), Math.max(1, Math.round(height * min)), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        canvas.scale(min, min);
        canvas.translate(-copyBounds.left, -copyBounds.top);
        drawable.draw(canvas);
        return createBitmap;
    }

    private static boolean hasClearCorner(Bitmap bitmap) {
        int width = bitmap.getWidth() - 1;
        int height = bitmap.getHeight() - 1;
        int[] iArr = {bitmap.getPixel(0, 0), bitmap.getPixel(width, 0), bitmap.getPixel(0, height), bitmap.getPixel(width, height)};
        int i = 0;
        for (int i2 = 0; i2 < 4; i2++) {
            if ((iArr[i2] >>> 24) < 20) {
                i++;
            }
        }
        return i >= 2;
    }
}
