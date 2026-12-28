package com.veil.rear;

import android.app.Activity;
import android.app.Dialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

final class VeilUI {
    private VeilUI() {}

    static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    static GradientDrawable bg(Context c, int color, float radiusDp, int strokeColor) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(dp(c, radiusDp));
        if (strokeColor != 0) d.setStroke(Math.max(1, dp(c, 1)), strokeColor);
        return d;
    }

    static void toast(final Context c, final String msg) {
        if (c == null) return;
        final Activity a = c instanceof Activity ? (Activity) c : null;
        Runnable r = new Runnable() {
            @Override public void run() {
                try { Toast.makeText(c, msg, Toast.LENGTH_LONG).show(); } catch (Exception ignored) {}
            }
        };
        if (a != null) a.runOnUiThread(r); else r.run();
    }

    static void copy(Context c, String text, String tip) {
        try {
            ClipboardManager cm = (ClipboardManager) c.getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) cm.setPrimaryClip(ClipData.newPlainText("Veil", text));
            toast(c, tip);
        } catch (Exception e) {
            toast(c, "复制失败，请长按文字手动复制");
        }
    }

    static void openUrl(Context c, String url) {
        try {
            Intent it = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
            it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(it);
        } catch (Exception e) {
            toast(c, "没有可打开链接的应用，链接已复制");
            copy(c, url, "链接已复制：" + url);
        }
    }

    private static TextView makeBtn(final Activity a, String label, boolean primary, final Runnable action, final Dialog dlg) {
        TextView b = new TextView(a);
        b.setText(label);
        b.setTextSize(14.5f);
        b.setGravity(Gravity.CENTER);
        b.setTypeface(primary ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
        if (primary) {
            b.setTextColor(0xFF16181D);
            b.setBackground(bg(a, 0xFFFFFFFF, 12f, 0));
        } else {
            b.setTextColor(0xE6FFFFFF);
            b.setBackground(bg(a, 0x14FFFFFF, 12f, 0x2EFFFFFF));
        }
        b.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                try { if (dlg != null) dlg.dismiss(); } catch (Exception ignored) {}
                if (action != null) {
                    try { action.run(); } catch (Exception e) { toast(a, "操作失败，请重试"); }
                }
            }
        });
        return b;
    }

    static Dialog dialog(Activity a, String title, String message,
                         String primaryText, final Runnable onPrimary,
                         String extraText, final Runnable onExtra,
                         String cancelText, final Runnable onCancel) {
        if (a == null || a.isFinishing()) return null;
        if (android.os.Build.VERSION.SDK_INT >= 17 && a.isDestroyed()) return null;

        LinearLayout root = new LinearLayout(a);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(a, 20), dp(a, 20), dp(a, 20), dp(a, 16));
        root.setBackground(bg(a, 0xFF1C1D22, 22f, 0x33FFFFFF));

        TextView tvTitle = new TextView(a);
        tvTitle.setText(title);
        tvTitle.setTextSize(18f);
        tvTitle.setTextColor(Color.WHITE);
        tvTitle.setTypeface(Typeface.DEFAULT_BOLD);
        root.addView(tvTitle);

        TextView tvMsg = new TextView(a);
        tvMsg.setText(message);
        tvMsg.setTextSize(14f);
        tvMsg.setLineSpacing(dp(a, 3), 1f);
        tvMsg.setTextColor(0xCFFFFFFF);
        tvMsg.setTextIsSelectable(true);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        mlp.topMargin = dp(a, 12);
        root.addView(tvMsg, mlp);

        final Dialog dlg = new Dialog(a);
        dlg.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dlg.setContentView(root);
        if (dlg.getWindow() != null) {
            dlg.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            dlg.getWindow().setDimAmount(0.55f);
        }

        LinearLayout actions = new LinearLayout(a);
        LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        alp.topMargin = dp(a, 20);
        root.addView(actions, alp);

        if (extraText != null && extraText.length() > 0) {
            actions.setOrientation(LinearLayout.VERTICAL);
            TextView b1 = makeBtn(a, primaryText, true, onPrimary, dlg);
            actions.addView(b1, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 44)));
            TextView b2 = makeBtn(a, extraText, false, onExtra, dlg);
            LinearLayout.LayoutParams l2 = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 44));
            l2.topMargin = dp(a, 10);
            actions.addView(b2, l2);
            if (cancelText != null) {
                TextView b3 = makeBtn(a, cancelText, false, onCancel, dlg);
                LinearLayout.LayoutParams l3 = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 42));
                l3.topMargin = dp(a, 8);
                actions.addView(b3, l3);
            }
        } else {
            actions.setOrientation(LinearLayout.HORIZONTAL);
            if (cancelText != null) {
                TextView bc = makeBtn(a, cancelText, false, onCancel, dlg);
                LinearLayout.LayoutParams lc = new LinearLayout.LayoutParams(0, dp(a, 44), 1f);
                actions.addView(bc, lc);
            }
            TextView bp = makeBtn(a, primaryText, true, onPrimary, dlg);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, dp(a, 44), cancelText != null ? 1.4f : 1f);
            lp.leftMargin = dp(a, 10);
            actions.addView(bp, lp);
        }

        try {
            dlg.show();
            if (dlg.getWindow() != null) {
                int w = Math.min(dp(a, 380), (int) (a.getResources().getDisplayMetrics().widthPixels * 0.88f));
                dlg.getWindow().setLayout(w, ViewGroup.LayoutParams.WRAP_CONTENT);
            }
        } catch (Exception e) {
            return null;
        }
        return dlg;
    }
}
