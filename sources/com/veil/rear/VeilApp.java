package com.veil.rear;

import android.app.Application;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.os.Process;

/* loaded from: classes.dex */
public final class VeilApp extends Application {
    @Override // android.app.Application
    public void onCreate() {
        String str;
        super.onCreate();
        Log.open(this);
        try {
            PackageInfo packageInfo = getPackageManager().getPackageInfo(getPackageName(), 0);
            str = packageInfo.versionName + " (" + packageInfo.versionCode + ")";
        } catch (Exception e) {
            str = "";
        }
        Log.i("VeilApp", "======== process " + Process.myPid() + " " + getPackageName() + " " + str + " " + Build.MODEL + " " + Build.DISPLAY);
    }
}
