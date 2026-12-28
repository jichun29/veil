package com.veil.rear;

import android.app.Activity;
import android.app.Dialog;
import android.content.ContentValues;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.os.Environment;
import android.provider.MediaStore;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.io.InputStream;
import java.io.OutputStream;

public class VeilSupport {
    public static String groupSubtitle(android.content.Context c) {
        String g = VeilConfig.qqGroup(c);
        if (g.length() == 0) return "QQ 交流群：群号即将公布，点击查看详情";
        return "QQ 交流群：" + g + "（点击查看二维码与反馈方式）";
    }

    public static void showGroupDialog(final Activity activity) {
        final String g = VeilConfig.qqGroup(activity);
        LinearLayout root = new LinearLayout(activity);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(VeilUI.dp(activity, 20), VeilUI.dp(activity, 18), VeilUI.dp(activity, 20), VeilUI.dp(activity, 16));
        root.setBackground(VeilUI.bg(activity, 0xFF1C1D22, 22f, 0x33FFFFFF));

        TextView title = new TextView(activity);
        title.setText("Veil 光幕 QQ 交流群");
        title.setTextSize(17f);
        title.setTextColor(Color.WHITE);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        root.addView(title);

        final Dialog dlg = new Dialog(activity);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dlg.setContentView(root);
        if (dlg.getWindow() != null) {
            dlg.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            dlg.getWindow().setDimAmount(0.6f);
        }

        if (g.length() == 0) {
            TextView msg = new TextView(activity);
            msg.setText("群号暂未同步到本机。点「刷新群号」联网获取，或稍后重进 APP 自动同步。");
            msg.setTextSize(14f);
            msg.setTextColor(0xCFFFFFFF);
            LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            mlp.topMargin = VeilUI.dp(activity, 12);
            root.addView(msg, mlp);
            addRow(activity, root, "刷新群号", true, dlg, new Runnable() {
                @Override public void run() {
                    VeilUI.toast(activity, "正在联网同步群号…");
                    VeilUpdate.checkManual(activity);
                }
            }, "关闭", false, null);
        } else {
            ImageView qr = new ImageView(activity);
            try {
                InputStream is = activity.getAssets().open("qq_group_qr.jpg");
                Bitmap bmp = BitmapFactory.decodeStream(is);
                is.close();
                if (bmp != null) qr.setImageBitmap(bmp);
            } catch (Exception ignored) {}
            LinearLayout frame = new LinearLayout(activity);
            frame.setBackground(VeilUI.bg(activity, 0xFFEEEEF0, 14f, 0x22000000));
            frame.setPadding(VeilUI.dp(activity, 6), VeilUI.dp(activity, 6), VeilUI.dp(activity, 6), VeilUI.dp(activity, 6));
            qr.setScaleType(ImageView.ScaleType.FIT_CENTER);
            frame.addView(qr, new LinearLayout.LayoutParams(VeilUI.dp(activity, 160), VeilUI.dp(activity, 278)));
            LinearLayout.LayoutParams qlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            qlp.topMargin = VeilUI.dp(activity, 12);
            qlp.gravity = Gravity.CENTER_HORIZONTAL;
            root.addView(frame, qlp);

            TextView info = new TextView(activity);
            info.setText("QQ 群号：" + g + "（可截图保存上方二维码）\n进群后把「我的 → 上报日志」生成的日志文件\n发给管理员，方便快速定位问题。");
            info.setTextSize(13f);
            info.setLineSpacing(VeilUI.dp(activity, 3), 1f);
            info.setTextColor(0xCFFFFFFF);
            LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ilp.topMargin = VeilUI.dp(activity, 10);
            root.addView(info, ilp);

            addRow(activity, root, "复制群号", true, dlg, new Runnable() {
                @Override public void run() { VeilUI.copy(activity, g, "群号已复制：" + g); }
            }, "保存群二维码", false, new Runnable() {
                @Override public void run() { savePoster(activity); }
            });
            addRow(activity, root, "打开 QQ", false, dlg, new Runnable() {
                @Override public void run() { openQQ(activity); }
            }, "关闭", false, null);
        }

        try {
            dlg.show();
            if (dlg.getWindow() != null) {
                int w = Math.min(VeilUI.dp(activity, 380), (int) (activity.getResources().getDisplayMetrics().widthPixels * 0.88f));
                dlg.getWindow().setLayout(w, ViewGroup.LayoutParams.WRAP_CONTENT);
            }
        } catch (Exception ignored) {}
    }

    private static void addRow(Activity a, LinearLayout root, String l1, boolean primary1, final Dialog dlg, final Runnable r1,
                               String l2, boolean primary2, final Runnable r2) {
        LinearLayout row = new LinearLayout(a);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = VeilUI.dp(a, 10);
        root.addView(row, rlp);

        row.addView(makeBtn(a, l1, primary1, dlg, r1), lpBtn(a, 0));
        row.addView(makeBtn(a, l2, primary2, dlg, r2), lpBtn(a, VeilUI.dp(a, 10)));
    }

    private static LinearLayout.LayoutParams lpBtn(Activity a, int leftMargin) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, VeilUI.dp(a, 44), 1f);
        lp.leftMargin = leftMargin;
        return lp;
    }

    private static TextView makeBtn(Activity a, String label, boolean primary, final Dialog dlg, final Runnable action) {
        TextView b = new TextView(a);
        b.setText(label);
        b.setTextSize(13.5f);
        b.setGravity(Gravity.CENTER);
        b.setTypeface(primary ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
        if (primary) {
            b.setTextColor(0xFF16181D);
            b.setBackground(VeilUI.bg(a, 0xFFFFFFFF, 12f, 0));
        } else {
            b.setTextColor(0xE6FFFFFF);
            b.setBackground(VeilUI.bg(a, 0x14FFFFFF, 12f, 0x2EFFFFFF));
        }
        b.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                try { if (dlg != null) dlg.dismiss(); } catch (Exception ignored) {}
                if (action != null) action.run();
            }
        });
        return b;
    }

    private static void savePoster(Activity activity) {
        try {
            ContentValues v = new ContentValues();
            v.put(MediaStore.Images.Media.DISPLAY_NAME, "Veil-QQ群二维码.jpg");
            v.put(MediaStore.Images.Media.MIME_TYPE, "image/jpeg");
            v.put(MediaStore.Images.Media.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/Veil");
            Uri uri = activity.getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, v);
            if (uri == null) throw new Exception("insert failed");
            OutputStream os = activity.getContentResolver().openOutputStream(uri);
            InputStream in = activity.getAssets().open("qq_group_qr.jpg");
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) != -1) os.write(buf, 0, n);
            in.close();
            os.close();
            VeilUI.toast(activity, "群二维码已保存到相册（Pictures/Veil），可在 QQ 扫一扫-相册识别");
        } catch (Exception e) {
            VeilUI.toast(activity, "保存失败，可直接截图上方二维码");
        }
    }

    private static void openQQ(Activity activity) {
        try {
            PackageManager pm = activity.getPackageManager();
            Intent it = pm.getLaunchIntentForPackage("com.tencent.mobileqq");
            if (it != null) {
                activity.startActivity(it);
                return;
            }
        } catch (Exception ignored) {}
        VeilUI.toast(activity, "未检测到 QQ 应用，请先安装手机 QQ");
    }
}
