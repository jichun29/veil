package com.veil.license;

import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.KeyFactory;
import java.security.MessageDigest;
import java.security.PublicKey;
import java.security.Signature;
import java.security.SignatureException;
import java.security.interfaces.ECPublicKey;
import java.security.spec.X509EncodedKeySpec;
import java.util.Base64;
import java.util.Locale;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class LicenseToken {
    static final long MAX_TTL_SECONDS = 2592000;

    private LicenseToken() {
    }

    public static JSONObject verify(String str, byte[] bArr) throws GeneralSecurityException {
        if (str == null) {
            throw new SignatureException("缺少授权凭证");
        }
        String[] split = str.split("\\.", -1);
        if (split.length != 3 || !"v1".equals(split[0])) {
            throw new SignatureException("授权凭证格式不受支持");
        }
        PublicKey generatePublic = KeyFactory.getInstance("EC").generatePublic(new X509EncodedKeySpec(bArr));
        if (!(generatePublic instanceof ECPublicKey) || ((ECPublicKey) generatePublic).getParams().getCurve().getField().getFieldSize() != 256) {
            throw new SignatureException("授权公钥不是 P-256");
        }
        Signature signature = Signature.getInstance("SHA256withECDSA");
        signature.initVerify(generatePublic);
        signature.update((split[0] + "." + split[1]).getBytes(StandardCharsets.US_ASCII));
        try {
            if (!signature.verify(Base64.getUrlDecoder().decode(split[2]))) {
                throw new SignatureException("授权凭证签名无效");
            }
            try {
                return new JSONObject(new String(Base64.getUrlDecoder().decode(split[1]), StandardCharsets.UTF_8));
            } catch (IllegalArgumentException | JSONException e) {
                throw new SignatureException("授权凭证内容无效");
            }
        } catch (IllegalArgumentException e2) {
            throw new SignatureException("授权凭证签名编码无效");
        }
    }

    public static void checkClaims(JSONObject jSONObject, String str, String str2, String str3, String str4, String str5, long j) throws SignatureException {
        long optLong = jSONObject.optLong("iat", -1L);
        long optLong2 = jSONObject.optLong("exp", -1L);
        if (jSONObject.optInt("v", 0) != 1 || !str.equals(jSONObject.optString("product")) || !codeHash(str, str2).equals(jSONObject.optString("code_sha256")) || !str3.equals(jSONObject.optString("identity_type")) || !str4.equals(jSONObject.optString("identity"))) {
            throw new SignatureException("授权凭证与本机授权不匹配");
        }
        if (str5 != null && !str5.equals(jSONObject.optString("nonce", null))) {
            throw new SignatureException("授权凭证不是本次请求的响应");
        }
        if (optLong <= 0 || optLong2 <= optLong || optLong2 - optLong > MAX_TTL_SECONDS) {
            throw new SignatureException("授权凭证有效期无效");
        }
        if (j > 0 && j >= optLong2) {
            throw new SignatureException("授权凭证已过期");
        }
    }

    public static String codeHash(String str, String str2) {
        return sha256Hex(str + ":" + str2.trim().toUpperCase(Locale.ROOT));
    }

    static String sha256Hex(String str) {
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(str.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder(64);
            for (byte b : digest) {
                sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
            }
            return sb.toString();
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException(e);
        }
    }
}
