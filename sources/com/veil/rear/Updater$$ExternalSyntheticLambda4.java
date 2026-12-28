package com.veil.rear;

import android.app.Activity;

/* compiled from: D8$$SyntheticClass */
/* loaded from: classes.dex */
public final /* synthetic */ class Updater$$ExternalSyntheticLambda4 implements Runnable {
    public final /* synthetic */ int f$0;
    public final /* synthetic */ Activity f$1;
    public final /* synthetic */ Runnable f$2;
    public final /* synthetic */ Ui f$3;
    public final /* synthetic */ String f$4;

    public /* synthetic */ Updater$$ExternalSyntheticLambda4(int i, Activity activity, Runnable runnable, Ui ui, String str) {
        this.f$0 = i;
        this.f$1 = activity;
        this.f$2 = runnable;
        this.f$3 = ui;
        this.f$4 = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Updater.lambda$check$2(this.f$0, this.f$1, this.f$2, this.f$3, this.f$4);
    }
}
