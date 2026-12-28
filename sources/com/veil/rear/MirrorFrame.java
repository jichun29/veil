package com.veil.rear;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.hardware.display.DisplayManager;
import android.view.Display;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.TextView;

/* loaded from: classes.dex */
final class MirrorFrame {
    private LinearLayout bar;
    private WindowManager.LayoutParams barParams;
    private BoxView box;
    private WindowManager.LayoutParams boxParams;
    private final Callback callback;
    private final Context context;
    private TextView editToggle;
    private boolean editing = true;
    private final int handle;
    private final int minSize;
    private final int screenH;
    private final int screenW;
    private final WindowManager wm;

    interface Callback {
        void onBox(int i, int i2, int i3, int i4);

        void onExit();
    }

    MirrorFrame(Context context, Callback callback) {
        this.context = context;
        this.callback = callback;
        this.wm = (WindowManager) context.getSystemService(WindowManager.class);
        Display display = ((DisplayManager) context.getSystemService(DisplayManager.class)).getDisplay(0);
        Point point = new Point();
        display.getRealSize(point);
        this.screenW = point.x;
        this.screenH = point.y;
        float f = context.getResources().getDisplayMetrics().density;
        this.handle = Math.round(28.0f * f);
        this.minSize = Math.round(f * 80.0f);
    }

    int screenW() {
        return this.screenW;
    }

    int screenH() {
        return this.screenH;
    }

