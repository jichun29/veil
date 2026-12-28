package com.veil.rear;

import android.util.Base64;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.KeyFactory;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.MessageDigest;
import java.security.PublicKey;
import java.security.SecureRandom;
import java.security.spec.ECGenParameterSpec;
import java.security.spec.X509EncodedKeySpec;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;
import javax.crypto.Cipher;
import javax.crypto.KeyAgreement;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* loaded from: classes.dex */
final class HkSession {
    private volatile boolean closed;
    private volatile HttpURLConnection connection;
    private byte[] key;
    private String room;
    private String shortCode;
    private final SecureRandom rng = new SecureRandom();
    private final Set<String> used = new HashSet();

    HkSession() throws Exception {
        resetCode();
    }

    private void resetCode() throws Exception {
        this.shortCode = String.format(Locale.ROOT, "%04d", Integer.valueOf(this.rng.nextInt(10000)));
        this.room = hexHash(("assist-v1:" + this.shortCode).getBytes(StandardCharsets.UTF_8));
    }

    private String hexHash(byte[] bArr) throws Exception {
        byte[] digest = MessageDigest.getInstance("SHA-256").digest(bArr);
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 16; i++) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(digest[i] & 255)));
        }
        return sb.toString();
    }

    String code() {
        return this.shortCode;
    }

    private void pair(byte[] bArr, DebugLink debugLink) throws Exception {
        if (bArr.length != 103 || !debugLink.active()) {
            return;
        }
        byte[] copyOfRange = Arrays.copyOfRange(bArr, 12, bArr.length);
        PublicKey generatePublic = KeyFactory.getInstance("EC").generatePublic(new X509EncodedKeySpec(copyOfRange));
        KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("EC");
        keyPairGenerator.initialize(new ECGenParameterSpec("secp256r1"));
        KeyPair generateKeyPair = keyPairGenerator.generateKeyPair();
        KeyAgreement keyAgreement = KeyAgreement.getInstance("ECDH");
        keyAgreement.init(generateKeyPair.getPrivate());
        keyAgreement.doPhase(generatePublic, true);
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        messageDigest.update(bArr);
        messageDigest.update(generateKeyPair.getPublic().getEncoded());
        byte[] digest = messageDigest.digest(keyAgreement.generateSecret());
        try {
            boolean trusted = debugLink.trusted(copyOfRange);
            byte[] copyOf = Arrays.copyOf(bArr, 103);
            if (trusted) {
                System.arraycopy(generateKeyPair.getPublic().getEncoded(), 0, copyOf, 12, 91);
            } else {
                Arrays.fill(copyOf, 12, 103, (byte) 0);
            }
            post("answer", copyOf);
            if (trusted && debugLink.active()) {
                this.key = digest;
                this.room = hexHash(this.key);
                debugLink.paired("已连接");
            }
        } finally {
            if (this.key == null && !this.closed) {
                resetCode();
                debugLink.paired(code());
            }
        }
    }

    private byte[] post(String str, byte[] bArr) throws Exception {
        if (this.closed) {
            throw new IOException();
        }
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL("https://veil.jichun29.cc.cd/rear-v1/" + str).openConnection();
        this.connection = httpURLConnection;
        try {
            if (this.closed) {
                throw new IOException();
            }
            httpURLConnection.setInstanceFollowRedirects(false);
            httpURLConnection.setConnectTimeout(7000);
            httpURLConnection.setReadTimeout(22000);
            httpURLConnection.setUseCaches(false);
            httpURLConnection.setDoOutput(true);
            httpURLConnection.setRequestMethod("POST");
            httpURLConnection.setRequestProperty("Content-Type", "application/octet-stream");
            httpURLConnection.setRequestProperty("X-Session", this.room);
            httpURLConnection.setFixedLengthStreamingMode(bArr.length);
            OutputStream outputStream = httpURLConnection.getOutputStream();
            try {
                outputStream.write(bArr);
                if (outputStream != null) {
                    outputStream.close();
                }
                if (httpURLConnection.getResponseCode() == 204) {
                    return null;
                }
                if (httpURLConnection.getResponseCode() != 200) {
                    throw new IOException();
                }
                InputStream inputStream = httpURLConnection.getInputStream();
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    try {
                        byte[] bArr2 = new byte[512];
                        while (true) {
                            int read = inputStream.read(bArr2);
                            if (read != -1) {
                                if (byteArrayOutputStream.size() + read > 512) {
                                    throw new IOException();
                                }
                                byteArrayOutputStream.write(bArr2, 0, read);
                            } else {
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
            }
        } finally {
            httpURLConnection.disconnect();
            this.connection = null;
        }
    }

    private Cipher cipher(int i, byte[] bArr, String str) throws Exception {
        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        cipher.init(i, new SecretKeySpec(this.key, "AES"), new GCMParameterSpec(128, bArr));
        cipher.updateAAD(str.getBytes(StandardCharsets.UTF_8));
        return cipher;
    }

    void poll(DebugLink debugLink) throws Exception {
        byte[] bytes;
        byte[] post = post("poll", new byte[0]);
        if (post == null || post.length < 29 || this.closed) {
            return;
        }
        if (this.key == null) {
            pair(post, debugLink);
            return;
        }
        byte[] copyOf = Arrays.copyOf(post, 12);
        String encodeToString = Base64.encodeToString(copyOf, 11);
        String str = new String(cipher(2, copyOf, "request").doFinal(post, 12, post.length - 12), StandardCharsets.UTF_8);
        if (!this.used.add(encodeToString) || !debugLink.active()) {
            return;
        }
        try {
            bytes = debugLink.dispatch(str);
        } catch (Exception e) {
            bytes = ("ERROR:" + DebugSnapshot.reason(e)).getBytes(StandardCharsets.UTF_8);
        }
        byte[] bArr = bytes;
        if (!debugLink.active() || this.closed) {
            return;
        }
        byte[] bArr2 = new byte[12];
        this.rng.nextBytes(bArr2);
        Cipher cipher = cipher(1, bArr2, "response:" + encodeToString);
        byte[] bArr3 = new byte[cipher.getOutputSize(bArr.length) + 24];
        System.arraycopy(copyOf, 0, bArr3, 0, 12);
        System.arraycopy(bArr2, 0, bArr3, 12, 12);
        cipher.doFinal(bArr, 0, bArr.length, bArr3, 24);
        post("answer", bArr3);
    }

    void close() {
        this.closed = true;
        HttpURLConnection httpURLConnection = this.connection;
        if (httpURLConnection != null) {
            httpURLConnection.disconnect();
        }
    }
}
