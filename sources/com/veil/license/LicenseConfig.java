package com.veil.license;

/* loaded from: classes.dex */
public final class LicenseConfig {
    public final String apiBase;
    public final String keystoreAlias;
    public final boolean legacyIdentity;
    public final long offlineTtlMs;
    public final String prefsName;
    public final String product;
    public final byte[] publicKey;
    public final String vinSalt;

    public LicenseConfig(String str, String str2, String str3, String str4, String str5, byte[] bArr, boolean z) {
        if (!str2.endsWith("/")) {
            throw new IllegalArgumentException("apiBase must end with '/'");
        }
        this.product = str;
        this.apiBase = str2;
        this.prefsName = str3;
        this.keystoreAlias = str4;
        this.vinSalt = str5;
        this.publicKey = bArr == null ? null : (byte[]) bArr.clone();
        this.legacyIdentity = z;
        this.offlineTtlMs = 86400000L;
    }
}
