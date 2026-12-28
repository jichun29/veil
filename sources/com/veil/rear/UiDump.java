package com.veil.rear;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.app.UiAutomation;
import android.content.Context;
import android.graphics.Rect;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.util.SparseArray;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityWindowInfo;
import com.veil.rear.PressPrompt;
import java.io.PrintStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
final class UiDump {
    private static final String[] CAR_PAGE_IDS = {"rv_car_control", "tv_mix_car_can_go_num", "tv_car_index_model_name"};
    private static final List<String> CAR_TABS = Arrays.asList("爱车", "车控", "控车", "车辆", "我的车", "座驾");
    static boolean debugImage;
    static boolean debugOnly;
    private static volatile boolean wasEmpty;

    private UiDump() {
    }

    static void run(final int i, final String str) throws Exception {
        if (Looper.getMainLooper() == null) {
            Looper.prepareMainLooper();
        }
        new Thread(new Runnable() { // from class: com.veil.rear.UiDump$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                UiDump.lambda$run$0(i, str);
            }
        }, "ui-dump").start();
        Looper.loop();
    }

    static /* synthetic */ void lambda$run$0(int i, String str) {
        int i2;
        try {
            dump(i, str);
            i2 = 0;
        } catch (Throwable th) {
            PrintStream printStream = System.out;
            Object obj = th;
            if (debugOnly) {
                obj = DebugSnapshot.reason(th);
            }
            printStream.println("FAIL:" + String.valueOf(obj));
            i2 = 1;
        }
        System.out.flush();
        System.exit(i2);
    }

    static void carPage(final int i, final String str) {
        if (Looper.getMainLooper() == null) {
            Looper.prepareMainLooper();
        }
        new Thread(new Runnable() { // from class: com.veil.rear.UiDump$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                UiDump.lambda$carPage$1(i, str);
            }
        }, "ui-once").start();
        Looper.loop();
    }

    static /* synthetic */ void lambda$carPage$1(int i, String str) {
        int i2;
        try {
            HandlerThread handlerThread = new HandlerThread("ui-automation");
            handlerThread.start();
            i2 = 0;
            UiAutomation uiAutomation = null;
            int i3 = 0;
            while (uiAutomation == null) {
                try {
                    uiAutomation = connect(handlerThread.getLooper());
                } catch (Exception e) {
                    if (i3 >= 6) {
                        throw e;
                    }
                    Thread.sleep(700L);
                }
                i3++;
            }
            try {
                AccessibilityServiceInfo serviceInfo = uiAutomation.getServiceInfo();
                serviceInfo.flags |= 82;
                uiAutomation.setServiceInfo(serviceInfo);
                System.out.println(openCarPage(uiAutomation, i, str, 15000L) ? "OK:carpage" : "FAIL:carpage");
                try {
                    UiAutomation.class.getMethod("disconnect", new Class[0]).invoke(uiAutomation, new Object[0]);
                } catch (Throwable th) {
                }
            } catch (Throwable th2) {
                try {
                    UiAutomation.class.getMethod("disconnect", new Class[0]).invoke(uiAutomation, new Object[0]);
                } catch (Throwable th3) {
                }
                throw th2;
            }
        } catch (Throwable th4) {
            System.out.println("FAIL:" + String.valueOf(th4));
            i2 = 1;
        }
        System.out.flush();
        System.exit(i2);
    }

    static void prompts(final int i, final String str, final boolean z, final long j) {
        if (Looper.getMainLooper() == null) {
            Looper.prepareMainLooper();
        }
        new Thread(new Runnable() { // from class: com.veil.rear.UiDump$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                UiDump.lambda$prompts$2(i, str, z, j);
            }
        }, "ui-prompt").start();
        Looper.loop();
    }

    static /* synthetic */ void lambda$prompts$2(int i, String str, boolean z, long j) {
        try {
            HandlerThread handlerThread = new HandlerThread("ui-automation");
            handlerThread.start();
            UiAutomation uiAutomation = null;
            int i2 = 0;
            while (uiAutomation == null) {
                try {
                    uiAutomation = connect(handlerThread.getLooper());
                } catch (Exception e) {
                    if (i2 >= 6) {
                        throw e;
                    }
                    Thread.sleep(700L);
                }
                i2++;
            }
            try {
                AccessibilityServiceInfo serviceInfo = uiAutomation.getServiceInfo();
                serviceInfo.flags |= 82;
                uiAutomation.setServiceInfo(serviceInfo);
                watchPrompts(uiAutomation, i, str, z, j);
                try {
                    UiAutomation.class.getMethod("disconnect", new Class[0]).invoke(uiAutomation, new Object[0]);
                } catch (Throwable th) {
                }
            } catch (Throwable th2) {
                try {
                    UiAutomation.class.getMethod("disconnect", new Class[0]).invoke(uiAutomation, new Object[0]);
                } catch (Throwable th3) {
                }
                throw th2;
            }
        } catch (Throwable th4) {
            say("FAIL:" + String.valueOf(th4));
        }
        System.exit(0);
    }

    private static void say(String str) {
        System.out.println(str);
        System.out.flush();
    }

    private static void watchPrompts(UiAutomation uiAutomation, int i, String str, boolean z, long j) throws Exception {
        long uptimeMillis = SystemClock.uptimeMillis();
        long j2 = uptimeMillis + j;
        long j3 = uptimeMillis + 90000;
        String str2 = "";
        String str3 = str2;
        int i2 = 0;
        while (true) {
            if (SystemClock.uptimeMillis() < (str2.isEmpty() ? j2 : j3)) {
                List<AccessibilityNodeInfo> roots = roots(uiAutomation, i, str);
                Prompt prompt = null;
                int i3 = 1;
                while (i3 <= roots.size() && prompt == null) {
                    AccessibilityNodeInfo accessibilityNodeInfo = roots.get(i3 % roots.size());
                    if (accessibilityNodeInfo != null) {
                        prompt = Prompt.in(accessibilityNodeInfo, i3 < roots.size());
                    }
                    i3++;
                }
                String key = prompt == null ? "" : prompt.key();
                if (!str2.isEmpty() && !key.equals(str2)) {
                    say("GONE");
                    str2 = "";
                }
                if (prompt != null && key.equals(str3) && str2.isEmpty()) {
                    PressPrompt.Answer decide = PressPrompt.decide(prompt.label, prompt.texts, prompt.ticked);
                    if (decide == PressPrompt.Answer.PRESS && ((z || PressPrompt.read(prompt.label)) && i2 < 3)) {
                        i2++;
                        AccessibilityNodeInfo clickableAncestor = clickableAncestor(prompt.yes);
                        if (!(clickableAncestor != null && clickableAncestor.performAction(16))) {
                            Rect rect = new Rect();
                            prompt.yes.getBoundsInScreen(rect);
                            new ProcessBuilder("input", "-d", String.valueOf(i), "tap", String.valueOf(rect.centerX()), String.valueOf(rect.centerY())).start().waitFor();
                        }
                        say("PRESSED:" + PressPrompt.title(prompt.texts));
                        Thread.sleep(600L);
                        str3 = "";
                    } else if (z) {
                        if (decide != PressPrompt.Answer.NONE) {
                            say("TELL:" + PressPrompt.title(prompt.texts));
                            return;
                        }
                    } else {
                        say("SHOW:" + prompt.box.top + "," + prompt.box.bottom);
                        str2 = key;
                        str3 = str2;
                    }
                    Thread.sleep(350L);
                }
                str3 = key;
                Thread.sleep(350L);
            } else {
                if (!str2.isEmpty()) {
                    say("GONE");
                    return;
                }
                return;
            }
        }
    }

    private static final class Prompt {
        int buttons;
        AccessibilityNodeInfo yes;
        final List<String> texts = new ArrayList();
        final List<String> ticked = new ArrayList();
        final Rect box = new Rect();
        String label = "";

        private Prompt() {
        }

        String key() {
            return this.label + "|" + String.join("|", this.texts) + "|" + String.valueOf(this.ticked);
        }

        static Prompt in(AccessibilityNodeInfo accessibilityNodeInfo, boolean z) {
            Rect rect = new Rect();
            Rect rect2 = new Rect();
            accessibilityNodeInfo.getBoundsInScreen(rect);
            ArrayList arrayList = new ArrayList();
            buttons(accessibilityNodeInfo, arrayList, 0);
            Iterator it = arrayList.iterator();
            while (true) {
                if (!it.hasNext()) {
                    return null;
                }
                AccessibilityNodeInfo accessibilityNodeInfo2 = null;
                for (AccessibilityNodeInfo parent = ((AccessibilityNodeInfo) it.next()).getParent(); parent != null; parent = parent.getParent()) {
                    parent.getBoundsInScreen(rect2);
                    if (rect2.height() > rect.height() * 0.7f) {
                        break;
                    }
                    accessibilityNodeInfo2 = parent;
                }
                Prompt read = accessibilityNodeInfo2 != null ? read(accessibilityNodeInfo2) : null;
                if ((read == null || read.texts.isEmpty()) && z) {
                    read = read(accessibilityNodeInfo);
                }
                if (read != null && !read.texts.isEmpty() && read.texts.size() <= 10 && read.buttons <= 3) {
                    return read;
                }
            }
        }

        private static void buttons(AccessibilityNodeInfo accessibilityNodeInfo, List<AccessibilityNodeInfo> list, int i) {
            if (accessibilityNodeInfo == null || i > 40 || !accessibilityNodeInfo.isVisibleToUser()) {
                return;
            }
            if (PressPrompt.button(words(accessibilityNodeInfo))) {
                list.add(accessibilityNodeInfo);
            }
            for (int i2 = 0; i2 < accessibilityNodeInfo.getChildCount(); i2++) {
                buttons(accessibilityNodeInfo.getChild(i2), list, i + 1);
            }
        }

        private static Prompt read(AccessibilityNodeInfo accessibilityNodeInfo) {
            Prompt prompt = new Prompt();
            prompt.walk(accessibilityNodeInfo, 0);
            return prompt;
        }

        private void walk(AccessibilityNodeInfo accessibilityNodeInfo, int i) {
            if (accessibilityNodeInfo == null || i > 40 || !accessibilityNodeInfo.isVisibleToUser()) {
                return;
            }
            String words = words(accessibilityNodeInfo);
            Rect rect = new Rect();
            accessibilityNodeInfo.getBoundsInScreen(rect);
            if (accessibilityNodeInfo.isCheckable() && accessibilityNodeInfo.isChecked()) {
                String firstText = UiDump.firstText(accessibilityNodeInfo, 0);
                if (firstText == null && accessibilityNodeInfo.getParent() != null) {
                    firstText = UiDump.firstText(accessibilityNodeInfo.getParent(), 0);
                }
                List<String> list = this.ticked;
                if (firstText == null) {
                    firstText = "?";
                }
                list.add(firstText);
            }
            if (PressPrompt.button(words)) {
                this.buttons++;
                this.box.union(rect);
                if (this.yes == null && PressPrompt.yes(words)) {
                    this.yes = accessibilityNodeInfo;
                    this.label = words;
                }
            } else if (!words.isEmpty()) {
                this.texts.add(words);
                this.box.union(rect);
            }
            for (int i2 = 0; i2 < accessibilityNodeInfo.getChildCount(); i2++) {
                walk(accessibilityNodeInfo.getChild(i2), i + 1);
            }
        }

        private static String words(AccessibilityNodeInfo accessibilityNodeInfo) {
            CharSequence contentDescription = (accessibilityNodeInfo.getText() == null || accessibilityNodeInfo.getText().length() <= 0) ? accessibilityNodeInfo.getContentDescription() : accessibilityNodeInfo.getText();
            return contentDescription == null ? "" : contentDescription.toString().trim();
        }
    }

    private static boolean visible(AccessibilityNodeInfo accessibilityNodeInfo, String str, String str2) {
        Iterator<AccessibilityNodeInfo> it = accessibilityNodeInfo.findAccessibilityNodeInfosByViewId(str + ":id/" + str2).iterator();
        while (it.hasNext()) {
            if (it.next().isVisibleToUser()) {
                return true;
            }
        }
        return false;
    }

    private static AccessibilityNodeInfo carTab(AccessibilityNodeInfo accessibilityNodeInfo) {
        Rect rect = new Rect();
        Rect rect2 = new Rect();
        accessibilityNodeInfo.getBoundsInScreen(rect);
        int size = CAR_TABS.size();
        AccessibilityNodeInfo accessibilityNodeInfo2 = null;
        for (AccessibilityNodeInfo accessibilityNodeInfo3 : accessibilityNodeInfo.findAccessibilityNodeInfosByText("车")) {
            int indexOf = CAR_TABS.indexOf(String.valueOf(accessibilityNodeInfo3.getText()).trim());
            if (indexOf < 0) {
                indexOf = CAR_TABS.indexOf(String.valueOf(accessibilityNodeInfo3.getContentDescription()).trim());
            }
            if (indexOf >= 0 && indexOf < size && accessibilityNodeInfo3.isVisibleToUser()) {
                accessibilityNodeInfo3.getBoundsInScreen(rect2);
                if (rect2.centerY() > rect.top + (rect.height() * 0.85f)) {
                    accessibilityNodeInfo2 = accessibilityNodeInfo3;
                    size = indexOf;
                }
            }
        }
        return accessibilityNodeInfo2;
    }

    private static boolean selected(AccessibilityNodeInfo accessibilityNodeInfo) {
        int i = 0;
        while (accessibilityNodeInfo != null && i < 3) {
            if (accessibilityNodeInfo.isSelected() || accessibilityNodeInfo.isChecked()) {
                return true;
            }
            i++;
            accessibilityNodeInfo = accessibilityNodeInfo.getParent();
        }
        return false;
    }

    private static boolean openCarPage(UiAutomation uiAutomation, int i, String str, long j) throws Exception {
        long uptimeMillis = SystemClock.uptimeMillis() + j;
        int i2 = 0;
        while (SystemClock.uptimeMillis() < uptimeMillis) {
            AccessibilityNodeInfo accessibilityNodeInfo = null;
            for (AccessibilityNodeInfo accessibilityNodeInfo2 : roots(uiAutomation, i, str)) {
                if (accessibilityNodeInfo2 != null) {
                    for (String str2 : CAR_PAGE_IDS) {
                        if (visible(accessibilityNodeInfo2, str, str2)) {
                            return true;
                        }
                    }
                    if (accessibilityNodeInfo == null) {
                        accessibilityNodeInfo = carTab(accessibilityNodeInfo2);
                    }
                }
            }
            if (accessibilityNodeInfo != null && (selected(accessibilityNodeInfo) || i2 >= 2)) {
                return true;
            }
            if (accessibilityNodeInfo != null) {
                i2++;
            }
            AccessibilityNodeInfo clickableAncestor = clickableAncestor(accessibilityNodeInfo);
            if (clickableAncestor != null) {
                clickableAncestor.performAction(16);
            } else if (accessibilityNodeInfo != null) {
                Rect rect = new Rect();
                accessibilityNodeInfo.getBoundsInScreen(rect);
                new ProcessBuilder("input", "-d", String.valueOf(i), "tap", String.valueOf(rect.centerX()), String.valueOf(rect.centerY())).start().waitFor();
            }
            Thread.sleep(800L);
        }
        return false;
    }

    private static List<AccessibilityNodeInfo> roots(UiAutomation uiAutomation, int i, String str) {
        AccessibilityNodeInfo root;
        ArrayList arrayList = new ArrayList();
        AccessibilityNodeInfo accessibilityNodeInfo = null;
        arrayList.add(null);
        int i2 = 0;
        List<AccessibilityWindowInfo> list = null;
        int i3 = 0;
        while (true) {
            if (i3 >= (wasEmpty ? 1 : 15) || (list != null && !list.isEmpty())) {
                break;
            }
            if (i3 > 0) {
                try {
                    Thread.sleep(200L);
                } catch (InterruptedException e) {
                }
            }
            list = uiAutomation.getWindowsOnAllDisplays().get(i);
            i3++;
        }
        wasEmpty = list == null || list.isEmpty();
        if (list == null) {
            return arrayList;
        }
        ArrayList<AccessibilityWindowInfo> arrayList2 = new ArrayList(list);
        arrayList2.sort(new Comparator() { // from class: com.veil.rear.UiDump$$ExternalSyntheticLambda2
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Integer.compare(((AccessibilityWindowInfo) obj2).getLayer(), ((AccessibilityWindowInfo) obj).getLayer());
                return compare;
            }
        });
        ArrayList arrayList3 = new ArrayList();
        for (AccessibilityWindowInfo accessibilityWindowInfo : arrayList2) {
            if (accessibilityWindowInfo.getType() == 1 && (root = accessibilityWindowInfo.getRoot()) != null && root.getPackageName() != null && str.equals(root.getPackageName().toString())) {
                arrayList3.add(root);
            }
        }
        if (arrayList3.isEmpty()) {
            return arrayList;
        }
        if (!"com.lynkco.customer".equals(str)) {
            arrayList.set(0, (AccessibilityNodeInfo) arrayList3.get(arrayList3.size() - 1));
            while (i2 < arrayList3.size() - 1) {
                arrayList.add((AccessibilityNodeInfo) arrayList3.get(i2));
                i2++;
            }
        } else {
            int i4 = 0;
            while (true) {
                if (i4 >= arrayList3.size()) {
                    i4 = -1;
                    break;
                }
                if (((AccessibilityNodeInfo) arrayList3.get(i4)).findAccessibilityNodeInfosByViewId(str + ":id/rv_car_control").isEmpty()) {
                    i4++;
                } else {
                    accessibilityNodeInfo = (AccessibilityNodeInfo) arrayList3.get(i4);
                    break;
                }
            }
            if (accessibilityNodeInfo == null) {
                Iterator it = arrayList3.iterator();
                while (it.hasNext()) {
                    arrayList.add((AccessibilityNodeInfo) it.next());
                }
            } else {
                arrayList.set(0, accessibilityNodeInfo);
                while (i2 < i4) {
                    arrayList.add((AccessibilityNodeInfo) arrayList3.get(i2));
                    i2++;
                }
            }
        }
        return arrayList;
    }

    private static AccessibilityNodeInfo clickableAncestor(AccessibilityNodeInfo accessibilityNodeInfo) {
        int i = 0;
        while (accessibilityNodeInfo != null && i < 6) {
            if (accessibilityNodeInfo.isClickable()) {
                return accessibilityNodeInfo;
            }
            i++;
            accessibilityNodeInfo = accessibilityNodeInfo.getParent();
        }
        return null;
    }

    private static void dump(int i, String str) throws Exception {
        HandlerThread handlerThread = new HandlerThread("ui-automation");
        handlerThread.start();
        UiAutomation connect = connect(handlerThread.getLooper());
        try {
            AccessibilityServiceInfo serviceInfo = connect.getServiceInfo();
            serviceInfo.flags |= 82;
            connect.setServiceInfo(serviceInfo);
            List<AccessibilityWindowInfo> list = null;
            SparseArray<List<AccessibilityWindowInfo>> sparseArray = null;
            for (int i2 = 0; i2 < 20 && (list == null || list.isEmpty()); i2++) {
                Thread.sleep(200L);
                sparseArray = connect.getWindowsOnAllDisplays();
                list = sparseArray.get(i);
            }
            if (list != null && !list.isEmpty()) {
                if (debugOnly) {
                    System.out.println("OK:" + DebugSnapshot.tree(connect, i, debugImage, str));
                    try {
                        UiAutomation.class.getMethod("disconnect", new Class[0]).invoke(connect, new Object[0]);
                    } catch (Throwable th) {
                    }
                    handlerThread.quitSafely();
                    return;
                }
                ArrayList arrayList = new ArrayList();
                for (AccessibilityWindowInfo accessibilityWindowInfo : list) {
                    AccessibilityNodeInfo root = accessibilityWindowInfo.getRoot();
                    String charSequence = (root == null || root.getPackageName() == null) ? "?" : root.getPackageName().toString();
                    if (str == null || str.equals(charSequence)) {
                        Rect rect = new Rect();
                        accessibilityWindowInfo.getBoundsInScreen(rect);
                        System.out.println("WINDOW " + charSequence + " layer=" + accessibilityWindowInfo.getLayer() + " bounds=" + rect.toShortString() + " title=" + String.valueOf(accessibilityWindowInfo.getTitle()));
                        if (root != null) {
                            walk(root, 1, arrayList);
                        }
                    }
                }
                System.out.println("CLICKABLE " + arrayList.size());
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    System.out.println((String) it.next());
                }
                System.out.println("OK:ui:" + i);
                try {
                    UiAutomation.class.getMethod("disconnect", new Class[0]).invoke(connect, new Object[0]);
                } catch (Throwable th2) {
                }
                handlerThread.quitSafely();
                return;
            }
            StringBuilder sb = new StringBuilder();
            int i3 = 0;
            while (i3 < sparseArray.size()) {
                sb.append(i3 == 0 ? "" : ",").append(sparseArray.keyAt(i3));
                i3++;
            }
            System.out.println("FAIL:no_windows_on_display:" + i + " displays=" + String.valueOf(sb));
            try {
                UiAutomation.class.getMethod("disconnect", new Class[0]).invoke(connect, new Object[0]);
            } catch (Throwable th3) {
            }
            handlerThread.quitSafely();
        } catch (Throwable th4) {
            try {
                UiAutomation.class.getMethod("disconnect", new Class[0]).invoke(connect, new Object[0]);
            } catch (Throwable th5) {
            }
            handlerThread.quitSafely();
            throw th4;
        }
    }

    private static void walk(AccessibilityNodeInfo accessibilityNodeInfo, int i, List<String> list) {
        Rect rect = new Rect();
        accessibilityNodeInfo.getBoundsInScreen(rect);
        String charSequence = accessibilityNodeInfo.getClassName() == null ? "?" : accessibilityNodeInfo.getClassName().toString();
        String substring = charSequence.substring(charSequence.lastIndexOf(46) + 1);
        StringBuilder sb = new StringBuilder();
        for (int i2 = 0; i2 < i; i2++) {
            sb.append("  ");
        }
        sb.append(substring);
        String replace = accessibilityNodeInfo.getText() == null ? null : accessibilityNodeInfo.getText().toString().replace('\n', ' ');
        String replace2 = accessibilityNodeInfo.getContentDescription() != null ? accessibilityNodeInfo.getContentDescription().toString().replace('\n', ' ') : null;
        String viewIdResourceName = accessibilityNodeInfo.getViewIdResourceName();
        if (replace != null && !replace.isEmpty()) {
            sb.append(" text=\"").append(replace).append('\"');
        }
        if (replace2 != null && !replace2.isEmpty()) {
            sb.append(" desc=\"").append(replace2).append('\"');
        }
        if (viewIdResourceName != null) {
            sb.append(" id=").append(viewIdResourceName.substring(viewIdResourceName.indexOf(47) + 1));
        }
        sb.append(' ').append(rect.toShortString());
        if (accessibilityNodeInfo.isClickable()) {
            sb.append(" CLICK");
        }
        if (accessibilityNodeInfo.isCheckable()) {
            sb.append(accessibilityNodeInfo.isChecked() ? " CHECKED" : " UNCHECKED");
        }
        if (!accessibilityNodeInfo.isEnabled()) {
            sb.append(" DISABLED");
        }
        if (!accessibilityNodeInfo.isVisibleToUser()) {
            sb.append(" HIDDEN");
        }
        System.out.println(sb);
        if (accessibilityNodeInfo.isClickable() && accessibilityNodeInfo.isVisibleToUser()) {
            list.add("  " + rect.centerX() + "," + rect.centerY() + "  " + label(accessibilityNodeInfo) + "  " + rect.toShortString());
        }
        for (int i3 = 0; i3 < accessibilityNodeInfo.getChildCount(); i3++) {
            AccessibilityNodeInfo child = accessibilityNodeInfo.getChild(i3);
            if (child != null) {
                walk(child, i + 1, list);
            }
        }
    }

    private static String label(AccessibilityNodeInfo accessibilityNodeInfo) {
        String firstText = firstText(accessibilityNodeInfo, 0);
        if (firstText != null) {
            return firstText;
        }
        String viewIdResourceName = accessibilityNodeInfo.getViewIdResourceName();
        if (viewIdResourceName == null) {
            return "?";
        }
        return "#" + viewIdResourceName.substring(viewIdResourceName.indexOf(47) + 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String firstText(AccessibilityNodeInfo accessibilityNodeInfo, int i) {
        if (accessibilityNodeInfo.getText() != null && accessibilityNodeInfo.getText().length() > 0) {
            return accessibilityNodeInfo.getText().toString().replace('\n', ' ');
        }
        if (accessibilityNodeInfo.getContentDescription() != null && accessibilityNodeInfo.getContentDescription().length() > 0) {
            return accessibilityNodeInfo.getContentDescription().toString();
        }
        if (i > 4) {
            return null;
        }
        for (int i2 = 0; i2 < accessibilityNodeInfo.getChildCount(); i2++) {
            AccessibilityNodeInfo child = accessibilityNodeInfo.getChild(i2);
            String firstText = child == null ? null : firstText(child, i + 1);
            if (firstText != null) {
                return firstText;
            }
        }
        return null;
    }

    private static UiAutomation connect(Looper looper) throws Exception {
        Object newInstance = Class.forName("android.app.UiAutomationConnection").getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
        Class<?> cls = Class.forName("android.app.IUiAutomationConnection");
        Method method = null;
        UiAutomation uiAutomation = null;
        for (Constructor<?> constructor : UiAutomation.class.getDeclaredConstructors()) {
            Class<?>[] parameterTypes = constructor.getParameterTypes();
            if (parameterTypes.length == 2 && parameterTypes[0] == Looper.class && parameterTypes[1] == cls) {
                constructor.setAccessible(true);
                uiAutomation = (UiAutomation) constructor.newInstance(looper, newInstance);
            }
        }
        if (uiAutomation == null) {
            Object invoke = Class.forName("android.app.ActivityThread").getMethod("systemMain", new Class[0]).invoke(null, new Object[0]);
            Object invoke2 = invoke.getClass().getMethod("getSystemContext", new Class[0]).invoke(invoke, new Object[0]);
            Constructor declaredConstructor = UiAutomation.class.getDeclaredConstructor(Context.class, cls);
            declaredConstructor.setAccessible(true);
            uiAutomation = (UiAutomation) declaredConstructor.newInstance(invoke2, newInstance);
        }
        for (Method method2 : UiAutomation.class.getDeclaredMethods()) {
            if ("connect".equals(method2.getName()) && method2.getParameterTypes().length == 1 && method2.getParameterTypes()[0] == Integer.TYPE) {
                method = method2;
            }
        }
        if (method != null) {
            method.setAccessible(true);
            method.invoke(uiAutomation, 0);
        } else {
            Method declaredMethod = UiAutomation.class.getDeclaredMethod("connect", new Class[0]);
            declaredMethod.setAccessible(true);
            declaredMethod.invoke(uiAutomation, new Object[0]);
        }
        return uiAutomation;
    }
}
