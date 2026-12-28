package com.veil.license;

import android.content.SharedPreferences;
import java.io.IOException;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
public interface LicenseHooks {
    String readVin(Progress progress) throws Exception;

    default String normalizeIdentity(String str) throws IOException {
        return Vin.normalize(str);
    }

    default String identityName() {
        return "车辆信息";
    }

    default String legacyFingerprint(Progress progress) throws Exception {
        return null;
    }

    default void addClaims(JSONObject jSONObject) throws JSONException {
    }

    default void onSaved(SharedPreferences.Editor editor) {
    }

    default boolean offlineAllowed() {
        return true;
    }
}
