package com.veil.rear;

import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetProviderInfo;
import android.content.res.Resources;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import android.widget.ViewAnimator;
import com.veil.rear.CarWidgetReadings;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
final class CarWidgetProfile {
    final String[] external;
    final int heightDp;
    final String label;
    final String pkg;
    final String provider;
    final int widthDp;
    private static final Pattern KM = Pattern.compile("(?<![\\d.,])\\d+(?:[.,]\\d+)?\\s*(?:km|公里|千米)(?![a-z])", 2);
    private static final Pattern NUMBER = Pattern.compile("\\d+(?:[.,]\\d+)?");
    private static final CarWidgetProfile[] PROFILES = {new CarWidgetProfile("领克", "com.lynkco.customer", "com.lynkco.vehicle.widget.ListWidgetProvider", 490, 184), new CarWidgetProfile("吉利银河", "com.geelygalaxy.customer", "com.geely.galaxy.car.weight.appwidget.WgProviderMiddle", 330, 110), new CarWidgetProfile("吉利汽车", "com.geely.consumer", "com.geely.consumer.carcontrol.widget.appwidget.Wg_Middle", 390, 110)};
    private static final CarWidgetProfile[] EXTRA = new CarWidgetProfile[CarWidgetData.ROWS.length];

    static {
        int i;
        for (int i2 = 0; i2 < EXTRA.length; i2++) {
            String[] strArr = CarWidgetData.ROWS[i2];
            CarWidgetProfile[] carWidgetProfileArr = EXTRA;
            String str = strArr[1];
            String str2 = strArr[2];
            String str3 = strArr[3];
            if ("zeekr".equals(strArr[0])) {
                i = 175;
            } else {
                i = "exeed".equals(strArr[0]) ? 325 : 145;
            }
            carWidgetProfileArr[i2] = new CarWidgetProfile(str, str2, str3, 390, i, strArr);
        }
    }

    static String nameOf(String str) {
        for (CarWidgetProfile carWidgetProfile : PROFILES) {
            if (carWidgetProfile.pkg.equals(str)) {
                return carWidgetProfile.label;
            }
        }
        for (CarWidgetProfile carWidgetProfile2 : EXTRA) {
            if (carWidgetProfile2.pkg.equals(str)) {
                return carWidgetProfile2.label;
            }
        }
        return null;
    }

    static int count() {
        return PROFILES.length + EXTRA.length;
    }

    private CarWidgetProfile(String str, String str2, String str3, int i, int i2) {
        this(str, str2, str3, i, i2, null);
    }

    private CarWidgetProfile(String str, String str2, String str3, int i, int i2, String[] strArr) {
        this.label = str;
        this.pkg = str2;
        this.provider = str3;
        this.widthDp = i;
        this.heightDp = i2;
        this.external = strArr;
    }

    static CarWidgetProfile forProvider(AppWidgetProviderInfo appWidgetProviderInfo) {
        if (appWidgetProviderInfo == null || appWidgetProviderInfo.provider == null) {
            return null;
        }
        return lookup(appWidgetProviderInfo.provider.getPackageName(), appWidgetProviderInfo.provider.getClassName());
    }

    static boolean supports(String str) {
        for (CarWidgetProfile carWidgetProfile : PROFILES) {
            if (carWidgetProfile.pkg.equals(str)) {
                return true;
            }
        }
        for (CarWidgetProfile carWidgetProfile2 : EXTRA) {
            if (carWidgetProfile2.pkg.equals(str)) {
                return true;
            }
        }
        return false;
    }

    static CarWidgetProfile lookup(String str, String str2) {
        for (CarWidgetProfile carWidgetProfile : PROFILES) {
            if (carWidgetProfile.pkg.equals(str) && carWidgetProfile.provider.equals(str2)) {
                return carWidgetProfile;
            }
        }
        for (CarWidgetProfile carWidgetProfile2 : EXTRA) {
            if (carWidgetProfile2.pkg.equals(str) && carWidgetProfile2.provider.equals(str2)) {
                return carWidgetProfile2;
            }
        }
        return null;
    }

