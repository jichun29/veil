package com.veil.rear;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.lang.reflect.Field;

/**
 * Veil 专属底部导航 + 多页分流组件。
 * 不改变 Panel 原有控件对象、字段与点击监听，只对卡片容器的可见性按标签归类，
 * 因此 buildLook / buildBackground / updateHome 的既有刷新逻辑全部继续有效。
 */
public class HomeTabs {
    private static final int TAG_KEY = 0x5A6E0001;      // Integer: 标签序号 0..3；-1 = 页头
    private static final int HEADER_TAG = -1;

    private static final String[] TITLES = {"车况", "外观", "设置", "我的"};
    private static final String[] SUBS = {
            "车辆状态与投屏控制",
            "背景、车图与显示细节",
            "投屏习惯、电源与操作密码",
            "官方卡片、日志与关于"
    };

    private static final int SET = 2, LOOK = 1, HOME = 0, MORE = 3;

    private static Panel host;
    private static LinearLayout bar;
    private static View fade;
    private static TextView[] labels;
    private static IconView[] icons;
    private static View[] items;
    private static TextView titleTv, subTv;
    private static LinearLayout headerBox;
    private static int tab = 0;
    private static boolean filtering = false;
    private static boolean firstApply = true;

    // ---------- 对外入口（供 Panel smali 调用） ----------

    /** buildHome 末尾调用：安装底部菜单并首次分流。 */
    public static void install(Panel p) {
        try {
            host = p;
            firstApply = true;
            buildBar(p);
            ensureExtras(p);
            applyFilter(true, false);
            firstApply = false;
        } catch (Throwable ignored) {
            // 任何情况下都不影响原首页显示
        }
    }

    /** showPage 末尾调用：根据当前页决定菜单显隐。 */
    public static void onShowPage(Panel p) {
        try {
            host = p;
            if (bar == null) return;
            boolean onMain = "home".equals(p.pageName);
            bar.setVisibility(onMain ? View.VISIBLE : View.GONE);
            if (fade != null) fade.setVisibility(onMain ? View.VISIBLE : View.GONE);
            if (onMain) applyFilter(false, false);
        } catch (Throwable ignored) {}
    }

    /** buildLook / buildBackground 末尾调用：内容重建后同步分流。 */
    public static void refresh(Panel p) {
        try {
            if (bar == null || p == null) return;
            host = p;
            if ("home".equals(p.pageName)) {
                bar.setVisibility(View.VISIBLE);
                if (fade != null) fade.setVisibility(View.VISIBLE);
                applyFilter(false, false);
            }
        } catch (Throwable ignored) {}
    }

