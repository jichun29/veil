package com.veil.license;

import java.io.IOException;
import java.util.Locale;
import java.util.function.IntPredicate;

/* loaded from: classes.dex */
public abstract class PhoneHooks implements LicenseHooks {
    protected abstract String readSerial(Progress progress) throws Exception;

    @Override // com.veil.license.LicenseHooks
    public final String readVin(Progress progress) throws Exception {
        return readSerial(progress);
    }

    @Override // com.veil.license.LicenseHooks
    public final String normalizeIdentity(String str) throws IOException {
        return normalizeSerial(str);
    }

    @Override // com.veil.license.LicenseHooks
    public String identityName() {
        return "手机标识";
    }

    public static String normalizeSerial(String str) throws IOException {
        String upperCase = str == null ? "" : str.trim().toUpperCase(Locale.ROOT);
        if (!upperCase.matches("[0-9A-Z._:-]{6,64}")) {
            throw new IOException("未读取到手机序列号");
        }
        final char charAt = upperCase.charAt(0);
        if (upperCase.equals("UNKNOWN") || upperCase.equals("0123456789ABCDEF") || upperCase.chars().allMatch(new IntPredicate() { // from class: com.veil.license.PhoneHooks$$ExternalSyntheticLambda0
            @Override // java.util.function.IntPredicate
            public final boolean test(int i) {
                return PhoneHooks.lambda$normalizeSerial$0(charAt, i);
            }
        })) {
            throw new IOException("手机序列号是占位值");
        }
        return upperCase;
    }

    static /* synthetic */ boolean lambda$normalizeSerial$0(char c, int i) {
        return i == c;
    }
}
