package com.veil.license;

import org.json.JSONObject;

/* loaded from: classes.dex */
public final class UpdateRequiredException extends Exception {
    public final JSONObject policy;

    public UpdateRequiredException(JSONObject jSONObject) {
        this.policy = jSONObject;
    }
}
