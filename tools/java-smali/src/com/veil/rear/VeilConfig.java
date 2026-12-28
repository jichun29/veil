package com.veil.rear;

import android.content.Context;
import android.content.SharedPreferences;

final class VeilConfig {
    static final String VERSION_URL = "https://veil.jichun29.cc.cd/version.json";
    static final String DOWNLOAD_URL = "https://pan.quark.cn/s/7f22cb88ab49";
    static final String DEFAULT_QQ_GROUP = "1135269310";
    private static final String PREFS = "veil_support";
    private static final String KEY_QQ = "qq_group";

    private VeilConfig() {}

    static String qqGroup(Context c) {
        if (c == null) return DEFAULT_QQ_GROUP;
        try {
            SharedPreferences sp = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            String v = sp.getString(KEY_QQ, DEFAULT_QQ_GROUP);
            return v == null ? "" : v.trim();
        } catch (Exception e) {
            return DEFAULT_QQ_GROUP;
        }
    }

    static void saveQqGroup(Context c, String group) {
        if (c == null || group == null) return;
        try {
            String clean = group.replaceAll("[^0-9]", "");
            if (clean.length() == 0) return;
            if (clean.length() > 15) clean = clean.substring(0, 15);
            c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putString(KEY_QQ, clean).apply();
        } catch (Exception ignored) {}
    }
}
