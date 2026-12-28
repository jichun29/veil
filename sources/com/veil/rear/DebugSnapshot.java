package com.veil.rear;

import android.app.UiAutomation;
import android.graphics.Rect;
import android.util.Base64;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityWindowInfo;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class DebugSnapshot {
    static final String APP = "com.veil.app";
    static final String CAR = "com.lynkco.customer";

    DebugSnapshot() {
    }

    static void walk(AccessibilityNodeInfo accessibilityNodeInfo, JSONArray jSONArray, int i, int i2, int i3) throws Exception {
        if (i3 > 80 || jSONArray.length() >= 4500) {
            throw new IOException("页面节点过多");
        }
        Rect rect = new Rect();
        accessibilityNodeInfo.getBoundsInScreen(rect);
        String viewIdResourceName = accessibilityNodeInfo.getViewIdResourceName();
        JSONObject put = new JSONObject().put("name", String.valueOf(accessibilityNodeInfo.getClassName())).put("index", i2).put("depth", i3).put("left", rect.left).put("top", rect.top).put("right", rect.right).put("bottom", rect.bottom).put("width", rect.width()).put("height", rect.height()).put("isSelected", accessibilityNodeInfo.isSelected()).put("isEnabled", accessibilityNodeInfo.isEnabled()).put("isClickable", accessibilityNodeInfo.isClickable()).put("isLongClickable", accessibilityNodeInfo.isLongClickable()).put("isVisibleToUser", accessibilityNodeInfo.isVisibleToUser()).put("isCheckable", accessibilityNodeInfo.isCheckable()).put("isChecked", accessibilityNodeInfo.isChecked()).put("isScrollable", accessibilityNodeInfo.isScrollable()).put("childCount", accessibilityNodeInfo.getChildCount());
        if (viewIdResourceName != null) {
            put.put("id", viewIdResourceName).put("vid", viewIdResourceName.substring(viewIdResourceName.lastIndexOf(47) + 1));
        }
        if (!accessibilityNodeInfo.isPassword()) {
            if (accessibilityNodeInfo.getText() != null) {
                put.put("text", accessibilityNodeInfo.getText().toString()).put("textLen", accessibilityNodeInfo.getText().length());
            }
            if (accessibilityNodeInfo.getContentDescription() != null) {
                put.put("desc", accessibilityNodeInfo.getContentDescription().toString()).put("descLen", accessibilityNodeInfo.getContentDescription().length());
            }
            if (accessibilityNodeInfo.getStateDescription() != null) {
                put.put("stateDescription", accessibilityNodeInfo.getStateDescription().toString());
            }
        }
        int length = jSONArray.length();
        jSONArray.put(new JSONObject().put("id", length).put("pid", i).put("attr", put));
        for (int i4 = 0; i4 < accessibilityNodeInfo.getChildCount(); i4++) {
            AccessibilityNodeInfo child = accessibilityNodeInfo.getChild(i4);
            if (child != null) {
                walk(child, jSONArray, length, i4, i3 + 1);
            }
        }
    }

    static AccessibilityNodeInfo root(UiAutomation uiAutomation, int i, String str) throws Exception {
        List<AccessibilityWindowInfo> list = uiAutomation.getWindowsOnAllDisplays().get(i);
        if (list == null) {
            throw new IOException("屏幕不可用");
        }
        AccessibilityWindowInfo accessibilityWindowInfo = null;
        for (AccessibilityWindowInfo accessibilityWindowInfo2 : list) {
            if (accessibilityWindowInfo2.getType() == 1 && (accessibilityWindowInfo == null || accessibilityWindowInfo2.getLayer() > accessibilityWindowInfo.getLayer())) {
                accessibilityWindowInfo = accessibilityWindowInfo2;
            }
        }
        AccessibilityNodeInfo root = accessibilityWindowInfo != null ? accessibilityWindowInfo.getRoot() : null;
        if (root != null) {
            if (i == 1) {
                str = APP;
            }
            if (str.equals(String.valueOf(root.getPackageName()))) {
                return root;
            }
        }
        throw new IOException("请打开前台应用或启动背屏");
    }

    static String reason(Throwable th) {
        String message = th.getMessage();
        if (message != null && message.matches("[一-龥，、]{2,55}")) {
            return message;
        }
        return "读取失败 " + th.getClass().getSimpleName();
    }

    static String resolveTarget(int i, String str) throws Exception {
        if (i != 0 || !"foreground".equals(str)) {
            return str;
        }
        String str2 = RearHelper.debugActivity(0).split("/", 2)[0];
        if (!str2.matches("[A-Za-z0-9_.]+") || APP.equals(str2) || "com.android.systemui".equals(str2) || "com.miui.home".equals(str2)) {
            throw new IOException("请在主屏打开目标应用，采集背屏领克请切换到虚拟屏");
        }
        return str2;
    }

    static String tree(UiAutomation uiAutomation, int i, boolean z, String str) throws Exception {
        String resolveTarget = resolveTarget(i, str);
        AccessibilityNodeInfo root = root(uiAutomation, i, resolveTarget);
        JSONArray jSONArray = new JSONArray();
        walk(root, jSONArray, -1, 0, 0);
        String debugActivity = RearHelper.debugActivity(i);
        String screen = z ? screen(i, resolveTarget) : null;
        if (root(uiAutomation, i, resolveTarget).getWindowId() != root.getWindowId() || !debugActivity.equals(RearHelper.debugActivity(i))) {
            throw new IOException("页面已切换");
        }
        return new JSONObject().put("appId", root.getPackageName()).put("display", i).put("activityId", debugActivity).put("png", screen).put("nodes", jSONArray).toString();
    }

    static byte[] read(int i, String... strArr) throws Exception {
        Process start = new ProcessBuilder(strArr).start();
        try {
            InputStream inputStream = start.getInputStream();
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    byte[] bArr = new byte[32768];
                    while (true) {
                        int read = inputStream.read(bArr);
                        if (read != -1) {
                            if (byteArrayOutputStream.size() + read > i) {
                                throw new IOException("数据过大");
                            }
                            byteArrayOutputStream.write(bArr, 0, read);
                        } else {
                            if (start.waitFor() != 0) {
                                throw new IOException("系统命令失败");
                            }
                            byte[] byteArray = byteArrayOutputStream.toByteArray();
                            byteArrayOutputStream.close();
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            return byteArray;
                        }
                    }
                } finally {
                }
            } finally {
            }
        } finally {
            start.destroy();
        }
    }

    static String displayId(int i) throws Exception {
        Class<?> cls = Class.forName("android.hardware.display.DisplayManagerGlobal");
        Object invoke = cls.getMethod("getDisplayInfo", Integer.TYPE).invoke(cls.getMethod("getInstance", new Class[0]).invoke(null, new Object[0]), Integer.valueOf(i));
        String str = (String) invoke.getClass().getField("uniqueId").get(invoke);
        if (i <= 1 && str.matches("local:[0-9]+")) {
            return str.substring(6);
        }
        if (i > 1 && "LynkPortrait".equals(invoke.getClass().getField("name").get(invoke))) {
            Matcher matcher = Pattern.compile("(?m)^Display ([0-9]+) .*displayName=\"LynkPortrait\"").matcher(new String(read(65536, "dumpsys", "SurfaceFlinger", "--display-id"), "UTF-8"));
            if (matcher.find()) {
                String group = matcher.group(1);
                if (!matcher.find()) {
                    return group;
                }
            }
        }
        throw new IOException("无法唯一定位屏幕");
    }

    static String screen(int i, String str) throws Exception {
        String resolveTarget = resolveTarget(i, str);
        String debugActivity = RearHelper.debugActivity(i);
        if (i == 1) {
            resolveTarget = APP;
        }
        if (!debugActivity.startsWith(resolveTarget + "/")) {
            throw new IOException("非目标应用");
        }
        byte[] bArr = null;
        for (int i2 = 0; i2 < 3; i2++) {
            try {
                bArr = read(12582912, "screencap", "-d", displayId(i), "-p");
                if (bArr.length >= 24 && bArr[0] == -119) {
                    break;
                }
            } catch (IOException e) {
                if (i <= 1 || i2 == 2) {
                    throw e;
                }
            }
            if (i <= 1) {
                break;
            }
            Thread.sleep(200L);
            if (!debugActivity.equals(RearHelper.debugActivity(i))) {
                throw new IOException("页面已切换");
            }
        }
        if (!debugActivity.equals(RearHelper.debugActivity(i)) || bArr == null || bArr.length < 24 || bArr[0] != -119) {
            throw new IOException("截图失败");
        }
        return Base64.encodeToString(bArr, 2);
    }
}
