package com.veil.rear;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.os.SystemClock;
import android.util.Base64;
import android.view.MotionEvent;
import android.view.View;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.function.Consumer;

/* loaded from: classes.dex */
final class PinPad extends View {
    private static final float COLUMN = 180.0f;
    private static final String FAILS = "pinFails";
    private static final String HASH = "pinHash";
    private static final long IDLE_MS = 10000;
    static final String KEEP = "pinKeep";
    static final int KEEP_DEFAULT = 5;
    private static final String[] KEYS = {"1", "2", "3", "4", "5", "6", "7", "8", "9", "✕", "0", "⌫"};
    private static final int LENGTH = 4;
    private static final long LONG_WAIT_MS = 300000;
    private static final float ROW = 119.0f;
    private static final String SALT = "pinSalt";
    private static final float TOP = 82.0f;
    private static final int TRIES = 5;
    private static final String UNTIL = "pinUntil";
    private static final long WAIT_MS = 30000;
    private static long goodUntil;
    private final float camera;
    private final Runnable expire;
    private String note;
    private final Paint paint;
    private final SharedPreferences prefs;
    private int pressed;
    private final Consumer<Boolean> shown;
    private Runnable then;
    private String typed;
    private boolean wrong;

    static boolean on(SharedPreferences sharedPreferences) {
        return sharedPreferences.contains(HASH);
    }

    static boolean needed(SharedPreferences sharedPreferences) {
        return on(sharedPreferences) && SystemClock.elapsedRealtime() >= goodUntil;
    }

    static void forget() {
        goodUntil = 0L;
    }

    static void set(SharedPreferences sharedPreferences, String str) {
        forget();
        SharedPreferences.Editor remove = sharedPreferences.edit().remove(FAILS).remove(UNTIL);
        if (str == null) {
            remove.remove(HASH).remove(SALT);
        } else {
            byte[] bArr = new byte[16];
            new SecureRandom().nextBytes(bArr);
            String encodeToString = Base64.encodeToString(bArr, 2);
            remove.putString(SALT, encodeToString).putString(HASH, hash(encodeToString, str));
        }
        remove.apply();
    }

    private static String hash(String str, String str2) {
        try {
            return Base64.encodeToString(MessageDigest.getInstance("SHA-256").digest((str + ":" + str2).getBytes(StandardCharsets.UTF_8)), 2);
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException(e);
        }
    }

