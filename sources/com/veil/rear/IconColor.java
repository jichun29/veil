package com.veil.rear;

import android.graphics.Rect;
import android.view.accessibility.AccessibilityNodeInfo;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/* loaded from: classes.dex */
final class IconColor {
    private static final int HEADER = 16;
    private final byte[] data;
    private final int height;
    private final int width;

    private IconColor(byte[] bArr, int i, int i2) {
        this.data = bArr;
        this.width = i;
        this.height = i2;
    }

    static IconColor capture(int i) {
        try {
            byte[] read = DebugSnapshot.read(67108864, "screencap", "-d", DebugSnapshot.displayId(i));
            ByteBuffer order = ByteBuffer.wrap(read).order(ByteOrder.LITTLE_ENDIAN);
            int i2 = order.getInt();
            int i3 = order.getInt();
            if (order.getInt() == 1 && i2 > 0 && i3 > 0 && read.length >= (i2 * i3 * 4) + 16) {
                return new IconColor(read, i2, i3);
            }
            return null;
        } catch (Exception e) {
            android.util.Log.w("LynkStatic", "icon colours: " + String.valueOf(e));
            return null;
        }
    }

    Boolean coloured(AccessibilityNodeInfo accessibilityNodeInfo) {
        Rect rect = new Rect();
        accessibilityNodeInfo.getBoundsInScreen(rect);
        if (rect.isEmpty() || rect.left < 0 || rect.top < 0 || rect.right > this.width || rect.bottom > this.height) {
            return null;
        }
        int i = 0;
        for (int i2 = rect.top; i2 < rect.bottom; i2++) {
            int i3 = rect.left;
            int i4 = (((this.width * i2) + i3) * 4) + HEADER;
            while (i3 < rect.right) {
                int i5 = this.data[i4] & 255;
                int i6 = this.data[i4 + 1] & 255;
                int i7 = this.data[i4 + 2] & 255;
                if (Math.max(i5, Math.max(i6, i7)) - Math.min(i5, Math.min(i6, i7)) > 90) {
                    i++;
                }
                i3++;
                i4 += 4;
            }
        }
        return Boolean.valueOf(i * 100 >= (rect.width() * rect.height()) * 3);
    }
}