    void show() {
        if (this.box != null) {
            return;
        }
        this.box = new BoxView(this.context);
        this.boxParams = base();
        this.boxParams.gravity = 8388659;
        this.boxParams.width = Math.round(this.screenW * 0.6f);
        this.boxParams.height = Math.round(this.screenH * 0.5f);
        this.boxParams.x = (this.screenW - this.boxParams.width) / 2;
        this.boxParams.y = (this.screenH - this.boxParams.height) / 2;
        this.wm.addView(this.box, this.boxParams);
        this.bar = new LinearLayout(this.context);
        this.bar.setOrientation(0);
        this.bar.setBackgroundColor(-870637785);
        this.bar.setPadding(this.handle / 2, this.handle / 4, this.handle / 2, this.handle / 4);
        this.bar.addView(barButton("锁定", new Runnable() { // from class: com.veil.rear.MirrorFrame$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                MirrorFrame.this.toggleEdit();
            }
        }));
        this.bar.addView(barButton("退出", new Runnable() { // from class: com.veil.rear.MirrorFrame$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                MirrorFrame.this.m102lambda$show$0$comveilrearMirrorFrame();
            }
        }));
        this.barParams = base();
        this.barParams.flags |= 8192;
        this.barParams.flags &= -17;
        this.barParams.gravity = 49;
        this.barParams.y = Math.round(this.context.getResources().getDisplayMetrics().density * 10.0f);
        this.wm.addView(this.bar, this.barParams);
        report();
    }

    /* renamed from: lambda$show$0$com-veil-rear-MirrorFrame, reason: not valid java name */
    /* synthetic */ void m102lambda$show$0$comveilrearMirrorFrame() {
        hide();
        this.callback.onExit();
    }

    void hide() {
        if (this.box != null) {
            try {
                this.wm.removeView(this.box);
            } catch (RuntimeException e) {
            }
            this.box = null;
        }
        if (this.bar != null) {
            try {
                this.wm.removeView(this.bar);
            } catch (RuntimeException e2) {
            }
            this.bar = null;
        }
    }

    private TextView barButton(String str, final Runnable runnable) {
        TextView textView = new TextView(this.context);
        textView.setText(str);
        textView.setTextColor(-1);
        textView.setTextSize(15.0f);
        textView.setPadding(this.handle / 2, this.handle / 3, this.handle / 2, this.handle / 3);
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.MirrorFrame$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        if ("锁定".equals(str)) {
            this.editToggle = textView;
        }
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleEdit() {
        this.editing = !this.editing;
        if (this.editing) {
            this.boxParams.flags &= -17;
        } else {
            this.boxParams.flags |= 16;
        }
        this.wm.updateViewLayout(this.box, this.boxParams);
        if (this.editToggle != null) {
            this.editToggle.setText(this.editing ? "锁定" : "编辑");
        }
        this.box.invalidate();
    }

    private WindowManager.LayoutParams base() {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(2038, 776, -3);
        layoutParams.width = -2;
        layoutParams.height = -2;
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void report() {
        int max = Math.max(0, Math.min(this.screenW - this.minSize, this.boxParams.x));
        int max2 = Math.max(0, Math.min(this.screenH - this.minSize, this.boxParams.y));
        this.callback.onBox(max, max2, Math.max(this.minSize, Math.min(this.screenW - max, this.boxParams.width)), Math.max(this.minSize, Math.min(this.screenH - max2, this.boxParams.height)));
    }

    private final class BoxView extends View {
        private float downX;
        private float downY;
        private final Paint grip;
        private boolean resizing;
        private int startH;
        private int startW;
        private int startX;
        private int startY;
        private final Paint stroke;

        BoxView(Context context) {
            super(context);
            this.stroke = new Paint(1);
            this.grip = new Paint(1);
            this.stroke.setStyle(Paint.Style.STROKE);
            this.stroke.setStrokeWidth(Math.max(4.0f, MirrorFrame.this.handle / 7.0f));
            this.stroke.setColor(-16725856);
            this.grip.setColor(-16725856);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float strokeWidth = this.stroke.getStrokeWidth();
            canvas.drawRect(strokeWidth, strokeWidth, width - strokeWidth, height - strokeWidth, this.stroke);
            canvas.drawRect(width - MirrorFrame.this.handle, height - MirrorFrame.this.handle, width, height, this.grip);
            if (MirrorFrame.this.editing) {
                this.grip.setAlpha(140);
                canvas.drawRect(0.0f, 0.0f, MirrorFrame.this.handle, MirrorFrame.this.handle / 3.0f, this.grip);
                canvas.drawRect(0.0f, 0.0f, MirrorFrame.this.handle / 3.0f, MirrorFrame.this.handle, this.grip);
                this.grip.setAlpha(255);
            }
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            boolean z = false;
            switch (motionEvent.getActionMasked()) {
                case 0:
                    this.downX = motionEvent.getRawX();
                    this.downY = motionEvent.getRawY();
                    this.startX = MirrorFrame.this.boxParams.x;
                    this.startY = MirrorFrame.this.boxParams.y;
                    this.startW = MirrorFrame.this.boxParams.width;
                    this.startH = MirrorFrame.this.boxParams.height;
                    if (motionEvent.getX() >= getWidth() - (MirrorFrame.this.handle * 1.6f) && motionEvent.getY() >= getHeight() - (MirrorFrame.this.handle * 1.6f)) {
                        z = true;
                    }
                    this.resizing = z;
                    break;
                case 2:
                    int round = Math.round(motionEvent.getRawX() - this.downX);
                    int round2 = Math.round(motionEvent.getRawY() - this.downY);
                    if (this.resizing) {
                        MirrorFrame.this.boxParams.width = Math.max(MirrorFrame.this.minSize, Math.min(MirrorFrame.this.screenW - this.startX, this.startW + round));
                        MirrorFrame.this.boxParams.height = Math.max(MirrorFrame.this.minSize, Math.min(MirrorFrame.this.screenH - this.startY, this.startH + round2));
                    } else {
                        MirrorFrame.this.boxParams.x = Math.max(0, Math.min(MirrorFrame.this.screenW - MirrorFrame.this.boxParams.width, this.startX + round));
                        MirrorFrame.this.boxParams.y = Math.max(0, Math.min(MirrorFrame.this.screenH - MirrorFrame.this.boxParams.height, this.startY + round2));
                    }
                    MirrorFrame.this.wm.updateViewLayout(MirrorFrame.this.box, MirrorFrame.this.boxParams);
                    MirrorFrame.this.report();
                    break;
            }
            return true;
        }
    }
}