    /** onBackPressed 开头调用：非首页标签先回到「车况」；引导页返回首页。 */
    public static boolean onBack(Panel p) {
        try {
            if (p == null) return false;
            if ("setup".equals(p.pageName)) {
                if (setupDone(p)) {
                    p.showPage("home");
                    return true;
                }
                return false;
            }
            if (!"home".equals(p.pageName)) return false;
            if (tab != 0) {
                select(0, true);
                return true;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    // ---------- 底部栏与页头构建 ----------

    private static void buildBar(Panel p) {
        Context ctx = p;
        ViewGroup root = rootOf(p.homeScroll);
        View old = root.findViewWithTag("veil_bottom_bar");
        if (old != null) {
            bar = (LinearLayout) old;
        } else {
            // 底部渐隐，让内容在悬浮菜单下柔和过渡
            fade = new View(ctx);
            fade.setTag("veil_nav_fade");
            GradientDrawable fadeBg = new GradientDrawable(
                    GradientDrawable.Orientation.TOP_BOTTOM,
                    new int[]{0x00000000, 0xCC000000, 0xFF000000});
            fade.setBackground(fadeBg);
            fade.setClickable(false);
            FrameLayout.LayoutParams flp0 = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(p, 128), Gravity.BOTTOM);
            root.addView(fade, flp0);

            bar = new LinearLayout(ctx);
            bar.setOrientation(LinearLayout.HORIZONTAL);
            bar.setTag("veil_bottom_bar");
            bar.setGravity(Gravity.CENTER_VERTICAL);
            GradientDrawable bg = new GradientDrawable();
            bg.setCornerRadius(dp(p, 28));
            bg.setColor(0xF218191E);
            bg.setStroke(Math.max(1, dp(p, 1)), 0x26FFFFFF);
            bar.setBackground(bg);
            bar.setPadding(dp(p, 6), dp(p, 5), dp(p, 6), dp(p, 5));
            bar.setElevation(dp(p, 14));

            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(p, 60), Gravity.BOTTOM);
            lp.leftMargin = dp(p, 20);
            lp.rightMargin = dp(p, 20);
            lp.bottomMargin = dp(p, 18);
            root.addView(bar, lp);

            labels = new TextView[4];
            icons = new IconView[4];
            items = new View[4];
            for (int i = 0; i < 4; i++) {
                final int idx = i;
                LinearLayout item = new LinearLayout(ctx);
                item.setOrientation(LinearLayout.VERTICAL);
                item.setGravity(Gravity.CENTER);
                item.setClickable(true);
                LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(0, dp(p, 48), 1f);
                ilp.leftMargin = dp(p, 2);
                ilp.rightMargin = dp(p, 2);
                bar.addView(item, ilp);
                items[i] = item;

                IconView iv = new IconView(ctx, i);
                item.addView(iv, new LinearLayout.LayoutParams(dp(p, 20), dp(p, 20)));
                icons[i] = iv;

                TextView tv = new TextView(ctx);
                tv.setText(TITLES[i]);
                tv.setTextSize(11.5f);
                LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                tlp.topMargin = dp(p, 3);
                item.addView(tv, tlp);
                labels[i] = tv;

                item.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        if (idx != tab) select(idx, true);
                    }
                });
            }
        }
        if (headerBox == null || headerBox.getParent() == null) {
            headerBox = new LinearLayout(p);
            headerBox.setOrientation(LinearLayout.VERTICAL);
            headerBox.setTag(TAG_KEY, Integer.valueOf(HEADER_TAG));

            TextView eyebrow = new TextView(p);
            eyebrow.setText("VEIL · 光幕");
            eyebrow.setTextSize(10.5f);
            eyebrow.setLetterSpacing(0.18f);
            eyebrow.setTextColor(0xA6FFFFFF);
            eyebrow.setTypeface(Typeface.DEFAULT_BOLD);
            headerBox.addView(eyebrow);

            titleTv = new TextView(p);
            titleTv.setTextSize(25f);
            titleTv.setTextColor(Color.WHITE);
            titleTv.setTypeface(Typeface.DEFAULT_BOLD);
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            tlp.topMargin = dp(p, 3);
            headerBox.addView(titleTv, tlp);

            subTv = new TextView(p);
            subTv.setTextSize(13f);
            subTv.setTextColor(0xADFFFFFF);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = dp(p, 2);
            headerBox.addView(subTv, slp);

            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hlp.topMargin = dp(p, 2);
            hlp.bottomMargin = dp(p, 12);
            headerBox.setLayoutParams(hlp);
            p.homeBody.addView(headerBox, 0, hlp);
        } else if (headerBox.getParent() != p.homeBody) {
            ((ViewGroup) headerBox.getParent()).removeView(headerBox);
            p.homeBody.addView(headerBox, 0);
        }
    }

    private static void ensureExtras(Panel p) {
        // 设置页附加卡：Shizuku 授权与初始化引导
        if (p.homeBody.findViewWithTag("veil_extra_setup") == null) {
            LinearLayout card = p.card(p.homeBody);
            card.setTag("veil_extra_setup");
            card.setTag(TAG_KEY, Integer.valueOf(SET));
            card.setOrientation(LinearLayout.HORIZONTAL);
            card.setGravity(Gravity.CENTER_VERTICAL);

            LinearLayout col = new LinearLayout(p);
            col.setOrientation(LinearLayout.VERTICAL);
            card.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            TextView t = new TextView(p);
            t.setText("授权与引导");
            t.setTextSize(15f);
            t.setTextColor(Color.WHITE);
            col.addView(t);
            TextView s = new TextView(p);
            s.setText("查看 Shizuku 授权步骤与权限说明");
            s.setTextSize(12.5f);
            s.setTextColor(0x99FFFFFF);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = dp(p, 4);
            col.addView(s, slp);

            TextView arrow = new TextView(p);
            arrow.setText("›");
            arrow.setTextSize(20f);
            arrow.setTextColor(0x66FFFFFF);
            card.addView(arrow);

            View.OnClickListener click = new View.OnClickListener() {
                @Override public void onClick(View v) {
                    if (host != null) host.showPage("setup");
                }
            };
            card.setOnClickListener(click);
            col.setOnClickListener(click);
        }
        // 我的页：QQ 交流群入口
        if (p.homeBody.findViewWithTag("veil_extra_group") == null) {
            LinearLayout card = p.card(p.homeBody);
            card.setTag("veil_extra_group");
            card.setTag(TAG_KEY, Integer.valueOf(MORE));
            card.setOrientation(LinearLayout.HORIZONTAL);
            card.setGravity(Gravity.CENTER_VERTICAL);

            LinearLayout col = new LinearLayout(p);
            col.setOrientation(LinearLayout.VERTICAL);
            card.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            TextView t = new TextView(p);
            t.setText("QQ 交流群");
            t.setTextSize(15f);
            t.setTextColor(Color.WHITE);
            t.setTypeface(Typeface.DEFAULT_BOLD);
            col.addView(t);

            TextView s = new TextView(p);
            s.setTag("veil_group_sub");
            s.setText(VeilSupport.groupSubtitle(p));
            s.setTextSize(12.5f);
            s.setTextColor(0xB3FFFFFF);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = dp(p, 4);
            col.addView(s, slp);

            TextView arrow = new TextView(p);
            arrow.setText("›");
            arrow.setTextSize(20f);
            arrow.setTextColor(0x99FFFFFF);
            card.addView(arrow);

            View.OnClickListener click = new View.OnClickListener() {
                @Override public void onClick(View v) { VeilSupport.showGroupDialog(p); }
            };
            card.setOnClickListener(click);
        }
        // 我的页附加卡：版本信息
        if (p.homeBody.findViewWithTag("veil_extra_about") == null) {
            LinearLayout card = p.card(p.homeBody);
            card.setTag("veil_extra_about");
            card.setTag(TAG_KEY, Integer.valueOf(MORE));
            card.setOrientation(LinearLayout.HORIZONTAL);
            card.setGravity(Gravity.CENTER_VERTICAL);

            LinearLayout col = new LinearLayout(p);
            col.setOrientation(LinearLayout.VERTICAL);
            card.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            TextView t = new TextView(p);
            t.setText("Veil · 光幕");
            t.setTextSize(15.5f);
            t.setTextColor(Color.WHITE);
            t.setTypeface(Typeface.DEFAULT_BOLD);
            col.addView(t);
            TextView s = new TextView(p);
            String vn = "";
            try { vn = p.getPackageManager().getPackageInfo(p.getPackageName(), 0).versionName; } catch (Exception ignored) {}
            s.setText("版本 " + vn + "  ·  内置 32 品牌全部启用");
            s.setTextSize(12.5f);
            s.setTextColor(0x99FFFFFF);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = dp(p, 4);
            col.addView(s, slp);

            TextView badge = new TextView(p);
            badge.setText("检查更新");
            badge.setTextSize(11.5f);
            badge.setTextColor(0xE6FFFFFF);
            badge.setPadding(dp(p, 12), dp(p, 6), dp(p, 12), dp(p, 6));
            GradientDrawable bd = new GradientDrawable();
            bd.setCornerRadius(dp(p, 14));
            bd.setColor(0x1FFFFFFF);
            bd.setStroke(Math.max(1, dp(p, 1)), 0x33FFFFFF);
            badge.setBackground(bd);
            card.addView(badge);
            card.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { VeilUpdate.checkManual(p); }
            });
            badge.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { VeilUpdate.checkManual(p); }
            });
        }
        // 车况页：快速上手（投屏未运行时显示，作为空态引导）
        if (p.homeBody.findViewWithTag("veil_extra_guide") == null) {
            LinearLayout card = p.card(p.homeBody);
            card.setTag("veil_extra_guide");
            card.setTag(TAG_KEY, Integer.valueOf(HOME));
            card.setOrientation(LinearLayout.VERTICAL);

            TextView head = new TextView(p);
            head.setText("快速上手");
            head.setTextSize(14f);
            head.setTextColor(0xCCFFFFFF);
            head.setTypeface(Typeface.DEFAULT_BOLD);
            card.addView(head);

            addGuideRow(p, card, "01", "授权 Shizuku", "按引导开启权限，Veil 才能把画面投到背屏");
            addGuideRow(p, card, "02", "绑定车控小组件", "在桌面添加官方小组件，用来读取车况");
            addGuideRow(p, card, "03", "开始投屏", "在车机背屏打开 Veil，选择「车况」即可");
        }
    }

    private static void addGuideRow(Panel p, LinearLayout parent, String num, String title, String desc) {
        LinearLayout row = new LinearLayout(p);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = dp(p, 12);

        TextView n = new TextView(p);
        n.setText(num);
        n.setTextSize(11f);
        n.setTextColor(0x8CFFFFFF);
        n.setTypeface(Typeface.DEFAULT_BOLD);
        n.setPadding(0, dp(p, 2), 0, 0);
        row.addView(n, new LinearLayout.LayoutParams(dp(p, 30), ViewGroup.LayoutParams.WRAP_CONTENT));

        LinearLayout col = new LinearLayout(p);
        col.setOrientation(LinearLayout.VERTICAL);
        row.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView t = new TextView(p);
        t.setText(title);
        t.setTextSize(13.5f);
        t.setTextColor(Color.WHITE);
        col.addView(t);
        TextView d = new TextView(p);
        d.setText(desc);
        d.setTextSize(12f);
        d.setTextColor(0xA6FFFFFF);
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dlp.topMargin = dp(p, 2);
        col.addView(d, dlp);
        parent.addView(row, rlp);
    }

    // ---------- 标签切换与分流 ----------

    private static void select(int idx, boolean animate) {
        tab = idx;
        if (host != null) {
            if (!"home".equals(host.pageName)) host.showPage("home");
            applyFilter(true, animate);
        }
    }

    private static void applyFilter(boolean resetScroll, boolean animate) {
        if (filtering || host == null || bar == null) return;
        filtering = true;
        try {
            Panel p = host;
            if (titleTv != null) titleTv.setText(TITLES[tab]);
            if (subTv != null) subTv.setText(SUBS[tab]);

            LinearLayout hb = p.homeBody;
            for (int i = 0; i < hb.getChildCount(); i++) {
                View v = hb.getChildAt(i);
                if (v == headerBox) {
                    v.setVisibility(View.VISIBLE);
                    continue;
                }
                if (isSameField(p, "lookBox", v) || isSameField(p, "backgroundBox", v)) {
                    filterGroup(p, v);
                    continue;
                }
                int t = tabOf(p, v, HOME);
                boolean show = (t == tab && t >= 0);
                if ("veil_extra_guide".equals(v.getTag()) && isRunning(p)) show = false;
                v.setVisibility(show ? View.VISIBLE : View.GONE);
                if (show && animate && !firstApply) animateIn(p, v, i);
            }

            // 标签选中态：单色 + 水波反馈
            for (int i = 0; i < 4; i++) {
                boolean on = i == tab;
                GradientDrawable content = null;
                if (on) {
                    content = new GradientDrawable();
                    content.setCornerRadius(dp(p, 20));
                    content.setColor(0x1CFFFFFF);
                    content.setStroke(Math.max(1, dp(p, 1)), 0x10FFFFFF);
                }
                RippleDrawable rip = new RippleDrawable(
                        ColorStateList.valueOf(0x2EFFFFFF), content, null);
                items[i].setBackground(rip);
                labels[i].setTextColor(on ? Color.WHITE : 0xA6FFFFFF);
                labels[i].setTypeface(on ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
                icons[i].setOn(on);
            }

            ScrollView sv = p.homeScroll;
            int nav = navInset(p);
            if (sv != null) {
                int b = dp(p, 104) + nav;
                if (sv.getPaddingBottom() != b) {
                    sv.setPadding(sv.getPaddingLeft(), sv.getPaddingTop(), sv.getPaddingRight(), b);
                    sv.setClipToPadding(false);
                }
                sv.setVerticalScrollBarEnabled(false);
                if (resetScroll) sv.scrollTo(0, 0);
            }
            if (bar != null) {
                bar.setVisibility("home".equals(p.pageName) ? View.VISIBLE : View.GONE);
                ViewGroup.LayoutParams lp = bar.getLayoutParams();
                if (lp instanceof FrameLayout.LayoutParams) {
                    FrameLayout.LayoutParams flp = (FrameLayout.LayoutParams) lp;
                    int bm = nav + dp(p, 14);
                    if (flp.bottomMargin != bm) {
                        flp.bottomMargin = bm;
                        bar.setLayoutParams(flp);
                    }
                }
            }
            if (fade != null) {
                fade.setVisibility("home".equals(p.pageName) ? View.VISIBLE : View.GONE);
                ViewGroup.LayoutParams flp = fade.getLayoutParams();
                if (flp != null) {
                    flp.height = nav + dp(p, 132);
                    fade.setLayoutParams(flp);
                }
            }
        } catch (Throwable ignored) {
        } finally {
            filtering = false;
        }
    }

    private static void animateIn(Panel p, View v, int index) {
        v.animate().cancel();
        v.setAlpha(0f);
        v.setTranslationY(dp(p, 10));
        v.animate().alpha(1f).translationY(0f)
                .setDuration(210).setStartDelay(Math.min(index, 6) * 16L).start();
    }

    private static void filterGroup(Panel p, View group) {
        ViewGroup g = (ViewGroup) group;
        boolean any = false;
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            int t = tabOf(p, c, LOOK);
            boolean show = (t == tab);
            c.setVisibility(show ? View.VISIBLE : View.GONE);
            if (show) any = true;
        }
        group.setVisibility(any ? View.VISIBLE : View.GONE);
    }

    private static int tabOf(Panel p, View v, int def) {
        if (hasDots(v, 0)) return -99;
        Object tg = v.getTag(TAG_KEY);
        if (tg instanceof Integer) {
            int t = ((Integer) tg).intValue();
            if (t >= 0 && t < 4) return t;
        }
        if (isSameField(p, "staticBox", v) || isSameField(p, "backgroundCard", v)) return LOOK;
        if (isSameField(p, "castBox", v) || isSameField(p, "pinBox", v)) return SET;
        if (isSameField(p, "diagText", v)) return MORE;
        String s = allText(v);
        if (s.contains("切换应用")) return HOME;
        if (hasAny(s, "防误触", "闲置", "限制为", "低电量", "后台保活", "最近任务", "自动投屏",
                "添加到桌面", "操作密码", "免密", "投屏习惯")) {
            if (!hasAny(s, "车图大小", "图标大小", "车头翻转")) return SET;
        }
        if (hasAny(s, "使用情况", "上报日志", "维护者", "官方卡片", "完整版", "激活码", "激活")) return MORE;
        if (hasAny(s, "开始投屏", "停止投屏")) return HOME;
        if (hasAny(s, "背景", "车图", "翻转", "图标大小", "极夜", "玫瑰紫", "充电效果", "浅色", "深色")) return LOOK;
        return def;
    }

    private static boolean hasDots(View v, int d) {
        if (v == null || d > 3) return false;
        if (v.getClass().getName().startsWith("com.veil.rear.Dots")) return true;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) if (hasDots(g.getChildAt(i), d + 1)) return true;
        }
        return false;
    }

    private static boolean hasAny(String s, String... keys) {
        for (String k : keys) if (s.contains(k)) return true;
        return false;
    }

    private static String allText(View v) {
        StringBuilder sb = new StringBuilder();
        collectText(v, sb, 0);
        return sb.toString();
    }

    private static void collectText(View v, StringBuilder sb, int depth) {
        if (v == null || depth > 8) return;
        if (v instanceof TextView) {
            CharSequence cs = ((TextView) v).getText();
            if (cs != null && cs.length() > 0) sb.append(' ').append(cs);
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) collectText(g.getChildAt(i), sb, depth + 1);
        }
    }

    private static int dp(Panel p, int v) {
        float d = p.getResources().getDisplayMetrics().density;
        return Math.round(v * d);
    }

    private static int navInset(Panel p) {
        try {
            View r = p.getWindow().getDecorView();
            WindowInsets wi = r.getRootWindowInsets();
            if (wi != null) return wi.getSystemWindowInsetBottom();
        } catch (Throwable ignored) {}
        return 0;
    }

    private static boolean isRunning(Panel p) {
        try {
            Field f = Panel.class.getDeclaredField("running");
            f.setAccessible(true);
            return f.getBoolean(p);
        } catch (Throwable ignored) {}
        return false;
    }

    private static boolean setupDone(Panel p) {
        try {
            Field f = Panel.class.getDeclaredField("prefs");
            f.setAccessible(true);
            Object o = f.get(p);
            if (o instanceof android.content.SharedPreferences) {
                return ((android.content.SharedPreferences) o).getBoolean("setupDone", false);
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static View fieldView(Panel p, String name) {
        try {
            Field f = Panel.class.getDeclaredField(name);
            f.setAccessible(true);
            Object o = f.get(p);
            return (o instanceof View) ? (View) o : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean isSameField(Panel p, String name, View v) {
        if (v == null) return false;
        return fieldView(p, name) == v;
    }

    private static ViewGroup rootOf(View v) {
        View cur = v;
        while (cur.getParent() instanceof ViewGroup) {
            ViewGroup par = (ViewGroup) cur.getParent();
            if (par instanceof FrameLayout) return par;
            cur = par;
        }
        return (ViewGroup) v;
    }

    // ---------- 纯线性单色图标 ----------

    public static class IconView extends View {
        private int kind;
        private boolean on = false;
        private final Paint pt = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();

        public IconView(Context c, int k) {
            super(c);
            kind = k;
            pt.setStyle(Paint.Style.STROKE);
            pt.setStrokeCap(Paint.Cap.ROUND);
            pt.setStrokeJoin(Paint.Join.ROUND);
        }

        public void setOn(boolean v) {
            on = v;
            invalidate();
        }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float w = getWidth(), h = getHeight();
            pt.setStrokeWidth(Math.max(1.9f, w * 0.085f));
            pt.setColor(on ? Color.WHITE : 0xA6FFFFFF);
            path.reset();
            float l = w * 0.14f, r = w * 0.86f, t = h * 0.14f, b = h * 0.86f;
            if (kind == 0) {
                // 车况：侧面车身 + 两轮
                path.moveTo(l, h * 0.70f);
                path.lineTo(l, h * 0.52f);
                path.lineTo(l + w * 0.14f, h * 0.50f);
                path.lineTo(l + w * 0.28f, t + h * 0.10f);
                path.lineTo(r - w * 0.18f, t + h * 0.10f);
                path.lineTo(r - w * 0.06f, h * 0.50f);
                path.lineTo(r, h * 0.54f);
                path.lineTo(r, h * 0.70f);
                canvas.drawPath(path, pt);
                canvas.drawCircle(l + w * 0.26f, h * 0.72f, w * 0.075f, pt);
                canvas.drawCircle(r - w * 0.24f, h * 0.72f, w * 0.075f, pt);
            } else if (kind == 1) {
                // 外观：层叠菱形
                path.moveTo(w * 0.5f, t);
                path.lineTo(r, h * 0.40f);
                path.lineTo(w * 0.5f, h * 0.64f);
                path.lineTo(l, h * 0.40f);
                path.close();
                canvas.drawPath(path, pt);
                path.reset();
                path.moveTo(l, h * 0.56f);
                path.lineTo(w * 0.5f, h * 0.80f);
                path.lineTo(r, h * 0.56f);
                canvas.drawPath(path, pt);
            } else if (kind == 2) {
                // 设置：三条滑杆
                for (int i = 0; i < 3; i++) {
                    float y = t + h * 0.14f + i * (b - t) * 0.36f;
                    canvas.drawLine(l, y, r, y, pt);
                    float x = (i == 0) ? l + w * 0.18f : (i == 1 ? w * 0.5f : r - w * 0.18f);
                    canvas.drawCircle(x, y, w * 0.085f, pt);
                }
            } else {
                // 我的：头像 + 肩线
                canvas.drawCircle(w * 0.5f, t + h * 0.18f, w * 0.15f, pt);
                path.moveTo(l + w * 0.04f, b);
                path.cubicTo(l + w * 0.04f, h * 0.54f, r - w * 0.04f, h * 0.54f, r - w * 0.04f, b);
                canvas.drawPath(path, pt);
            }
        }
    }
}
