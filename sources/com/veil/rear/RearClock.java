package com.veil.rear;

import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.DisplayCutout;
import android.view.View;
import android.view.WindowInsets;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.TextClock;

/* loaded from: classes.dex */
final class RearClock extends TextClock {
    RearClock(Context context, final Panel panel) {
        super(context);
        final float rem = Panel.rearFit(context).rem();
        setFormat12Hour("HH:mm");
        setFormat24Hour("HH:mm");
        setTextColor(-1);
        setTextSize(0, 1.0f * rem);
        setSingleLine(true);
        setGravity(17);
        setTypeface(Typeface.DEFAULT, 1);
        setIncludeFontPadding(false);
        setMinHeight(Math.round(1.7f * rem));
        int round = Math.round(0.6f * rem);
        setPadding(round, 0, round, 0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(2013265920);
        gradientDrawable.setCornerRadius(2.0f * rem);
        setBackground(gradientDrawable);
        setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.RearClock$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Panel.this.clockHome();
            }
        });
        setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.veil.rear.RearClock$$ExternalSyntheticLambda1
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                return RearClock.this.m270lambda$new$1$comveilrearRearClock(rem, view, windowInsets);
            }
        });
    }

    /* renamed from: lambda$new$1$com-veil-rear-RearClock, reason: not valid java name */
    /* synthetic */ WindowInsets m270lambda$new$1$comveilrearRearClock(float f, View view, WindowInsets windowInsets) {
        DisplayCutout displayCutout = windowInsets.getDisplayCutout();
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) getLayoutParams();
        layoutParams.topMargin = (displayCutout == null ? 0 : displayCutout.getSafeInsetTop()) + Math.round(0.6f * f);
        layoutParams.rightMargin = (displayCutout != null ? displayCutout.getSafeInsetRight() : 0) + Math.round(f * 1.8f);
        setLayoutParams(layoutParams);
        return windowInsets;
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setContentDescription(String.valueOf(getText()) + "，返回背屏主页");
    }
}
