package com.veil.rear;

import java.util.Locale;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
final class Redact {
    private static final String PROVINCES = "京津沪渝冀豫云辽黑湘皖鲁新苏浙赣鄂桂甘晋蒙陕吉闽贵粤青藏川宁琼";
    private static final String[] WORDS = {"token", "authorization", "passw", "secret", "session", "cookie", "user", "vehicle", "serial", "account", "mobile", "phone", "vin"};
    private static final Pattern LINK = Pattern.compile("\\b(dat=|[a-zA-Z][a-zA-Z0-9+.-]{0,30}://)([a-zA-Z][a-zA-Z0-9+.-]{0,30}:/*)?([^/?#\\s\"'}]*)[^\\s\"'}]*");
    private static final Pattern SECRET = Pattern.compile("(?i)(token|authorization|password|passwd|secret|session_?id|cookie|user_?id|vehicle_?id|serial(?:no)?|(?<![a-z_])(?:account|mobile|phone|vin))(\"?\\s*[=:]\\s*\"?)(?!\\s)[^\\s\",;&}\\]]+");
    private static final Pattern PLATE = Pattern.compile("[京津沪渝冀豫云辽黑湘皖鲁新苏浙赣鄂桂甘晋蒙陕吉闽贵粤青藏川宁琼][A-Z][·\\s]?[A-Z0-9]{5,6}(?![A-Za-z0-9])");
    private static final Pattern MAIL = Pattern.compile("[\\w.+-]{1,64}@[\\w-]+\\.[\\w.]+");

    private Redact() {
    }

    static String clean(String str) {
        if (str == null || str.isEmpty()) {
            return "";
        }
        StringBuilder sb = new StringBuilder(str.length());
        int i = 0;
        while (i <= str.length()) {
            int indexOf = str.indexOf(10, i);
            if (indexOf < 0) {
                indexOf = str.length();
            }
            line(str.substring(i, indexOf), sb);
            if (indexOf < str.length()) {
                sb.append('\n');
            }
            i = indexOf + 1;
        }
        return sb.toString();
    }

    private static void line(String str, StringBuilder sb) {
        if (str.contains("://") || str.contains("dat=")) {
            str = LINK.matcher(str).replaceAll("$1$2$3/…");
        }
        if ((str.indexOf(61) >= 0 || str.indexOf(58) >= 0) && named(str)) {
            str = SECRET.matcher(str).replaceAll("$1$2[已隐去]");
        }
        if (plate(str)) {
            str = PLATE.matcher(str).replaceAll("[车牌]");
        }
        if (str.indexOf(64) >= 0) {
            str = MAIL.matcher(str).replaceAll("[邮箱]");
        }
        int length = str.length();
        int i = 0;
        while (i < length) {
            if (run(str.charAt(i))) {
                int i2 = i;
                while (i2 < length && run(str.charAt(i2))) {
                    i2++;
                }
                run(str, i, i2, sb);
                i = i2;
            } else {
                sb.append(str.charAt(i));
                i++;
            }
        }
    }

    private static boolean named(String str) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        for (String str2 : WORDS) {
            if (lowerCase.contains(str2)) {
                return true;
            }
        }
        return false;
    }

    private static boolean plate(String str) {
        for (int i = 0; i < str.length() - 6; i++) {
            char charAt = str.charAt(i);
            if (charAt >= 19968) {
                int i2 = i + 1;
                if (str.charAt(i2) >= 'A' && str.charAt(i2) <= 'Z' && PROVINCES.indexOf(charAt) >= 0) {
                    return true;
                }
            }
        }
        return false;
    }

    private static boolean digit(char c) {
        return c >= '0' && c <= '9';
    }

    private static boolean word(char c) {
        return digit(c) || (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z');
    }

    private static boolean run(char c) {
        return word(c) || c == '+' || c == '_' || c == '-';
    }

    private static void run(String str, int i, int i2, StringBuilder sb) {
        boolean z = false;
        boolean z2 = false;
        for (int i3 = i; i3 < i2; i3++) {
            char charAt = str.charAt(i3);
            if (digit(charAt)) {
                z = true;
            } else if (word(charAt)) {
                z2 = true;
            }
        }
        if (z && z2 && i2 - i >= 32) {
            sb.append("[长串]");
            return;
        }
        if (!z || i2 - i < 11) {
            sb.append((CharSequence) str, i, i2);
            return;
        }
        while (i < i2) {
            if (word(str.charAt(i))) {
                int i4 = i;
                while (i4 < i2 && word(str.charAt(i4))) {
                    i4++;
                }
                if (vin(str, i, i4)) {
                    sb.append("[VIN]");
                } else if (!phone(str, i, i4) || (i != 0 && str.charAt(i - 1) == '.')) {
                    sb.append((CharSequence) str, i, i4);
                } else {
                    sb.append("[手机号]");
                }
                i = i4;
            } else {
                sb.append(str.charAt(i));
                i++;
            }
        }
    }

    private static boolean vin(String str, int i, int i2) {
        if (i2 - i != 17) {
            return false;
        }
        boolean z = false;
        boolean z2 = false;
        while (i < i2) {
            char charAt = str.charAt(i);
            if (digit(charAt)) {
                z = true;
            } else {
                if (charAt < 'A' || charAt > 'Z' || charAt == 'I' || charAt == 'O' || charAt == 'Q') {
                    return false;
                }
                z2 = true;
            }
            i++;
        }
        return z && z2;
    }

    private static boolean phone(String str, int i, int i2) {
        if (i2 - i == 13 && str.startsWith("86", i)) {
            i += 2;
        }
        if (i2 - i != 11 || str.charAt(i) != '1' || str.charAt(i + 1) < '3') {
            return false;
        }
        while (i < i2) {
            if (!digit(str.charAt(i))) {
                return false;
            }
            i++;
        }
        return true;
    }
}
