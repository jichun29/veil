package com.veil.license;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.SystemClock;
import android.security.keystore.KeyGenParameterSpec;
import android.util.Base64;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.KeyStore;
import java.security.MessageDigest;
import java.security.SecureRandom;
import javax.crypto.KeyGenerator;
import javax.crypto.Mac;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class LicenseClient {
    private static final String CODE = "code";
    private static final String DEVICE = "offline_device";
    private static final String IDENTITY_TYPE = "identity_type";
    private static final String ISSUED = "issued";
    private static final String MIGRATION_PENDING = "vin_migration_pending";
    private static final String PROOF = "proof";
    static final long PROVISIONAL_MS = 600000;
    public static final long RETRY_MS = 30000;
    private static final String TOKEN = "license_token";
    private static final String VERSION_POLICY = "version_policy";
    private final LicenseConfig config;
    private volatile boolean graceGranted;
    private volatile long graceSince;
    private volatile boolean graceSpent;
    private final Object offlineLock = new Object();
    private final SecureRandom random = new SecureRandom();
    private volatile long validUntil;

    public LicenseClient(LicenseConfig licenseConfig) {
        this.config = licenseConfig;
    }

    public LicenseConfig config() {
        return this.config;
    }

    public boolean valid() {
        return SystemClock.elapsedRealtime() < this.validUntil || provisionalActive();
    }

    public long remainingMs() {
        long max = Math.max(0L, this.validUntil - SystemClock.elapsedRealtime());
        return provisionalActive() ? Math.max(max, PROVISIONAL_MS - (SystemClock.uptimeMillis() - this.graceSince)) : max;
    }

    public boolean provisional() {
        return SystemClock.elapsedRealtime() >= this.validUntil && provisionalActive();
    }

    private boolean provisionalActive() {
        return this.graceGranted && SystemClock.uptimeMillis() - this.graceSince < PROVISIONAL_MS;
    }

    public String saved(Context context) {
        return prefs(context).getString(CODE, "");
    }

    public static boolean retryable(Exception exc) {
        return ((exc instanceof IdentityConflictException) || (exc instanceof UpdateRequiredException)) ? false : true;
    }

    private SharedPreferences prefs(Context context) {
        return context.getSharedPreferences(this.config.prefsName, 0);
    }

    private String mac(String str) throws Exception {
        KeyStore keyStore = KeyStore.getInstance("AndroidKeyStore");
        keyStore.load(null);
        if (!keyStore.containsAlias(this.config.keystoreAlias)) {
            KeyGenerator keyGenerator = KeyGenerator.getInstance("HmacSHA256", "AndroidKeyStore");
            keyGenerator.init(new KeyGenParameterSpec.Builder(this.config.keystoreAlias, 4).build());
            keyGenerator.generateKey();
        }
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(keyStore.getKey(this.config.keystoreAlias, null));
        return Base64.encodeToString(mac.doFinal(str.getBytes(StandardCharsets.UTF_8)), 2);
    }

    private void clear(Context context) {
        synchronized (this.offlineLock) {
            this.validUntil = 0L;
            this.graceGranted = false;
            prefs(context).edit().remove(CODE).remove(ISSUED).remove(PROOF).remove(DEVICE).remove(IDENTITY_TYPE).remove(MIGRATION_PENDING).remove(TOKEN).commit();
        }
    }

    public boolean resumeOffline(Context context, LicenseHooks licenseHooks) throws Exception {
        synchronized (this.offlineLock) {
            boolean z = false;
            if (licenseHooks.offlineAllowed() && cachedRequiredPolicy(context) == null) {
                String saved = saved(context);
                String string = prefs(context).getString(DEVICE, "");
                if (!saved.isEmpty() && !string.isEmpty() && offline(context, saved, string)) {
                    z = true;
                }
                return z;
            }
            return false;
        }
    }

    private boolean offline(Context context, String str, String str2) throws Exception {
        String str3;
        SharedPreferences prefs = prefs(context);
        long j = prefs.getLong(ISSUED, 0L);
        long currentTimeMillis = System.currentTimeMillis();
        long j2 = currentTimeMillis - j;
        if (j <= 0 || !str.equals(saved(context))) {
            return false;
        }
        boolean z = j2 >= 0 && j2 < this.config.offlineTtlMs;
        if (!MessageDigest.isEqual(mac(str + ":" + str2 + ":" + j).getBytes(StandardCharsets.UTF_8), prefs.getString(PROOF, "").getBytes(StandardCharsets.UTF_8))) {
            return false;
        }
        long j3 = z ? this.config.offlineTtlMs - j2 : 0L;
        if (this.config.publicKey != null) {
            String str4 = "vin".equals(prefs.getString(IDENTITY_TYPE, "")) ? "vin" : "device";
            try {
                JSONObject verify = LicenseToken.verify(prefs.getString(TOKEN, null), this.config.publicKey);
                long j4 = j3;
                str3 = "";
                LicenseToken.checkClaims(verify, this.config.product, str, str4, str2, null, 0L);
                j3 = z ? Math.min(j4, (verify.getLong("exp") * 1000) - currentTimeMillis) : j4;
            } catch (GeneralSecurityException e) {
                return false;
            }
        } else {
            str3 = "";
        }
        if (!str2.equals(prefs.getString(DEVICE, str3))) {
            prefs.edit().putString(DEVICE, str2).apply();
        }
        if (z && j3 > 0) {
            this.validUntil = SystemClock.elapsedRealtime() + j3;
            this.graceGranted = false;
            return true;
        }
        if (provisionalActive()) {
            return true;
        }
        if (this.graceSpent) {
            return false;
        }
        this.graceSpent = true;
        this.graceSince = SystemClock.uptimeMillis();
        this.graceGranted = true;
        return true;
    }

    private boolean hasLegacyProof(Context context, String str, String str2) throws Exception {
        long j = prefs(context).getLong(ISSUED, 0L);
        if (j <= 0 || str2.isEmpty() || !str.equals(saved(context))) {
            return false;
        }
        return MessageDigest.isEqual(mac(str + ":" + str2 + ":" + j).getBytes(StandardCharsets.UTF_8), prefs(context).getString(PROOF, "").getBytes(StandardCharsets.UTF_8));
    }

    public static int versionCode(Context context) throws PackageManager.NameNotFoundException {
        return context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionCode;
    }

    public JSONObject updatePolicy(Context context) throws Exception {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(this.config.apiBase + "update-check?version_code=" + versionCode(context)).openConnection();
        try {
            httpURLConnection.setConnectTimeout(3000);
            httpURLConnection.setReadTimeout(3000);
            if (httpURLConnection.getResponseCode() == 200) {
                JSONObject readJson = readJson(httpURLConnection.getInputStream());
                rememberPolicy(context, readJson);
                return readJson;
            }
            httpURLConnection.disconnect();
            return null;
        } finally {
            httpURLConnection.disconnect();
        }
    }

    public JSONObject cachedRequiredPolicy(Context context) throws Exception {
        JSONObject jSONObject = new JSONObject(prefs(context).getString(VERSION_POLICY, "{}"));
        if (versionCode(context) < jSONObject.optInt("minimum_code", 0)) {
            return jSONObject;
        }
        return null;
    }

    private void rememberPolicy(Context context, JSONObject jSONObject) {
        prefs(context).edit().putString(VERSION_POLICY, jSONObject.toString()).commit();
    }

    private static JSONObject readJson(InputStream inputStream) throws Exception {
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                byte[] bArr = new byte[1024];
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read != -1) {
                        if (byteArrayOutputStream.size() + read > 16384) {
                            throw new IOException("服务器响应过长");
                        }
                        byteArrayOutputStream.write(bArr, 0, read);
                    } else {
                        JSONObject jSONObject = new JSONObject(new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8));
                        byteArrayOutputStream.close();
                        if (inputStream != null) {
                            inputStream.close();
                        }
                        return jSONObject;
                    }
                }
            } finally {
            }
        } catch (Throwable th) {
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private String newNonce() {
        byte[] bArr = new byte[18];
        this.random.nextBytes(bArr);
        return java.util.Base64.getUrlEncoder().withoutPadding().encodeToString(bArr);
    }

    static /* synthetic */ void lambda$verify$0(String str) {
    }

    public boolean verify(Context context, String str, LicenseHooks licenseHooks) throws Exception {
        return check(context, str, false, licenseHooks, new Progress() { // from class: com.veil.license.LicenseClient$$ExternalSyntheticLambda0
            @Override // com.veil.license.Progress
            public final void update(String str2) {
                LicenseClient.lambda$verify$0(str2);
            }
        });
    }

    /* JADX WARN: Code restructure failed: missing block: B:216:0x0419, code lost:
    
        if (r4 == false) goto L214;
     */
    /* JADX WARN: Code restructure failed: missing block: B:218:0x041f, code lost:
    
        if (r14.isEmpty() != false) goto L214;
     */
    /* JADX WARN: Code restructure failed: missing block: B:220:0x0425, code lost:
    
        if (offline(r22, r23, r14) == false) goto L214;
     */
    /* JADX WARN: Code restructure failed: missing block: B:221:0x0428, code lost:
    
        return true;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public synchronized boolean check(android.content.Context r22, java.lang.String r23, boolean r24, com.veil.license.LicenseHooks r25, com.veil.license.Progress r26) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 1118
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.license.LicenseClient.check(android.content.Context, java.lang.String, boolean, com.veil.license.LicenseHooks, com.veil.license.Progress):boolean");
    }
}
