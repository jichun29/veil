package com.veil.rear;

import android.R;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.hardware.display.DisplayManager;
import android.view.MotionEvent;
import android.view.Surface;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/* loaded from: classes.dex */
final class FramePicker {
    private LinearLayout bar;
    private BoxView box;
    private final Callback callback;
    private final float camera;
    private RectF clock;
    private float clockText;
    private final Context context;
    private final float corner;
    private float cutH;
    private float cutY;
    private final float density;
    private final int handle;
    private boolean locked;
    private final float ratio;
    final int screenH;
    final int screenW;
    private final int sourceH;
    private final int sourceW;
    private float w;
    private Dialog window;
    private float x;
    private float y;

    interface Callback {
        void cancelled();

        void done(float f, float f2, float f3, float f4, float f5);

        void surface(Surface surface);

        void touch(View view, MotionEvent motionEvent);
    }

    void clock(RectF rectF, float f) {
        this.clock = rectF;
        this.clockText = f;
    }

    FramePicker(Context context, int i, int i2, float f, float f2, float f3, Callback callback) {
        this.corner = f3;
        this.sourceW = i;
        this.sourceH = i2;
        this.camera = f2;
        this.context = context;
        this.ratio = f;
        this.callback = callback;
        Point point = new Point();
        ((DisplayManager) context.getSystemService(DisplayManager.class)).getDisplay(0).getRealSize(point);
        this.screenW = point.x;
        this.screenH = point.y;
        this.density = context.getResources().getDisplayMetrics().density;
        this.handle = Math.round(this.density * 44.0f);
    }

