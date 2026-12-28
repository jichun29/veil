package com.veil.rear;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ClipDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.SystemClock;
import android.text.TextUtils;
import android.view.DisplayCutout;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowInsets;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.veil.rear.BackgroundPicker;
import com.veil.rear.CarWidgetButtons;
import com.veil.rear.StaticView;
import java.util.ArrayList;
import java.util.List;
import java.util.function.BiConsumer;
import java.util.function.Consumer;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class StaticView extends FrameLayout {
    private static final long ANSWER_MS = 4000;
    private static final long APPROVAL_MS = 10000;
    private static final long BACKGROUND_HOLD_MS = 600;
    private static final float[] BOX = {0.4f, 0.4f, 0.87f, 0.7f};
    private static final long CONFIRM_TIMEOUT_MS = 8000;
    private static final int FACTS = 6;
    private static final int FACTS_A_LINE = 3;
    private static final long HOLD_MS = 650;
    private static final float ICON_UP = 2.515f;
    private List<CarWidgetButtons.Button> allControls;
    private long answeredAt;
    private String answeredTitle;
    private long approvedAt;
    private String approvedPkg;
    private Ctl armedControl;
    private final ImageView backdrop;
    private float backgroundDownX;
    private float backgroundDownY;
    private final BackgroundPicker backgroundPicker;
    private boolean backgroundPress;
    private boolean backgroundSelecting;
    private Bitmap backlit;
    private boolean bottomTouchOnDock;
    private boolean bottomTouchOnPin;
    private CarWidgetCharge charge;
    private String chargeApp;
    private float chargeLevel;
    private JSONArray chargeReadings;
    private final TextView charging;
    private final TextView clock;
    private final FrameLayout confirmation;
    private final LinearLayout confirmationActions;
    private final TextView confirmationCancel;
    private final LinearLayout confirmationCard;
    private final TextView confirmationOk;
    private final TextView confirmationText;
    private int cutoutBottom;
    private int cutoutLeft;
    private int cutoutRight;
    private int cutoutTop;
    private final LinearLayout dock;
    private int dockPage;
    private final ImageView energy;
    private final Runnable enterBackgroundMode;
    private final Runnable expireControl;
    private final LinearLayout facts;
    private final RearFit fit;
    private float gauge;
    private GestureEdgeLayer gestureLayer;
    private boolean gestureLayerStarting;
    private boolean green;
    private final LinearLayout hero;
    private final Runnable hideReceipt;
    private final TextView hint;
    private String lastNote;
    private Bitmap officialBacklit;
    private Bitmap officialPicture;
    private Bitmap officialProfile;
    private final Panel panel;
    private boolean picked;
    private final ImageView picture;
    private final LinearLayout popup;
    private final LinearLayout popupButtons;
    private final TextView popupText;
    private String problem;
    private Bitmap profile;
    private final TextView range;
    private final TextView receipt;
    private final float rem;
    private int safeBottom;
    private int safeLeft;
    private int safeRight;
    private int safeTop;
    private SideBackground shown;
    private String shownFacts;
    private String shownPrompt;
    private final TextView unit;
    private final TextView updated;

    StaticView(Activity activity, final Panel panel) {
        super(activity);
        this.enterBackgroundMode = new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                StaticView.this.enterBackgroundMode();
            }
        };
        this.shownFacts = "";
        this.charge = new CarWidgetCharge();
        this.chargeApp = "";
        this.lastNote = "";
        this.chargeLevel = -1.0f;
        this.gauge = -1.0f;
        this.problem = "正在读取小组件…";
        this.allControls = new ArrayList();
        this.hideReceipt = new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                StaticView.this.hideReceiptNow();
            }
        };
        this.expireControl = new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                StaticView.this.cancelControlConfirmation();
            }
        };
        this.panel = panel;
        this.fit = Panel.rearFit(activity);
        this.rem = this.fit.rem();
        setClickable(true);
        setBackgroundColor(-16777216);
        this.backdrop = new ImageView(activity);
        this.backdrop.setScaleType(ImageView.ScaleType.CENTER_CROP);
        addView(this.backdrop, new FrameLayout.LayoutParams(-1, -1));
        this.picture = new ImageView(activity);
        this.picture.setScaleType(ImageView.ScaleType.FIT_CENTER);
        this.picture.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda13
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                StaticView.this.m293lambda$new$0$comveilrearStaticView(view, i, i2, i3, i4, i5, i6, i7, i8);
            }
        });
        addView(this.picture, new FrameLayout.LayoutParams(-1, -1));
        final View view = new View(activity);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-1946157056, 0}));
        addView(view, new FrameLayout.LayoutParams(-1, 0, 48));
        final View view2 = new View(activity);
        view2.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{0, -1207959552}));
        addView(view2, new FrameLayout.LayoutParams(-1, 0, 80));
        addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda14
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view3, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                StaticView.this.m294lambda$new$2$comveilrearStaticView(view, view2, view3, i, i2, i3, i4, i5, i6, i7, i8);
            }
        });
        this.hero = new LinearLayout(activity);
        this.hero.setOrientation(1);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setGravity(80);
        this.range = text(activity, "--", 2.9f);
        this.range.setTypeface(Typeface.create(Typeface.DEFAULT, 500, false));
        this.range.setIncludeFontPadding(false);
        this.range.setLetterSpacing(-0.02f);
        this.unit = text(activity, "km", 1.0f);
        this.unit.setPadding(Math.round(this.rem * 0.3f), 0, 0, Math.round(this.rem * 0.25f));
        linearLayout.addView(this.range);
        linearLayout.addView(this.unit);
        this.hero.addView(linearLayout, new LinearLayout.LayoutParams(-2, -2));
        this.energy = new ImageView(activity);
        GradientDrawable gradientDrawable = new GradientDrawable();
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable.setColor(1090519039);
        gradientDrawable.setCornerRadius(this.rem * 0.1f);
        gradientDrawable2.setColor(-14300821);
        gradientDrawable2.setCornerRadius(this.rem * 0.1f);
        this.energy.setBackground(gradientDrawable);
        this.energy.setScaleType(ImageView.ScaleType.FIT_XY);
        this.energy.setImageDrawable(new ClipDrawable(gradientDrawable2, 8388611, 1));
        this.energy.setVisibility(8);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(Math.round(this.rem * 6.4f), Math.round(this.rem * 0.2f));
        layoutParams.topMargin = Math.round(this.rem * 0.25f);
        this.hero.addView(this.energy, layoutParams);
        this.facts = new LinearLayout(activity);
        this.facts.setOrientation(1);
        this.hero.addView(this.facts, new LinearLayout.LayoutParams(-2, -2));
        this.charging = text(activity, "", 0.85f);
        this.charging.setTextColor(-11804534);
        this.charging.setTypeface(Typeface.create(Typeface.DEFAULT, 500, false));
        this.charging.setPadding(0, Math.round(this.rem * 0.3f), 0, 0);
        this.charging.setVisibility(8);
        this.hero.addView(this.charging, new LinearLayout.LayoutParams(-2, -2));
        this.updated = text(activity, "", 0.62f);
        this.updated.setPadding(0, Math.round(this.rem * 0.35f), Math.round(this.rem * 0.6f), Math.round(this.rem * 0.3f));
        this.updated.setCompoundDrawablePadding(Math.round(this.rem * 0.25f));
        this.updated.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                StaticView.this.m295lambda$new$3$comveilrearStaticView(view3);
            }
        });
        this.hero.addView(this.updated, new LinearLayout.LayoutParams(-2, -2));
        addView(this.hero, new FrameLayout.LayoutParams(-2, -2, 8388659));
        this.clock = new RearClock(activity, panel);
        addView(this.clock, new FrameLayout.LayoutParams(-2, -2, 8388661));
        this.receipt = text(activity, "", 1.15f);
        this.receipt.setTextColor(-1);
        this.receipt.setPadding(Math.round(this.rem), Math.round(this.rem * 0.5f), Math.round(this.rem), Math.round(this.rem * 0.5f));
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setColor(-872415232);
        gradientDrawable3.setCornerRadius(this.rem * 1.4f);
        this.receipt.setBackground(gradientDrawable3);
        this.receipt.setVisibility(8);
        addView(this.receipt, new FrameLayout.LayoutParams(-2, -2, 17));
        this.dock = new AnonymousClass1(activity);
        addView(this.dock, new FrameLayout.LayoutParams(-1, Math.round(this.rem * 4.9f), 80));
        this.hint = text(activity, "", 1.2f);
        this.hint.setGravity(17);
        this.hint.setTextColor(-855638017);
        this.hint.setVisibility(8);
        this.hint.setPadding(0, Math.round(this.rem * 0.35f), 0, Math.round(this.rem * 0.35f));
        this.hint.setShadowLayer(this.rem * 0.5f, 0.0f, 0.0f, -16777216);
        addView(this.hint, new FrameLayout.LayoutParams(-2, -2, 17));
        this.popup = new LinearLayout(activity);
        this.popup.setOrientation(1);
        this.popup.setPadding(Math.round(this.rem), Math.round(this.rem * 0.8f), Math.round(this.rem), Math.round(this.rem * 0.6f));
        GradientDrawable gradientDrawable4 = new GradientDrawable();
        gradientDrawable4.setColor(-265935322);
        gradientDrawable4.setCornerRadius(this.rem * 0.8f);
        this.popup.setBackground(gradientDrawable4);
        this.popupText = text(activity, "", 0.75f);
        this.popupText.setTextSize(0, Math.max(32.0f, this.rem * 1.16f));
        this.popupText.setTextColor(-1);
        this.popupText.setMaxLines(4);
        this.popup.addView(this.popupText);
        this.popupButtons = new LinearLayout(activity);
        this.popupButtons.setGravity(8388613);
        this.popup.addView(this.popupButtons);
        this.popup.setVisibility(8);
        this.popup.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                StaticView.lambda$new$4(view3);
            }
        });
        addView(this.popup, new FrameLayout.LayoutParams(Math.round(this.rem * 42.0f), -2, 17));
        this.confirmation = new FrameLayout(activity);
        this.confirmation.setBackgroundColor(-1728053248);
        this.confirmation.setClickable(true);
        this.confirmation.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                StaticView.this.m296lambda$new$5$comveilrearStaticView(view3);
            }
        });
        this.confirmationCard = new LinearLayout(activity);
        this.confirmationCard.setOrientation(1);
        this.confirmationCard.setPadding(Math.round(this.rem * 1.05f), Math.round(this.rem * 1.0f), Math.round(this.rem * 1.05f), Math.round(this.rem * 0.8f));
        GradientDrawable gradientDrawable5 = new GradientDrawable();
        gradientDrawable5.setColor(-265935322);
        gradientDrawable5.setCornerRadius(this.rem * 1.0f);
        this.confirmationCard.setBackground(gradientDrawable5);
        this.confirmationCard.setClickable(true);
        this.confirmationText = text(activity, "", 0.9f);
        this.confirmationText.setSingleLine(false);
        this.confirmationText.setEllipsize(null);
        this.confirmationText.setMaxLines(4);
        this.confirmationText.setTextSize(0, Math.max(32.0f, this.rem * 1.16f));
        this.confirmationText.setGravity(17);
        this.confirmationText.setLineSpacing(0.0f, 1.15f);
        this.confirmationText.setPadding(0, 0, 0, Math.round(this.rem * 0.7f));
        this.confirmationCard.addView(this.confirmationText);
        this.confirmationActions = new LinearLayout(activity);
        this.confirmationActions.setGravity(17);
        int max = Math.max(88, Math.round(this.rem * 3.6f));
        this.confirmationCancel = confirmationButton("取消", -12895425, -1, new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                StaticView.this.cancelControlConfirmation();
            }
        });
        this.confirmationOk = confirmationButton("确认", AppTheme.accent(activity), AppTheme.onAccent(activity), new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                StaticView.this.confirmArmedControl();
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, max, 1.0f);
        layoutParams2.rightMargin = Math.round(this.rem * 0.45f);
        this.confirmationActions.addView(this.confirmationCancel, layoutParams2);
        this.confirmationActions.addView(this.confirmationOk, new LinearLayout.LayoutParams(0, max, 1.0f));
        this.confirmationCard.addView(this.confirmationActions);
        this.confirmation.addView(this.confirmationCard, new FrameLayout.LayoutParams(Math.round(this.rem * 40.0f), -2, 17));
        this.confirmation.setVisibility(8);
        addView(this.confirmation, new FrameLayout.LayoutParams(-1, -1));
        this.backgroundPicker = new BackgroundPicker(activity);
        this.backgroundPicker.setListener(new BackgroundPicker.Listener() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda8
            @Override // com.veil.rear.BackgroundPicker.Listener
            public final void selected(SideBackground sideBackground) {
                Panel.this.m183lambda$fillBackgrounds$97$comveilrearPanel(sideBackground);
            }
        });
        addView(this.backgroundPicker, new FrameLayout.LayoutParams(-1, -1));
        setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda9
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view3, WindowInsets windowInsets) {
                return StaticView.this.m297lambda$new$7$comveilrearStaticView(view3, windowInsets);
            }
        });
        layoutChrome();
        post(new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                StaticView.this.layoutChrome();
            }
        });
        reload();
    }

    /* renamed from: lambda$new$0$com-veil-rear-StaticView, reason: not valid java name */
    /* synthetic */ void m293lambda$new$0$comveilrearStaticView(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        if (i3 - i != i7 - i5 || i4 - i2 != i8 - i6) {
            view.post(new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    StaticView.this.placePicture();
                }
            });
        }
    }

    /* renamed from: lambda$new$2$com-veil-rear-StaticView, reason: not valid java name */
    /* synthetic */ void m294lambda$new$2$comveilrearStaticView(final View view, final View view2, View view3, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        final int i9 = i4 - i2;
        if (i9 == i8 - i6) {
            return;
        }
        post(new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda23
            @Override // java.lang.Runnable
            public final void run() {
                StaticView.lambda$new$1(view, i9, view2);
            }
        });
    }

    static /* synthetic */ void lambda$new$1(View view, int i, View view2) {
        float f = i;
        view.setLayoutParams(new FrameLayout.LayoutParams(-1, Math.round(0.42f * f), 48));
        view2.setLayoutParams(new FrameLayout.LayoutParams(-1, Math.round(f * 0.38f), 80));
    }

    /* renamed from: lambda$new$3$com-veil-rear-StaticView, reason: not valid java name */
    /* synthetic */ void m295lambda$new$3$comveilrearStaticView(View view) {
        refresh();
    }

    /* renamed from: com.veil.rear.StaticView$1, reason: invalid class name */
    class AnonymousClass1 extends LinearLayout {
        boolean dragged;
        Bitmap neighbor;
        int neighborPage;
        float offset;
        ValueAnimator settling;
        long startTime;
        float startX;
        float startY;

        AnonymousClass1(Context context) {
            super(context);
            this.neighborPage = -1;
        }

        @Override // android.view.ViewGroup, android.view.View
        public boolean dispatchTouchEvent(MotionEvent motionEvent) {
            if (this.settling != null && this.settling.isRunning()) {
                return true;
            }
            int actionMasked = motionEvent.getActionMasked();
            boolean z = false;
            if (actionMasked == 0) {
                this.startX = motionEvent.getX();
                this.startY = motionEvent.getY();
                this.startTime = motionEvent.getEventTime();
                this.dragged = false;
                this.neighbor = null;
                this.neighborPage = -1;
            }
            float x = motionEvent.getX() - this.startX;
            float y = motionEvent.getY() - this.startY;
            if (!this.dragged && ((actionMasked == 2 || actionMasked == 5) && (motionEvent.getPointerCount() > 1 || Math.hypot(x, y) > Math.max(6.0f, getWidth() * 0.022f)))) {
                this.dragged = true;
                StaticView.this.cancelControlConfirmation();
                MotionEvent obtain = MotionEvent.obtain(motionEvent);
                obtain.setAction(StaticView.FACTS_A_LINE);
                super.dispatchTouchEvent(obtain);
                obtain.recycle();
            }
            if (!this.dragged) {
                return super.dispatchTouchEvent(motionEvent);
            }
            if (actionMasked == 2 && motionEvent.getPointerCount() == 1 && StaticView.this.pageCount() > 1) {
                int i = StaticView.this.dockPage + (x < 0.0f ? 1 : -1);
                if (i >= 0 && i < StaticView.this.pageCount() && Math.abs(x) > Math.abs(y) * 0.7f) {
                    if (i != this.neighborPage) {
                        this.neighbor = StaticView.this.drawDockPage(i, getWidth(), getHeight());
                        this.neighborPage = i;
                    }
                    this.offset = Math.max(-getWidth(), Math.min(getWidth(), x));
                } else {
                    this.neighbor = null;
                    this.neighborPage = -1;
                    this.offset = 0.16f * x;
                }
                invalidate();
            }
            if (actionMasked == 1 || actionMasked == StaticView.FACTS_A_LINE) {
                float abs = Math.abs(x) / Math.max(1L, motionEvent.getEventTime() - this.startTime);
                if (actionMasked == 1 && this.neighborPage >= 0 && Math.abs(x) > Math.abs(y) && (Math.abs(x) > getWidth() * 0.2f || (Math.abs(x) > getWidth() * 0.065f && abs > 0.65f))) {
                    z = true;
                }
                settle(z ? this.neighborPage : StaticView.this.dockPage);
            }
            return true;
        }

        void settle(final int i) {
            float width;
            if (i == StaticView.this.dockPage) {
                width = 0.0f;
            } else {
                width = i > StaticView.this.dockPage ? -getWidth() : getWidth();
            }
            if (Math.abs(this.offset - width) < 1.0f && i == StaticView.this.dockPage) {
                this.offset = 0.0f;
                invalidate();
                return;
            }
            this.settling = ValueAnimator.ofFloat(this.offset, width);
            this.settling.setDuration(i == StaticView.this.dockPage ? 190L : 250L);
            this.settling.setInterpolator(new DecelerateInterpolator(1.5f));
            this.settling.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.veil.rear.StaticView$1$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    StaticView.AnonymousClass1.this.m303lambda$settle$0$comveilrearStaticView$1(valueAnimator);
                }
            });
            this.settling.addListener(new AnimatorListenerAdapter(this) { // from class: com.veil.rear.StaticView.1.1
                final /* synthetic */ AnonymousClass1 this$1;

                {
                    this.this$1 = this;
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    StaticView.this.dockPage = Math.min(i, StaticView.this.pageCount() - 1);
                    this.this$1.offset = 0.0f;
                    this.this$1.neighbor = null;
                    this.this$1.neighborPage = -1;
                    this.this$1.settling = null;
                    StaticView.this.buildDock(StaticView.this.allControls);
                }
            });
            this.settling.start();
        }

        /* renamed from: lambda$settle$0$com-veil-rear-StaticView$1, reason: not valid java name */
        /* synthetic */ void m303lambda$settle$0$comveilrearStaticView$1(ValueAnimator valueAnimator) {
            this.offset = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void dispatchDraw(Canvas canvas) {
            canvas.save();
            canvas.clipRect(0, 0, getWidth(), getHeight());
            canvas.translate(this.offset, 0.0f);
            super.dispatchDraw(canvas);
            if (this.neighbor != null) {
                canvas.drawBitmap(this.neighbor, this.neighborPage > StaticView.this.dockPage ? getWidth() : -getWidth(), 0.0f, (Paint) null);
            }
            canvas.restore();
        }
    }

    static /* synthetic */ void lambda$new$4(View view) {
    }

    /* renamed from: lambda$new$5$com-veil-rear-StaticView, reason: not valid java name */
    /* synthetic */ void m296lambda$new$5$comveilrearStaticView(View view) {
        cancelControlConfirmation();
    }

    /* renamed from: lambda$new$7$com-veil-rear-StaticView, reason: not valid java name */
    /* synthetic */ WindowInsets m297lambda$new$7$comveilrearStaticView(View view, WindowInsets windowInsets) {
        DisplayCutout displayCutout = windowInsets.getDisplayCutout();
        this.cutoutLeft = displayCutout != null ? displayCutout.getSafeInsetLeft() : 0;
        this.cutoutTop = displayCutout != null ? displayCutout.getSafeInsetTop() : 0;
        this.cutoutRight = displayCutout != null ? displayCutout.getSafeInsetRight() : 0;
        this.cutoutBottom = displayCutout != null ? displayCutout.getSafeInsetBottom() : 0;
        this.safeLeft = this.cutoutLeft > 0 ? Math.max(0, this.cutoutLeft - 35) : 0;
        this.safeTop = this.cutoutTop;
        this.safeRight = this.cutoutRight;
        this.safeBottom = this.cutoutBottom;
        this.backgroundPicker.setSafeInsets(this.cutoutLeft, this.cutoutTop, this.cutoutRight, this.cutoutBottom);
        layoutChrome();
        return windowInsets;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        post(new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                StaticView.this.startGestureLayer();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startGestureLayer() {
        if (this.gestureLayer == null && !this.gestureLayerStarting && isAttachedToWindow() && Shizuku.granted()) {
            this.gestureLayerStarting = true;
            try {
                Point point = new Point();
                getDisplay().getRealSize(point);
                this.gestureLayer = GestureEdgeLayer.start(this, getDisplay().getDisplayId(), point.x, point.y, new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda19
                    @Override // java.lang.Runnable
                    public final void run() {
                        StaticView.this.m302lambda$startGestureLayer$8$comveilrearStaticView();
                    }
                }, new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda20
                    @Override // java.lang.Runnable
                    public final void run() {
                        StaticView.lambda$startGestureLayer$9();
                    }
                }, new Consumer() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda21
                    @Override // java.util.function.Consumer
                    public final void accept(Object obj) {
                        StaticView.this.dispatchBottomTouch((MotionEvent) obj);
                    }
                });
            } finally {
                try {
                } finally {
                }
            }
        }
    }

    static /* synthetic */ void lambda$startGestureLayer$9() {
    }

    /* renamed from: lambda$startGestureLayer$8$com-veil-rear-StaticView, reason: not valid java name */
    /* synthetic */ void m302lambda$startGestureLayer$8$comveilrearStaticView() {
        this.panel.gestureBack();
    }

    void coverPage(boolean z) {
        if (this.gestureLayer != null) {
            this.gestureLayer.cover(z);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dispatchBottomTouch(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.bottomTouchOnPin = this.panel.pinPad != null && this.panel.pinPad.asking();
        }
        if (this.bottomTouchOnPin) {
            this.panel.pinPad.dispatchTouchEvent(motionEvent);
            return;
        }
        if (!this.bottomTouchOnDock && !isShown()) {
            if (this.panel.video == null || this.panel.staticView != this) {
                return;
            }
            this.panel.touch(this.panel.video, motionEvent);
            return;
        }
        if (actionMasked == 0) {
            this.bottomTouchOnDock = isShown() && this.dock.getVisibility() == 0 && this.confirmation.getVisibility() != 0 && this.popup.getVisibility() != 0 && !this.backgroundPicker.isOpen() && motionEvent.getX() >= ((float) this.dock.getLeft()) && motionEvent.getX() < ((float) this.dock.getRight()) && motionEvent.getY() >= ((float) this.dock.getTop()) && motionEvent.getY() < ((float) this.dock.getBottom());
        }
        if (this.bottomTouchOnDock) {
            motionEvent.offsetLocation(-this.dock.getLeft(), -this.dock.getTop());
            this.dock.dispatchTouchEvent(motionEvent);
            if (actionMasked == FACTS_A_LINE || actionMasked == 1) {
                this.bottomTouchOnDock = false;
            }
        }
    }

    private boolean inBackgroundGestureZone(float f, float f2) {
        if (this.popup.getVisibility() == 0 || this.confirmation.getVisibility() == 0 || this.backgroundPicker.isOpen()) {
            return false;
        }
        if (this.dock.getVisibility() != 0 || f < this.dock.getLeft() || f >= this.dock.getRight() || f2 < this.dock.getTop() || f2 >= this.dock.getBottom()) {
            return getWidth() > 0 && f >= ((float) this.cutoutLeft) + (((float) getWidth()) * 0.16f) && f <= ((float) (getWidth() - this.cutoutRight)) - (((float) getWidth()) * 0.16f) && f2 >= ((float) this.cutoutTop) + (((float) getHeight()) * 0.17f) && f2 <= ((float) this.cutoutTop) + (((float) getHeight()) * 0.74f);
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void enterBackgroundMode() {
        if (this.backgroundPress) {
            this.backgroundSelecting = true;
            Log.i("LynkPicker", "open current=" + String.valueOf(this.shown));
            performHapticFeedback(0);
            this.backgroundPicker.open(this.shown);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            Log.i("LynkPicker", "dispatch down x=" + Math.round(motionEvent.getX()) + " y=" + Math.round(motionEvent.getY()) + " shown=" + getVisibility() + " picker=" + this.backgroundPicker.isOpen());
        }
        if (this.backgroundPicker.isOpen()) {
            return super.dispatchTouchEvent(motionEvent);
        }
        if (actionMasked == 0 && !inBackgroundGestureZone(motionEvent.getX(), motionEvent.getY())) {
            removeCallbacks(this.enterBackgroundMode);
            this.backgroundPress = false;
            this.backgroundSelecting = false;
            return super.dispatchTouchEvent(motionEvent);
        }
        if (actionMasked == 0 || this.backgroundPress || this.backgroundSelecting) {
            return onTouchEvent(motionEvent);
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            removeCallbacks(this.enterBackgroundMode);
            this.backgroundPress = inBackgroundGestureZone(motionEvent.getX(), motionEvent.getY());
            Log.i("LynkPicker", "down x=" + Math.round(motionEvent.getX()) + " y=" + Math.round(motionEvent.getY()) + " zone=" + this.backgroundPress);
            this.backgroundSelecting = false;
            this.backgroundDownX = motionEvent.getX();
            this.backgroundDownY = motionEvent.getY();
            if (this.backgroundPress) {
                postDelayed(this.enterBackgroundMode, BACKGROUND_HOLD_MS);
            }
            return true;
        }
        float x = motionEvent.getX() - this.backgroundDownX;
        float y = motionEvent.getY() - this.backgroundDownY;
        if (actionMasked == 2) {
            if (this.backgroundSelecting) {
                this.backgroundPicker.dragBy(x);
            } else if (this.backgroundPress && Math.hypot(x, y) > Math.max(18.0f, this.rem * 0.7f)) {
                removeCallbacks(this.enterBackgroundMode);
                this.backgroundPress = false;
            }
            return true;
        }
        if (actionMasked != 1 && actionMasked != FACTS_A_LINE) {
            return true;
        }
        removeCallbacks(this.enterBackgroundMode);
        if (actionMasked == 1 && this.backgroundSelecting) {
            this.backgroundPicker.releaseExternal(x);
        } else if (actionMasked == FACTS_A_LINE && this.backgroundSelecting) {
            this.backgroundPicker.dismiss();
        }
        this.backgroundPress = false;
        this.backgroundSelecting = false;
        return true;
    }

    private TextView confirmationButton(String str, int i, int i2, final Runnable runnable) {
        TextView text = text((Activity) getContext(), str, 0.9f);
        text.setTextSize(0, Math.max(32.0f, this.rem * 1.16f));
        text.setTextColor(i2);
        text.setTypeface(Typeface.DEFAULT, 1);
        text.setGravity(17);
        text.setIncludeFontPadding(false);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(this.rem * 0.6f);
        text.setBackground(gradientDrawable);
        text.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return text;
    }

    private TextView text(Activity activity, String str, float f) {
        TextView textView = new TextView(activity);
        textView.setText(str);
        textView.setTextSize(0, f * this.rem);
        textView.setTextColor(-1);
        textView.setSingleLine(true);
        textView.setEllipsize(TextUtils.TruncateAt.END);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float iconHalf() {
        return ((((this.fit.icon() * 3.15f) * this.rem) / 2.0f) * (License.unlocked ? this.panel.prefs.getInt("iconScale", 100) : 100)) / 100.0f;
    }

    void iconsSized() {
        layoutChrome();
        for (int i = 0; i < this.dock.getChildCount(); i++) {
            this.dock.getChildAt(i).invalidate();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void layoutChrome() {
        int round = this.safeLeft + Math.round(this.rem * 0.6f);
        int round2 = this.safeTop + Math.round(this.rem * 0.7f);
        int round3 = this.safeRight + Math.round(this.rem * 0.6f);
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.hero.getLayoutParams();
        layoutParams.leftMargin = Math.round(this.rem * 0.7f) + round;
        layoutParams.topMargin = round2 + Math.round(this.rem * 0.3f);
        this.hero.setLayoutParams(layoutParams);
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) this.hint.getLayoutParams();
        layoutParams2.width = -1;
        layoutParams2.gravity = 16;
        layoutParams2.leftMargin = this.safeLeft;
        layoutParams2.rightMargin = this.safeRight;
        this.hint.setLayoutParams(layoutParams2);
        View[] viewArr = {this.receipt, this.popup};
        for (int i = 0; i < 2; i++) {
            View view = viewArr[i];
            FrameLayout.LayoutParams layoutParams3 = (FrameLayout.LayoutParams) view.getLayoutParams();
            layoutParams3.leftMargin = this.safeLeft / 2;
            layoutParams3.rightMargin = this.safeRight / 2;
            view.setLayoutParams(layoutParams3);
        }
        FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) this.dock.getLayoutParams();
        layoutParams4.height = Math.round(Math.max(this.rem * 4.35f, (this.rem * ICON_UP) + iconHalf() + 4.0f));
        layoutParams4.leftMargin = round + Math.round((this.fit.dockSide() + 0.2f) * this.rem);
        layoutParams4.rightMargin = Math.max(round3 + Math.round((this.fit.dockSide() + 1.2f) * this.rem), 66);
        layoutParams4.bottomMargin = this.safeBottom + Math.round((this.fit.dockUp() + 0.95f) * this.rem);
        this.dock.setLayoutParams(layoutParams4);
        layoutBackCard(this.popup, 0.92f);
        layoutBackCard(this.confirmationCard, 0.96f);
    }

    private void layoutBackCard(View view, float f) {
        if (getWidth() <= 0 || getHeight() <= 0 || view == null || !(view.getLayoutParams() instanceof FrameLayout.LayoutParams)) {
            return;
        }
        int max = Math.max(10, Math.round(this.rem * 0.42f));
        int i = this.cutoutLeft + max;
        int i2 = this.cutoutRight + max;
        int max2 = Math.max(1, (getWidth() - i) - i2);
        int max3 = Math.max(1, Math.round(max2 * Math.min(1.0f, f)));
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) view.getLayoutParams();
        layoutParams.width = max3;
        layoutParams.height = -2;
        layoutParams.gravity = 19;
        layoutParams.leftMargin = i + ((max2 - max3) / 2);
        layoutParams.rightMargin = i2;
        layoutParams.topMargin = this.cutoutTop;
        layoutParams.bottomMargin = this.cutoutBottom;
        view.setLayoutParams(layoutParams);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        layoutChrome();
    }

    void backgroundPicked() {
        this.picked = this.panel.chargePreview || this.charge.charging();
        this.green = false;
    }

    void chargeSwitched() {
        this.picked = false;
        showCharge(this.lastNote, this.chargeReadings);
    }

    private void showEnergy() {
        float f = this.gauge >= 0.0f ? this.gauge : this.chargeLevel;
        if (f >= 0.0f) {
            this.energy.setImageLevel(Math.round(Math.min(100.0f, f) * 100.0f));
        }
        this.energy.setVisibility(f >= 0.0f ? 0 : 8);
    }

    private void showCharge(String str, JSONArray jSONArray) {
        if (!this.chargeApp.equals(this.panel.castPackage())) {
            this.chargeApp = String.valueOf(this.panel.castPackage());
            this.charge = new CarWidgetCharge();
        }
        this.lastNote = str;
        this.chargeReadings = jSONArray;
        this.charge.observe(str, SystemClock.elapsedRealtime());
        boolean z = true;
        boolean z2 = this.panel.chargePreview || this.charge.charging();
        String note = this.panel.chargePreview ? "充电中 · 预览" : this.charge.note();
        String str2 = "";
        for (int i = 0; jSONArray != null && i < jSONArray.length(); i++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i);
            if (optJSONObject != null && "battery".equals(optJSONObject.optString("icon")) && optJSONObject.optString("text").matches("[0-9]+([.][0-9]+)?\\s*[%％]")) {
                str2 = optJSONObject.optString("text").replaceAll("[^0-9.]", "");
            }
        }
        this.chargeLevel = z2 && !str2.isEmpty() ? Float.parseFloat(str2) : -1.0f;
        showEnergy();
        this.charging.setText(note);
        this.charging.setVisibility(note.isEmpty() ? 8 : 0);
        if (!z2) {
            this.picked = false;
        }
        if (!Trial.open(getContext()) || this.picked || (!this.panel.chargePreview && (!this.charge.charging() || !this.panel.prefs.getBoolean("chargeGreen", true)))) {
            z = false;
        }
        if (z == this.green) {
            return;
        }
        this.green = z;
        reload();
    }

    void reload() {
        SideBackground selected = this.green ? SideBackground.BACKLIGHT : SideBackground.selected(getContext());
        Bitmap scene = this.green ? Backlight.scene(false, true) : selected.load(getContext(), false);
        if (scene == null && selected != SideBackground.DEFAULT) {
            selected = SideBackground.DEFAULT;
            scene = selected.load(getContext(), false);
        }
        this.shown = selected;
        this.backdrop.setScaleType(selected == SideBackground.BACKLIGHT ? ImageView.ScaleType.FIT_XY : ImageView.ScaleType.CENTER_CROP);
        this.backdrop.setImageBitmap(scene);
        this.backdrop.setForeground(selected == SideBackground.CUSTOM ? new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-1728053248, 805306368, -1728053248}) : null);
        Bitmap decodeFile = this.panel.ownCar() ? BitmapFactory.decodeFile(this.panel.carFile().getPath()) : null;
        this.profile = decodeFile == null ? null : profileOf(decodeFile, mirrored());
        this.backlit = this.profile != null ? Backlight.shade(this.profile, this.green) : null;
        prepareOfficial();
        showProfile();
        placePicture();
        applyColors();
        layoutChrome();
        showHint();
    }

    void setOfficialPicture(Bitmap bitmap) {
        if (bitmap == null && this.officialPicture == null) {
            return;
        }
        if (bitmap == null || this.officialPicture == null || !bitmap.sameAs(this.officialPicture)) {
            this.officialPicture = bitmap;
            prepareOfficial();
            showProfile();
            placePicture();
            showHint();
        }
    }

    private void prepareOfficial() {
        this.officialProfile = this.officialPicture == null ? null : profileOf(this.officialPicture, mirrored());
        this.officialBacklit = this.officialProfile != null ? Backlight.shade(this.officialProfile, this.green) : null;
    }

    private void showProfile() {
        Bitmap bitmap = this.profile != null ? this.profile : this.officialProfile;
        Bitmap bitmap2 = this.profile != null ? this.backlit : this.officialBacklit;
        Bitmap bitmap3 = (this.shown != SideBackground.BACKLIGHT || bitmap2 == null) ? bitmap : bitmap2;
        this.picture.setImageBitmap(bitmap3);
        this.picture.setVisibility(bitmap3 != null ? 0 : 8);
        this.backgroundPicker.setCar(bitmap, bitmap2);
    }

    private static Bitmap profileOf(Bitmap bitmap, boolean z) {
        Bitmap trim = trim(bitmap);
        if (!z) {
            return trim;
        }
        Matrix matrix = new Matrix();
        matrix.setScale(-1.0f, 1.0f);
        return Bitmap.createBitmap(trim, 0, 0, trim.getWidth(), trim.getHeight(), matrix, true);
    }

    static Bitmap trim(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[width];
        int i = -1;
        int i2 = -1;
        int i3 = width;
        int i4 = height;
        for (int i5 = 0; i5 < height; i5++) {
            bitmap.getPixels(iArr, 0, width, 0, i5, width, 1);
            i4 = i4;
            for (int i6 = 0; i6 < width; i6++) {
                if ((iArr[i6] >>> 24) >= 12) {
                    if (i6 < i3) {
                        i3 = i6;
                    }
                    if (i6 > i) {
                        i = i6;
                    }
                    if (i5 < i4) {
                        i4 = i5;
                    }
                    if (i5 > i2) {
                        i2 = i5;
                    }
                }
            }
        }
        int i7 = i4;
        return i < 0 ? bitmap : Bitmap.createBitmap(bitmap, i3, i7, (i - i3) + 1, (i2 - i7) + 1);
    }

    void placePicture() {
        int width = this.picture.getWidth();
        int height = this.picture.getHeight();
        Drawable drawable = this.picture.getDrawable();
        if (width == 0 || height == 0 || drawable == null) {
            return;
        }
        int i = License.unlocked ? this.panel.prefs.getInt("sideScale", 100) : 100;
        if (this.shown == SideBackground.BACKLIGHT) {
            float f = width;
            float f2 = (((BOX[2] - BOX[0]) * f) * i) / 100.0f;
            float f3 = height;
            float min = Math.min(0.355f * f3, (drawable.getIntrinsicHeight() * f2) / drawable.getIntrinsicWidth());
            int round = Math.round((f * 0.635f) - (f2 / 2.0f));
            int round2 = Math.round(f3 * 0.718f);
            this.picture.setPadding(round, round2 - Math.round(min), (width - round) - Math.round(f2), height - round2);
            return;
        }
        float f4 = (i - 100) / 200.0f;
        float f5 = (BOX[2] - BOX[0]) * f4;
        float f6 = (BOX[FACTS_A_LINE] - BOX[1]) * f4;
        float f7 = width;
        float f8 = height;
        this.picture.setPadding(Math.round((BOX[0] - f5) * f7), Math.round((BOX[1] - f6) * f8), Math.round(f7 * ((1.0f - BOX[2]) - f5)), Math.round(f8 * ((1.0f - BOX[FACTS_A_LINE]) - f6)));
    }

    private void applyColors() {
        this.range.setTextColor(-1);
        this.unit.setTextColor(-1);
        for (int i = 0; i < this.facts.getChildCount(); i++) {
            LinearLayout linearLayout = (LinearLayout) this.facts.getChildAt(i);
            for (int i2 = 0; i2 < linearLayout.getChildCount(); i2++) {
                TextView textView = (TextView) linearLayout.getChildAt(i2);
                textView.setTextColor(-1275068417);
                textView.setCompoundDrawableTintList(ColorStateList.valueOf(-1275068417));
            }
        }
        this.updated.setTextColor(-1711276033);
        this.charging.setTextColor(this.green ? -218103809 : -11804534);
        this.clock.setTextColor(-1);
        Drawable drawable = getContext().getDrawable(icon("ic_refresh"));
        if (drawable != null) {
            int round = Math.round(this.rem * 0.75f);
            drawable.setBounds(0, 0, round, round);
            drawable.setTint(-1711276033);
        }
        this.updated.setCompoundDrawables(drawable, null, null, null);
        for (int i3 = 0; i3 < this.dock.getChildCount(); i3++) {
            this.dock.getChildAt(i3).invalidate();
        }
    }

    final class Ctl extends View {
        boolean available;
        boolean busy;
        private float downX;
        private float downY;
        private final Runnable holdRunnable;
        Bitmap icon;
        String key;
        String label;
        boolean opening;
        private final Paint paint;
        boolean pending;
        long pendingSince;
        boolean plain;
        private boolean touched;
        boolean waiting;

        /* renamed from: com.veil.rear.StaticView$Ctl$1, reason: invalid class name */
        class AnonymousClass1 extends AnimatorListenerAdapter {
            boolean cancelled;

            AnonymousClass1() {
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                this.cancelled = true;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                String str;
                StringBuilder sb;
                String str2;
                Ctl.this.hold = 0.0f;
                Ctl.this.invalidate();
                if (this.cancelled || !Ctl.this.available || Ctl.this.busy || !Ctl.this.isAttachedToWindow()) {
                    return;
                }
                Ctl.this.performHapticFeedback(0);
                Ctl.this.pending(true);
                if (Ctl.this.key.startsWith("widget_")) {
                    boolean clickWidgetButton = StaticView.this.panel.clickWidgetButton(Ctl.this.key);
                    Ctl.this.pending(false);
                    StaticView.this.toast(clickWidgetButton ? "已向领克小组件提交操作" : "小组件按钮当前不可用");
                    return;
                }
                Panel panel = StaticView.this.panel;
                if (Ctl.this.key.isEmpty()) {
                    str = Ctl.this.label;
                    sb = new StringBuilder();
                    str2 = "click|";
                } else {
                    str = Ctl.this.key;
                    sb = new StringBuilder();
                    str2 = "feature|";
                }
                panel.uiCommand(sb.append(str2).append(str).toString());
            }
        }

        Ctl(Context context) {
            super(context);
            this.label = "";
            this.key = "";
            this.holdRunnable = new Runnable() { // from class: com.veil.rear.StaticView$Ctl$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    StaticView.Ctl.this.onHold();
                }
            };
            this.paint = new Paint(StaticView.FACTS_A_LINE);
        }

        void set(CarWidgetButtons.Button button) {
            boolean z = true;
            boolean z2 = (this.icon != null && this.key.equals(button.key) && this.icon.sameAs(button.icon)) ? false : true;
            if (StaticView.this.armedControl == this && (z2 || !button.enabled)) {
                StaticView.this.cancelControlConfirmation();
            }
            if (z2 && this.pending) {
                StaticView.this.panel.widgetAnswered();
            }
            if (!opening() && (z2 || System.currentTimeMillis() - this.pendingSince > StaticView.this.panel.widgetWaitMs())) {
                this.pending = false;
            }
            if (z2) {
                this.plain = CarWidgetButtons.plain(button.icon);
            }
            this.key = button.key;
            this.label = button.label;
            this.icon = button.icon;
            this.busy = button.busy;
            if (!button.enabled && !button.busy) {
                z = false;
            }
            this.available = z;
            this.waiting = button.waiting;
            if (!this.waiting || z2) {
                setAlpha(this.available ? 1.0f : this.waiting ? 0.6f : 0.35f);
            }
            setContentDescription(this.label.isEmpty() ? "车控按钮" : this.label);
            invalidate();
        }

        ColorFilter tint(int i) {
            if (this.plain) {
                return new PorterDuffColorFilter(i, PorterDuff.Mode.SRC_IN);
            }
            return null;
        }

        boolean opening() {
            return this.opening && System.currentTimeMillis() - this.pendingSince < 70000;
        }

        void pending(boolean z) {
            this.pending = z;
            this.pendingSince = System.currentTimeMillis();
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.icon == null) {
                return;
            }
            if (this.pending && !opening() && System.currentTimeMillis() - this.pendingSince > StaticView.this.panel.widgetWaitMs()) {
                this.pending = false;
            }
            float width = getWidth() / 2.0f;
            float height = getHeight() - (StaticView.this.rem * StaticView.ICON_UP);
            float iconHalf = StaticView.this.iconHalf();
            boolean z = this.pending || this.busy;
            int accent = AppTheme.accent(getContext());
            Paint paint = this.paint;
            if (StaticView.this.armedControl != this) {
                accent = -1;
            }
            paint.setColorFilter(tint(accent));
            this.paint.setAlpha(z ? (int) ((Math.abs(Math.sin(System.currentTimeMillis() / 320.0d)) * 127.0d) + 128.0d) : 255);
            canvas.drawBitmap(this.icon, (Rect) null, new RectF(width - iconHalf, height - iconHalf, width + iconHalf, height + iconHalf), this.paint);
            if (z) {
                postInvalidateDelayed(40L);
            }
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            boolean z = false;
            switch (motionEvent.getActionMasked()) {
                case 0:
                    if (this.available && !this.pending && !this.busy) {
                        z = true;
                    }
                    this.touched = z;
                    this.downX = motionEvent.getX();
                    this.downY = motionEvent.getY();
                    removeCallbacks(this.holdRunnable);
                    if (this.touched) {
                        postDelayed(this.holdRunnable, StaticView.HOLD_MS);
                    }
                    if (!this.available) {
                        StaticView.this.toast(this.waiting ? "正在读取小组件，稍等一下" : "小组件按钮现在不可用");
                        break;
                    }
                    break;
                case 1:
                    boolean z2 = this.touched;
                    this.touched = false;
                    removeCallbacks(this.holdRunnable);
                    if (z2 && PinPad.on(StaticView.this.panel.prefs)) {
                        operate();
                        break;
                    }
                    break;
                case 2:
                    if (this.touched && Math.hypot(motionEvent.getX() - this.downX, motionEvent.getY() - this.downY) > Math.max(18.0f, getWidth() * 0.18f)) {
                        this.touched = false;
                        removeCallbacks(this.holdRunnable);
                        break;
                    }
                    break;
                case StaticView.FACTS_A_LINE /* 3 */:
                    this.touched = false;
                    removeCallbacks(this.holdRunnable);
                    break;
            }
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void onHold() {
            if (!this.touched || !isAttachedToWindow() || !this.available || this.busy || this.pending) {
                return;
            }
            this.touched = false;
            performHapticFeedback(0);
            operate();
        }

        private void operate() {
            if (!isAttachedToWindow() || !this.available || this.busy || this.pending) {
                return;
            }
            if (!PinPad.on(StaticView.this.panel.prefs)) {
                StaticView.this.showControlConfirmation(this);
                return;
            }
            StaticView.this.cancelControlConfirmation();
            if (!PinPad.needed(StaticView.this.panel.prefs)) {
                StaticView.this.press(this);
            } else {
                if (StaticView.this.panel.pinPad == null) {
                    return;
                }
                StaticView.this.panel.wakeForWidget();
                StaticView.this.panel.pinPad.ask(new Runnable() { // from class: com.veil.rear.StaticView$Ctl$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        StaticView.Ctl.this.m304lambda$operate$0$comveilrearStaticView$Ctl();
                    }
                });
            }
        }

        /* renamed from: lambda$operate$0$com-veil-rear-StaticView$Ctl, reason: not valid java name */
        /* synthetic */ void m304lambda$operate$0$comveilrearStaticView$Ctl() {
            StaticView.this.press(this);
        }

        @Override // android.view.View
        public boolean performClick() {
            super.performClick();
            if (this.available && !this.busy && !this.pending) {
                performHapticFeedback(16);
                operate();
                return true;
            }
            return true;
        }

        @Override // android.view.View
        protected void onDetachedFromWindow() {
            removeCallbacks(this.holdRunnable);
            super.onDetachedFromWindow();
        }
    }

    private void showFacts(JSONArray jSONArray) {
        String jSONArray2 = jSONArray == null ? "" : jSONArray.toString();
        if (jSONArray2.equals(this.shownFacts)) {
            return;
        }
        this.shownFacts = jSONArray2;
        this.facts.removeAllViews();
        LinearLayout linearLayout = null;
        for (int i = 0; jSONArray != null && i < Math.min(FACTS, jSONArray.length()); i++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i);
            if (optJSONObject != null) {
                if (linearLayout == null || linearLayout.getChildCount() == FACTS_A_LINE) {
                    linearLayout = new LinearLayout(getContext());
                    linearLayout.setGravity(16);
                    linearLayout.setPadding(0, Math.round(this.rem * 0.3f), 0, 0);
                    this.facts.addView(linearLayout, new LinearLayout.LayoutParams(-2, -2));
                }
                int icon = optJSONObject.optString("icon").isEmpty() ? 0 : icon("ic_" + optJSONObject.optString("icon"));
                TextView text = text((Activity) getContext(), (icon == 0 ? optJSONObject.optString("name") + " " : "") + optJSONObject.optString("text"), 0.75f);
                text.setGravity(16);
                if (icon != 0) {
                    Drawable mutate = getContext().getDrawable(icon).mutate();
                    mutate.setBounds(0, 0, Math.round(this.rem), Math.round(this.rem));
                    text.setCompoundDrawables(mutate, null, null, null);
                    text.setCompoundDrawablePadding(Math.round(this.rem * 0.15f));
                }
                text.setPadding(0, 0, Math.round(this.rem * 0.55f), 0);
                linearLayout.addView(text, new LinearLayout.LayoutParams(-2, -2));
            }
        }
        applyColors();
    }

    private static boolean blank(String str) {
        return str == null || str.trim().matches("([-—–]+\\s*(km|公里|L|%|℃|°C)?)?");
    }

    private void setReading(TextView textView, String str) {
        textView.setVisibility(blank(str) ? 8 : 0);
        textView.setText(str);
    }

    int icon(String str) {
        return getResources().getIdentifier(str, "drawable", getContext().getPackageName());
    }

    void update(JSONObject jSONObject, List<CarWidgetButtons.Button> list, String str, String str2) {
        if (jSONObject != null) {
            showReadings(jSONObject);
            showCharge(jSONObject.optString("charge"), jSONObject.optJSONArray("readings"));
        } else {
            if (str2 != null) {
                showReadings(new JSONObject());
            }
            if (this.panel.chargePreview) {
                showCharge("", null);
            }
        }
        this.problem = str2;
        buildDock(list);
        if (str == null) {
            this.popup.setVisibility(8);
            this.shownPrompt = null;
        } else if (!answerForUser(str) && !str.equals(this.shownPrompt)) {
            showPrompt(str);
        }
        showHint();
    }

    private void approve(boolean z) {
        this.approvedPkg = z ? this.panel.castPackage() : null;
        this.approvedAt = SystemClock.elapsedRealtime();
    }

    private boolean answerForUser(String str) {
        long elapsedRealtime = SystemClock.elapsedRealtime();
        if (str.equals(this.answeredTitle) && elapsedRealtime - this.answeredAt < ANSWER_MS) {
            return true;
        }
        String str2 = this.approvedPkg;
        if (str2 == null) {
            return false;
        }
        boolean z = (this.shownPrompt == null && ((elapsedRealtime - this.approvedAt) > APPROVAL_MS ? 1 : ((elapsedRealtime - this.approvedAt) == APPROVAL_MS ? 0 : -1)) < 0 && this.panel.castPackage().equals(str2)) && this.panel.answerWidget(str, true);
        this.approvedPkg = null;
        Log.i("VeilConfirm", "\"" + str + "\" after " + (elapsedRealtime - this.approvedAt) + " ms, shown=" + this.shownPrompt + ", answered=" + z);
        if (!z) {
            return false;
        }
        this.answeredTitle = str;
        this.answeredAt = elapsedRealtime;
        this.popup.setVisibility(8);
        toast(str.isEmpty() ? "已确认" : "已确认：" + str);
        return true;
    }

    private void showReadings(JSONObject jSONObject) {
        setReading(this.range, jSONObject.optString("range"));
        this.unit.setVisibility(this.range.getVisibility());
        this.unit.setText(jSONObject.optString("unit", "km").isEmpty() ? "km" : jSONObject.optString("unit"));
        this.gauge = (float) jSONObject.optDouble("gauge", -1.0d);
        showEnergy();
        showFacts(jSONObject.optJSONArray("readings"));
        this.updated.setText(jSONObject.optString("updated"));
    }

    private void showHint() {
        String str = this.problem;
        if (str == null && this.profile == null && this.officialProfile == null) {
            str = this.panel.widgetHasPicture() ? "正在读取原厂车图…" : "还没有适配这个应用的车图\n可以在手机上的 Veil 里导入";
        }
        this.hint.setText(str);
        this.hint.setSingleLine(false);
        this.hint.setVisibility(str == null ? 8 : 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int pageCount() {
        return Math.max(1, (this.allControls.size() + FACTS_A_LINE) / 4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildDock(List<CarWidgetButtons.Button> list) {
        this.allControls = list;
        this.dockPage = Math.min(this.dockPage, pageCount() - 1);
        int min = Math.min(4, list.size() - (this.dockPage * 4));
        int i = 0;
        while (i < min) {
            Ctl ctl = i < this.dock.getChildCount() ? (Ctl) this.dock.getChildAt(i) : null;
            if (ctl == null) {
                ctl = new Ctl(getContext());
                this.dock.addView(ctl, new LinearLayout.LayoutParams(0, -1, 1.0f));
            }
            ctl.set(list.get((this.dockPage * 4) + i));
            i++;
        }
        while (this.dock.getChildCount() > min) {
            Ctl ctl2 = (Ctl) this.dock.getChildAt(this.dock.getChildCount() - 1);
            if (this.armedControl == ctl2) {
                cancelControlConfirmation();
            }
            this.dock.removeView(ctl2);
        }
        this.dock.invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Bitmap drawDockPage(int i, int i2, int i3) {
        if (i2 <= 0 || i3 <= 0) {
            return null;
        }
        Bitmap createBitmap = Bitmap.createBitmap(i2, i3, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        int i4 = i * 4;
        int min = Math.min(4, this.allControls.size() - i4);
        int i5 = 0;
        int i6 = 0;
        while (i6 < min) {
            int i7 = (i2 * i6) / min;
            int i8 = i6 + 1;
            int i9 = (i2 * i8) / min;
            Ctl ctl = new Ctl(getContext());
            ctl.set(this.allControls.get(i6 + i4));
            ctl.layout(i5, i5, i9 - i7, i3);
            float f = i7;
            int saveLayerAlpha = canvas.saveLayerAlpha(f, 0.0f, i9, i3, ctl.available ? 255 : 89);
            canvas.translate(f, 0.0f);
            ctl.draw(canvas);
            canvas.restoreToCount(saveLayerAlpha);
            i6 = i8;
            i5 = 0;
        }
        return createBitmap;
    }

    private void showPrompt(final String str) {
        cancelControlConfirmation();
        this.shownPrompt = str;
        this.popupText.setText(str.isEmpty() ? this.panel.castAppName() + "要求确认" : str);
        this.popupText.setSingleLine(false);
        this.popupButtons.removeAllViews();
        boolean[] zArr = {false, true};
        for (int i = 0; i < 2; i++) {
            final boolean z = zArr[i];
            this.popupButtons.addView(popupButton(z ? "确认" : "取消", new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    StaticView.this.m301lambda$showPrompt$11$comveilrearStaticView(str, z);
                }
            }));
        }
        this.popup.setVisibility(0);
    }

    /* renamed from: lambda$showPrompt$11$com-veil-rear-StaticView, reason: not valid java name */
    /* synthetic */ void m301lambda$showPrompt$11$comveilrearStaticView(String str, boolean z) {
        this.popup.setVisibility(8);
        if (!this.panel.answerWidget(str, z)) {
            toast("小组件的确认已经失效");
        }
    }

    private TextView popupButton(String str, final Runnable runnable) {
        TextView text = text((Activity) getContext(), str, 0.75f);
        text.setTextSize(0, Math.max(32.0f, this.rem * 1.16f));
        text.setTextColor(AppTheme.accent(getContext()));
        text.setTypeface(Typeface.DEFAULT, 1);
        text.setGravity(17);
        text.setMinHeight(Math.max(76, Math.round(this.rem * 2.8f)));
        text.setPadding(Math.round(this.rem * 0.7f), Math.round(this.rem * 0.45f), Math.round(this.rem * 0.7f), Math.round(this.rem * 0.45f));
        text.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return text;
    }

    void toast(String str) {
        Log.i("VeilRear", "toast: " + str);
        this.receipt.setText(str);
        this.receipt.setVisibility(0);
        this.receipt.removeCallbacks(this.hideReceipt);
        this.receipt.postDelayed(this.hideReceipt, 3000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideReceiptNow() {
        this.receipt.setVisibility(8);
    }

    private void refresh() {
        toast(this.panel.refreshWidget() ? "正在刷新车况" : "小组件现在不能刷新");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cancelControlConfirmation() {
        if (this.armedControl != null) {
            this.armedControl.invalidate();
        }
        this.armedControl = null;
        removeCallbacks(this.expireControl);
        this.confirmation.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showControlConfirmation(Ctl ctl) {
        String str;
        if (!ctl.isAttachedToWindow() || !ctl.available || ctl.busy || ctl.pending) {
            return;
        }
        cancelControlConfirmation();
        this.armedControl = ctl;
        TextView textView = this.confirmationText;
        if (ctl.label.isEmpty()) {
            str = "确认执行这个操作？";
        } else {
            str = "确认执行「" + ctl.label + "」？";
        }
        textView.setText(str);
        int round = Math.round(this.rem * 3.0f);
        BitmapDrawable bitmapDrawable = new BitmapDrawable(getResources(), ctl.icon);
        bitmapDrawable.setBounds(0, 0, round, round);
        bitmapDrawable.setColorFilter(ctl.tint(-1));
        this.confirmationText.setCompoundDrawables(null, bitmapDrawable, null, null);
        layoutBackCard(this.confirmationCard, 0.96f);
        ((GradientDrawable) this.confirmationOk.getBackground()).setColor(AppTheme.accent(getContext()));
        this.confirmationOk.setTextColor(AppTheme.onAccent(getContext()));
        this.confirmation.setVisibility(0);
        this.confirmation.bringToFront();
        this.panel.wakeForWidget();
        postDelayed(this.expireControl, CONFIRM_TIMEOUT_MS);
        ctl.invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void confirmArmedControl() {
        Ctl ctl = this.armedControl;
        cancelControlConfirmation();
        if (ctl != null) {
            press(ctl);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void press(final Ctl ctl) {
        if (!ctl.isAttachedToWindow() || !ctl.isShown() || !ctl.available || ctl.busy || ctl.pending) {
            return;
        }
        ctl.performHapticFeedback(16);
        ctl.pending(true);
        ctl.opening = true;
        final boolean[] zArr = {false};
        final String castAppName = this.panel.castAppName();
        this.panel.pressWidget(ctl.key, ctl.icon, new BiConsumer() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda2
            @Override // java.util.function.BiConsumer
            public final void accept(Object obj, Object obj2) {
                StaticView.this.m299lambda$press$14$comveilrearStaticView(zArr, ctl, castAppName, (String) obj, (Boolean) obj2);
            }
        });
        if (this.panel.widgetNeedsApp()) {
            postDelayed(new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    StaticView.this.m300lambda$press$15$comveilrearStaticView(zArr, castAppName);
                }
            }, 500L);
        }
    }

    /* renamed from: lambda$press$14$com-veil-rear-StaticView, reason: not valid java name */
    /* synthetic */ void m299lambda$press$14$comveilrearStaticView(boolean[] zArr, final Ctl ctl, final String str, String str2, Boolean bool) {
        StringBuilder sb;
        StringBuilder append;
        String str3;
        String sb2;
        zArr[0] = true;
        Log.i("VeilPress", ctl.key + " of " + str + ": " + (str2 == null ? "pressed" : str2) + ", card clear " + bool);
        ctl.opening = false;
        if (str2 == null) {
            approve(bool.booleanValue());
        }
        ctl.pending(str2 == null);
        boolean z = this.panel.widgetWaitMs() > 8000;
        if (str2 != null) {
            sb2 = str2;
        } else {
            if (z) {
                sb = new StringBuilder();
                append = sb.append(str);
                str3 = "正在执行，稍等一下";
            } else {
                sb = new StringBuilder();
                append = sb.append("已提交给").append(str);
                str3 = "小组件";
            }
            sb2 = append.append(str3).toString();
        }
        toast(sb2);
        if (str2 != null || !z) {
            return;
        }
        final long j = ctl.pendingSince;
        postDelayed(new Runnable() { // from class: com.veil.rear.StaticView$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                StaticView.this.m298lambda$press$13$comveilrearStaticView(ctl, j, str);
            }
        }, this.panel.widgetWaitMs() - 500);
    }

    /* renamed from: lambda$press$13$com-veil-rear-StaticView, reason: not valid java name */
    /* synthetic */ void m298lambda$press$13$comveilrearStaticView(Ctl ctl, long j, String str) {
        if (!ctl.pending || ctl.pendingSince != j || !ctl.isAttachedToWindow()) {
            return;
        }
        ctl.pending(false);
        Log.w("VeilPress", ctl.key + ": the card did not change");
        toast(str + "没有回应");
    }

    /* renamed from: lambda$press$15$com-veil-rear-StaticView, reason: not valid java name */
    /* synthetic */ void m300lambda$press$15$comveilrearStaticView(boolean[] zArr, String str) {
        if (zArr[0]) {
            return;
        }
        toast("正在后台打开" + str + "，稍等一下");
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        cancelControlConfirmation();
        this.backgroundPicker.dismiss();
        if (this.gestureLayer != null) {
            this.gestureLayer.close();
            this.gestureLayer = null;
        }
        super.onDetachedFromWindow();
    }

    private boolean mirrored() {
        return License.unlocked && this.panel.prefs.getBoolean("sideMirror", false);
    }
}
