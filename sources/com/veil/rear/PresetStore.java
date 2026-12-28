package com.veil.rear;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class PresetStore {
    static final String DEFAULT_ACK = "我知道了";
    static final String GALAXY = "com.geelygalaxy.customer";
    static final String ID_LYNK = "lynk";
    static final String KEY_ACTIVE = "activePreset";
    static final String KEY_PRESETS = "presets";
    private static final String TAG = "PresetStore";
    private static String activeId;
    private static SharedPreferences boundPrefs;
    private static List<Preset> cache;
    private static final Map<String, JSONObject> reference = new HashMap();

    private PresetStore() {
    }

    static final class View {
        final int cropH;
        final int cropW;
        final int cutH;
        final int cutY;
        final float left;
        final String mode;
        final float scale;
        final float top;

        View(float f, float f2, float f3, int i, int i2, String str) {
            this(f, f2, f3, i, i2, 0, 0, str);
        }

        View(float f, float f2, float f3, int i, int i2, int i3, int i4, String str) {
            this.cutY = i4 <= 0 ? 0 : i3;
            this.cutH = Math.max(0, i4);
            this.scale = f;
            this.left = f2;
            this.top = f3;
            this.cropW = i;
            this.cropH = i2;
            this.mode = "static".equals(str) ? "static" : "3d";
        }

        boolean same(View view) {
            return view != null && Math.abs(this.scale - view.scale) < 0.0015f && Math.abs(this.left - view.left) < 0.6f && Math.abs(this.top - view.top) < 0.6f && this.cropW == view.cropW && this.cropH == view.cropH && this.cutY == view.cutY && this.cutH == view.cutH && this.mode.equals(view.mode);
        }

        JSONObject toJson() throws JSONException {
            return new JSONObject().put("scale", Math.round(this.scale * 10000.0f) / 10000.0d).put("left", Math.round(this.left * 10.0f) / 10.0d).put("top", Math.round(this.top * 10.0f) / 10.0d).put("cropW", this.cropW).put("cropH", this.cropH).put("cutY", this.cutY).put("cutH", this.cutH).put("vw", 608).put("vh", 1324).put("vdpi", 259).put("mode", this.mode);
        }

        static View parse(JSONObject jSONObject) throws JSONException {
            if (jSONObject == null) {
                return null;
            }
            View view = new View((float) jSONObject.getDouble("scale"), (float) jSONObject.getDouble("left"), (float) jSONObject.getDouble("top"), jSONObject.getInt("cropW"), jSONObject.getInt("cropH"), jSONObject.optInt("cutY"), jSONObject.optInt("cutH"), jSONObject.optString("mode", "static"));
            if (view.scale < 0.15f || view.scale > 2.0f || Math.abs(view.left) > 20000.0f || Math.abs(view.top) > 20000.0f || view.cropW < 160 || view.cropW > 904 || view.cropH < 160 || view.cropH > 572 || view.cutY < 0 || view.cutH > 662 || view.cutY + view.cutH > 1324) {
                throw new JSONException("取景参数超出范围");
            }
            return view;
        }
    }

    static final class Preset {
        final JSONArray acknowledge;
        final String activity;
        final boolean builtIn;
        final String id;
        final String name;
        final String pkg;
        final String rules;
        final View view;

        Preset(String str, String str2, String str3, String str4, String str5, JSONArray jSONArray, boolean z) {
            this(str, str2, str3, str4, str5, jSONArray, z, null);
        }

        Preset(String str, String str2, String str3, String str4, String str5, JSONArray jSONArray, boolean z, View view) {
            this.view = view;
            this.id = str;
            this.name = str2;
            this.pkg = str3;
            this.activity = str4 == null ? "" : str4;
            this.rules = (str5 == null || str5.isEmpty()) ? null : str5;
            this.acknowledge = jSONArray == null ? new JSONArray() : jSONArray;
            this.builtIn = z;
        }

        Preset with(View view) {
            return new Preset(this.id, this.name, this.pkg, this.activity, this.rules, this.acknowledge, this.builtIn, view);
        }

        JSONObject toJson() throws JSONException {
            JSONObject put = new JSONObject().put("id", this.id).put("name", this.name).put("package", this.pkg).put("activity", this.activity).put("acknowledge", this.acknowledge).put("builtIn", this.builtIn);
            if (this.rules != null) {
                put.put("rules", new JSONObject(this.rules));
            }
            if (this.view != null) {
                put.put("view", this.view.toJson());
            }
            return put;
        }
    }

    private static Preset fromJson(JSONObject jSONObject) throws JSONException {
        View view;
        String string = jSONObject.getString("id");
        String string2 = jSONObject.getString("name");
        String string3 = jSONObject.getString("package");
        String optString = jSONObject.optString("activity", "");
        String listed = listed(jSONObject.optJSONObject("rules"), string3);
        JSONArray optJSONArray = jSONObject.optJSONArray("acknowledge");
        if (optJSONArray == null) {
            optJSONArray = defaultAck(string3);
        }
        JSONArray jSONArray = optJSONArray;
        try {
            view = View.parse(jSONObject.optJSONObject("view"));
        } catch (JSONException e) {
            Log.w(TAG, "preset view", e);
            view = null;
        }
        return new Preset(string, string2, string3, optString, listed, jSONArray, jSONObject.optBoolean("builtIn", false), view);
    }

    private static JSONArray defaultAck(String str) {
        JSONArray jSONArray = new JSONArray();
        if ("com.lynkco.customer".equals(str)) {
            jSONArray.put(DEFAULT_ACK);
        }
        return jSONArray;
    }

    private static String readAsset(Context context, String str) throws Exception {
        InputStream open = context.getAssets().open(str);
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[8192];
            while (true) {
                int read = open.read(bArr);
                if (read <= 0) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, read);
            }
            String jSONObject = new JSONObject(byteArrayOutputStream.toString("UTF-8")).toString();
            if (open != null) {
                open.close();
            }
            return jSONObject;
        } catch (Throwable th) {
            if (open != null) {
                try {
                    open.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private static Preset find(String str) {
        if (str == null) {
            return null;
        }
        for (Preset preset : cache) {
            if (preset.id.equals(str)) {
                return preset;
            }
        }
        return null;
    }

    private static int findIndex(String str) {
        for (int i = 0; i < cache.size(); i++) {
            if (cache.get(i).id.equals(str)) {
                return i;
            }
        }
        return -1;
    }

    private static String uniqueId(String str) {
        if (str == null || str.isEmpty()) {
            str = "p";
        }
        int i = 2;
        String str2 = str;
        while (find(str2) != null) {
            str2 = str + "-" + i;
            i++;
        }
        return str2;
    }

    static String appLabel(Context context, String str) {
        try {
            PackageManager packageManager = context.getPackageManager();
            CharSequence applicationLabel = packageManager.getApplicationLabel(packageManager.getApplicationInfo(str, 0));
            if (applicationLabel != null && applicationLabel.length() > 0) {
                return applicationLabel.toString();
            }
        } catch (Throwable th) {
        }
        return str;
    }

    private static void save(SharedPreferences sharedPreferences) {
        sharedPreferences.edit().putString(KEY_ACTIVE, activeId).apply();
    }

    private static String listed(JSONObject jSONObject, String str) {
        if (jSONObject == null) {
            jSONObject = reference.get(str);
        }
        if (jSONObject == null) {
            return null;
        }
        return jSONObject.toString();
    }

    /* JADX WARN: Code restructure failed: missing block: B:23:0x007f, code lost:
    
        if (r1.view.same(r4.view) == false) goto L24;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static synchronized boolean publish(android.content.SharedPreferences r4, java.lang.String r5, java.util.List<com.veil.rear.PresetStore.Preset> r6) {
        /*
            java.lang.Class<com.veil.rear.PresetStore> r0 = com.veil.rear.PresetStore.class
            monitor-enter(r0)
            android.content.SharedPreferences r1 = com.veil.rear.PresetStore.boundPrefs     // Catch: java.lang.Throwable -> L86
            r2 = 0
            if (r4 != r1) goto L84
            java.lang.String r1 = "catalog"
            r3 = 0
            java.lang.String r1 = r4.getString(r1, r3)     // Catch: java.lang.Throwable -> L86
            boolean r1 = r5.equals(r1)     // Catch: java.lang.Throwable -> L86
            if (r1 == 0) goto L16
            goto L84
        L16:
            java.lang.String r1 = com.veil.rear.PresetStore.activeId     // Catch: java.lang.Throwable -> L86
            com.veil.rear.PresetStore$Preset r1 = find(r1)     // Catch: java.lang.Throwable -> L86
            android.content.SharedPreferences$Editor r4 = r4.edit()     // Catch: java.lang.Throwable -> L86
            java.lang.String r3 = "catalog"
            android.content.SharedPreferences$Editor r4 = r4.putString(r3, r5)     // Catch: java.lang.Throwable -> L86
            com.veil.rear.PresetStore.cache = r6     // Catch: java.lang.Throwable -> L86
            java.lang.String r5 = com.veil.rear.PresetStore.activeId     // Catch: java.lang.Throwable -> L86
            com.veil.rear.PresetStore$Preset r5 = find(r5)     // Catch: java.lang.Throwable -> L86
            if (r5 != 0) goto L3c
            java.util.List<com.veil.rear.PresetStore$Preset> r5 = com.veil.rear.PresetStore.cache     // Catch: java.lang.Throwable -> L86
            java.lang.Object r5 = r5.get(r2)     // Catch: java.lang.Throwable -> L86
            com.veil.rear.PresetStore$Preset r5 = (com.veil.rear.PresetStore.Preset) r5     // Catch: java.lang.Throwable -> L86
            java.lang.String r5 = r5.id     // Catch: java.lang.Throwable -> L86
            com.veil.rear.PresetStore.activeId = r5     // Catch: java.lang.Throwable -> L86
        L3c:
            java.lang.String r5 = "activePreset"
            java.lang.String r6 = com.veil.rear.PresetStore.activeId     // Catch: java.lang.Throwable -> L86
            android.content.SharedPreferences$Editor r4 = r4.putString(r5, r6)     // Catch: java.lang.Throwable -> L86
            r4.apply()     // Catch: java.lang.Throwable -> L86
            java.lang.String r4 = com.veil.rear.PresetStore.activeId     // Catch: java.lang.Throwable -> L86
            com.veil.rear.PresetStore$Preset r4 = find(r4)     // Catch: java.lang.Throwable -> L86
            if (r1 == 0) goto L81
            java.lang.String r5 = r1.id     // Catch: java.lang.Throwable -> L86
            java.lang.String r6 = r4.id     // Catch: java.lang.Throwable -> L86
            boolean r5 = r5.equals(r6)     // Catch: java.lang.Throwable -> L86
            if (r5 == 0) goto L81
            java.lang.String r5 = r1.name     // Catch: java.lang.Throwable -> L86
            java.lang.String r6 = r4.name     // Catch: java.lang.Throwable -> L86
            boolean r5 = r5.equals(r6)     // Catch: java.lang.Throwable -> L86
            if (r5 == 0) goto L81
            java.lang.String r5 = r1.pkg     // Catch: java.lang.Throwable -> L86
            java.lang.String r6 = r4.pkg     // Catch: java.lang.Throwable -> L86
            boolean r5 = r5.equals(r6)     // Catch: java.lang.Throwable -> L86
            if (r5 == 0) goto L81
            java.lang.String r5 = r1.activity     // Catch: java.lang.Throwable -> L86
            java.lang.String r6 = r4.activity     // Catch: java.lang.Throwable -> L86
            boolean r5 = r5.equals(r6)     // Catch: java.lang.Throwable -> L86
            if (r5 == 0) goto L81
            com.veil.rear.PresetStore$View r5 = r1.view     // Catch: java.lang.Throwable -> L86
            com.veil.rear.PresetStore$View r4 = r4.view     // Catch: java.lang.Throwable -> L86
            boolean r4 = r5.same(r4)     // Catch: java.lang.Throwable -> L86
            if (r4 != 0) goto L82
        L81:
            r2 = 1
        L82:
            monitor-exit(r0)
            return r2
        L84:
            monitor-exit(r0)
            return r2
        L86:
            r4 = move-exception
            monitor-exit(r0)
            throw r4
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.PresetStore.publish(android.content.SharedPreferences, java.lang.String, java.util.List):boolean");
    }

    private static synchronized void ensure(Context context, SharedPreferences sharedPreferences) {
        synchronized (PresetStore.class) {
            if (cache == null || boundPrefs != sharedPreferences) {
                boundPrefs = sharedPreferences;
                try {
                    String readAsset = readAsset(context, "presets.json");
                    List<Preset> parse = PublishedPresets.parse(readAsset);
                    reference(readAsset);
                    try {
                        cache = PublishedPresets.parse(sharedPreferences.getString("catalog", readAsset));
                    } catch (JSONException e) {
                        cache = parse;
                    }
                    activeId = sharedPreferences.getString(KEY_ACTIVE, ID_LYNK);
                    if (find(activeId) == null) {
                        activeId = cache.get(0).id;
                    }
                    save(sharedPreferences);
                } catch (Exception e2) {
                    throw new IllegalStateException("内置预设无效", e2);
                }
            }
        }
    }

    static synchronized List<Preset> all(Context context, SharedPreferences sharedPreferences) {
        List<Preset> unmodifiableList;
        synchronized (PresetStore.class) {
            ensure(context, sharedPreferences);
            unmodifiableList = Collections.unmodifiableList(new ArrayList(cache));
        }
        return unmodifiableList;
    }

    static synchronized List<Preset> apps(Context context, SharedPreferences sharedPreferences) {
        ArrayList arrayList;
        synchronized (PresetStore.class) {
            ensure(context, sharedPreferences);
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            for (Preset preset : cache) {
                Preset preset2 = (Preset) linkedHashMap.get(preset.pkg);
                if (preset2 != null && !preset.id.equals(activeId)) {
                    if (!preset2.id.equals(activeId)) {
                        if (!preset.id.equals(sharedPreferences.getString("lastPreset:" + preset.pkg, ""))) {
                        }
                    }
                }
                linkedHashMap.put(preset.pkg, preset);
            }
            arrayList = new ArrayList(linkedHashMap.values());
        }
        return arrayList;
    }

    static synchronized Preset active(Context context, SharedPreferences sharedPreferences) {
        Preset find;
        synchronized (PresetStore.class) {
            ensure(context, sharedPreferences);
            find = find(activeId);
            if (find == null) {
                find = cache.get(0);
            }
        }
        return find;
    }

    static synchronized Preset select(Context context, SharedPreferences sharedPreferences, String str) {
        synchronized (PresetStore.class) {
            ensure(context, sharedPreferences);
            Preset find = find(str);
            if (find == null) {
                return active(context, sharedPreferences);
            }
            activeId = find.id;
            sharedPreferences.edit().putString("lastPreset:" + find.pkg, find.id).apply();
            save(sharedPreferences);
            return find;
        }
    }

    static String normalizeActivity(String str, String str2) throws JSONException {
        String trim = str2 == null ? "" : str2.trim();
        if (trim.isEmpty()) {
            return "";
        }
        int indexOf = trim.indexOf(47);
        if (indexOf >= 0) {
            if (!trim.substring(0, indexOf).equals(str)) {
                throw new JSONException("Activity 不属于该包名");
            }
            trim = trim.substring(indexOf + 1);
        }
        if (trim.startsWith(".")) {
            trim = str + trim;
        } else if (trim.indexOf(46) < 0) {
            trim = str + "." + trim;
        }
        if (!trim.matches("[A-Za-z_$][A-Za-z0-9_$]*(\\.[A-Za-z_$][A-Za-z0-9_$]*)*")) {
            throw new JSONException("Activity 无效");
        }
        return str + "/" + trim;
    }

    static JSONArray parseAcknowledge(JSONObject jSONObject, String str) throws JSONException {
        if (!jSONObject.has("acknowledge") || jSONObject.isNull("acknowledge")) {
            return defaultAck(str);
        }
        Object obj = jSONObject.get("acknowledge");
        JSONArray jSONArray = new JSONArray();
        if (obj instanceof String) {
            jSONArray.put(obj);
        } else {
            if (!(obj instanceof JSONArray)) {
                throw new JSONException("acknowledge 必须是字符串数组");
            }
            jSONArray = (JSONArray) obj;
        }
        if (jSONArray.length() > 8) {
            throw new JSONException("acknowledge 最多 8 项");
        }
        JSONArray jSONArray2 = new JSONArray();
        HashSet hashSet = new HashSet();
        for (int i = 0; i < jSONArray.length(); i++) {
            Object obj2 = jSONArray.get(i);
            if (!(obj2 instanceof String)) {
                throw new JSONException("acknowledge 必须是字符串数组");
            }
            String trim = ((String) obj2).trim();
            if (trim.isEmpty() || trim.length() > 24 || trim.matches(".*[\\p{Cntrl}|].*")) {
                throw new JSONException("自动点击提示文字无效");
            }
            if (hashSet.add(trim)) {
                jSONArray2.put(trim);
            }
        }
        return jSONArray2;
    }

    static synchronized Preset importJson(Context context, SharedPreferences sharedPreferences, String str) throws JSONException {
        View view;
        Preset preset;
        synchronized (PresetStore.class) {
            ensure(context, sharedPreferences);
            JSONObject jSONObject = new JSONObject(str);
            String trim = jSONObject.optString("package", "").trim();
            String optString = jSONObject.optString("activity", "");
            String optString2 = jSONObject.optString("name", "");
            JSONArray parseAcknowledge = parseAcknowledge(jSONObject, trim);
            if (jSONObject.has("rules") && !jSONObject.isNull("rules") && jSONObject.optJSONObject("rules") == null) {
                throw new JSONException("rules 必须是对象");
            }
            String listed = listed(jSONObject.optJSONObject("rules"), trim);
            if (!trim.matches("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)+")) {
                throw new JSONException("包名无效");
            }
            String normalizeActivity = normalizeActivity(trim, optString);
            String trim2 = optString2.trim();
            String appLabel = trim2.isEmpty() ? appLabel(context, trim) : trim2;
            if (appLabel.length() > 40 || appLabel.matches(".*[\\p{Cntrl}|].*")) {
                throw new JSONException("预设名称无效");
            }
            String trim3 = jSONObject.optString("id", "").trim();
            if (!trim3.isEmpty() && !trim3.matches("[a-z0-9_-]{1,40}")) {
                throw new JSONException("预设 id 无效");
            }
            if (trim3.isEmpty()) {
                trim3 = uniqueId("p-" + (System.currentTimeMillis() % 100000000));
            }
            if (jSONObject.has("view") && !jSONObject.isNull("view")) {
                if (jSONObject.optJSONObject("view") == null) {
                    throw new JSONException("view 必须是对象");
                }
                view = View.parse(jSONObject.getJSONObject("view"));
            } else {
                view = null;
            }
            preset = new Preset(trim3, appLabel, trim, normalizeActivity, listed, parseAcknowledge, false, view);
            int findIndex = findIndex(trim3);
            if (findIndex >= 0) {
                if (cache.get(findIndex).builtIn) {
                    throw new JSONException("不能覆盖内置预设");
                }
                cache.set(findIndex, preset);
            } else {
                cache.add(preset);
            }
            activeId = preset.id;
            save(sharedPreferences);
        }
        return preset;
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x0045  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0046 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static synchronized com.veil.rear.PresetStore.Preset addApp(android.content.Context r11, android.content.SharedPreferences r12, java.lang.String r13, java.lang.String r14, java.lang.String r15) throws org.json.JSONException {
        /*
            Method dump skipped, instructions count: 258
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.PresetStore.addApp(android.content.Context, android.content.SharedPreferences, java.lang.String, java.lang.String, java.lang.String):com.veil.rear.PresetStore$Preset");
    }

    private static String checkName(String str) throws JSONException {
        String trim = str == null ? "" : str.trim();
        if (trim.isEmpty()) {
            throw new JSONException("请填写预设名称");
        }
        if (trim.length() > 40 || trim.matches(".*[\\p{Cntrl}|].*")) {
            throw new JSONException("预设名称无效");
        }
        return trim;
    }

    private static void reference(String str) throws JSONException {
        JSONArray jSONArray = new JSONObject(str).getJSONArray("items");
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject jSONObject = jSONArray.getJSONObject(i).getJSONObject("preset").getJSONObject("rules");
            reference.putIfAbsent(jSONObject.getString("package"), jSONObject);
        }
    }

    static synchronized Preset saveView(Context context, SharedPreferences sharedPreferences, String str, String str2, View view) throws JSONException {
        Preset preset;
        synchronized (PresetStore.class) {
            ensure(context, sharedPreferences);
            int findIndex = findIndex(str);
            if (findIndex < 0) {
                throw new JSONException("找不到预设");
            }
            Preset preset2 = cache.get(findIndex);
            preset = new Preset(preset2.id, str2 == null ? preset2.name : checkName(str2), preset2.pkg, preset2.activity, preset2.rules, preset2.acknowledge, preset2.builtIn, view);
            cache.set(findIndex, preset);
            save(sharedPreferences);
        }
        return preset;
    }

    static synchronized Preset saveAs(Context context, SharedPreferences sharedPreferences, String str, View view) throws JSONException {
        Preset preset;
        synchronized (PresetStore.class) {
            Preset active = active(context, sharedPreferences);
            preset = new Preset(uniqueId("p-" + (System.currentTimeMillis() % 100000000)), checkName(str), active.pkg, active.activity, active.rules, active.acknowledge, false, view);
            cache.add(preset);
            activeId = preset.id;
            save(sharedPreferences);
        }
        return preset;
    }

    static synchronized boolean delete(Context context, SharedPreferences sharedPreferences, String str) {
        synchronized (PresetStore.class) {
            ensure(context, sharedPreferences);
            Preset find = find(str);
            if (find != null && !find.builtIn && !find.id.equals(activeId)) {
                cache.remove(find);
                save(sharedPreferences);
                return true;
            }
            return false;
        }
    }

    static JSONObject export(Preset preset) throws JSONException {
        JSONObject json = preset.toJson();
        json.remove("id");
        json.remove("builtIn");
        return json;
    }
}