    String summary(final AppWidgetHostView appWidgetHostView, final Resources resources) {
        String distance;
        String str;
        String str2;
        String text;
        String text2;
        String str3;
        String str4 = "";
        if (this.external != null) {
            for (String str5 : this.external[4].split("\\|")) {
                if (!str5.isEmpty() && visibleAny(appWidgetHostView, resources, str5)) {
                    return "";
                }
            }
            return CarWidgetReadings.format(this.external, new CarWidgetReadings.Fields() { // from class: com.veil.rear.CarWidgetProfile$$ExternalSyntheticLambda0
                @Override // com.veil.rear.CarWidgetReadings.Fields
                public final String text(String str6) {
                    return CarWidgetProfile.this.m13lambda$summary$0$comveilrearCarWidgetProfile(appWidgetHostView, resources, str6);
                }
            });
        }
        if (this.provider.endsWith(".ListWidgetProvider")) {
            distance = distance(text(appWidgetHostView, resources, "tv_mileage"), text(appWidgetHostView, resources, "txt_km"));
            String text3 = text(appWidgetHostView, resources, "tv_electricity");
            str3 = text(appWidgetHostView, resources, "txt_bar");
            text = text(appWidgetHostView, resources, "time");
            text2 = text(appWidgetHostView, resources, "condition_txt");
            str2 = "";
            str4 = text3;
            str = str2;
        } else if (this.provider.endsWith(".WgProviderMiddle")) {
            if (shown(field(appWidgetHostView, resources, "wg_middle_init"), appWidgetHostView)) {
                return "";
            }
            distance = distance(text(appWidgetHostView, resources, "wg_tv_mileage"), text(appWidgetHostView, resources, "wg_tv_mileage_unit"));
            String regionDistance = regionDistance(appWidgetHostView, resources, "wg_energy_container_electric", "wg_energy_bar_electric");
            String regionDistance2 = regionDistance(appWidgetHostView, resources, "wg_energy_container_oil", "wg_energy_bar_oil");
            text = text(appWidgetHostView, resources, "wg_tv_update_time");
            text2 = text(appWidgetHostView, resources, "wg_tv_warn_text");
            str3 = regionDistance2;
            str2 = "";
            str4 = regionDistance;
            str = str2;
        } else {
            distance = distance(text(appWidgetHostView, resources, "wg_middle_text_mileage"), text(appWidgetHostView, resources, "wg_middle_text_mileage_km"));
            String[] geely = CarWidgetReadings.geely(distance, regionPercent(appWidgetHostView, resources, "wg_energy_container_oil"), regionPercent(appWidgetHostView, resources, "wg_energy_container_electric"));
            str = geely[0];
            str2 = geely[1];
            text = text(appWidgetHostView, resources, "wg_tv_update_time");
            text2 = text(appWidgetHostView, resources, "wg_tv_warn_text");
            str3 = "";
        }
        StringBuilder sb = new StringBuilder();
        add(sb, "总续航", distance);
        add(sb, "纯电", str4);
        add(sb, "燃油", str3);
        add(sb, "电量", str2);
        add(sb, "油量", str);
        add(sb, "卡片时间", text);
        add(sb, "状态", text2);
        return sb.toString();
    }

    String charge(View view, Resources resources) {
        String str = this.external != null ? this.external[12] + "|" + this.external[13] : "condition_ll|condition_txt|wg_alarm_container|wg_tv_warn_text";
        ArrayList arrayList = new ArrayList();
        for (String str2 : str.split("\\|")) {
            View field = str2.isEmpty() ? null : field(view, resources, str2);
            if (field != null && shown(field, view)) {
                collectNotes(field, arrayList, 0);
            }
        }
        return CarWidgetCharge.pick(arrayList);
    }

