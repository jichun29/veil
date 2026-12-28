package com.veil.rear;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;

public class BrandInstall {
    public static class Click implements Runnable {
        private final Activity activity;
        private final String name;
        private final String pkg;

        public Click(Panel panel, PresetStore.Preset preset) {
            this.activity = panel;
            this.name = preset != null && preset.name != null ? preset.name : "该品牌";
            this.pkg = preset != null && preset.pkg != null ? preset.pkg : "";
        }

        @Override public void run() {
            BrandInstall.prompt(activity, name, pkg);
        }
    }

    static void prompt(final Activity activity, final String name, final String pkg) {
        if (activity == null) return;
        String msg = "当前显示「未安装车企APP」，表示手机还没有安装这款官方车控 App。\n\n"
                + "Veil 已经内置「" + name + "」的适配预设（不需要另外下载插件），但投屏画面与车辆数据需要来自官方 App 本体。"
                + "安装官方 App 后，登录账号并绑定车辆，再回来「切换应用」就能一键切换。";
        VeilUI.dialog(activity, "安装「" + name + "」", msg,
                "去应用商店下载", new Runnable() {
                    @Override public void run() { openMarket(activity, name, pkg); }
                },
                null, null, "取消", null);
    }

    private static void openMarket(Activity activity, String name, String pkg) {
        Intent market = new Intent(Intent.ACTION_VIEW, Uri.parse("market://details?id=" + pkg));
        PackageManager pm = activity.getPackageManager();
        boolean ok = false;
        try {
            if (market.resolveActivity(pm) != null) {
                activity.startActivity(market);
                ok = true;
            }
        } catch (Exception ignored) {}
        if (!ok) {
            try {
                activity.startActivity(market);
                ok = true;
            } catch (ActivityNotFoundException ignored) {} catch (Exception ignored) {}
        }
        if (!ok) {
            VeilUI.openUrl(activity, "https://sj.qq.com/appdetail/" + pkg);
        }
    }
}
