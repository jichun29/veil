package com.veil.rear;

import android.R;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.StateListDrawable;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.DecelerateInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import com.veil.rear.Ui;
import java.util.ArrayList;
import java.util.List;
import java.util.function.BooleanSupplier;

/* loaded from: classes.dex */
final class Ui {
    static final int ACCENT = -2084821;
    static final int ACCENT_SOFT = 585117739;
    static final int BAD = -1026226;
    static final int BAD_SOFT = 418404174;
    static final int BG = -16777216;
    static final int DANGER = 2;
    static final int DIM = -10987427;
    static final int LINE = -14803423;
    static final int MUTED = -7500398;
    static final int OK = -1184279;
    static final int ON_ACCENT = -1;
    static final int ON_PRIMARY = -16053492;
    static final int PANEL = -15921906;
    static final int PANEL2 = -15395561;
    static final int PANEL3 = -14277079;
    static final int PRIMARY_BG = -1184279;
    static final int R = 6;
    static final int R_SM = 4;
    static final int TEXT = -1184279;
    private static final int TOAST_TAG = 22343;
    static final int WARN = -1461684;
    static final int WARN_SOFT = 417968716;
    final Context c;
    private final float density;
    static final int NORMAL = 0;
    static final Typeface MEDIUM = Typeface.create("sans-serif-medium", NORMAL);
    static final int PRIMARY = 1;
    static final Typeface BOLD = Typeface.create("sans-serif", PRIMARY);
    static final Typeface LIGHT = Typeface.create("sans-serif-light", NORMAL);
    static final Typeface MONO = Typeface.MONOSPACE;

    Ui(Context context) {
        this.c = context;
        this.density = context.getResources().getDisplayMetrics().density;
    }

    int dp(float f) {
        return Math.round(this.density * f);
    }

    int screenWidthDp() {
        return this.c.getResources().getConfiguration().screenWidthDp;
    }

    int screenHeightDp() {
        return this.c.getResources().getConfiguration().screenHeightDp;
    }