    private static void collectNotes(View view, List<String> list, int i) {
        if (i > 10) {
            return;
        }
        if (view instanceof TextView) {
            list.add(((TextView) view).getText().toString().trim());
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            boolean z = view instanceof ViewAnimator;
            for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                if (z || viewGroup.getChildAt(i2).getVisibility() == 0) {
                    collectNotes(viewGroup.getChildAt(i2), list, i + 1);
                }
            }
        }
    }

    static String distance(String str, String str2) {
        return CarWidgetReadings.distance(str, str2);
    }

    private boolean visibleAny(View view, Resources resources, String str) {
        int identifier = resources.getIdentifier(str, "id", this.pkg);
        return identifier != 0 && visibleAny(view, view, identifier, 0);
    }

    private static boolean visibleAny(View view, View view2, int i, int i2) {
        if (i2 > 25 || !shown(view, view2)) {
            return false;
        }
        if (view.getId() == i) {
            return true;
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i3 = 0; i3 < viewGroup.getChildCount(); i3++) {
                if (visibleAny(viewGroup.getChildAt(i3), view2, i, i2 + 1)) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: externalText, reason: merged with bridge method [inline-methods] */
    public String m13lambda$summary$0$comveilrearCarWidgetProfile(View view, Resources resources, String str) {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (String str2 : str.split("\\|")) {
            if (!str2.isEmpty()) {
                int identifier = resources.getIdentifier(str2, "id", this.pkg);
                if (identifier != 0) {
                    collectText(view, view, identifier, linkedHashSet, 0);
                }
                if (linkedHashSet.size() > 1) {
                    return "";
                }
            }
        }
        return linkedHashSet.size() == 1 ? (String) linkedHashSet.iterator().next() : "";
    }

    private static void collectText(View view, View view2, int i, Set<String> set, int i2) {
        if (i2 > 25 || set.size() > 1 || !shown(view, view2)) {
            return;
        }
        if (view.getId() == i && (view instanceof TextView)) {
            String trim = ((TextView) view).getText().toString().trim();
            if (!trim.isEmpty() && trim.length() <= 48 && !trim.matches("[-—–]+")) {
                set.add(trim);
            }
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i3 = 0; i3 < viewGroup.getChildCount(); i3++) {
                collectText(viewGroup.getChildAt(i3), view2, i, set, i2 + 1);
            }
        }
    }

    private String regionPercent(View view, Resources resources, String str) {
        View field = field(view, resources, str);
        if (!shown(field, view)) {
            return "";
        }
        View field2 = field(field, resources, "wg_tv_energy_percent");
        View field3 = field(field, resources, "wg_tv_energy_percent_unit");
        if ((field2 instanceof TextView) && shown(field2, view)) {
            return CarWidgetReadings.percent(((TextView) field2).getText().toString().trim(), field3 instanceof TextView ? ((TextView) field3).getText().toString().trim() : "");
        }
        return "";
    }

    private String regionDistance(View view, Resources resources, String str, String str2) {
        View field = field(view, resources, str);
        if (!shown(field, view)) {
            field = field(view, resources, str2);
        }
        if (!shown(field, view)) {
            return "";
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        collectRanges(field, view, linkedHashSet, 0);
        return linkedHashSet.size() == 1 ? (String) linkedHashSet.iterator().next() : "";
    }

    private static void collectRanges(View view, View view2, Set<String> set, int i) {
        if (i > 10 || !shown(view, view2) || set.size() > 1) {
            return;
        }
        if (view instanceof TextView) {
            Matcher matcher = KM.matcher(((TextView) view).getText());
            while (matcher.find()) {
                set.add(matcher.group().trim());
            }
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            String str = "";
            int i2 = 0;
            int i3 = 0;
            String str2 = "";
            for (int i4 = 0; i4 < viewGroup.getChildCount(); i4++) {
                View childAt = viewGroup.getChildAt(i4);
                if ((childAt instanceof TextView) && shown(childAt, view2)) {
                    String trim = ((TextView) childAt).getText().toString().trim();
                    if (NUMBER.matcher(trim).matches()) {
                        i2++;
                        str = trim;
                    }
                    if (trim.matches("(?i)km|公里|千米")) {
                        i3++;
                        str2 = trim;
                    }
                }
                collectRanges(childAt, view2, set, i + 1);
            }
            if (i2 != 1 || i3 != 1) {
                return;
            }
            set.add(distance(str, str2));
        }
    }

    private View field(View view, Resources resources, String str) {
        int identifier = resources.getIdentifier(str, "id", this.pkg);
        if (identifier == 0) {
            return null;
        }
        return view.findViewById(identifier);
    }

    private String text(View view, Resources resources, String str) {
        View field = field(view, resources, str);
        return ((field instanceof TextView) && shown(field, view)) ? ((TextView) field).getText().toString().trim() : "";
    }

    private static boolean shown(View view, View view2) {
        while (view != null && view.getVisibility() == 0) {
            if (view == view2) {
                return true;
            }
            view = view.getParent() instanceof View ? (View) view.getParent() : null;
        }
        return false;
    }

    private static void add(StringBuilder sb, String str, String str2) {
        if (str2.isEmpty() || str2.matches("[-—–]+") || str2.length() > 40) {
            return;
        }
        if (sb.length() > 0) {
            sb.append('\n');
        }
        sb.append(str).append("：").append(str2);
    }
}
