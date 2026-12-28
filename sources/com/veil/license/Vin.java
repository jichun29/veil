package com.veil.license;

import java.io.IOException;
import java.util.Locale;
import java.util.function.IntPredicate;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
final class Vin {
    private static final Pattern PATTERN = Pattern.compile("[A-HJ-NPR-Z0-9]{17}");

    private Vin() {
    }

    static String normalize(String str) throws IOException {
        if (str == null) {
            throw new IOException("未读取到 VIN");
        }
        String trim = str.trim();
        while (true) {
            if (!trim.endsWith("\u0000")) {
                break;
            }
            trim = trim.substring(0, trim.length() - 1);
        }
        String upperCase = trim.trim().toUpperCase(Locale.ROOT);
        if ("00000000000000000".equals(upperCase)) {
            throw new IOException("车机返回了 VIN 占位值");
        }
        final char charAt = upperCase.isEmpty() ? (char) 0 : upperCase.charAt(0);
        if (upperCase.length() == 17 && upperCase.chars().allMatch(new IntPredicate() { // from class: com.veil.license.Vin$$ExternalSyntheticLambda0
            @Override // java.util.function.IntPredicate
            public final boolean test(int i) {
                return Vin.lambda$normalize$0(charAt, i);
            }
        })) {
            throw new IOException("车机返回的 VIN 为重复占位字符");
        }
        if (!PATTERN.matcher(upperCase).matches()) {
            throw new IOException("车机返回的 VIN 格式无效");
        }
        return upperCase;
    }

    static /* synthetic */ boolean lambda$normalize$0(char c, int i) {
        return i == c;
    }
}
