package com.veil.rear;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Handler;
import android.os.Looper;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class BackgroundPicker extends View {
    private static final int AUTO_CLOSE_MS = 10000;
    private static final String TAG = "LynkPicker";
    private int applied;
    private final Runnable autoClose;
    private Bitmap backlitCarBitmap;
    private float basePosition;
    private final Paint borderPaint;
    private Bitmap carBitmap;
    private final Paint cardPaint;
    private final Path cardPath;
    private final RectF cardRect;
    private ValueAnimator closeAnimator;
    private final Context context;
    private int current;
    private float downX;
    private float downY;
    private boolean dragging;
    private final Handler handler;
    private final Paint imagePaint;
    private final List<SideBackground> items;
    private Listener listener;
    private float offset;
    private boolean open;
    private final List<Bitmap> previews;
    private int safeBottom;
    private int safeLeft;
    private int safeRight;
    private int safeTop;
    private ValueAnimator snapAnimator;
    private final Rect srcRect;

    interface Listener {
        void selected(SideBackground sideBackground);
    }

    BackgroundPicker(Context context) {
        super(context);
        this.handler = new Handler(Looper.getMainLooper());
        this.items = new ArrayList();
        this.previews = new ArrayList();
        this.imagePaint = new Paint(3);
        this.cardPaint = new Paint(1);
        this.borderPaint = new Paint(1);
        this.cardPath = new Path();
        this.srcRect = new Rect();
        this.cardRect = new RectF();
        this.autoClose = new Runnable() { // from class: com.veil.rear.BackgroundPicker$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                BackgroundPicker.this.dismiss();
            }
        };
        this.context = context;
        setClickable(true);
        setVisibility(8);
        setBackgroundColor(0);
        this.cardPaint.setColor(-14342099);
        this.borderPaint.setStyle(Paint.Style.STROKE);
    }

    void setListener(Listener listener) {
        this.listener = listener;
    }

    void setCar(Bitmap bitmap, Bitmap bitmap2) {
        this.carBitmap = bitmap;
        this.backlitCarBitmap = bitmap2;
        invalidate();
    }

    void setSafeInsets(int i, int i2, int i3, int i4) {
        this.safeLeft = i;
        this.safeTop = i2;
        this.safeRight = i3;
        this.safeBottom = i4;
        invalidate();
    }

    void open(SideBackground sideBackground) {
        cancelAnimators();
        this.handler.removeCallbacks(this.autoClose);
        recyclePreviews();
        this.items.clear();
        for (SideBackground sideBackground2 : SideBackground.values()) {
            if (sideBackground2.available(this.context)) {
                this.items.add(sideBackground2);
            }
        }
        if (this.items.isEmpty()) {
            return;
        }
        this.current = Math.max(0, this.items.indexOf(sideBackground));
        this.applied = this.current;
        Log.i(TAG, "opened items=" + this.items.size() + " current=" + this.current + " card=" + Math.round(cardWidth()) + "x" + Math.round(cardHeight()));
        Iterator<SideBackground> it = this.items.iterator();
        while (it.hasNext()) {
            this.previews.add(it.next().load(this.context, true));
        }
        this.offset = 0.0f;
        this.open = true;
        this.dragging = false;
        setAlpha(0.0f);
        setScaleX(0.94f);
        setScaleY(0.94f);
        setVisibility(0);
        bringToFront();
        animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(170L).setInterpolator(new DecelerateInterpolator()).start();
        this.handler.postDelayed(this.autoClose, 10000L);
        requestLayout();
        invalidate();
    }

    void dragBy(float f) {
        if (this.open) {
            this.handler.removeCallbacks(this.autoClose);
            this.offset = clampPosition(this.current - (f / spacing())) - this.current;
            invalidate();
        }
    }

    void releaseExternal(float f) {
        if (this.open) {
            snapTo(Math.round(clampPosition(this.current - (f / spacing()))));
        }
    }

    void dismiss() {
        if (this.open) {
            this.open = false;
            this.dragging = false;
            this.handler.removeCallbacks(this.autoClose);
            if (this.snapAnimator != null) {
                this.snapAnimator.cancel();
            }
            if (this.closeAnimator != null) {
                this.closeAnimator.cancel();
            }
            this.closeAnimator = ValueAnimator.ofFloat(getAlpha(), 0.0f);
            this.closeAnimator.setDuration(140L);
            this.closeAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.veil.rear.BackgroundPicker$$ExternalSyntheticLambda2
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    BackgroundPicker.this.m8lambda$dismiss$0$comveilrearBackgroundPicker(valueAnimator);
                }
            });
            this.closeAnimator.addListener(new AnimatorListenerAdapter() { // from class: com.veil.rear.BackgroundPicker.1
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    if (BackgroundPicker.this.open) {
                        return;
                    }
                    BackgroundPicker.this.setVisibility(8);
                    BackgroundPicker.this.setAlpha(1.0f);
                    BackgroundPicker.this.setScaleX(1.0f);
                    BackgroundPicker.this.setScaleY(1.0f);
                    BackgroundPicker.this.recyclePreviews();
                    BackgroundPicker.this.closeAnimator = null;
                }
            });
            this.closeAnimator.start();
        }
    }

    /* renamed from: lambda$dismiss$0$com-veil-rear-BackgroundPicker, reason: not valid java name */
    /* synthetic */ void m8lambda$dismiss$0$comveilrearBackgroundPicker(ValueAnimator valueAnimator) {
        setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
    }

    boolean isOpen() {
        return this.open;
    }

    private void cancelAnimators() {
        animate().cancel();
        if (this.snapAnimator != null) {
            this.snapAnimator.cancel();
            this.snapAnimator = null;
        }
        if (this.closeAnimator != null) {
            this.closeAnimator.cancel();
            this.closeAnimator = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void recyclePreviews() {
        for (Bitmap bitmap : this.previews) {
            if (bitmap != null && !bitmap.isRecycled()) {
                bitmap.recycle();
            }
        }
        this.previews.clear();
    }

    private float spacing() {
        return cardWidth() * 0.78f;
    }

    private float cardWidth() {
        return Math.min(Math.max(1, (getWidth() - this.safeLeft) - this.safeRight) * 0.72f, getHeight() * 0.76f);
    }

    private float clampPosition(float f) {
        float max = Math.max(0, this.items.size() - 1);
        if (f < 0.0f) {
            return ((f - 0.0f) * 0.22f) + 0.0f;
        }
        return f > max ? max + ((f - max) * 0.22f) : f;
    }

    private void snapTo(int i) {
        if (this.snapAnimator != null) {
            this.snapAnimator.cancel();
        }
        final int max = Math.max(0, Math.min(this.items.size() - 1, i));
        this.snapAnimator = ValueAnimator.ofFloat(this.offset, max - this.current);
        this.snapAnimator.setDuration(180L);
        this.snapAnimator.setInterpolator(new DecelerateInterpolator(1.6f));
        this.snapAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.veil.rear.BackgroundPicker$$ExternalSyntheticLambda1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                BackgroundPicker.this.m9lambda$snapTo$1$comveilrearBackgroundPicker(valueAnimator);
            }
        });
        this.snapAnimator.addListener(new AnimatorListenerAdapter(this) { // from class: com.veil.rear.BackgroundPicker.2
            final /* synthetic */ BackgroundPicker this$0;

            {
                this.this$0 = this;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                this.this$0.current = max;
                this.this$0.offset = 0.0f;
                this.this$0.snapAnimator = null;
                this.this$0.invalidate();
                this.this$0.handler.removeCallbacks(this.this$0.autoClose);
                this.this$0.handler.postDelayed(this.this$0.autoClose, 10000L);
            }
        });
        this.snapAnimator.start();
    }

    /* renamed from: lambda$snapTo$1$com-veil-rear-BackgroundPicker, reason: not valid java name */
    /* synthetic */ void m9lambda$snapTo$1$comveilrearBackgroundPicker(ValueAnimator valueAnimator) {
        this.offset = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        invalidate();
    }

    private void applyCurrent() {
        if (!this.open || this.current < 0 || this.current >= this.items.size()) {
            return;
        }
        this.applied = this.current;
        Log.i(TAG, "apply index=" + this.current + " background=" + this.items.get(this.current).name());
        if (this.listener != null) {
            this.listener.selected(this.items.get(this.current));
        }
        dismiss();
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!this.open) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            Log.i(TAG, "touch down x=" + Math.round(motionEvent.getX()) + " y=" + Math.round(motionEvent.getY()));
            this.dragging = true;
            this.downX = motionEvent.getX();
            this.downY = motionEvent.getY();
            this.basePosition = this.current + this.offset;
            this.handler.removeCallbacks(this.autoClose);
            if (this.snapAnimator != null) {
                this.snapAnimator.cancel();
                this.snapAnimator = null;
            }
            return true;
        }
        if (actionMasked == 2) {
            if (!this.dragging) {
                return true;
            }
            this.offset = clampPosition(this.basePosition - ((motionEvent.getX() - this.downX) / spacing())) - this.current;
            invalidate();
            return true;
        }
        if ((actionMasked != 1 && actionMasked != 3) || !this.dragging) {
            return true;
        }
        this.dragging = false;
        float x = motionEvent.getX() - this.downX;
        if (actionMasked == 1) {
            Log.i(TAG, "touch up x=" + Math.round(motionEvent.getX()) + " y=" + Math.round(motionEvent.getY()) + " center=" + isCenterCard(motionEvent.getX(), motionEvent.getY()));
        }
        if (actionMasked == 1 && Math.abs(x) < Math.max(18.0f, spacing() * 0.06f)) {
            float x2 = motionEvent.getX();
            float y = motionEvent.getY();
            float centerX = centerX();
            if (isCenterCard(x2, y)) {
                Log.i(TAG, "tap current x=" + Math.round(x2) + " y=" + Math.round(y));
                applyCurrent();
            } else if (x2 < centerX - (spacing() * 0.42f)) {
                snapTo(Math.round(this.current + this.offset) - 1);
            } else if (x2 > centerX + (spacing() * 0.42f)) {
                snapTo(Math.round(this.current + this.offset) + 1);
            } else {
                dismiss();
            }
        } else {
            snapTo(Math.round(this.current + this.offset));
        }
        return true;
    }

    private void drawCard(Canvas canvas, Bitmap bitmap, Bitmap bitmap2, float f, float f2, float f3, float f4, float f5, float f6) {
        float f7 = f3 / 2.0f;
        float f8 = f4 / 2.0f;
        this.cardRect.set(f - f7, f2 - f8, f + f7, f2 + f8);
        float min = Math.min(f3, f4) * 0.085f;
        this.cardPath.reset();
        this.cardPath.addRoundRect(this.cardRect, min, min, Path.Direction.CW);
        int max = Math.max(0, Math.min(255, Math.round(255.0f * f5)));
        this.cardPaint.setAlpha(max);
        canvas.drawPath(this.cardPath, this.cardPaint);
        if (bitmap != null && !bitmap.isRecycled()) {
            centerCrop(bitmap, this.cardRect);
            this.imagePaint.setAlpha(max);
            int save = canvas.save();
            canvas.clipPath(this.cardPath);
            canvas.drawBitmap(bitmap, this.srcRect, this.cardRect, this.imagePaint);
            canvas.restoreToCount(save);
        }
        if (bitmap2 != null && !bitmap2.isRecycled()) {
            float min2 = Math.min((0.82f * f3) / bitmap2.getWidth(), (0.5f * f4) / bitmap2.getHeight());
            float width = bitmap2.getWidth() * min2;
            float height = bitmap2.getHeight() * min2;
            float f9 = f2 + (0.4f * f4);
            float f10 = width / 2.0f;
            RectF rectF = new RectF(f - f10, f9 - height, f + f10, f9);
            this.imagePaint.setAlpha(max);
            canvas.drawBitmap(bitmap2, (Rect) null, rectF, this.imagePaint);
        }
        int max2 = Math.max(0, Math.min(255, Math.round((1.0f - Math.min(1.0f, f6)) * 230.0f)));
        if (max2 > 0) {
            this.borderPaint.setColor(AppTheme.accent(this.context));
            this.borderPaint.setAlpha(max2);
            this.borderPaint.setStrokeWidth(Math.max(3.0f, 0.009f * f3));
            canvas.drawPath(this.cardPath, this.borderPaint);
        }
    }

    private float cardHeight() {
        return (cardWidth() * 572.0f) / 904.0f;
    }

    private float centerX() {
        return ((this.safeLeft + getWidth()) - this.safeRight) / 2.0f;
    }

    private float centerY() {
        return this.safeTop + (((getHeight() - this.safeTop) - this.safeBottom) / 2.0f);
    }

    private boolean isCenterCard(float f, float f2) {
        return Math.abs(f - centerX()) <= cardWidth() / 2.0f && Math.abs(f2 - centerY()) <= cardHeight() / 2.0f;
    }

    private void centerCrop(Bitmap bitmap, RectF rectF) {
        float width = bitmap.getWidth();
        float height = bitmap.getHeight();
        float width2 = rectF.width() / Math.max(1.0f, rectF.height());
        if (width / Math.max(1.0f, height) > width2) {
            float f = width2 * height;
            float f2 = (width - f) / 2.0f;
            this.srcRect.set(Math.round(f2), 0, Math.round(f2 + f), Math.round(height));
        } else {
            float f3 = width / width2;
            float f4 = (height - f3) / 2.0f;
            this.srcRect.set(0, Math.round(f4), Math.round(width), Math.round(f4 + f3));
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i;
        int i2;
        int i3;
        super.onDraw(canvas);
        if (!this.open || this.items.isEmpty()) {
            return;
        }
        int width = getWidth();
        int height = getHeight();
        if (width <= 0 || height <= 0) {
            return;
        }
        float centerX = centerX();
        float centerY = centerY();
        float cardWidth = cardWidth();
        float cardHeight = cardHeight();
        float spacing = spacing();
        float f = this.current + this.offset;
        canvas.drawColor(855638016);
        int i4 = 2;
        int i5 = 2;
        while (i5 >= 0) {
            int i6 = 0;
            while (i6 < this.items.size()) {
                float f2 = i6 - f;
                if (Math.abs(f2) > 2.05f) {
                    i = i6;
                    i2 = i5;
                    i3 = i4;
                } else if (Math.min(i4, Math.round(Math.abs(f2))) != i5) {
                    i = i6;
                    i2 = i5;
                    i3 = i4;
                } else {
                    float min = 1.0f - (Math.min(1.0f, Math.abs(f2)) * 0.22f);
                    i = i6;
                    i2 = i5;
                    i3 = i4;
                    drawCard(canvas, this.previews.get(i6), this.items.get(i6) == SideBackground.BACKLIGHT ? this.backlitCarBitmap : this.carBitmap, centerX + (f2 * spacing), centerY, cardWidth * min, cardHeight * min, 1.0f - Math.min(0.68f, Math.abs(f2) * 0.3f), Math.abs(f2));
                }
                i6 = i + 1;
                i5 = i2;
                i4 = i3;
            }
            i5--;
        }
        Log.i(TAG, "layout card=" + Math.round(cardWidth) + "x" + Math.round(cardHeight) + " center=" + Math.round(centerX) + "," + Math.round(centerY) + " current=" + this.items.get(Math.max(0, Math.min(this.items.size() - 1, this.current))).name());
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        this.handler.removeCallbacks(this.autoClose);
        cancelAnimators();
        recyclePreviews();
        super.onDetachedFromWindow();
    }
}