    PinPad(Context context, SharedPreferences sharedPreferences, float f, Consumer<Boolean> consumer) {
        super(context);
        this.paint = new Paint(1);
        this.expire = new Runnable() { // from class: com.veil.rear.PinPad$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                PinPad.this.dismiss();
            }
        };
        this.typed = "";
        this.note = "";
        this.pressed = -1;
        this.prefs = sharedPreferences;
        this.camera = f;
        this.shown = consumer;
        this.paint.setTextAlign(Paint.Align.CENTER);
        setVisibility(8);
    }

    void ask(Runnable runnable) {
        this.then = runnable;
        this.note = "";
        this.typed = "";
        this.wrong = false;
        this.pressed = -1;
        setVisibility(0);
        bringToFront();
        this.shown.accept(true);
        stay();
        invalidate();
    }

    boolean asking() {
        return getVisibility() == 0;
    }

    void dismiss() {
        removeCallbacks(this.expire);
        this.then = null;
        this.typed = "";
        if (asking()) {
            this.shown.accept(false);
        }
        setVisibility(8);
    }

    private void stay() {
        removeCallbacks(this.expire);
        postDelayed(this.expire, IDLE_MS);
    }

    private long waitLeft() {
        return Math.min(LONG_WAIT_MS, this.prefs.getLong(UNTIL, 0L) - System.currentTimeMillis());
    }

    private float unit() {
        return getHeight() / 572.0f;
    }

    private float middle() {
        return (getWidth() * (this.camera + 1.0f)) / 2.0f;
    }

    private int keyAt(float f, float f2) {
        float unit = unit();
        int floor = (int) Math.floor(((f - middle()) / (COLUMN * unit)) + 1.5f);
        int floor2 = (int) Math.floor((f2 - (TOP * unit)) / (unit * ROW));
        if (floor < 0 || floor > 2 || floor2 < 0 || floor2 > 3) {
            return -1;
        }
        return (floor2 * 3) + floor;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float f;
        float unit = unit();
        float middle = middle();
        canvas.drawColor(-184549376);
        this.paint.setStyle(Paint.Style.FILL);
        this.paint.setTypeface(Typeface.DEFAULT);
        int i = 0;
        if (this.note.isEmpty()) {
            int i2 = 0;
            while (i2 < LENGTH) {
                this.paint.setStyle((this.wrong || i2 < this.typed.length()) ? Paint.Style.FILL : Paint.Style.STROKE);
                this.paint.setStrokeWidth(3.0f * unit);
                this.paint.setColor(this.wrong ? -38050 : -1);
                canvas.drawCircle(((i2 - 1.5f) * 44.0f * unit) + middle, 46.0f * unit, 11.0f * unit, this.paint);
                i2++;
            }
        } else {
            this.paint.setTextSize(32.0f * unit);
            this.paint.setColor(-38050);
            canvas.drawText(this.note, middle, 57.0f * unit, this.paint);
        }
        this.paint.setStyle(Paint.Style.FILL);
        this.paint.setTypeface(Typeface.create(Typeface.DEFAULT, 1));
        int i3 = 0;
        while (i3 < KEYS.length) {
            float f2 = middle + (((i3 % 3) - 1) * COLUMN * unit);
            float f3 = (((i3 / 3) * ROW) + 141.5f) * unit;
            boolean isDigit = Character.isDigit(KEYS[i3].charAt(i));
            if (isDigit || i3 == this.pressed) {
                this.paint.setColor(i3 == this.pressed ? -10855842 : -14013907);
                float f4 = 83.0f * unit;
                float f5 = unit * 53.0f;
                f = f2;
                canvas.drawRoundRect(f2 - f4, f3 - f5, f2 + f4, f3 + f5, f5, f5, this.paint);
            } else {
                f = f2;
            }
            this.paint.setColor(-1);
            this.paint.setTextSize((isDigit ? 66 : 46) * unit);
            canvas.drawText(KEYS[i3], f, f3 - ((this.paint.ascent() + this.paint.descent()) / 2.0f), this.paint);
            i3++;
            i = 0;
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!asking()) {
            return false;
        }
        stay();
        switch (motionEvent.getActionMasked()) {
            case 0:
                this.pressed = keyAt(motionEvent.getX(), motionEvent.getY());
                break;
            case 1:
                int i = this.pressed;
                this.pressed = -1;
                if (i >= 0 && i == keyAt(motionEvent.getX(), motionEvent.getY())) {
                    press(KEYS[i]);
                    break;
                }
                break;
            case 3:
                this.pressed = -1;
                break;
        }
        invalidate();
        return true;
    }

    private void press(String str) {
        performHapticFeedback(3);
        if (str.equals("✕")) {
            dismiss();
            return;
        }
        long waitLeft = waitLeft();
        if (waitLeft > 0) {
            this.typed = "";
            this.note = "请 " + ((waitLeft + 999) / 1000) + " 秒后再试";
            return;
        }
        this.note = "";
        this.wrong = false;
        if (str.equals("⌫")) {
            if (!this.typed.isEmpty()) {
                this.typed = this.typed.substring(0, this.typed.length() - 1);
                return;
            }
            return;
        }
        this.typed += str;
        if (this.typed.length() < LENGTH) {
            return;
        }
        String str2 = this.typed;
        this.typed = "";
        if (!hash(this.prefs.getString(SALT, ""), str2).equals(this.prefs.getString(HASH, ""))) {
            int i = this.prefs.getInt(FAILS, 0) + 1;
            SharedPreferences.Editor putInt = this.prefs.edit().putInt(FAILS, i);
            if (i % 5 == 0) {
                long j = i == 5 ? 30000L : LONG_WAIT_MS;
                putInt.putLong(UNTIL, System.currentTimeMillis() + j);
                this.note = "请 " + (j / 1000) + " 秒后再试";
            } else {
                this.wrong = true;
            }
            putInt.apply();
            performHapticFeedback(17);
            return;
        }
        this.prefs.edit().remove(FAILS).remove(UNTIL).apply();
        goodUntil = SystemClock.elapsedRealtime() + (this.prefs.getInt(KEEP, 5) * 60000);
        Runnable runnable = this.then;
        dismiss();
        if (runnable != null) {
            runnable.run();
        }
    }
}
