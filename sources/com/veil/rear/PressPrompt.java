package com.veil.rear;

import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class PressPrompt {
    private static final List<String> YES = Arrays.asList("确定", "确认", "是", "继续", "好", "好的");
    private static final List<String> READ = Arrays.asList("我知道了", "知道了", "已知晓", "我已知晓");
    private static final List<String> NO = Arrays.asList("取消", "否", "暂不", "关闭", "返回", "再想想");
    private static final String[] CAR = {"解锁", "上锁", "闭锁", "锁车", "落锁", "车锁", "车门", "车窗", "天窗", "遮阳", "后备箱", "后备厢", "尾门", "前备箱", "前备厢", "空调", "鸣笛", "闪灯", "寻车", "充电", "座椅", "通风", "加热", "除霜", "熄火", "车辆"};
    private static final String[] NEVER = {"密码", "验证码", "指纹", "人脸", "支付", "付款", "购买", "订购", "续费", "开通", "套餐", "元/", "¥", "￥", "协议", "条款", "隐私", "授权", "权限", "登录", "登陆", "注册", "更新", "升级", "下载", "安装", "删除", "清除", "注销", "解绑", "退出", "定位服务", "蓝牙", "通知", "重置", "恢复出厂"};
    private static final String[] HARMLESS = {"不再提示", "不再提醒", "不再显示", "记住"};

    enum Answer {
        PRESS,
        TELL,
        NONE
    }

    private PressPrompt() {
    }

    static boolean yes(String str) {
        String clean = clean(str);
        return YES.contains(clean) || READ.contains(clean);
    }

    static boolean read(String str) {
        return READ.contains(clean(str));
    }

    static boolean button(String str) {
        String clean = clean(str);
        return yes(clean) || NO.contains(clean);
    }

    static Answer decide(String str, List<String> list, List<String> list2) {
        String clean = clean(String.join(" ", list));
        if (!yes(str) || clean.isEmpty()) {
            return Answer.NONE;
        }
        if (has(clean, NEVER)) {
            return Answer.TELL;
        }
        Iterator<String> it = list2.iterator();
        while (it.hasNext()) {
            if (!has(clean(it.next()), HARMLESS)) {
                return Answer.TELL;
            }
        }
        if (!READ.contains(clean(str)) && !has(clean, CAR)) {
            return Answer.TELL;
        }
        return Answer.PRESS;
    }

    static String title(List<String> list) {
        Iterator<String> it = list.iterator();
        String str = "";
        while (it.hasNext()) {
            String trim = it.next().replaceAll("\\s+", " ").trim();
            if (str.isEmpty() || (str.length() < 4 && trim.length() > str.length())) {
                str = trim;
            }
        }
        if (str.length() <= 30) {
            return str;
        }
        return str.substring(0, 30) + "…";
    }

    private static String clean(String str) {
        return str == null ? "" : str.replaceAll("\\s+", "");
    }

    private static boolean has(String str, String[] strArr) {
        for (String str2 : strArr) {
            if (str.contains(str2)) {
                return true;
            }
        }
        return false;
    }
}
