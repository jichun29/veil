package com.veil.rear;

import java.util.List;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
final class CarWidgetCharge {
    static final int CHARGING = 3;
    static final int ENDED = 1;
    private static final long KEEP_MS = 60000;
    static final int NONE = 0;
    static final int PLUGGED = 2;
    private String note = "";
    private int phase;
    private long seen;
    private static final Pattern OVER = Pattern.compile("未充电|未在充电|停止充电|充电(已)?(停止|中断|结束|暂停|失败|异常|故障)|已?拔枪|未插枪|未连接");
    private static final Pattern FULL = Pattern.compile("充电(已)?完成|已充满|已插枪|充电枪已(插入|连接)|等待充电|预约充电中");
    private static final Pattern ACTIVE = Pattern.compile("充电中|正在充电|快充中|慢充中|充电剩余|后充满|充满还需|预计.{0,16}充满");

    CarWidgetCharge() {
    }

    static int phase(String str) {
        if (str == null || str.isEmpty()) {
            return NONE;
        }
        return OVER.matcher(str).find() ? ENDED : FULL.matcher(str).find() ? PLUGGED : ACTIVE.matcher(str).find() ? CHARGING : NONE;
    }

    static String pick(List<String> list) {
        String str = "";
        for (String str2 : list) {
            if (str2.length() <= 40 && phase(str2) > phase(str)) {
                str = str2;
            }
        }
        return str;
    }

    void observe(String str, long j) {
        int phase = phase(str);
        if (!((phase == 0 || (phase == PLUGGED && this.phase == CHARGING && !str.contains("满") && !str.contains("完成"))) ? ENDED : NONE) || this.phase == 0 || j - this.seen >= KEEP_MS) {
            if (phase == ENDED) {
                phase = NONE;
            }
            this.phase = phase;
            if (this.phase == 0) {
                str = "";
            }
            this.note = str;
            this.seen = j;
        }
    }

    boolean charging() {
        return this.phase == CHARGING;
    }

    String note() {
        return this.note;
    }
}
