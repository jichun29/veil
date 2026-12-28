package com.veil.rear;

import com.veil.rear.PresetStore;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class PublishedPresets {
    static final String ENDPOINT = "https://git.jichun29.cc.cd/jichun29/veil/raw/branch/main/apktool/assets/presets.json";

    PublishedPresets() {
    }

    static String fetch() throws Exception {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(ENDPOINT).openConnection();
        httpURLConnection.setConnectTimeout(5000);
        httpURLConnection.setReadTimeout(8000);
        httpURLConnection.setInstanceFollowRedirects(false);
        httpURLConnection.setUseCaches(false);
        try {
            if (httpURLConnection.getResponseCode() != 200) {
                throw new IOException("HTTP " + httpURLConnection.getResponseCode());
            }
            InputStream inputStream = httpURLConnection.getInputStream();
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[8192];
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read != -1) {
                        if (byteArrayOutputStream.size() + read > 1048576) {
                            throw new IOException("预设列表过大");
                        }
                        byteArrayOutputStream.write(bArr, 0, read);
                    } else {
                        String byteArrayOutputStream2 = byteArrayOutputStream.toString("UTF-8");
                        if (inputStream != null) {
                            inputStream.close();
                        }
                        return byteArrayOutputStream2;
                    }
                }
            } finally {
            }
        } finally {
            httpURLConnection.disconnect();
        }
    }

    static List<PresetStore.Preset> parse(String str) throws JSONException {
        JSONArray jSONArray = new JSONObject(str).getJSONArray("items");
        ArrayList arrayList = new ArrayList();
        HashSet hashSet = new HashSet();
        if (jSONArray.length() > 200) {
            throw new JSONException("预设数量过多");
        }
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject jSONObject = jSONArray.getJSONObject(i);
            if (jSONObject.optBoolean("enabled", true)) {
                String string = jSONObject.getString("id");
                String trim = jSONObject.getString("model").trim();
                JSONObject jSONObject2 = jSONObject.getJSONObject("preset");
                String string2 = jSONObject2.getString("package");
                String trim2 = jSONObject2.getString("name").trim();
                if (!string.matches("[a-z0-9_-]{1,32}") || !hashSet.add(string) || trim.isEmpty() || trim.length() > 64 || trim2.isEmpty() || trim2.length() > 40 || !string2.matches("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)+") || "com.veil.app".equals(string2) || "com.veil.app.dev".equals(string2)) {
                    throw new JSONException("车型预设无效");
                }
                String nameOf = CarWidgetProfile.nameOf(string2);
                if (nameOf != null) {
                    trim2 = nameOf;
                }
                arrayList.add(new PresetStore.Preset(string, trim.equals("通用") ? trim2 : trim2 + " · " + trim, string2, PresetStore.normalizeActivity(string2, jSONObject2.optString("activity")), jSONObject2.has("rules") ? jSONObject2.getJSONObject("rules").toString() : null, PresetStore.parseAcknowledge(jSONObject2, string2), true, PresetStore.View.parse(jSONObject2.getJSONObject("view").put("mode", "static"))));
            }
        }
        if (arrayList.isEmpty()) {
            throw new JSONException("没有可用预设");
        }
        return arrayList;
    }
}