    void show(float f, final float f2, float f3, float f4, float f5) {
        if (this.window != null) {
            return;
        }
        this.cutY = f4;
        this.cutH = f5;
        place(f, f2, f3);
        FrameLayout frameLayout = new FrameLayout(this.context);
        SurfaceView surfaceView = new SurfaceView(this.context);
        surfaceView.getHolder().setFixedSize(this.sourceW, this.sourceH);
        surfaceView.getHolder().addCallback(new SurfaceHolder.Callback() { // from class: com.veil.rear.FramePicker.1
            @Override // android.view.SurfaceHolder.Callback
            public void surfaceCreated(SurfaceHolder surfaceHolder) {
                if (FramePicker.this.window != null) {
                    FramePicker.this.callback.surface(surfaceHolder.getSurface());
                }
            }

            @Override // android.view.SurfaceHolder.Callback
            public void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
            }

            @Override // android.view.SurfaceHolder.Callback
            public void surfaceDestroyed(SurfaceHolder surfaceHolder) {
                FramePicker.this.cancel();
            }
        });
        frameLayout.addView(surfaceView, new FrameLayout.LayoutParams(-1, -1));
        this.box = new BoxView(this.context);
        frameLayout.addView(this.box, new FrameLayout.LayoutParams(-1, -1));
        this.bar = new LinearLayout(this.context);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-266855648);
        gradientDrawable.setCornerRadius(this.density * 14.0f);
        this.bar.setBackground(gradientDrawable);
        button("取消", new Runnable() { // from class: com.veil.rear.FramePicker$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                FramePicker.this.cancel();
            }
        });
        final TextView[] textViewArr = new TextView[1];
        textViewArr[0] = button("操作应用", new Runnable() { // from class: com.veil.rear.FramePicker$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                FramePicker.this.m68lambda$show$0$comveilrearFramePicker(textViewArr);
            }
        });
        final TextView[] textViewArr2 = new TextView[1];
        textViewArr2[0] = button(f5 > 0.0f ? "不裁空白" : "裁空白", new Runnable() { // from class: com.veil.rear.FramePicker$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                FramePicker.this.m69lambda$show$1$comveilrearFramePicker(f2, textViewArr2);
            }
        });
        button("－", new Runnable() { // from class: com.veil.rear.FramePicker$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                FramePicker.this.m70lambda$show$2$comveilrearFramePicker();
            }
        });
        button("＋", new Runnable() { // from class: com.veil.rear.FramePicker$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                FramePicker.this.m71lambda$show$3$comveilrearFramePicker();
            }
        });
        button("完成", new Runnable() { // from class: com.veil.rear.FramePicker$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                FramePicker.this.finish();
            }
        });
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 81);
        layoutParams.bottomMargin = Math.round(this.density * 48.0f);
        frameLayout.addView(this.bar, layoutParams);
        this.window = new Dialog(this.context, R.style.Theme.Black.NoTitleBar.Fullscreen);
        this.window.setContentView(frameLayout);
        this.window.setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: com.veil.rear.FramePicker$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnCancelListener
            public final void onCancel(DialogInterface dialogInterface) {
                FramePicker.this.m72lambda$show$4$comveilrearFramePicker(dialogInterface);
            }
        });
        Window window = this.window.getWindow();
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.layoutInDisplayCutoutMode = 3;
        window.setAttributes(attributes);
        window.setDecorFitsSystemWindows(false);
        window.setLayout(-1, -1);
        window.addFlags(128);
        this.window.show();
        WindowInsetsController insetsController = window.getInsetsController();
        if (insetsController != null) {
            insetsController.setSystemBarsBehavior(2);
            insetsController.hide(WindowInsets.Type.systemBars());
        }
    }

    /* renamed from: lambda$show$0$com-veil-rear-FramePicker, reason: not valid java name */
    /* synthetic */ void m68lambda$show$0$comveilrearFramePicker(TextView[] textViewArr) {
        this.locked = !this.locked;
        textViewArr[0].setText(this.locked ? "调整框" : "操作应用");
        this.box.invalidate();
    }

    /* renamed from: lambda$show$1$com-veil-rear-FramePicker, reason: not valid java name */
    /* synthetic */ void m69lambda$show$1$comveilrearFramePicker(float f, TextView[] textViewArr) {
        if (this.cutH > 0.0f) {
            this.cutH = 0.0f;
        } else {
            this.cutH = this.density * 40.0f;
            this.cutY = Math.max(0.0f, f + ((this.w * this.ratio) / 2.0f));
        }
        textViewArr[0].setText(this.cutH > 0.0f ? "不裁空白" : "裁空白");
        this.box.invalidate();
    }

    /* renamed from: lambda$show$2$com-veil-rear-FramePicker, reason: not valid java name */
    /* synthetic */ void m70lambda$show$2$comveilrearFramePicker() {
        zoom(0.97087383f);
    }

    /* renamed from: lambda$show$3$com-veil-rear-FramePicker, reason: not valid java name */
    /* synthetic */ void m71lambda$show$3$comveilrearFramePicker() {
        zoom(1.03f);
    }

    /* renamed from: lambda$show$4$com-veil-rear-FramePicker, reason: not valid java name */
    /* synthetic */ void m72lambda$show$4$comveilrearFramePicker(DialogInterface dialogInterface) {
        cancel();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cancel() {
        if (this.window == null) {
            return;
        }
        hide();
        this.callback.cancelled();
    }

    void finish() {
        if (this.box == null) {
            return;
        }
        hide();
        boolean cuts = cuts();
        this.callback.done(this.x, this.y, this.w, cuts ? this.cutY : 0.0f, cuts ? this.cutH : 0.0f);
    }

    private boolean cuts() {
        return this.cutH > 0.0f && this.cutY > this.y && this.cutY < this.y + (this.w * this.ratio);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float tall() {
        return (this.w * this.ratio) + (cuts() ? this.cutH : 0.0f);
    }

    void cut(float f, float f2) {
        if (this.box == null) {
            return;
        }
        this.cutY = f;
        this.cutH = f2;
        this.box.invalidate();
    }

    void set(float f, float f2, float f3) {
        if (this.box == null) {
            return;
        }
        place(f, f2, f3);
        this.box.invalidate();
    }

    private void zoom(float f) {
        float size = size(this.w * f);
        float f2 = (size - this.w) / 2.0f;
        set(this.x - f2, this.y - (f2 * this.ratio), size);
    }

    void hide() {
        Dialog dialog = this.window;
        this.window = null;
        this.box = null;
        if (dialog != null) {
            dialog.dismiss();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float size(float f) {
        return Math.max(this.screenW * 0.3f, Math.min(this.screenW * 2.5f, f));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void place(float f, float f2, float f3) {
        this.w = size(f3);
        float f4 = this.w * this.ratio;
        float f5 = this.density * 72.0f;
        this.x = Math.max(f5 - this.w, Math.min(this.screenW - this.w, f));
        this.y = Math.max(f5 - f4, Math.min(this.screenH - (f5 * 2.0f), f2));
    }

    private TextView button(String str, final Runnable runnable) {
        TextView textView = new TextView(this.context);
        textView.setText(str);
        textView.setTextColor(-1);
        textView.setTextSize(16.0f);
        textView.setSingleLine(true);
        textView.setPadding(Math.round(this.density * 10.0f), Math.round(this.density * 14.0f), Math.round(this.density * 10.0f), Math.round(this.density * 14.0f));
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.veil.rear.FramePicker$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        this.bar.addView(textView);
        return textView;
    }

    private final class BoxView extends View {
        private int band;
        private float downX;
        private float downY;
        private final Paint paint;
        private boolean resizing;
        private float spread;
        private float startCutH;
        private float startCutY;
        private float startW;
        private float startX;
        private float startY;

        BoxView(Context context) {
            super(context);
            this.paint = new Paint(1);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f = FramePicker.this.density * 2.5f;
            float f2 = FramePicker.this.w * FramePicker.this.camera;
            float f3 = f2 + FramePicker.this.w;
            float tall = FramePicker.this.tall();
            canvas.translate(FramePicker.this.x - f2, FramePicker.this.y);
            this.paint.setStyle(Paint.Style.FILL);
            this.paint.setColor(-1946157056);
            float f4 = FramePicker.this.w * FramePicker.this.corner;
            Path path = new Path();
            Path path2 = new Path();
            path.addRoundRect(0.0f, 0.0f, f3, tall, f4, f4, Path.Direction.CW);
            path2.addRect(0.0f, 0.0f, f3, tall, Path.Direction.CW);
            path2.op(path, Path.Op.DIFFERENCE);
            canvas.drawPath(path2, this.paint);
            canvas.save();
            canvas.clipPath(path);
            canvas.drawRect(0.0f, 0.0f, f2, tall, this.paint);
            canvas.restore();
            this.paint.setColor(-855638017);
            this.paint.setTextSize(FramePicker.this.density * 14.0f);
            this.paint.setTextAlign(Paint.Align.RIGHT);
            canvas.drawText("镜头区", f2 - (FramePicker.this.density * 10.0f), FramePicker.this.density * 26.0f, this.paint);
            if (FramePicker.this.clock != null) {
                RectF rectF = new RectF(FramePicker.this.clock.left * f3, FramePicker.this.clock.top * f3, FramePicker.this.clock.right * f3, FramePicker.this.clock.bottom * f3);
                this.paint.setColor(2013265920);
                canvas.drawRoundRect(rectF, rectF.height() / 2.0f, rectF.height() / 2.0f, this.paint);
                this.paint.setColor(-1);
                this.paint.setTextSize(FramePicker.this.clockText * f3);
                this.paint.setTextAlign(Paint.Align.CENTER);
                this.paint.setTypeface(Typeface.DEFAULT_BOLD);
                canvas.drawText(new SimpleDateFormat("HH:mm", Locale.ROOT).format(new Date()), rectF.centerX(), rectF.centerY() - ((this.paint.ascent() + this.paint.descent()) / 2.0f), this.paint);
                this.paint.setTypeface(null);
                this.paint.setTextSize(FramePicker.this.density * 14.0f);
            }
            this.paint.setColor(FramePicker.this.locked ? -1711276033 : -1);
            this.paint.setStyle(Paint.Style.STROKE);
            this.paint.setStrokeWidth(f);
            float f5 = f / 2.0f;
            canvas.drawRoundRect(f5, f5, f3 - f5, tall - f5, f4, f4, this.paint);
            canvas.drawLine(f2, 0.0f, f2, tall, this.paint);
            if (FramePicker.this.cutH > 0.0f) {
                float f6 = FramePicker.this.cutY - FramePicker.this.y;
                this.paint.setStyle(Paint.Style.FILL);
                this.paint.setColor(-1714010819);
                canvas.drawRect(f2, f6, f3, f6 + FramePicker.this.cutH, this.paint);
                this.paint.setColor(-1);
                canvas.drawRect(f2, f6 - f5, f3, f6 + f5, this.paint);
                canvas.drawRect(f2, (FramePicker.this.cutH + f6) - f5, f3, FramePicker.this.cutH + f6 + f5, this.paint);
                this.paint.setTextAlign(Paint.Align.CENTER);
                if (FramePicker.this.cutH > FramePicker.this.density * 18.0f) {
                    canvas.drawText("这段不显示，拖上下边调整", (f2 + f3) / 2.0f, f6 + (FramePicker.this.cutH / 2.0f) + (FramePicker.this.density * 5.0f), this.paint);
                }
                this.paint.setStyle(Paint.Style.STROKE);
            }
            if (FramePicker.this.locked) {
                return;
            }
            this.paint.setStrokeWidth(2.4f * f);
            float f7 = (f * 3.5f) + (f4 * 0.29f);
            float f8 = FramePicker.this.handle * 0.6f;
            float f9 = f3 - f7;
            float f10 = tall - f7;
            canvas.drawLine(f9 - f8, f10, f9, f10, this.paint);
            canvas.drawLine(f9, f10 - f8, f9, f10, this.paint);
        }

        private void hold(MotionEvent motionEvent, int i) {
            int i2 = i == 0 ? 1 : 0;
            this.downX = motionEvent.getX(i2);
            this.downY = motionEvent.getY(i2);
            this.startX = FramePicker.this.x;
            this.startY = FramePicker.this.y;
            this.startW = FramePicker.this.w;
            this.spread = 0.0f;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code restructure failed: missing block: B:60:0x0250, code lost:
        
            return true;
         */
        @Override // android.view.View
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public boolean onTouchEvent(android.view.MotionEvent r10) {
            /*
                Method dump skipped, instructions count: 612
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.FramePicker.BoxView.onTouchEvent(android.view.MotionEvent):boolean");
        }

        private float spread(MotionEvent motionEvent) {
            return (float) Math.max(FramePicker.this.handle, Math.hypot(motionEvent.getX(0) - motionEvent.getX(1), motionEvent.getY(0) - motionEvent.getY(1)));
        }
    }
}
