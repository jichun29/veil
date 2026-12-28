package com.veil.rear;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.view.View;

/* loaded from: classes.dex */
final class HomeButton extends View {
    private final Paint disc;
    private final Path house;
    private final Paint icon;

    HomeButton(Context context) {
        super(context);
        this.disc = new Paint(1);
        this.icon = new Paint(1);
        this.house = new Path();
        this.disc.setColor(-1728053248);
        this.icon.setColor(-218103809);
        this.icon.setStyle(Paint.Style.STROKE);
        this.icon.setStrokeJoin(Paint.Join.ROUND);
        this.icon.setStrokeCap(Paint.Cap.ROUND);
        setContentDescription("背屏主页");
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float width = getWidth();
        float height = getHeight();
        float min = Math.min(width, height) / 2.0f;
        float f = width / 2.0f;
        float f2 = height / 2.0f;
        float f3 = 0.48f * min;
        canvas.drawCircle(f, f2, min, this.disc);
        this.icon.setStrokeWidth(min * 0.12f);
        this.house.reset();
        float f4 = f2 - (0.05f * f3);
        this.house.moveTo(f - f3, f4);
        this.house.lineTo(f, f2 - (0.85f * f3));
        this.house.lineTo(f + f3, f4);
        float f5 = 0.72f * f3;
        float f6 = f - f5;
        float f7 = f2 - (0.25f * f3);
        this.house.moveTo(f6, f7);
        float f8 = f2 + (f3 * 0.8f);
        this.house.lineTo(f6, f8);
        float f9 = f + f5;
        this.house.lineTo(f9, f8);
        this.house.lineTo(f9, f7);
        canvas.drawPath(this.house, this.icon);
    }
}
