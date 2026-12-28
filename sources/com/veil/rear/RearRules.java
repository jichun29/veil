package com.veil.rear;

import android.graphics.Rect;
import android.view.accessibility.AccessibilityNodeInfo;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class RearRules {
    private static final String PLACED = "range|unit|updated|park";
    final String controls;
    final JSONArray features;
    private final Map<String, Boolean> lit = new HashMap();
    final String pkg;

    interface Page {
        AccessibilityNodeInfo get();
    }

    /* JADX WARN: Type inference failed for: r0v4, types: [boolean] */
    RearRules(String str, String str2) throws JSONException {
        JSONObject jSONObject = new JSONObject(str);
        this.pkg = jSONObject.getString("package");
        JSONArray jSONArray = jSONObject.getJSONArray("features");
        this.features = new JSONArray();
        this.controls = jSONObject.optString("controls");
        if (!this.controls.matches("[a-zA-Z0-9_]{0,64}")) {
            throw new JSONException("按钮父节点无效");
        }
        if (!this.pkg.equals(str2) || jSONObject.getInt("version") != 1 || jSONArray.length() < this.controls.isEmpty() || jSONArray.length() > 64) {
            throw new JSONException("应用、版本或功能数量不匹配");
        }
        HashSet hashSet = new HashSet();
        HashSet hashSet2 = new HashSet();
        HashSet hashSet3 = new HashSet();
        int i = 0;
        for (int i2 = 0; i2 < jSONArray.length(); i2++) {
            JSONObject jSONObject2 = jSONArray.getJSONObject(i2);
            if ("button".equals(jSONObject2.optString("type")) || readable(jSONObject2)) {
                String string = jSONObject2.getString("key");
                String string2 = jSONObject2.getString("name");
                String optString = jSONObject2.optString("vid");
                if (!string.matches("[a-z][a-z0-9_]{0,47}") || !hashSet.add(string) || !string2.matches("[^|\\p{Cntrl}]{1,24}") || !optString.matches("[a-zA-Z0-9_]*") || (optString.isEmpty() && jSONObject2.optString("text").isEmpty() && jSONObject2.optString("desc").isEmpty())) {
                    throw new JSONException("无效或重复的功能 " + string);
                }
                if (!"value".equals(jSONObject2.getString("type"))) {
                    if (!"button".equals(jSONObject2.getString("type")) || (i = i + 1) > 32 || !hashSet3.add(string2) || !jSONObject2.optString("state", "none").matches("none|checked|selected|control") || !jSONObject2.optString("scroll", "none").matches("none|auto|forward|backward")) {
                        throw new JSONException("按钮配置无效，最多32个且名称不能重复");
                    }
                } else {
                    String string3 = jSONObject2.getString("slot");
                    if (string3.matches(PLACED) && !hashSet2.add(string3)) {
                        throw new JSONException("数据位置重复");
                    }
                }
                this.features.put(jSONObject2);
            }
        }
    }

    private static boolean readable(JSONObject jSONObject) {
        return "value".equals(jSONObject.optString("type")) && jSONObject.optString("slot").matches("[a-z][a-z0-9_]{0,23}") && jSONObject.optString("extract").matches("text|desc");
    }

    private String reading(AccessibilityNodeInfo accessibilityNodeInfo, JSONObject jSONObject) {
        List<AccessibilityNodeInfo> findAccessibilityNodeInfosByViewId;
        String optString = jSONObject.optString("vid");
        String optString2 = jSONObject.optString("text");
        String optString3 = jSONObject.optString("desc");
        if (optString.isEmpty()) {
            findAccessibilityNodeInfosByViewId = accessibilityNodeInfo.findAccessibilityNodeInfosByText(optString2.isEmpty() ? optString3 : optString2);
        } else {
            findAccessibilityNodeInfosByViewId = accessibilityNodeInfo.findAccessibilityNodeInfosByViewId(this.pkg + ":id/" + optString);
        }
        Iterator<AccessibilityNodeInfo> it = findAccessibilityNodeInfosByViewId.iterator();
        CharSequence charSequence = null;
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            AccessibilityNodeInfo next = it.next();
            if (this.pkg.contentEquals(String.valueOf(next.getPackageName())) && (optString2.isEmpty() || optString2.equals(String.valueOf(next.getText())))) {
                if (optString3.isEmpty() || optString3.equals(String.valueOf(next.getContentDescription()))) {
                    CharSequence contentDescription = "desc".equals(jSONObject.optString("extract")) ? next.getContentDescription() : next.getText();
                    if (blank(contentDescription)) {
                        continue;
                    } else {
                        if (next.isVisibleToUser()) {
                            charSequence = contentDescription;
                            break;
                        }
                        if (charSequence == null) {
                            charSequence = contentDescription;
                        }
                    }
                }
            }
        }
        if (charSequence == null) {
            return "";
        }
        return charSequence.toString().trim() + jSONObject.optString("suffix");
    }

    static boolean blank(CharSequence charSequence) {
        return charSequence == null || charSequence.toString().trim().matches("([-—–]+\\s*(km|公里|L|%|℃|°C)?)?");
    }

    static boolean usable(AccessibilityNodeInfo accessibilityNodeInfo) {
        return accessibilityNodeInfo != null && accessibilityNodeInfo.isVisibleToUser() && accessibilityNodeInfo.isEnabled();
    }

    AccessibilityNodeInfo find(AccessibilityNodeInfo accessibilityNodeInfo, JSONObject jSONObject) {
        List<AccessibilityNodeInfo> findAccessibilityNodeInfosByViewId;
        String optString = jSONObject.optString("vid");
        String optString2 = jSONObject.optString("text");
        String optString3 = jSONObject.optString("desc");
        if (optString.isEmpty()) {
            findAccessibilityNodeInfosByViewId = accessibilityNodeInfo.findAccessibilityNodeInfosByText(optString2.isEmpty() ? optString3 : optString2);
        } else {
            findAccessibilityNodeInfosByViewId = accessibilityNodeInfo.findAccessibilityNodeInfosByViewId(this.pkg + ":id/" + optString);
        }
        AccessibilityNodeInfo accessibilityNodeInfo2 = null;
        for (AccessibilityNodeInfo accessibilityNodeInfo3 : findAccessibilityNodeInfosByViewId) {
            if (this.pkg.contentEquals(String.valueOf(accessibilityNodeInfo3.getPackageName())) && accessibilityNodeInfo3.isVisibleToUser() && (optString2.isEmpty() || optString2.equals(String.valueOf(accessibilityNodeInfo3.getText())))) {
                if (optString3.isEmpty() || optString3.equals(String.valueOf(accessibilityNodeInfo3.getContentDescription()))) {
                    if (accessibilityNodeInfo2 != null) {
                        throw new IllegalStateException("匹配不唯一");
                    }
                    accessibilityNodeInfo2 = accessibilityNodeInfo3;
                }
            }
        }
        return accessibilityNodeInfo2;
    }

    AccessibilityNodeInfo target(AccessibilityNodeInfo accessibilityNodeInfo) {
        int i = 0;
        while (i < 6 && usable(accessibilityNodeInfo) && this.pkg.equals(String.valueOf(accessibilityNodeInfo.getPackageName()))) {
            if (accessibilityNodeInfo.isClickable()) {
                return accessibilityNodeInfo;
            }
            i++;
            accessibilityNodeInfo = accessibilityNodeInfo.getParent();
        }
        return null;
    }

    boolean busy(AccessibilityNodeInfo accessibilityNodeInfo) {
        Iterator<AccessibilityNodeInfo> it = accessibilityNodeInfo.findAccessibilityNodeInfosByViewId(this.pkg + ":id/progress_bar").iterator();
        while (it.hasNext()) {
            if (it.next().isVisibleToUser()) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    void read(AccessibilityNodeInfo accessibilityNodeInfo, JSONObject jSONObject, int i) throws JSONException {
        AccessibilityNodeInfo accessibilityNodeInfo2;
        boolean z;
        char c;
        boolean isChecked;
        AccessibilityNodeInfo accessibilityNodeInfo3 = accessibilityNodeInfo;
        JSONArray jSONArray = new JSONArray();
        JSONArray jSONArray2 = new JSONArray();
        int i2 = 0;
        IconColor iconColor = null;
        boolean z2 = false;
        while (i2 < this.features.length()) {
            JSONObject jSONObject2 = this.features.getJSONObject(i2);
            if ("value".equals(jSONObject2.getString("type"))) {
                String reading = reading(accessibilityNodeInfo3, jSONObject2);
                if (jSONObject2.getString("slot").matches(PLACED)) {
                    jSONObject.put(jSONObject2.getString("slot"), reading);
                } else if (!reading.isEmpty()) {
                    jSONArray2.put(new JSONObject().put("name", jSONObject2.getString("name")).put("text", reading).put("icon", jSONObject2.optString("icon")));
                }
            } else {
                try {
                    accessibilityNodeInfo2 = find(accessibilityNodeInfo3, jSONObject2);
                    z = false;
                } catch (IllegalStateException e) {
                    accessibilityNodeInfo2 = null;
                    z = true;
                }
                AccessibilityNodeInfo target = target(accessibilityNodeInfo2);
                JSONObject put = new JSONObject().put("label", jSONObject2.getString("name")).put("key", jSONObject2.getString("key")).put("available", (target == null && (z || accessibilityNodeInfo2 != null || "none".equals(jSONObject2.optString("scroll", "none")))) ? false : true);
                if (target == null) {
                    if (this.lit.containsKey(jSONObject2.getString("key"))) {
                        put.put("on", this.lit.get(jSONObject2.getString("key")));
                    }
                } else {
                    put.put("busy", busy(target));
                    String optString = jSONObject2.optString("state");
                    switch (optString.hashCode()) {
                        case 742313895:
                            if (optString.equals("checked")) {
                                c = 0;
                                break;
                            }
                            c = 65535;
                            break;
                        case 951543133:
                            if (optString.equals("control")) {
                                c = 2;
                                break;
                            }
                            c = 65535;
                            break;
                        case 1191572123:
                            if (optString.equals("selected")) {
                                c = 1;
                                break;
                            }
                            c = 65535;
                            break;
                        default:
                            c = 65535;
                            break;
                    }
                    switch (c) {
                        case 0:
                            if (accessibilityNodeInfo2.isCheckable()) {
                                isChecked = accessibilityNodeInfo2.isChecked();
                            } else if (target.isCheckable()) {
                                isChecked = target.isChecked();
                            }
                            put.put("on", isChecked);
                            break;
                        case 1:
                            put.put("on", accessibilityNodeInfo2.isSelected() || target.isSelected());
                            break;
                        case 2:
                            boolean isSelected = target.isSelected();
                            String[] strArr = {"control_image", "iv_car_control_item"};
                            int i3 = 0;
                            for (int i4 = 2; i3 < i4; i4 = 2) {
                                boolean z3 = isSelected;
                                String[] strArr2 = strArr;
                                Iterator<AccessibilityNodeInfo> it = target.findAccessibilityNodeInfosByViewId(this.pkg + ":id/" + strArr[i3]).iterator();
                                while (it.hasNext()) {
                                    z3 |= it.next().isSelected();
                                }
                                i3++;
                                isSelected = z3;
                                strArr = strArr2;
                            }
                            boolean z4 = isSelected;
                            boolean z5 = z4;
                            for (AccessibilityNodeInfo accessibilityNodeInfo4 : target.findAccessibilityNodeInfosByViewId(this.pkg + ":id/iv_car_control_item")) {
                                if (accessibilityNodeInfo4.isVisibleToUser()) {
                                    if (!z2) {
                                        iconColor = IconColor.capture(i);
                                        z2 = true;
                                    }
                                    Boolean coloured = iconColor == null ? null : iconColor.coloured(accessibilityNodeInfo4);
                                    if (coloured != null) {
                                        this.lit.put(jSONObject2.getString("key"), coloured);
                                    }
                                    z5 |= this.lit.getOrDefault(jSONObject2.getString("key"), false).booleanValue();
                                }
                            }
                            put.put("on", z5);
                            break;
                    }
                }
                jSONArray.put(put);
            }
            i2++;
            accessibilityNodeInfo3 = accessibilityNodeInfo;
        }
        jSONObject.put("readings", jSONArray2);
        if (jSONArray.length() > 0) {
            jSONObject.put("controls", jSONArray);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v6 */
    /* JADX WARN: Type inference failed for: r4v7, types: [int] */
    /* JADX WARN: Type inference failed for: r4v9 */
    boolean trigger(String str, Page page, boolean z, int i) throws Exception {
        Iterator<AccessibilityNodeInfo> it;
        RearRules rearRules = this;
        boolean z2 = false;
        int i2 = 0;
        while (i2 < rearRules.features.length()) {
            JSONObject jSONObject = rearRules.features.getJSONObject(i2);
            if (str.equals(jSONObject.getString("key")) && "button".equals(jSONObject.getString("type"))) {
                for (?? r4 = z2; r4 <= 3; r4++) {
                    AccessibilityNodeInfo accessibilityNodeInfo = page.get();
                    if (accessibilityNodeInfo == null) {
                        return z2;
                    }
                    if (!rearRules.pkg.equals(String.valueOf(accessibilityNodeInfo.getPackageName()))) {
                        return z2;
                    }
                    AccessibilityNodeInfo find = rearRules.find(accessibilityNodeInfo, jSONObject);
                    if (find != null) {
                        AccessibilityNodeInfo target = rearRules.target(find);
                        if (target == null || rearRules.busy(target) || !target.refresh() || !usable(target) || !target.isClickable()) {
                            return z2;
                        }
                        if (z || target.performAction(16)) {
                            return true;
                        }
                        return z2;
                    }
                    String optString = jSONObject.optString("scroll", "none");
                    if (r4 == 3 || optString.equals("none")) {
                        return false;
                    }
                    AccessibilityNodeInfo pager = UiDump.pager(accessibilityNodeInfo, rearRules.pkg, rearRules.controls);
                    if (z) {
                        System.out.println("LIST " + usable(pager));
                    }
                    if (!usable(pager)) {
                        return z2;
                    }
                    if (optString.equals("auto")) {
                        Rect rect = new Rect();
                        Rect rect2 = new Rect();
                        pager.getBoundsInScreen(rect);
                        if (jSONObject.optString("text").isEmpty()) {
                            return z2;
                        }
                        if (jSONObject.optString("vid").isEmpty()) {
                            return z2;
                        }
                        Iterator<AccessibilityNodeInfo> it2 = accessibilityNodeInfo.findAccessibilityNodeInfosByViewId(rearRules.pkg + ":id/" + jSONObject.optString("vid")).iterator();
                        while (it2.hasNext()) {
                            AccessibilityNodeInfo next = it2.next();
                            if (jSONObject.optString("text").equals(String.valueOf(next.getText()))) {
                                next.getBoundsInScreen(rect2);
                                if (z) {
                                    it = it2;
                                    System.out.println("ITEM " + String.valueOf(rect2) + " BOX " + String.valueOf(rect));
                                } else {
                                    it = it2;
                                }
                                if (rect2.left >= rect.right) {
                                    optString = "forward";
                                } else if (rect2.right <= rect.left) {
                                    optString = "backward";
                                }
                                it2 = it;
                            }
                        }
                        if (optString.equals("auto")) {
                            return false;
                        }
                    }
                    boolean equals = optString.equals("forward");
                    if (!pager.performAction(equals ? 4096 : 8192)) {
                        Rect rect3 = new Rect();
                        pager.getBoundsInScreen(rect3);
                        if (rect3.width() < 200 || rect3.height() < 40 || page.get() == null) {
                            return false;
                        }
                        int width = (rect3.width() / 3) * (equals ? 1 : -1);
                        String valueOf = String.valueOf(rect3.centerY());
                        if (new ProcessBuilder("input", "-d", String.valueOf(i), "swipe", String.valueOf(rect3.centerX() + width), valueOf, String.valueOf(rect3.centerX() - width), valueOf, "300").start().waitFor() != 0) {
                            return false;
                        }
                    }
                    Thread.sleep(650L);
                    rearRules = this;
                    z2 = false;
                }
            }
            i2++;
            z2 = z2;
            rearRules = this;
        }
        return z2;
    }
}
