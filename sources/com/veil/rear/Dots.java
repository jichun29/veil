package com.veil.rear;

import android.content.Context;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.view.View;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/* loaded from: classes.dex */
final class Dots {
    private static final Map<Character, String[]> FONT;
    static final int RED = -2084821;
    private static final Matrix m;
    private static final Path tmp;
    private static final Path face = new Path();
    private static final Path top = new Path();

    private Dots() {
    }

    static {
        face.moveTo(0.2f, 0.0f);
        face.lineTo(1.0f, 0.0f);
        face.lineTo(1.0f, 0.7f);
        face.lineTo(0.8f, 1.0f);
        face.lineTo(0.0f, 1.0f);
        face.lineTo(0.0f, 0.3f);
        face.close();
        top.moveTo(0.2f, 0.0f);
        top.lineTo(1.0f, 0.0f);
        top.lineTo(0.8f, 0.2f);
        top.lineTo(0.1f, 0.2f);
        top.close();
        tmp = new Path();
        m = new Matrix();
        FONT = new HashMap();
        g('0', ".###.", "#...#", "#...#", "#...#", "#...#", "#...#", ".###.");
        g('1', "..#..", ".##..", "..#..", "..#..", "..#..", "..#..", ".###.");
        g('2', ".###.", "#...#", "....#", "...#.", "..#..", ".#...", "#####");
        g('3', "#####", "...#.", "..#..", "...#.", "....#", "#...#", ".###.");
        g('4', "...#.", "..##.", ".#.#.", "#..#.", "#####", "...#.", "...#.");
        g('5', "#####", "#....", "####.", "....#", "....#", "#...#", ".###.");
        g('6', "..##.", ".#...", "#....", "####.", "#...#", "#...#", ".###.");
        g('7', "#####", "....#", "...#.", "..#..", ".#...", ".#...", ".#...");
        g('8', ".###.", "#...#", "#...#", ".###.", "#...#", "#...#", ".###.");
        g('9', ".###.", "#...#", "#...#", ".####", "....#", "...#.", ".##..");
        g('-', "...", "...", "...", "###", "...", "...", "...");
        g((char) 176, ".#.", "#.#", ".#.", "...", "...", "...", "...");
        g('%', "##..#", "##..#", "...#.", "..#..", ".#...", "#..##", "#..##");
        g(':', ".", ".", "#", ".", "#", ".", ".");
        g('.', ".", ".", ".", ".", ".", ".", "#");
        g(' ', "..", "..", "..", "..", "..", "..", "..");
        g('E', "#####", "#....", "#....", "####.", "#....", "#....", "#####");
        g('V', "#...#", "#...#", "#...#", "#...#", ".#.#.", ".#.#.", "..#..");
        g('L', "#....", "#....", "#....", "#....", "#....", "#....", "#####");
        g('I', "#####", "..#..", "..#..", "..#..", "..#..", "..#..", "#####");
        g('N', "#...#", "##..#", "#.#.#", "#..##", "#...#", "#...#", "#...#");
        g('X', "#...#", "#...#", ".#.#.", "..#..", ".#.#.", "#...#", "#...#");
        g('K', "#...#", "#..#.", "#.#..", "##...", "#.#..", "#..#.", "#...#");
        g('M', "#...#", "##.##", "#.#.#", "#.#.#", "#...#", "#...#", "#...#");
        g('C', ".###.", "#...#", "#....", "#....", "#....", "#...#", ".###.");
    }

    static void crystal(Canvas canvas, float f, float f2, float f3, int i, Paint paint) {
        m.setScale(f3, f3);
        m.postTranslate(f, f2);
        face.transform(m, tmp);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(i);
        canvas.drawPath(tmp, paint);
        if (Color.alpha(i) > 200) {
            top.transform(m, tmp);
            paint.setColor(lighten(i));
            canvas.drawPath(tmp, paint);
        }
    }

    static void glow(Canvas canvas, float f, float f2, float f3, Paint paint) {
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(-1327227862);
        paint.setMaskFilter(new BlurMaskFilter(0.55f * f3, BlurMaskFilter.Blur.NORMAL));
        canvas.drawRect(f, f2, f + f3, f2 + f3, paint);
        paint.setMaskFilter(null);
    }

    static int lighten(int i) {
        if (i == RED) {
            return -812413;
        }
        int red = Color.red(i);
        int green = Color.green(i);
        int blue = Color.blue(i);
        return Color.argb(Color.alpha(i), red + (((255 - red) * 2) / 3), green + (((255 - green) * 2) / 3), blue + (((255 - blue) * 2) / 3));
    }

    private static void g(char c, String... strArr) {
        FONT.put(Character.valueOf(c), strArr);
    }

    static int cells(String str) {
        int i = 0;
        for (int i2 = 0; i2 < str.length(); i2++) {
            String[] strArr = FONT.get(Character.valueOf(str.charAt(i2)));
            int length = strArr == null ? 3 : strArr[0].length();
            int i3 = 1;
            if (i2 >= str.length() - 1) {
                i3 = 0;
            }
            i += length + i3;
        }
        return i;
    }

