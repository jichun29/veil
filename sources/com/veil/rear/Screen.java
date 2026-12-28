package com.veil.rear;

import android.app.Activity;
import android.content.Context;
import android.content.res.Configuration;
import android.hardware.display.DisplayManager;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.WindowInsets;

/* loaded from: classes.dex */
public class Screen extends Activity {
    private boolean wasOnRear;

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(context);
        Context applicationContext = context.getApplicationContext();
        Display display = ((DisplayManager) applicationContext.getSystemService(DisplayManager.class)).getDisplay(1);
        if (display == null) {
            return;
        }
        DisplayMetrics displayMetrics = new DisplayMetrics();
        display.getRealMetrics(displayMetrics);
        int dpi = Panel.rearFit(applicationContext).dpi();
        if (displayMetrics.densityDpi == dpi) {
            return;
        }
        Configuration configuration = new Configuration();
        configuration.densityDpi = dpi;
        applyOverrideConfiguration(configuration);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().addFlags(128);
        getWindow().setDecorFitsSystemWindows(false);
        getWindow().getAttributes().layoutInDisplayCutoutMode = 3;
        if (Panel.active == null) {
            finish();
        } else {
            getWindow().getDecorView().post(new Runnable() { // from class: com.veil.rear.Screen$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    Screen.this.m271lambda$onCreate$0$comveilrearScreen();
                }
            });
        }
    }

    /* renamed from: lambda$onCreate$0$com-veil-rear-Screen, reason: not valid java name */
    /* synthetic */ void m271lambda$onCreate$0$comveilrearScreen() {
        waitForRear(100);
    }

    private void waitForRear(final int i) {
        if (isFinishing() || isDestroyed() || Panel.active == null) {
            return;
        }
        if (!Panel.active.running && !Panel.active.staging) {
            finishAndRemoveTask();
            return;
        }
        if (getDisplay().getDisplayId() != 1) {
            if (i <= 0) {
                finish();
                return;
            } else {
                getWindow().getDecorView().postDelayed(new Runnable() { // from class: com.veil.rear.Screen$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        Screen.this.m272lambda$waitForRear$1$comveilrearScreen(i);
                    }
                }, 100L);
                return;
            }
        }
        this.wasOnRear = true;
        setShowWhenLocked(true);
        Log.i("VeilScreen", "on the rear display");
        Panel.active.attach(this);
        getWindow().getInsetsController().hide(WindowInsets.Type.systemBars());
    }

    /* renamed from: lambda$waitForRear$1$com-veil-rear-Screen, reason: not valid java name */
    /* synthetic */ void m272lambda$waitForRear$1$comveilrearScreen(int i) {
        waitForRear(i - 1);
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        Panel panel = Panel.active;
        if (this.wasOnRear && getDisplay().getDisplayId() == 0) {
            if (panel == null || !panel.staging) {
                Log.w("VeilScreen", "sent back to the main display, closing");
                setShowWhenLocked(false);
                finishAndRemoveTask();
            }
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (Panel.active != null) {
            Panel.active.castBack();
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (!z || !this.wasOnRear) {
            return;
        }
        getWindow().getInsetsController().hide(WindowInsets.Type.systemBars());
    }
}
