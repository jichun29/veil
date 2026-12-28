package com.veil.rear;

import android.content.ComponentName;
import android.os.Binder;
import android.os.IBinder;
import android.os.SystemClock;
import android.view.InputEvent;
import android.view.KeyEvent;
import java.io.BufferedReader;
import java.io.FileInputStream;
import java.io.InputStreamReader;
import java.io.PrintStream;
import java.lang.reflect.Method;
import java.util.List;

/* loaded from: classes.dex */
public final class VeilGuard {
    private static final String ACTIVITY = "Screen";
    private static Object atm;
    private static Method getRoots;
    private static volatile boolean homeLeft;
    private static volatile long lastTouch;
    private static Method moveRoot;

    public static void main(String[] strArr) {
        String str;
        boolean z;
        try {
            String str2 = strArr.length > 0 ? strArr[0] : "";
            if ("wake".equals(str2)) {
                wake(Integer.parseInt(strArr[1]));
                System.out.println("OK:wake");
            } else if ("keepalive".equals(str2)) {
                guard(null, Integer.parseInt(strArr[1]), true);
            } else if ("guard".equals(str2)) {
                String str3 = strArr[1];
                int parseInt = Integer.parseInt(strArr[2]);
                if (strArr.length >= 4 && !"1".equals(strArr[3])) {
                    z = false;
                    guard(str3, parseInt, z);
                }
                z = true;
                guard(str3, parseInt, z);
            } else if ("front".equals(str2)) {
                initAtm();
                int[] findTask = findTask(strArr[1]);
                PrintStream printStream = System.out;
                if (findTask == null) {
                    str = "FAIL:task_not_found";
                } else {
                    str = bringToFront(findTask[0]) ? "OK:front:" + findTask[0] : "FAIL:no_api";
                }
                printStream.println(str);
            } else if ("project".equals(str2)) {
                project(strArr[1], Integer.parseInt(strArr[2]));
            } else {
                System.out.println("FAIL:usage");
                System.exit(2);
            }
        } catch (Throwable th) {
            th = th;
            if (th.getCause() != null) {
                th = th.getCause();
            }
            System.out.println("FAIL:" + String.valueOf(th));
            System.exit(1);
        }
        System.exit(0);
    }