    GradientDrawable round(int i, int i2, float f) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(f));
        if (i2 != 0) {
            gradientDrawable.setStroke(Math.max(PRIMARY, dp(1.0f)), i2);
        }
        return gradientDrawable;
    }

    Drawable press(Drawable drawable) {
        return new RippleDrawable(ColorStateList.valueOf(822083583), drawable, drawable == null ? new ColorDrawable(ON_ACCENT) : null);
    }

    TextView text(CharSequence charSequence, float f, int i) {
        TextView textView = new TextView(this.c);
        textView.setText(charSequence);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setIncludeFontPadding(true);
        return textView;
    }

    TextView medium(CharSequence charSequence, float f, int i) {
        TextView text = text(charSequence, f, i);
        text.setTypeface(MEDIUM);
        return text;
    }

    TextView bold(CharSequence charSequence, float f, int i) {
        TextView text = text(charSequence, f, i);
        text.setTypeface(BOLD);
        return text;
    }

    TextView mono(CharSequence charSequence, float f, int i) {
        TextView text = text(charSequence, f, i);
        text.setTypeface(MONO);
        text.setLetterSpacing(0.1f);
        text.setAllCaps(true);
        return text;
    }

    TextView line(TextView textView) {
        textView.setSingleLine(true);
        textView.setEllipsize(TextUtils.TruncateAt.END);
        return textView;
    }

    LinearLayout col() {
        LinearLayout linearLayout = new LinearLayout(this.c);
        linearLayout.setOrientation(PRIMARY);
        return linearLayout;
    }

    LinearLayout row() {
        LinearLayout linearLayout = new LinearLayout(this.c);
        linearLayout.setOrientation(NORMAL);
        linearLayout.setGravity(16);
        linearLayout.setBaselineAligned(false);
        return linearLayout;
    }

    View spacer() {
        View view = new View(this.c);
        view.setLayoutParams(new LinearLayout.LayoutParams(NORMAL, PRIMARY, 1.0f));
        return view;
    }

    View hline() {
        View view = new View(this.c);
        view.setBackgroundColor(LINE);
        return view;
    }

    LinearLayout.LayoutParams lp(int i, int i2) {
        return new LinearLayout.LayoutParams(i, i2);
    }

    LinearLayout.LayoutParams weight(float f) {
        return new LinearLayout.LayoutParams(NORMAL, -2, f);
    }

    void add(LinearLayout linearLayout, View view, int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(ON_ACCENT, -2);
        layoutParams.topMargin = dp(i);
        linearLayout.addView(view, layoutParams);
    }

    void addH(LinearLayout linearLayout, View view, int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(i);
        linearLayout.addView(view, layoutParams);
    }

    LinearLayout card() {
        LinearLayout col = col();
        col.setBackground(round(PANEL, LINE, 6.0f));
        return col;
    }

    Drawable icon(String str, int i) {
        Drawable mutate = this.c.getDrawable(this.c.getResources().getIdentifier("ic_" + str, "drawable", this.c.getPackageName())).mutate();
        mutate.setTint(i);
        return mutate;
    }

    ImageView image(String str, int i, int i2) {
        ImageView imageView = new ImageView(this.c);
        imageView.setImageDrawable(icon(str, i));
        float f = i2;
        imageView.setLayoutParams(new LinearLayout.LayoutParams(dp(f), dp(f)));
        return imageView;
    }

    TextView button(String str, int i, String str2, final Runnable runnable) {
        int i2;
        GradientDrawable round;
        if (i == PRIMARY) {
            i2 = ON_PRIMARY;
        } else {
            i2 = i == DANGER ? BAD : -1184279;
        }
        TextView medium = medium(str, 17.0f, i2);
        medium.setGravity(17);
        medium.setSingleLine(true);
        medium.setMinHeight(dp(52.0f));
        medium.setMinimumHeight(dp(52.0f));
        medium.setPadding(dp(str2 == null ? 24.0f : 20.0f), NORMAL, dp(24.0f), NORMAL);
        if (i == PRIMARY) {
            round = round(-1184279, NORMAL, 4.0f);
        } else {
            round = round(NORMAL, i == DANGER ? 1441814350 : PANEL3, 4.0f);
        }
        medium.setBackground(press(round));
        if (str2 != null) {
            Drawable icon = icon(str2, i2);
            icon.setBounds(NORMAL, NORMAL, dp(20.0f), dp(20.0f));
            medium.setCompoundDrawables(icon, null, null, null);
            medium.setCompoundDrawablePadding(dp(8.0f));
        }
        medium.setFocusable(true);
        medium.setClickable(true);
        if (runnable != null) {
            medium.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Ui$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    runnable.run();
                }
            });
        }
        return medium;
    }

    TextView button(String str, int i, Runnable runnable) {
        return button(str, i, null, runnable);
    }

    TextView small(TextView textView) {
        textView.setMinHeight(dp(46.0f));
        textView.setMinimumHeight(dp(46.0f));
        textView.setTextSize(16.0f);
        textView.setPadding(textView.getPaddingLeft() - dp(4.0f), NORMAL, textView.getPaddingRight() - dp(4.0f), NORMAL);
        return textView;
    }

    void enable(View view, boolean z) {
        view.setEnabled(z);
        view.setAlpha(z ? 1.0f : 0.4f);
    }

    ImageView iconButton(String str, String str2, final Runnable runnable) {
        ImageView imageView = new ImageView(this.c);
        imageView.setImageDrawable(icon(str, -1184279));
        imageView.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        imageView.setPadding(dp(12.0f), dp(12.0f), dp(12.0f), dp(12.0f));
        imageView.setBackground(press(round(NORMAL, PANEL3, 4.0f)));
        imageView.setContentDescription(str2);
        imageView.setFocusable(true);
        imageView.setClickable(true);
        if (runnable != null) {
            imageView.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Ui$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    runnable.run();
                }
            });
        }
        imageView.setLayoutParams(new LinearLayout.LayoutParams(dp(44.0f), dp(44.0f)));
        return imageView;
    }

    TextView chip(String str, boolean z, final Runnable runnable) {
        GradientDrawable round;
        TextView text = text(str, 16.0f, z ? ON_PRIMARY : -1184279);
        text.setGravity(17);
        text.setSingleLine(true);
        text.setMinHeight(dp(38.0f));
        text.setMinimumHeight(dp(38.0f));
        text.setPadding(dp(16.0f), NORMAL, dp(16.0f), NORMAL);
        if (z) {
            round = round(-1184279, NORMAL, 4.0f);
        } else {
            round = round(NORMAL, PANEL3, 4.0f);
        }
        text.setBackground(press(round));
        text.setFocusable(true);
        if (runnable != null) {
            text.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Ui$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    runnable.run();
                }
            });
        }
        return text;
    }

    TextView badge(String str) {
        TextView text = text(str, 14.0f, MUTED);
        text.setSingleLine(true);
        text.setPadding(dp(10.0f), dp(3.0f), dp(10.0f), dp(3.0f));
        text.setBackground(round(PANEL2, NORMAL, 4.0f));
        return text;
    }

    TextView label(String str) {
        TextView text = text(str, 16.0f, MUTED);
        text.setLetterSpacing(0.03f);
        return text;
    }

    EditText field(String str, String str2) {
        EditText editText = new EditText(this.c);
        editText.setTextSize(18.0f);
        editText.setTextColor(-1184279);
        editText.setHintTextColor(DIM);
        editText.setSingleLine(true);
        editText.setHint(str);
        editText.setText(str2);
        editText.setMinHeight(dp(56.0f));
        editText.setPadding(dp(18.0f), dp(8.0f), dp(18.0f), dp(8.0f));
        editText.setBackground(fieldBackground());
        editText.setImeOptions(268435456);
        return editText;
    }

    EditText area(String str, String str2, int i) {
        EditText field = field(str, str2);
        field.setSingleLine(false);
        field.setMinLines(i);
        field.setGravity(8388659);
        field.setInputType(131073);
        field.setPadding(dp(18.0f), dp(14.0f), dp(18.0f), dp(14.0f));
        return field;
    }

    Drawable fieldBackground() {
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_focused}, round(PANEL2, MUTED, 4.0f));
        stateListDrawable.addState(new int[NORMAL], round(PANEL2, LINE, 4.0f));
        return stateListDrawable;
    }

    TextView warn(String str) {
        TextView text = text(str, 16.0f, WARN);
        text.setLineSpacing(0.0f, 1.2f);
        text.setPadding(dp(18.0f), dp(13.0f), dp(18.0f), dp(13.0f));
        text.setBackground(round(WARN_SOFT, NORMAL, 4.0f));
        return text;
    }

    TextView note(String str) {
        TextView text = text(str, 16.0f, MUTED);
        text.setLineSpacing(0.0f, 1.2f);
        text.setPadding(dp(18.0f), dp(13.0f), dp(18.0f), dp(13.0f));
        text.setBackground(round(PANEL2, NORMAL, 4.0f));
        return text;
    }

    TextView sub(String str) {
        TextView text = text(str, 15.0f, MUTED);
        text.setLineSpacing(0.0f, 1.2f);
        return text;
    }

    static final class Toggle extends View {
        private final float d;
        private Listener listener;
        private boolean on;
        private final Paint paint;
        private float pos;
        private final RectF rect;

        interface Listener {
            void changed(Toggle toggle, boolean z);
        }

        Toggle(Context context, boolean z) {
            super(context);
            this.paint = new Paint(Ui.PRIMARY);
            this.rect = new RectF();
            this.on = z;
            this.pos = z ? 1.0f : 0.0f;
            this.d = context.getResources().getDisplayMetrics().density;
            setFocusable(true);
            setClickable(true);
            setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Ui$Toggle$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Ui.Toggle.this.m316lambda$new$0$comveilrearUi$Toggle(view);
                }
            });
            setMinimumWidth(Math.round(this.d * 64.0f));
            setMinimumHeight(Math.round(this.d * 48.0f));
        }

        /* renamed from: lambda$new$0$com-veil-rear-Ui$Toggle, reason: not valid java name */
        /* synthetic */ void m316lambda$new$0$comveilrearUi$Toggle(View view) {
            setChecked(this.on ^ Ui.PRIMARY, true);
        }

        boolean isChecked() {
            return this.on;
        }

        void setListener(Listener listener) {
            this.listener = listener;
        }

        void setChecked(boolean z) {
            setChecked(z, false);
        }

        void setChecked(boolean z, boolean z2) {
            if (z == this.on) {
                return;
            }
            this.on = z;
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.pos, this.on ? 1.0f : 0.0f);
            ofFloat.setDuration(160L);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.veil.rear.Ui$Toggle$$ExternalSyntheticLambda1
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    Ui.Toggle.this.m317lambda$setChecked$1$comveilrearUi$Toggle(valueAnimator);
                }
            });
            ofFloat.start();
            sendAccessibilityEvent(Ui.PRIMARY);
            if (!z2 || this.listener == null) {
                return;
            }
            this.listener.changed(this, this.on);
        }

        /* renamed from: lambda$setChecked$1$com-veil-rear-Ui$Toggle, reason: not valid java name */
        /* synthetic */ void m317lambda$setChecked$1$comveilrearUi$Toggle(ValueAnimator valueAnimator) {
            this.pos = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(resolveSize(Math.round(this.d * 64.0f), i), resolveSize(Math.round(this.d * 48.0f), i2));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f = this.d * 64.0f;
            float f2 = this.d * 37.0f;
            float width = (getWidth() - f) / 2.0f;
            float height = (getHeight() - f2) / 2.0f;
            this.rect.set(width, height, width + f, height + f2);
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setColor(blend(Ui.PANEL2, -1184279, this.pos));
            float f3 = f2 / 2.0f;
            canvas.drawRoundRect(this.rect, f3, f3, this.paint);
            if (this.pos < 1.0f) {
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeWidth(this.d);
                this.paint.setColor(Ui.PANEL3);
                this.paint.setAlpha(Math.round((1.0f - this.pos) * 255.0f));
                canvas.drawRoundRect(this.rect, f3, f3, this.paint);
                this.paint.setAlpha(255);
            }
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setColor(blend(-9539980, Ui.ON_PRIMARY, this.pos));
            float f4 = this.d * 14.0f;
            canvas.drawCircle(width + (this.d * 4.0f) + f4 + (this.pos * ((f - (this.d * 8.0f)) - (2.0f * f4))), height + f3, f4, this.paint);
            if (!isEnabled()) {
                this.paint.setColor(-2146759924);
                canvas.drawRoundRect(this.rect, f3, f3, this.paint);
            }
        }

        @Override // android.view.View
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
            super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
            accessibilityNodeInfo.setClassName(Switch.class.getName());
            accessibilityNodeInfo.setCheckable(true);
            accessibilityNodeInfo.setChecked(this.on);
        }

        static int blend(int i, int i2, float f) {
            return Color.rgb(Math.round(Color.red(i) + ((Color.red(i2) - Color.red(i)) * f)), Math.round(Color.green(i) + ((Color.green(i2) - Color.green(i)) * f)), Math.round(Color.blue(i) + ((Color.blue(i2) - Color.blue(i)) * f)));
        }
    }

    Toggle toggle(boolean z, String str, Toggle.Listener listener) {
        Toggle toggle = new Toggle(this.c, z);
        toggle.setContentDescription(str);
        toggle.setListener(listener);
        return toggle;
    }

    static final class Seg extends LinearLayout {
        final List<TextView> items;
        Listener listener;
        int selected;
        private final Ui ui;

        interface Listener {
            void selected(int i);
        }

        Seg(Ui ui, String[] strArr, int i, Listener listener) {
            super(ui.c);
            this.items = new ArrayList();
            this.selected = Ui.ON_ACCENT;
            this.listener = listener;
            setPadding(ui.dp(3.0f), ui.dp(3.0f), ui.dp(3.0f), ui.dp(3.0f));
            setBackground(ui.round(Ui.NORMAL, Ui.PANEL3, 4.0f));
            for (final int i2 = Ui.NORMAL; i2 < strArr.length; i2 += Ui.PRIMARY) {
                TextView text = ui.text(strArr[i2], 15.0f, Ui.MUTED);
                text.setGravity(17);
                text.setSingleLine(true);
                text.setFocusable(true);
                text.setPadding(ui.dp(6.0f), Ui.NORMAL, ui.dp(6.0f), Ui.NORMAL);
                text.setAutoSizeTextTypeUniformWithConfiguration(10, 15, Ui.PRIMARY, Ui.DANGER);
                text.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Ui$Seg$$ExternalSyntheticLambda0
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        Ui.Seg.this.m315lambda$new$0$comveilrearUi$Seg(i2, view);
                    }
                });
                this.items.add(text);
                addView(text, new LinearLayout.LayoutParams(Ui.NORMAL, ui.dp(46.0f), 1.0f));
            }
            this.ui = ui;
            select(i, false);
        }

        /* renamed from: lambda$new$0$com-veil-rear-Ui$Seg, reason: not valid java name */
        /* synthetic */ void m315lambda$new$0$comveilrearUi$Seg(int i, View view) {
            select(i, true);
        }

        void select(int i, boolean z) {
            this.selected = i;
            int i2 = Ui.NORMAL;
            while (i2 < this.items.size()) {
                TextView textView = this.items.get(i2);
                boolean z2 = i2 == i ? true : Ui.NORMAL;
                int i3 = Ui.MUTED;
                textView.setTextColor(z2 ? -1184279 : Ui.MUTED);
                textView.setTypeface(z2 ? Ui.MEDIUM : Typeface.DEFAULT);
                textView.setSelected(z2);
                if (z2) {
                    i3 = Ui.ON_PRIMARY;
                }
                textView.setTextColor(i3);
                textView.setBackground(z2 ? this.ui.round(-1184279, Ui.NORMAL, 3.0f) : null);
                i2 += Ui.PRIMARY;
            }
            if (!z || this.listener == null) {
                return;
            }
            this.listener.selected(i);
        }
    }

    Seg seg(String[] strArr, int i, Seg.Listener listener) {
        return new Seg(this, strArr, i, listener);
    }

    LinearLayout option(String str, String str2, final boolean z, final Runnable runnable) {
        LinearLayout row = row();
        row.setPadding(dp(20.0f), dp(16.0f), dp(20.0f), dp(16.0f));
        row.setBackground(press(z ? round(PANEL2, -1184279, 4.0f) : round(PANEL2, NORMAL, 4.0f)));
        row.addView(new View(this, this.c) { // from class: com.veil.rear.Ui.1
            final Paint p = new Paint(Ui.PRIMARY);
            final /* synthetic */ Ui this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                float width = getWidth() / 2.0f;
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(this.this$0.dp(1.5f));
                this.p.setColor(z ? -1184279 : Ui.DIM);
                canvas.drawCircle(width, width, width - this.this$0.dp(1.5f), this.p);
                if (z) {
                    Dots.crystal(canvas, width - this.this$0.dp(5.0f), width - this.this$0.dp(5.0f), this.this$0.dp(10.0f), Ui.ACCENT, this.p);
                }
            }
        }, new LinearLayout.LayoutParams(dp(26.0f), dp(26.0f)));
        LinearLayout col = col();
        col.addView(medium(str, 20.0f, -1184279));
        if (str2 != null && !str2.isEmpty()) {
            col.addView(text(str2, 15.0f, MUTED));
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(NORMAL, -2, 1.0f);
        layoutParams.leftMargin = dp(18.0f);
        row.addView(col, layoutParams);
        row.setFocusable(true);
        row.setClickable(true);
        if (runnable != null) {
            row.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Ui$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    runnable.run();
                }
            });
        }
        row.setContentDescription(str + (z ? "，已选择" : ""));
        return row;
    }

    static final class Flow extends ViewGroup {
        final int gapX;
        final int gapY;

        Flow(Context context, int i, int i2) {
            super(context);
            this.gapX = i;
            this.gapY = i2;
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            int size = (View.MeasureSpec.getSize(i) - getPaddingLeft()) - getPaddingRight();
            boolean z = View.MeasureSpec.getMode(i) == 0 ? true : Ui.NORMAL;
            int i3 = Ui.NORMAL;
            int i4 = i3;
            int i5 = i4;
            int i6 = i5;
            int i7 = i6;
            while (i3 < getChildCount()) {
                View childAt = getChildAt(i3);
                if (childAt.getVisibility() != 8) {
                    childAt.measure(View.MeasureSpec.makeMeasureSpec(z ? Ui.NORMAL : size, z ? Ui.NORMAL : Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(Ui.NORMAL, Ui.NORMAL));
                    int measuredWidth = childAt.getMeasuredWidth();
                    int measuredHeight = childAt.getMeasuredHeight();
                    if (!z && i7 > 0 && i7 + measuredWidth > size) {
                        i5 += i6 + this.gapY;
                        i6 = Ui.NORMAL;
                        i7 = i6;
                    }
                    i7 += measuredWidth + this.gapX;
                    i6 = Math.max(i6, measuredHeight);
                    i4 = Math.max(i4, i7 - this.gapX);
                }
                i3 += Ui.PRIMARY;
            }
            setMeasuredDimension(z ? i4 + getPaddingLeft() + getPaddingRight() : View.MeasureSpec.getSize(i), i5 + i6 + getPaddingTop() + getPaddingBottom());
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
            int paddingLeft = ((i3 - i) - getPaddingLeft()) - getPaddingRight();
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            int i5 = Ui.NORMAL;
            int i6 = i5;
            int i7 = i6;
            int i8 = i7;
            while (i5 < getChildCount()) {
                View childAt = getChildAt(i5);
                if (childAt.getVisibility() != 8) {
                    int measuredWidth = childAt.getMeasuredWidth();
                    int measuredHeight = childAt.getMeasuredHeight();
                    if (i8 > 0 && i8 + measuredWidth > paddingLeft) {
                        place(arrayList, arrayList2, i6, i7);
                        arrayList.clear();
                        arrayList2.clear();
                        i6 += i7 + this.gapY;
                        i7 = Ui.NORMAL;
                        i8 = i7;
                    }
                    arrayList2.add(Integer.valueOf(i8));
                    arrayList.add(childAt);
                    i8 += measuredWidth + this.gapX;
                    i7 = Math.max(i7, measuredHeight);
                }
                i5 += Ui.PRIMARY;
            }
            place(arrayList, arrayList2, i6, i7);
        }

        private void place(List<View> list, List<Integer> list2, int i, int i2) {
            for (int i3 = Ui.NORMAL; i3 < list.size(); i3 += Ui.PRIMARY) {
                View view = list.get(i3);
                int intValue = list2.get(i3).intValue();
                int paddingTop = getPaddingTop() + i + ((i2 - view.getMeasuredHeight()) / Ui.DANGER);
                view.layout(getPaddingLeft() + intValue, paddingTop, getPaddingLeft() + intValue + view.getMeasuredWidth(), view.getMeasuredHeight() + paddingTop);
            }
        }
    }

    Flow flow(int i) {
        float f = i;
        return new Flow(this.c, dp(f), dp(f));
    }

    static final class Choice {
        final BooleanSupplier click;
        final String label;
        final int style;

        Choice(String str, int i, BooleanSupplier booleanSupplier) {
            this.label = str;
            this.style = i;
            this.click = booleanSupplier;
        }

        static Choice close(String str) {
            return new Choice(str, Ui.NORMAL, new BooleanSupplier() { // from class: com.veil.rear.Ui$Choice$$ExternalSyntheticLambda0
                @Override // java.util.function.BooleanSupplier
                public final boolean getAsBoolean() {
                    return Ui.Choice.lambda$close$0();
                }
            });
        }

        static /* synthetic */ boolean lambda$close$0() {
            return true;
        }

        static /* synthetic */ boolean lambda$of$1(Runnable runnable) {
            if (runnable == null) {
                return true;
            }
            runnable.run();
            return true;
        }

        static Choice of(String str, int i, final Runnable runnable) {
            return new Choice(str, i, new BooleanSupplier() { // from class: com.veil.rear.Ui$Choice$$ExternalSyntheticLambda1
                @Override // java.util.function.BooleanSupplier
                public final boolean getAsBoolean() {
                    return Ui.Choice.lambda$of$1(runnable);
                }
            });
        }
    }

    static final class Modal {
        LinearLayout body;
        LinearLayout box;
        LinearLayout buttons;
        final List<TextView> choices = new ArrayList();
        Dialog dialog;
        TextView title;

        Modal() {
        }

        void dismiss() {
            if (this.dialog.isShowing()) {
                this.dialog.dismiss();
            }
        }

        boolean showing() {
            return this.dialog.isShowing();
        }
    }

    Modal modal(Activity activity, String str, Object obj, int i, Choice... choiceArr) {
        final Modal modal = new Modal();
        Dialog dialog = new Dialog(activity);
        modal.dialog = dialog;
        dialog.requestWindowFeature(PRIMARY);
        LinearLayout col = col();
        modal.box = col;
        col.setPadding(dp(24.0f), dp(24.0f), dp(24.0f), dp(20.0f));
        col.setBackground(round(PANEL, PANEL3, 6.0f));
        modal.title = bold(str, 22.0f, -1184279);
        col.addView(modal.title);
        LinearLayout col2 = col();
        modal.body = col2;
        if (obj instanceof CharSequence) {
            TextView text = text((CharSequence) obj, 18.0f, MUTED);
            text.setLineSpacing(0.0f, 1.3f);
            col2.addView(text);
        } else if (obj instanceof View) {
            col2.addView((View) obj, new LinearLayout.LayoutParams(ON_ACCENT, -2));
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(ON_ACCENT, NORMAL, 1.0f);
        layoutParams.topMargin = dp(16.0f);
        if ((obj instanceof ListView) || (obj instanceof ScrollView) || ((obj instanceof View) && "fixed".equals(((View) obj).getTag()))) {
            col.addView(col2, layoutParams);
        } else {
            ScrollView scrollView = new ScrollView(this.c);
            scrollView.addView(col2);
            col.addView(scrollView, layoutParams);
        }
        LinearLayout row = row();
        modal.buttons = row;
        row.setGravity(8388629);
        int length = choiceArr.length;
        for (int i2 = NORMAL; i2 < length; i2 += PRIMARY) {
            final Choice choice = choiceArr[i2];
            TextView button = button(choice.label, choice.style, null);
            button.setMinHeight(dp(56.0f));
            button.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Ui$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Ui.lambda$modal$4(Ui.Choice.this, modal, view);
                }
            });
            modal.choices.add(button);
            addH(row, button, 12);
        }
        if (choiceArr.length > 0) {
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(ON_ACCENT, -2);
            layoutParams2.topMargin = dp(22.0f);
            col.addView(row, layoutParams2);
        }
        dialog.setContentView(col);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(NORMAL));
            window.setLayout(Math.min(this.c.getResources().getDisplayMetrics().widthPixels - dp(32.0f), dp(i > 0 ? i : 640.0f)), -2);
            window.setDimAmount(0.6f);
            window.addFlags(DANGER);
            window.setSoftInputMode(19);
        }
        dialog.show();
        return modal;
    }

    static /* synthetic */ void lambda$modal$4(Choice choice, Modal modal, View view) {
        if (choice.click.getAsBoolean()) {
            modal.dismiss();
        }
    }

    void toast(Activity activity, String str) {
        final ViewGroup viewGroup = (ViewGroup) activity.getWindow().getDecorView();
        Integer valueOf = Integer.valueOf(TOAST_TAG);
        View findViewWithTag = viewGroup.findViewWithTag(valueOf);
        if (findViewWithTag != null) {
            viewGroup.removeView(findViewWithTag);
        }
        final TextView text = text(str, 15.0f, -1184279);
        text.setTag(valueOf);
        text.setGravity(17);
        text.setMaxWidth(dp(720.0f));
        text.setPadding(dp(22.0f), dp(12.0f), dp(22.0f), dp(12.0f));
        text.setBackground(round(-15066596, -13619148, 4.0f));
        text.setElevation(dp(12.0f));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 81);
        layoutParams.bottomMargin = dp(110.0f);
        text.setMaxWidth(this.c.getResources().getDisplayMetrics().widthPixels - dp(48.0f));
        viewGroup.addView(text, layoutParams);
        text.setAlpha(0.0f);
        text.setTranslationY(dp(20.0f));
        text.animate().alpha(1.0f).translationY(0.0f).setDuration(200L).start();
        text.postDelayed(new Runnable() { // from class: com.veil.rear.Ui$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                r0.animate().alpha(0.0f).setDuration(250L).withEndAction(new Runnable() { // from class: com.veil.rear.Ui$$ExternalSyntheticLambda7
                    @Override // java.lang.Runnable
                    public final void run() {
                        r1.removeView(r2);
                    }
                }).start();
            }
        }, Math.max(2200, Math.min(5000, str.length() * 120)));
    }

    static final class Drawer extends LinearLayout {
        final FrameLayout content;
        final LinearLayout footer;
        final LinearLayout header;
        Runnable onClose;
        final TextView title;
        final int widthDp;

        Drawer(Ui ui, String str, int i) {
            super(ui.c);
            setOrientation(Ui.PRIMARY);
            this.widthDp = i;
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(Ui.PANEL);
            gradientDrawable.setStroke(ui.dp(1.0f), Ui.PANEL3);
            setBackground(gradientDrawable);
            setElevation(ui.dp(24.0f));
            setClickable(true);
            this.header = ui.row();
            this.header.setPadding(ui.dp(20.0f), ui.dp(20.0f), ui.dp(16.0f), ui.dp(10.0f));
            this.title = ui.bold(str, 22.0f, -1184279);
            ui.line(this.title);
            this.header.addView(this.title, new LinearLayout.LayoutParams(Ui.NORMAL, -2, 1.0f));
            addView(this.header, new LinearLayout.LayoutParams(Ui.ON_ACCENT, -2));
            this.content = new FrameLayout(ui.c);
            addView(this.content, new LinearLayout.LayoutParams(Ui.ON_ACCENT, Ui.NORMAL, 1.0f));
            this.footer = ui.row();
            this.footer.setPadding(ui.dp(32.0f), ui.dp(16.0f), ui.dp(32.0f), ui.dp(16.0f));
            this.footer.setVisibility(8);
            View hline = ui.hline();
            hline.setTag("footer-line");
            hline.setVisibility(8);
            addView(hline, new LinearLayout.LayoutParams(Ui.ON_ACCENT, ui.dp(1.0f)));
            addView(this.footer, new LinearLayout.LayoutParams(Ui.ON_ACCENT, -2));
        }

        void headerAdd(View view, int i, Ui ui) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.leftMargin = ui.dp(i);
            this.header.addView(view, layoutParams);
        }

        void showFooter() {
            this.footer.setVisibility(Ui.NORMAL);
            findViewWithTag("footer-line").setVisibility(Ui.NORMAL);
        }
    }

    static final class Drawers {
        final FrameLayout root;
        final View scrim;
        final List<Drawer> stack = new ArrayList();
        final Ui ui;

        Drawers(Ui ui, FrameLayout frameLayout) {
            this.ui = ui;
            this.root = frameLayout;
            this.scrim = new View(ui.c);
            this.scrim.setBackgroundColor(-1509949440);
            this.scrim.setAlpha(0.0f);
            this.scrim.setVisibility(8);
            this.scrim.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.Ui$Drawers$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Ui.Drawers.this.m314lambda$new$0$comveilrearUi$Drawers(view);
                }
            });
            frameLayout.addView(this.scrim, new FrameLayout.LayoutParams(Ui.ON_ACCENT, Ui.ON_ACCENT));
        }

        /* renamed from: lambda$new$0$com-veil-rear-Ui$Drawers, reason: not valid java name */
        /* synthetic */ void m314lambda$new$0$comveilrearUi$Drawers(View view) {
            closeTop();
        }

        boolean open() {
            return !this.stack.isEmpty();
        }

        Drawer top() {
            if (this.stack.isEmpty()) {
                return null;
            }
            return this.stack.get(this.stack.size() + Ui.ON_ACCENT);
        }

        void show(Drawer drawer) {
            this.root.addView(drawer, new FrameLayout.LayoutParams(Math.min(this.ui.dp(drawer.widthDp), (this.root.getWidth() > 0 ? this.root.getWidth() : this.ui.c.getResources().getDisplayMetrics().widthPixels) - this.ui.dp(40.0f)), Ui.ON_ACCENT, 8388611));
            this.stack.add(drawer);
            this.scrim.bringToFront();
            drawer.bringToFront();
            this.scrim.setVisibility(Ui.NORMAL);
            this.scrim.animate().alpha(1.0f).setDuration(220L).start();
            drawer.setTranslationX((-r0) - this.ui.dp(30.0f));
            drawer.animate().translationX(0.0f).setDuration(280L).setInterpolator(new DecelerateInterpolator(2.0f)).start();
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public void close(final Drawer drawer) {
            if (this.stack.remove(drawer)) {
                hideKeyboard(drawer);
                drawer.animate().translationX((-drawer.getWidth()) - this.ui.dp(30.0f)).setDuration(220L).withEndAction(new Runnable() { // from class: com.veil.rear.Ui$Drawers$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        Ui.Drawers.this.m312lambda$close$1$comveilrearUi$Drawers(drawer);
                    }
                }).start();
                if (this.stack.isEmpty()) {
                    this.scrim.animate().alpha(0.0f).setDuration(200L).withEndAction(new Runnable() { // from class: com.veil.rear.Ui$Drawers$$ExternalSyntheticLambda1
                        @Override // java.lang.Runnable
                        public final void run() {
                            Ui.Drawers.this.m313lambda$close$2$comveilrearUi$Drawers();
                        }
                    }).start();
                } else {
                    this.scrim.bringToFront();
                    top().bringToFront();
                }
                if (drawer.onClose != null) {
                    drawer.onClose.run();
                }
            }
        }

        /* renamed from: lambda$close$1$com-veil-rear-Ui$Drawers, reason: not valid java name */
        /* synthetic */ void m312lambda$close$1$comveilrearUi$Drawers(Drawer drawer) {
            this.root.removeView(drawer);
        }

        /* renamed from: lambda$close$2$com-veil-rear-Ui$Drawers, reason: not valid java name */
        /* synthetic */ void m313lambda$close$2$comveilrearUi$Drawers() {
            if (this.stack.isEmpty()) {
                this.scrim.setVisibility(8);
            }
        }

        void closeTop() {
            Drawer pVar = top();
            if (pVar != null) {
                close(pVar);
            }
        }

        void closeAll() {
            while (!this.stack.isEmpty()) {
                close(top());
            }
        }

        void hideKeyboard(View view) {
            InputMethodManager inputMethodManager = (InputMethodManager) this.ui.c.getSystemService(InputMethodManager.class);
            if (inputMethodManager != null) {
                inputMethodManager.hideSoftInputFromWindow(view.getWindowToken(), Ui.NORMAL);
            }
            View findFocus = view.findFocus();
            if (findFocus != null) {
                findFocus.clearFocus();
            }
        }
    }

    Drawer drawer(String str, int i, final Drawers drawers) {
        final Drawer drawer = new Drawer(this, str, i);
        ImageView iconButton = iconButton("close", "关闭", new Runnable() { // from class: com.veil.rear.Ui$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                Ui.Drawers.this.close(drawer);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(44.0f), dp(44.0f));
        layoutParams.leftMargin = dp(14.0f);
        drawer.header.addView(iconButton, layoutParams);
        return drawer;
    }

    void headerInsert(Drawer drawer, View view, int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(i);
        drawer.header.addView(view, drawer.header.getChildCount() + ON_ACCENT, layoutParams);
    }

    LinearLayout drawerBody(Drawer drawer) {
        ScrollView scrollView = new ScrollView(this.c);
        scrollView.setFillViewport(true);
        scrollView.setClipToPadding(false);
        LinearLayout col = col();
        col.setPadding(dp(20.0f), dp(4.0f), dp(20.0f), dp(32.0f));
        scrollView.addView(col, new FrameLayout.LayoutParams(ON_ACCENT, -2));
        drawer.content.addView(scrollView, new FrameLayout.LayoutParams(ON_ACCENT, ON_ACCENT));
        return col;
    }
}