    static void text(Canvas canvas, String str, float f, float f2, float f3, int i, String str2, boolean z, Paint paint) {
        boolean z2;
        float length;
        boolean z3;
        int i2;
        int i3;
        String upperCase = str.toUpperCase(Locale.ROOT);
        float f4 = 0.8f * f3;
        for (int i4 = 0; i4 < 2; i4++) {
            float f5 = f;
            for (int i5 = 0; i5 < upperCase.length(); i5++) {
                char charAt = upperCase.charAt(i5);
                String[] strArr = FONT.get(Character.valueOf(charAt));
                if (strArr == null) {
                    length = 4.0f;
                } else {
                    if (str2 == null || str2.indexOf(charAt) < 0) {
                        z2 = false;
                    } else {
                        z2 = true;
                    }
                    int i6 = 0;
                    while (i6 < 7) {
                        int i7 = 0;
                        while (i7 < strArr[i6].length()) {
                            if (strArr[i6].charAt(i7) != '#') {
                                z3 = false;
                            } else {
                                z3 = true;
                            }
                            float f6 = (i7 * f3) + f5;
                            float f7 = f2 + (i6 * f3);
                            if (i4 == 0) {
                                if (z3 && z2) {
                                    glow(canvas, f6, f7, f4, paint);
                                }
                                i2 = i7;
                                i3 = i6;
                            } else if (z3) {
                                i2 = i7;
                                i3 = i6;
                                crystal(canvas, f6, f7, f4, z2 ? RED : i, paint);
                            } else {
                                i2 = i7;
                                i3 = i6;
                                if (z) {
                                    crystal(canvas, f6, f7, f4, 234881023, paint);
                                }
                            }
                            i7 = i2 + 1;
                            i6 = i3;
                        }
                        i6++;
                    }
                    length = strArr[0].length() + 1;
                }
                f5 += length * f3;
            }
        }
    }

    static final class Text extends View {
        private float cell;
        private int color;
        private boolean ghost;
        private final Paint gp;
        private final Paint p;
        private String red;
        private String text;

        Text(Context context, float f) {
            super(context);
            this.text = "";
            this.red = "";
            this.color = -1184279;
            this.ghost = true;
            this.p = new Paint(1);
            this.gp = new Paint(1);
            this.cell = f * context.getResources().getDisplayMetrics().density;
        }

        Text text(String str) {
            String upperCase = str == null ? "" : str.toUpperCase(Locale.ROOT);
            if (!upperCase.equals(this.text)) {
                this.text = upperCase;
                setContentDescription(upperCase);
                requestLayout();
                invalidate();
            }
            return this;
        }

        Text color(int i) {
            this.color = i;
            invalidate();
            return this;
        }

        Text red(String str) {
            this.red = str;
            invalidate();
            return this;
        }

        Text ghost(boolean z) {
            this.ghost = z;
            invalidate();
            return this;
        }

        private int width(String str) {
            int i = 0;
            for (int i2 = 0; i2 < str.length(); i2++) {
                String[] strArr = (String[]) Dots.FONT.get(Character.valueOf(str.charAt(i2)));
                int length = strArr == null ? 3 : strArr[0].length();
                int i3 = 1;
                if (i2 >= str.length() - 1) {
                    i3 = 0;
                }
                i += length + i3;
            }
            return i;
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(resolveSize(Math.round((width(this.text) * this.cell) + this.cell), i), resolveSize(Math.round((this.cell * 7.0f) + this.cell), i2));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int i;
            int i2;
            float f = this.cell * 0.8f;
            float f2 = this.cell / 2.0f;
            for (int i3 = 0; i3 < 2; i3++) {
                float f3 = f2;
                for (int i4 = 0; i4 < this.text.length(); i4++) {
                    char charAt = this.text.charAt(i4);
                    String[] strArr = (String[]) Dots.FONT.get(Character.valueOf(charAt));
                    if (strArr == null) {
                        f3 += this.cell * 4.0f;
                    } else {
                        boolean z = this.red.indexOf(charAt) >= 0;
                        int i5 = 0;
                        while (i5 < 7) {
                            int i6 = 0;
                            while (i6 < strArr[i5].length()) {
                                boolean z2 = strArr[i5].charAt(i6) == '#';
                                float f4 = (i6 * this.cell) + f3;
                                float f5 = (i5 * this.cell) + f2;
                                if (i3 == 0) {
                                    if (z2 && z) {
                                        Dots.glow(canvas, f4, f5, f, this.gp);
                                    }
                                    i = i6;
                                    i2 = i5;
                                } else if (z2) {
                                    i = i6;
                                    i2 = i5;
                                    Dots.crystal(canvas, f4, f5, f, z ? Dots.RED : this.color, this.p);
                                } else {
                                    i = i6;
                                    i2 = i5;
                                    if (this.ghost) {
                                        Dots.crystal(canvas, f4, f5, f, 234881023, this.p);
                                    }
                                }
                                i6 = i + 1;
                                i5 = i2;
                            }
                            i5++;
                        }
                        f3 += (strArr[0].length() + 1) * this.cell;
                    }
                }
            }
        }
    }

    static final class Bar extends View {
        private int color;
        private int level;
        private final int n;
        private final Paint p;

        Bar(Context context, int i) {
            super(context);
            this.color = -1184279;
            this.p = new Paint(1);
            this.n = i;
        }

        void set(int i, int i2) {
            this.level = Math.max(0, Math.min(100, i));
            this.color = i2;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float height = getHeight();
            float width = getWidth();
            int max = this.n == 1 ? 1 : Math.max(this.n, Math.round(width / (1.4f * height)));
            float f = max == 1 ? width : (width - height) / (max - 1);
            if (max != 1) {
                width = 0.78f * f;
            }
            float min = Math.min(height, width);
            int round = Math.round((this.level * max) / 100.0f);
            int i = (this.level <= 0 || round != 0) ? round : 1;
            int i2 = 0;
            while (i2 < max) {
                Dots.crystal(canvas, i2 * f, (height - min) / 2.0f, min, i2 < i ? this.color : 452984831, this.p);
                i2++;
            }
        }
    }
}
