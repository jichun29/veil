package com.veil.rear;

import android.appwidget.AppWidgetHostView;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
final class CarWidgetIcons {
    CarWidgetIcons() {
    }

    static HorizontalScrollView strip(Context context) {
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(context);
        horizontalScrollView.addView(new LinearLayout(context), new FrameLayout.LayoutParams(-2, -2));
        horizontalScrollView.setVisibility(8);
        return horizontalScrollView;
    }

    static void update(AppWidgetHostView appWidgetHostView, HorizontalScrollView horizontalScrollView) {
        View view;
        Drawable drawable;
        ImageView imageView;
        if (horizontalScrollView == null) {
            return;
        }
        LinearLayout linearLayout = (LinearLayout) horizontalScrollView.getChildAt(0);
        CarWidgetProfile forProvider = appWidgetHostView == null ? null : CarWidgetProfile.forProvider(appWidgetHostView.getAppWidgetInfo());
        ArrayList arrayList = new ArrayList();
        if (forProvider != null) {
            try {
                Resources resourcesForApplication = horizontalScrollView.getContext().getPackageManager().getResourcesForApplication(forProvider.pkg);
                for (String[] strArr : CarWidgetIconData.SLOTS) {
                    if (forProvider.pkg.equals(strArr[0])) {
                        if (!strArr[5].isEmpty()) {
                            View one = one(appWidgetHostView, id(resourcesForApplication, forProvider.pkg, strArr[5]));
                            if (one instanceof AdapterView) {
                                AdapterView adapterView = (AdapterView) one;
                                int parseInt = Integer.parseInt(strArr[6]) - adapterView.getFirstVisiblePosition();
                                if (parseInt >= 0 && parseInt < adapterView.getChildCount()) {
                                    view = adapterView.getChildAt(parseInt);
                                }
                            }
                        } else {
                            view = appWidgetHostView;
                        }
                        View one2 = one(view, id(resourcesForApplication, forProvider.pkg, strArr[1]));
                        if (one2 != null && one(one2, id(resourcesForApplication, forProvider.pkg, strArr[4])) == null) {
                            View one3 = one(one2, id(resourcesForApplication, forProvider.pkg, strArr[3]));
                            View one4 = one(one2, id(resourcesForApplication, forProvider.pkg, strArr[2]));
                            if (!(one3 instanceof ImageView) || !(one4 instanceof ImageView) || one3 == one4) {
                                if (!(one3 instanceof ImageView)) {
                                    one3 = one4;
                                }
                                if ((one3 instanceof ImageView) && one3.isShown() && (drawable = ((ImageView) one3).getDrawable()) != null && !drawable.getBounds().isEmpty()) {
                                    arrayList.add((ImageView) one3);
                                }
                            }
                        }
                    }
                }
            } catch (PackageManager.NameNotFoundException e) {
            }
        }
        int max = Math.max(1, Math.round(horizontalScrollView.getResources().getDisplayMetrics().density * 35.0f));
        while (linearLayout.getChildCount() > arrayList.size()) {
            linearLayout.removeViewAt(linearLayout.getChildCount() - 1);
        }
        for (int i = 0; i < arrayList.size(); i++) {
            if (i < linearLayout.getChildCount()) {
                imageView = (ImageView) linearLayout.getChildAt(i);
            } else {
                ImageView imageView2 = new ImageView(horizontalScrollView.getContext());
                imageView2.setScaleType(ImageView.ScaleType.FIT_CENTER);
                int i2 = max / 5;
                imageView2.setPadding(i2, i2, i2, i2);
                linearLayout.addView(imageView2, new LinearLayout.LayoutParams(max, max));
                imageView = imageView2;
            }
            ImageView imageView3 = (ImageView) arrayList.get(i);
            Drawable drawable2 = imageView3.getDrawable();
            Rect copyBounds = drawable2.copyBounds();
            Bitmap createBitmap = Bitmap.createBitmap(max, max, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(createBitmap);
            float f = max;
            float min = Math.min(f / copyBounds.width(), f / copyBounds.height());
            canvas.translate((f - (copyBounds.width() * min)) / 2.0f, (f - (copyBounds.height() * min)) / 2.0f);
            canvas.scale(min, min);
            canvas.translate(-copyBounds.left, -copyBounds.top);
            try {
                drawable2.draw(canvas);
                imageView.setImageBitmap(createBitmap);
                imageView.setContentDescription(imageView3.getContentDescription());
            } catch (IllegalArgumentException e2) {
                imageView.setImageDrawable(null);
            }
        }
        horizontalScrollView.setVisibility(arrayList.isEmpty() ? 8 : 0);
    }

    private static int id(Resources resources, String str, String str2) {
        if (str2.isEmpty()) {
            return 0;
        }
        return resources.getIdentifier(str2, "id", str);
    }

    private static View one(View view, int i) {
        if (i == 0 || view == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList(2);
        collect(view, i, 0, arrayList);
        if (arrayList.size() != 1) {
            return null;
        }
        return (View) arrayList.get(0);
    }

    private static void collect(View view, int i, int i2, List<View> list) {
        if (view.getVisibility() != 0 || view.getAlpha() == 0.0f || i2 > 24 || list.size() > 1) {
            return;
        }
        if (view.getId() == i) {
            list.add(view);
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i3 = 0; i3 < viewGroup.getChildCount(); i3++) {
                collect(viewGroup.getChildAt(i3), i, i2 + 1, list);
            }
        }
    }
}