    private static void initAtm() throws Exception {
        atm = Class.forName("android.app.IActivityTaskManager$Stub").getMethod("asInterface", IBinder.class).invoke(null, (IBinder) Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "activity_task"));
        Class<?> cls = Class.forName("android.app.IActivityTaskManager");
        getRoots = cls.getMethod("getAllRootTaskInfos", new Class[0]);
        moveRoot = cls.getMethod("moveRootTaskToDisplay", Integer.TYPE, Integer.TYPE);
    }

    private static int[] findTask(String str) throws Exception {
        List list = (List) getRoots.invoke(atm, new Object[0]);
        if (list == null) {
            return null;
        }
        for (Object obj : list) {
            Class<?> cls = obj.getClass();
            ComponentName componentName = (ComponentName) cls.getField("topActivity").get(obj);
            String[] strArr = (String[]) cls.getField("childTaskNames").get(obj);
            boolean z = true;
            boolean z2 = componentName != null && str.equals(componentName.getPackageName()) && componentName.getClassName().endsWith(ACTIVITY);
            if (!z2 && strArr != null) {
                for (String str2 : strArr) {
                    if (str2 != null && str2.contains(str) && str2.contains(ACTIVITY)) {
                        break;
                    }
                }
            }
            z = z2;
            if (z) {
                return new int[]{cls.getField("taskId").getInt(obj), cls.getField("displayId").getInt(obj), cls.getField("visible").getBoolean(obj)};
            }
        }
        return null;
    }

    private static void removeTask(int i) {
        try {
            Class.forName("android.app.IActivityTaskManager").getMethod("removeTask", Integer.TYPE).invoke(atm, Integer.valueOf(i));
        } catch (Throwable th) {
            run("am", "stack", "remove", String.valueOf(i));
        }
    }

    private static int[] waitTask(String str, long j) throws Exception {
        int[] findTask;
        long uptimeMillis = SystemClock.uptimeMillis() + j;
        while (true) {
            findTask = findTask(str);
            if (findTask != null || SystemClock.uptimeMillis() > uptimeMillis) {
                break;
            }
            Thread.sleep(100L);
        }
        return findTask;
    }

    private static void project(String str, int i) throws Exception {
        initAtm();
        int[] findTask = findTask(str);
        if (findTask != null && findTask[1] == i && findTask[2] == 1) {
            wake(i);
            System.out.println("OK:already");
            return;
        }
        if (findTask != null && findTask[1] != 0) {
            removeTask(findTask[0]);
            for (int i2 = 0; i2 < 20 && findTask(str) != null; i2++) {
                Thread.sleep(100L);
            }
            findTask = null;
        }
        if (findTask == null) {
            run("am", "start", "-W", "--display", "0", "-n", str + "/.Screen");
            findTask = waitTask(str, 2500L);
            if (findTask == null) {
                System.out.println("FAIL:task_not_found");
                System.exit(1);
            }
        }
        run("am", "start", "-W", "--display", "0", "-n", str + "/.MainActivity", "--activity-reorder-to-front");
        Thread.sleep(700L);
        for (int i3 = 0; i3 < 2; i3++) {
            moveRoot.invoke(atm, Integer.valueOf(findTask[0]), Integer.valueOf(i));
            Thread.sleep(260L);
            int[] findTask2 = findTask(str);
            if (findTask2 != null && findTask2[1] == i) {
                wake(i);
                System.out.println("OK:moved:" + findTask2[0] + ":" + i);
                return;
            }
            wake(i);
        }
        System.out.println("FAIL:move_not_confirmed");
        System.exit(1);
    }

    private static void wake(int i) {
        sendKey(i, 224, "KEYCODE_WAKEUP");
    }

    private static void sendKey(int i, int i2, String str) {
        String[] strArr = {"android.hardware.input.InputManagerGlobal", "android.hardware.input.InputManager"};
        int i3 = 0;
        int i4 = 0;
        while (i4 < 2) {
            try {
                Class<?> cls = Class.forName(strArr[i4]);
                Object invoke = cls.getMethod("getInstance", new Class[i3]).invoke(null, new Object[i3]);
                Method method = cls.getMethod("injectInputEvent", InputEvent.class, Integer.TYPE);
                Method method2 = InputEvent.class.getMethod("setDisplayId", Integer.TYPE);
                long uptimeMillis = SystemClock.uptimeMillis();
                int[] iArr = {i3, 1};
                int i5 = i3;
                while (i5 < 2) {
                    int i6 = i5;
                    KeyEvent keyEvent = new KeyEvent(uptimeMillis, uptimeMillis, iArr[i5], i2, 0);
                    method2.invoke(keyEvent, Integer.valueOf(i));
                    method.invoke(invoke, keyEvent, 2);
                    i5 = i6 + 1;
                }
                return;
            } catch (Throwable th) {
                i4++;
                i3 = 0;
            }
        }
        run("input", "-d", String.valueOf(i), "keyevent", str);
    }

    private static boolean bringToFront(int i) {
        try {
            for (Method method : Class.forName("android.app.IActivityTaskManager").getMethods()) {
                if ("moveTaskToFront".equals(method.getName())) {
                    Class<?>[] parameterTypes = method.getParameterTypes();
                    Object[] objArr = new Object[parameterTypes.length];
                    boolean z = true;
                    for (int i2 = 0; i2 < parameterTypes.length; i2++) {
                        if (parameterTypes[i2] == Integer.TYPE) {
                            objArr[i2] = Integer.valueOf(z ? i : 0);
                            z = false;
                        } else if (parameterTypes[i2] == String.class) {
                            objArr[i2] = "com.android.shell";
                        }
                    }
                    method.invoke(atm, objArr);
                    return true;
                }
            }
        } catch (Throwable th) {
            th = th;
            PrintStream printStream = System.out;
            if (th.getCause() != null) {
                th = th.getCause();
            }
            printStream.println("LOG:front_failed:" + String.valueOf(th));
        }
        return false;
    }

    private static int displayState(int i) {
        try {
            Object invoke = Class.forName("android.hardware.display.DisplayManagerGlobal").getMethod("getInstance", new Class[0]).invoke(null, new Object[0]);
            Object invoke2 = invoke.getClass().getMethod("getDisplayInfo", Integer.TYPE).invoke(invoke, Integer.valueOf(i));
            return invoke2 != null ? invoke2.getClass().getField("state").getInt(invoke2) : 0;
        } catch (Throwable th) {
            return 0;
        }
    }

    private static int topTaskOn(int i) {
        try {
            for (Object obj : (List) getRoots.invoke(atm, new Object[0])) {
                Class<?> cls = obj.getClass();
                if (cls.getField("displayId").getInt(obj) == i) {
                    return cls.getField("taskId").getInt(obj);
                }
            }
            return -1;
        } catch (Throwable th) {
            return -1;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void watchTouches() {
        String[] split = run("getevent", "-i").split("\n");
        int length = split.length;
        String str = null;
        int i = 0;
        String str2 = null;
        while (true) {
            if (i >= length) {
                break;
            }
            String trim = split[i].trim();
            if (!trim.startsWith("add device")) {
                if (trim.startsWith("name:") && trim.contains("Xiaomi_Touch_Input_1")) {
                    str = str2;
                    break;
                }
            } else {
                str2 = trim.substring(trim.indexOf(47));
            }
            i++;
        }
        if (str == null) {
            System.out.println("LOG:no_rear_touch");
            System.out.flush();
            return;
        }
        System.out.println("LOG:rear_touch:" + str);
        System.out.flush();
        try {
            FileInputStream fileInputStream = new FileInputStream(str);
            try {
                byte[] bArr = new byte[1536];
                while (fileInputStream.read(bArr) > 0) {
                    lastTouch = SystemClock.uptimeMillis();
                }
                fileInputStream.close();
            } finally {
            }
        } catch (Throwable th) {
            System.out.println("LOG:touch_stopped:" + String.valueOf(th));
            System.out.flush();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00a5 A[Catch: all -> 0x01ea, TryCatch #0 {all -> 0x01ea, blocks: (B:3:0x001e, B:4:0x0031, B:7:0x003e, B:9:0x0047, B:10:0x0056, B:14:0x006f, B:17:0x0077, B:20:0x0085, B:24:0x008f, B:29:0x009d, B:31:0x00a5, B:33:0x00b4, B:35:0x00bc, B:42:0x00e6, B:46:0x00ed, B:48:0x00f6, B:49:0x011c, B:51:0x0120, B:56:0x012b, B:59:0x01af, B:61:0x01b3, B:64:0x01b9, B:72:0x013d, B:74:0x0141, B:76:0x014a, B:77:0x0172, B:79:0x0181, B:82:0x0083), top: B:2:0x001e }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void watch(java.lang.String r28, int r29) {
        /*
            Method dump skipped, instructions count: 520
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.VeilGuard.watch(java.lang.String, int):void");
    }

    private static void guard(final String str, final int i, boolean z) throws Exception {
        Method method;
        BufferedReader bufferedReader;
        String readLine;
        String readLine2;
        if (str != null) {
            Thread thread = new Thread(new Runnable() { // from class: com.veil.rear.VeilGuard$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    VeilGuard.watch(str, i);
                }
            }, "watch");
            thread.setDaemon(true);
            thread.start();
        }
        if (!z) {
            System.out.println("OK:guard:" + i);
            System.out.flush();
            bufferedReader = new BufferedReader(new InputStreamReader(System.in));
            do {
                try {
                    readLine2 = bufferedReader.readLine();
                    if (readLine2 == null) {
                        break;
                    }
                    if ("home".equals(readLine2.trim())) {
                        homeLeft = true;
                    }
                    if (readLine2.startsWith("back ")) {
                        try {
                            sendKey(Integer.parseInt(readLine2.substring(5).trim()), 4, "KEYCODE_BACK");
                        } catch (Throwable th) {
                        }
                    }
                } finally {
                }
            } while (!"quit".equals(readLine2.trim()));
            bufferedReader.close();
            return;
        }
        Object invoke = Class.forName("android.os.IPowerManager$Stub").getMethod("asInterface", IBinder.class).invoke(null, (IBinder) Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "power"));
        Class<?> cls = Class.forName("android.os.IPowerManager");
        Method[] methods = cls.getMethods();
        int length = methods.length;
        int i2 = 0;
        while (true) {
            if (i2 >= length) {
                method = null;
                break;
            }
            Method method2 = methods[i2];
            Class<?>[] parameterTypes = method2.getParameterTypes();
            if ("acquireWakeLock".equals(method2.getName()) && parameterTypes.length == 8 && parameterTypes[0] == IBinder.class && parameterTypes[6] == Integer.TYPE) {
                method = method2;
                break;
            }
            i2++;
        }
        Binder binder = new Binder();
        if (method != null) {
            method.invoke(invoke, binder, 10, "VeilRear:rear", "com.android.shell", null, null, Integer.valueOf(i), null);
            System.out.println("OK:wakelock:" + i);
        } else {
            System.out.println("LOG:no_display_wakelock");
        }
        System.out.flush();
        wake(i);
        bufferedReader = new BufferedReader(new InputStreamReader(System.in));
        do {
            try {
                readLine = bufferedReader.readLine();
                if (readLine == null) {
                    break;
                }
                if ("wake".equals(readLine.trim())) {
                    wake(i);
                }
                if ("home".equals(readLine.trim())) {
                    homeLeft = true;
                }
                if (readLine.startsWith("back ")) {
                    try {
                        try {
                            sendKey(Integer.parseInt(readLine.substring(5).trim()), 4, "KEYCODE_BACK");
                        } catch (Throwable th2) {
                        }
                    } catch (Throwable th3) {
                    }
                }
            } finally {
            }
        } while (!"quit".equals(readLine.trim()));
        bufferedReader.close();
        if (method != null) {
            try {
                cls.getMethod("releaseWakeLock", IBinder.class, Integer.TYPE).invoke(invoke, binder, 0);
            } catch (Throwable th4) {
            }
        }
    }

    private static String run(String... strArr) {
        StringBuilder sb = new StringBuilder();
        try {
            Process start = new ProcessBuilder(strArr).redirectErrorStream(true).start();
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(start.getInputStream()));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    }
                    sb.append(readLine).append('\n');
                } finally {
                }
            }
            bufferedReader.close();
            start.waitFor();
        } catch (Throwable th) {
            sb.append("ERR:").append(th.getMessage());
        }
        return sb.toString();
    }
}
