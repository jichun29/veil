package com.veil.rear;

import android.appwidget.AppWidgetHostView;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ImageView;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
final class CarWidgetButtons {
    private static final int ICON = 128;
    private final Map<String, Bitmap> seen = new HashMap();

    CarWidgetButtons() {
    }

    static final class Button {
        final boolean busy;
        final boolean enabled;
        final Bitmap icon;
        final String key;
        final String label;
        private final View target;
        boolean waiting;

        private Button(String str, String str2, Bitmap bitmap, View view, boolean z) {
            this.key = str;
            this.label = str2;
            this.icon = bitmap;
            this.target = view;
            this.busy = z;
            this.enabled = (view == null || z) ? false : true;
        }

        static Button waiting(String str, String str2, Bitmap bitmap) {
            Button button = new Button(str, str2, bitmap, null, false);
            button.waiting = true;
            return button;
        }
    }

    static final class Prompt {
        final String title;

        private Prompt(String str) {
            this.title = str;
        }
    }

    static Resources resources(Context context, String str) {
        try {
            return context.getPackageManager().getResourcesForApplication(str);
        } catch (PackageManager.NameNotFoundException e) {
            return null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:37:0x00f0  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0103  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x011b  */
    /* JADX WARN: Removed duplicated region for block: B:64:0x0152 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0109  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    java.util.List<com.veil.rear.CarWidgetButtons.Button> read(android.appwidget.AppWidgetHostView r25) {
        /*
            Method dump skipped, instructions count: 345
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.CarWidgetButtons.read(android.appwidget.AppWidgetHostView):java.util.List");
    }

    static List<Button> fill(List<Button> list, List<Button> list2) {
        if (list.size() >= list2.size()) {
            return list;
        }
        ArrayList arrayList = new ArrayList(list2);
        for (Button button : list) {
            int i = -1;
            for (int i2 = 0; i2 < list2.size(); i2++) {
                if (list2.get(i2).key.equals(button.key)) {
                    i = i2;
                }
            }
            if (i < 0) {
                return list;
            }
            arrayList.set(i, button);
        }
        return arrayList;
    }

    boolean click(AppWidgetHostView appWidgetHostView, String str, Bitmap bitmap) {
        for (Button button : read(appWidgetHostView)) {
            if (button.key.equals(str)) {
                if (button.enabled && bitmap != null && bitmap.sameAs(button.icon)) {
                    return press(button.target);
                }
                return false;
            }
        }
        return false;
    }

    private static String[] actions(AppWidgetHostView appWidgetHostView) {
        CarWidgetProfile forProvider = appWidgetHostView == null ? null : CarWidgetProfile.forProvider(appWidgetHostView.getAppWidgetInfo());
        if (forProvider != null) {
            for (String[] strArr : CarWidgetActionData.ROWS) {
                if (strArr[0].equals(forProvider.pkg)) {
                    return strArr;
                }
            }
        }
        return null;
    }

    static boolean refresh(AppWidgetHostView appWidgetHostView) {
        String[] actions = actions(appWidgetHostView);
        Resources resources = actions == null ? null : resources(appWidgetHostView.getContext(), actions[0]);
        if (resources == null) {
            return false;
        }
        for (String str : actions[1].split("\\|")) {
            View one = one(appWidgetHostView, id(resources, actions[0], str));
            if (clickable(one, appWidgetHostView)) {
                return one.performClick();
            }
        }
        return false;
    }

    static Prompt prompt(AppWidgetHostView appWidgetHostView) {
        String[] actions = actions(appWidgetHostView);
        Resources resources = (actions == null || actions[2].isEmpty()) ? null : resources(appWidgetHostView.getContext(), actions[0]);
        View one = resources == null ? null : one(appWidgetHostView, id(resources, actions[0], actions[2]));
        if (one == null || !clickable(one(one, id(resources, actions[0], actions[4])), appWidgetHostView)) {
            return null;
        }
        View one2 = one(one, id(resources, actions[0], actions[3]));
        return new Prompt(one2 instanceof TextView ? ((TextView) one2).getText().toString().trim() : "");
    }

    static boolean answer(AppWidgetHostView appWidgetHostView, String str, boolean z) {
        Prompt prompt = prompt(appWidgetHostView);
        if (prompt == null || !prompt.title.equals(str)) {
            return false;
        }
        String[] actions = actions(appWidgetHostView);
        Resources resources = resources(appWidgetHostView.getContext(), actions[0]);
        View one = one(one(appWidgetHostView, id(resources, actions[0], actions[2])), id(resources, actions[0], actions[z ? (char) 4 : (char) 5]));
        return clickable(one, appWidgetHostView) && one.performClick();
    }

    private static boolean press(View view) {
        AdapterView adapterView;
        int positionForView;
        return (view.isClickable() && view.hasOnClickListeners()) ? view.performClick() : (view.getParent() instanceof AdapterView) && (positionForView = (adapterView = (AdapterView) view.getParent()).getPositionForView(view)) != -1 && adapterView.performItemClick(view, positionForView, adapterView.getItemIdAtPosition(positionForView));
    }

    private static boolean clickable(View view, View view2) {
        if (view == null || !view.isClickable() || !view.hasOnClickListeners()) {
            return false;
        }
        while (view != null && view.isEnabled() && view.getVisibility() == 0) {
            if (view == view2) {
                return true;
            }
            view = view.getParent() instanceof View ? (View) view.getParent() : null;
        }
        return false;
    }

    private static View onlyClickable(View view, View view2) {
        ArrayList arrayList = new ArrayList(2);
        clickables(view, view2, arrayList);
        if (arrayList.size() == 1) {
            return (View) arrayList.get(0);
        }
        return null;
    }

    private static void clickables(View view, View view2, List<View> list) {
        if (clickable(view, view2)) {
            list.add(view);
        }
        if (!(view instanceof ViewGroup)) {
            return;
        }
        int i = 0;
        while (true) {
            ViewGroup viewGroup = (ViewGroup) view;
            if (i >= viewGroup.getChildCount()) {
                return;
            }
            clickables(viewGroup.getChildAt(i), view2, list);
            i++;
        }
    }

    private static String name(View view, View view2) {
        CharSequence contentDescription = (view == null || view.getContentDescription() == null) ? view2.getContentDescription() : view.getContentDescription();
        String trim = contentDescription == null ? "" : contentDescription.toString().trim();
        return trim.length() > 12 ? "" : trim;
    }

    private static Bitmap draw(ImageView imageView) {
        Drawable drawable = imageView.isShown() ? imageView.getDrawable() : null;
        if (drawable == null || drawable.getBounds().isEmpty()) {
            return null;
        }
        Rect copyBounds = drawable.copyBounds();
        return draw(drawable, Math.min(128.0f / copyBounds.width(), 128.0f / copyBounds.height()), copyBounds.exactCenterX(), copyBounds.exactCenterY());
    }

    private static Bitmap draw(Drawable drawable, float f, float f2, float f3) {
        Bitmap createBitmap = Bitmap.createBitmap(ICON, ICON, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        canvas.translate(64.0f, 64.0f);
        canvas.scale(f, f);
        canvas.translate(-f2, -f3);
        try {
            drawable.draw(canvas);
            return createBitmap;
        } catch (IllegalArgumentException e) {
            return null;
        }
    }

    static boolean plain(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int i = width * height;
        int[] iArr = new int[i];
        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            int i4 = iArr[i3];
            if ((i4 >>> 24) >= ICON) {
                i2++;
                int red = Color.red(i4);
                int green = Color.green(i4);
                int blue = Color.blue(i4);
                if (Math.max(red, Math.max(green, blue)) - Math.min(red, Math.min(green, blue)) > 40) {
                    return false;
                }
            }
        }
        return ((float) i2) < ((float) i) * 0.55f;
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
        collect(view, view, i, 0, arrayList);
        if (arrayList.size() != 1) {
            return null;
        }
        return (View) arrayList.get(0);
    }

    private static void collect(View view, View view2, int i, int i2, List<View> list) {
        if (view.getVisibility() == 0) {
            if ((view != view2 && view.getAlpha() == 0.0f) || i2 > 24 || list.size() > 1) {
                return;
            }
            if (view.getId() == i) {
                list.add(view);
            }
            if (view instanceof ViewGroup) {
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i3 = 0; i3 < viewGroup.getChildCount(); i3++) {
                    collect(viewGroup.getChildAt(i3), view2, i, i2 + 1, list);
                }
            }
        }
    }
}
