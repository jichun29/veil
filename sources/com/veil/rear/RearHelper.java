package com.veil.rear;

import android.content.ComponentName;
import android.os.IBinder;
import android.os.SystemClock;
import android.view.InputEvent;
import android.view.MotionEvent;
import java.io.DataInputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public class RearHelper {
    private static final String LYNK = "com.lynkco.customer";
    private static Object atm;
    private static Method moveRoot;
    private static Method rootTasks;

    public static void main(String[] strArr) throws Exception {
        boolean z = false;
        r0 = false;
        boolean z2 = false;
        z = false;
        if ("debug-screen".equals(strArr[0])) {
            System.out.println("OK:" + DebugSnapshot.screen(Integer.parseInt(strArr[1]), strArr[2]));
            System.exit(0);
            return;
        }
        if ("overlay".equals(strArr[0])) {
            System.exit(new ProcessBuilder("appops", "set", strArr[1], "SYSTEM_ALERT_WINDOW", "allow").inheritIO().start().waitFor());
        }
        if ("debug-tree".equals(strArr[0]) || "debug-capture".equals(strArr[0])) {
            UiDump.debugImage = "debug-capture".equals(strArr[0]);
            UiDump.debugOnly = true;
            UiDump.run(Integer.parseInt(strArr[1]), strArr[2]);
            return;
        }
        if ("guard".equals(strArr[0]) || "front".equals(strArr[0])) {
            VeilGuard.main(strArr);
            return;
        }
        if ("codes".equals(strArr[0])) {
            Class<?> cls = Class.forName("android.hardware.display.IDisplayManager$Stub");
            StringBuilder sb = new StringBuilder("OK:codes");
            String[] strArr2 = {"createVirtualDisplay", "setVirtualDisplaySurface", "releaseVirtualDisplay"};
            for (int i = 0; i < 3; i++) {
                Field declaredField = cls.getDeclaredField("TRANSACTION_" + strArr2[i]);
                declaredField.setAccessible(true);
                sb.append(':').append(declaredField.getInt(null));
            }
            System.out.println(sb);
            return;
        }
        if ("carpage".equals(strArr[0])) {
            UiDump.carPage(Integer.parseInt(strArr[1]), strArr[2]);
            return;
        }
        if ("prompt".equals(strArr[0])) {
            UiDump.prompts(Integer.parseInt(strArr[1]), strArr[2], "press".equals(strArr[3]), Long.parseLong(strArr[4]));
            return;
        }
        if ("ui".equals(strArr[0])) {
            UiDump.run(Integer.parseInt(strArr[1]), strArr.length > 2 ? strArr[2] : null);
            System.exit(0);
        }
        if ("lend".equals(strArr[0])) {
            int parseInt = Integer.parseInt(strArr[1]);
            if (strArr.length > 2 && "hide".equals(strArr[2])) {
                z2 = true;
            }
            lend(parseInt, z2);
            return;
        }
        if ("fresh".equals(strArr[0])) {
            fresh(strArr[1]);
            System.out.println("OK:fresh");
            return;
        }
        if ("keep".equals(strArr[0])) {
            keep(Integer.parseInt(strArr[1]), strArr[2]);
            return;
        }
        if ("touch".equals(strArr[0])) {
            streamTouch(Integer.parseInt(strArr[1]));
            return;
        }
        if ("vehicle".equals(strArr[0]) || "restore".equals(strArr[0])) {
            int parseInt2 = Integer.parseInt(strArr[1]);
            boolean equals = "restore".equals(strArr[0]);
            if (strArr.length > 2 && "hide".equals(strArr[2])) {
                z = true;
            }
            launchVehicle(parseInt2, equals, z);
            return;
        }
        System.exit(new ProcessBuilder((List<String>) Arrays.asList(strArr)).inheritIO().start().waitFor());
    }

    private static void initAtm() throws Exception {
        if (atm != null) {
            return;
        }
        atm = Class.forName("android.app.IActivityTaskManager$Stub").getMethod("asInterface", IBinder.class).invoke(null, Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "activity_task"));
        Class<?> cls = Class.forName("android.app.IActivityTaskManager");
        rootTasks = cls.getMethod("getAllRootTaskInfos", new Class[0]);
        moveRoot = cls.getMethod("moveRootTaskToDisplay", Integer.TYPE, Integer.TYPE);
    }

    static String debugActivity(int i) throws Exception {
        ComponentName componentName;
        initAtm();
        for (Object obj : (List) rootTasks.invoke(atm, new Object[0])) {
            Class<?> cls = obj.getClass();
            if (cls.getField("displayId").getInt(obj) == i && cls.getField("visible").getBoolean(obj) && (componentName = (ComponentName) cls.getField("topActivity").get(obj)) != null) {
                return componentName.flattenToString();
            }
        }
        throw new IllegalStateException("未找到前台页面");
    }

    private static int[] lynkTask() throws Exception {
        for (Object obj : (List) rootTasks.invoke(atm, new Object[0])) {
            Class<?> cls = obj.getClass();
            ComponentName componentName = (ComponentName) cls.getField("topActivity").get(obj);
            if (componentName != null && LYNK.equals(componentName.getPackageName())) {
                return new int[]{cls.getField("taskId").getInt(obj), cls.getField("displayId").getInt(obj), cls.getField("visible").getBoolean(obj)};
            }
        }
        return null;
    }

    private static boolean displayExists(int i) {
        try {
            Object invoke = Class.forName("android.hardware.display.DisplayManagerGlobal").getMethod("getInstance", new Class[0]).invoke(null, new Object[0]);
            return invoke.getClass().getMethod("getDisplayInfo", Integer.TYPE).invoke(invoke, Integer.valueOf(i)) != null;
        } catch (Throwable th) {
            return false;
        }
    }

    private static void removeTasks(String str, int i) throws Exception {
        Method method = Class.forName("android.app.IActivityTaskManager").getMethod("removeTask", Integer.TYPE);
        for (Object obj : (List) rootTasks.invoke(atm, new Object[0])) {
            Class<?> cls = obj.getClass();
            ComponentName componentName = (ComponentName) cls.getField("topActivity").get(obj);
            if (componentName != null && str.equals(componentName.getPackageName()) && cls.getField("displayId").getInt(obj) == i) {
                method.invoke(atm, Integer.valueOf(cls.getField("taskId").getInt(obj)));
            }
        }
    }

    private static void waitDead(String str, long j) throws Exception {
        long uptimeMillis = SystemClock.uptimeMillis() + j;
        while (SystemClock.uptimeMillis() < uptimeMillis) {
            Process start = new ProcessBuilder("pidof", str).start();
            String trim = new String(start.getInputStream().readAllBytes()).trim();
            start.waitFor();
            if (trim.isEmpty()) {
                return;
            } else {
                Thread.sleep(60L);
            }
        }
    }

    private static void fresh(String str) throws Exception {
        initAtm();
        for (Object obj : (List) rootTasks.invoke(atm, new Object[0])) {
            Class<?> cls = obj.getClass();
            ComponentName componentName = (ComponentName) cls.getField("topActivity").get(obj);
            if (componentName != null && str.equals(componentName.getPackageName()) && cls.getField("displayId").getInt(obj) == 0) {
                return;
            }
        }
        new ProcessBuilder("am", "force-stop", "--user", "0", str).start().waitFor();
        waitDead(str, 1500L);
    }

    private static void openOnMain() throws Exception {
        new ProcessBuilder("am", "start", "-W", "--user", "0", "--display", "0", "-n", "com.lynkco.customer/com.geely.lynkco.main.activity.LynkCoEntranceActivity").redirectErrorStream(true).start().waitFor();
    }

    private static void lend(int i, boolean z) throws Exception {
        boolean z2;
        initAtm();
        int[] lynkTask = lynkTask();
        long j = 2500;
        if (lynkTask != null && lynkTask[1] != 0) {
            removeTasks(LYNK, lynkTask[1]);
            waitDead(LYNK, 2500L);
        }
        openOnMain();
        System.out.println("OK:lent");
        System.out.flush();
        Log.i("LynkLend", "opened on the main screen" + (i > 1 ? ", cast " + i + " waits" : ""));
        if (i <= 1) {
            return;
        }
        long uptimeMillis = SystemClock.uptimeMillis();
        long j2 = 0;
        long j3 = 0;
        while (true) {
            Thread.sleep(300L);
            long uptimeMillis2 = SystemClock.uptimeMillis();
            if (!displayExists(i)) {
                Log.i("LynkLend", "cast ended");
                return;
            }
            if (uptimeMillis2 - uptimeMillis >= j) {
                int[] lynkTask2 = lynkTask();
                if (lynkTask2 != null && lynkTask2[1] == i) {
                    return;
                }
                z2 = lynkTask2 == null;
                if (!z2) {
                    j2 = 0;
                } else if (j2 == 0) {
                    j2 = uptimeMillis2;
                }
                boolean z3 = !z2 && lynkTask2[2] == 0;
                if (!z3) {
                    j3 = 0;
                } else if (j3 == 0) {
                    j3 = uptimeMillis2;
                }
                if ((!z2 || uptimeMillis2 - j2 <= 500) && (!z3 || uptimeMillis2 - j3 <= 600)) {
                    j = 2500;
                }
            }
        }
        Log.i("LynkLend", (z2 ? "closed" : "left") + " on the main screen: back to the cast");
        if (!z2) {
            removeTasks(LYNK, 0);
        }
        waitDead(LYNK, 2500L);
        try {
            launchVehicle(i, false, z);
        } catch (Throwable th) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:65:0x0172, code lost:
    
        if (r14 < 0) goto L68;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x0174, code lost:
    
        com.veil.rear.RearHelper.moveRoot.invoke(com.veil.rear.RearHelper.atm, java.lang.Integer.valueOf(r14), java.lang.Integer.valueOf(r24));
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x0187, code lost:
    
        if (r14 < 0) goto L70;
     */
    /* JADX WARN: Code restructure failed: missing block: B:68:0x0189, code lost:
    
        r2 = " moved back to ";
     */
    /* JADX WARN: Code restructure failed: missing block: B:69:0x018e, code lost:
    
        com.veil.rear.Log.i("LynkKeep", r25 + r2 + r24);
        r0 = java.lang.System.out;
     */
    /* JADX WARN: Code restructure failed: missing block: B:70:0x01a8, code lost:
    
        if (r14 < 0) goto L74;
     */
    /* JADX WARN: Code restructure failed: missing block: B:71:0x01aa, code lost:
    
        r4 = "OK:returned";
     */
    /* JADX WARN: Code restructure failed: missing block: B:72:0x01ac, code lost:
    
        r0.println(r4);
        java.lang.System.out.flush();
     */
    /* JADX WARN: Code restructure failed: missing block: B:73:0x01b4, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:75:0x018c, code lost:
    
        r2 = " to be started again on ";
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static void keep(int r24, java.lang.String r25) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 449
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.RearHelper.keep(int, java.lang.String):void");
    }

    private static void streamTouch(int i) throws Exception {
        boolean z;
        if (i <= 1) {
            throw new IllegalArgumentException();
        }
        Class<?> cls = Class.forName("android.hardware.input.InputManagerGlobal");
        Object invoke = cls.getMethod("getInstance", new Class[0]).invoke(null, new Object[0]);
        Method method = cls.getMethod("injectInputEvent", InputEvent.class, Integer.TYPE);
        Method method2 = InputEvent.class.getMethod("setDisplayId", Integer.TYPE);
        DataInputStream dataInputStream = new DataInputStream(System.in);
        long j = 0;
        int i2 = 0;
        while (true) {
            int read = dataInputStream.read();
            if (read < 0) {
                return;
            }
            long readLong = dataInputStream.readLong();
            float readFloat = dataInputStream.readFloat();
            float readFloat2 = dataInputStream.readFloat();
            if (read == 0) {
                i2 = 0;
                j = readLong;
            }
            MotionEvent obtain = MotionEvent.obtain(j, readLong, read, readFloat, readFloat2, 0);
            obtain.setSource(4098);
            method2.invoke(obtain, Integer.valueOf(i));
            boolean booleanValue = ((Boolean) method.invoke(invoke, obtain, 0)).booleanValue();
            obtain.recycle();
            if (read == 2) {
                i2++;
            }
            if (read == 2) {
                z = true;
                if (i2 != 1) {
                }
            } else {
                z = true;
            }
            Log.i("LynkTouch", "action=" + read + " sent=" + booleanValue + " moves=" + i2 + " delay=" + (SystemClock.uptimeMillis() - readLong));
        }
    }

    private static void launchVehicle(int i, boolean z, boolean z2) throws Exception {
        String str;
        String str2;
        String str3;
        if (i <= 1) {
            throw new IllegalArgumentException("Invalid display");
        }
        Object invoke = Class.forName("android.app.IActivityTaskManager$Stub").getMethod("asInterface", IBinder.class).invoke(null, Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "activity_task"));
        Class<?> cls = Class.forName("android.app.IActivityTaskManager");
        Method method = cls.getMethod("getAllRootTaskInfos", new Class[0]);
        Method method2 = cls.getMethod("moveRootTaskToDisplay", Integer.TYPE, Integer.TYPE);
        String str4 = "displayId";
        String str5 = "topActivity";
        if (z) {
            for (Object obj : (List) method.invoke(invoke, new Object[0])) {
                Class<?> cls2 = obj.getClass();
                ComponentName componentName = (ComponentName) cls2.getField("topActivity").get(obj);
                if (componentName != null && LYNK.equals(componentName.getPackageName()) && componentName.getClassName().endsWith("LynkCoTabMainActivity")) {
                    int i2 = cls2.getField("displayId").getInt(obj);
                    if (i2 == i) {
                        Log.i("LynkMove", "Reused virtual display " + i);
                        return;
                    } else if (i2 == 0) {
                        method2.invoke(invoke, Integer.valueOf(cls2.getField("taskId").getInt(obj)), Integer.valueOf(i));
                        Log.i("LynkMove", "Reused existing vehicle task on " + i);
                        return;
                    }
                }
            }
            System.exit(1);
        }
        long elapsedRealtime = SystemClock.elapsedRealtime();
        ProcessBuilder inheritIO = new ProcessBuilder("am", "start", "--display", String.valueOf(i), "--activity-no-animation", "-f", z2 ? "0x10800000" : "0x10000000", "--ei", "CurrentIndex", "2", "-n", LYNK + "/com.geely.lynkco.main.activity.LynkCoEntranceActivity").inheritIO();
        Process start = inheritIO.start();
        Log.i("LynkMove", "Cold launch on " + i);
        long j = 0;
        int i3 = 0;
        int i4 = 0;
        while (SystemClock.elapsedRealtime() - elapsedRealtime < 8000) {
            ProcessBuilder processBuilder = inheritIO;
            int i5 = i4;
            Iterator it = ((List) method.invoke(invoke, new Object[0])).iterator();
            boolean z3 = false;
            boolean z4 = false;
            while (it.hasNext()) {
                Object next = it.next();
                Method method3 = method;
                Class<?> cls3 = next.getClass();
                Iterator it2 = it;
                ComponentName componentName2 = (ComponentName) cls3.getField(str5).get(next);
                if (componentName2 != null) {
                    str2 = str5;
                    if (LYNK.equals(componentName2.getPackageName())) {
                        int i6 = cls3.getField(str4).getInt(next);
                        if (i6 == 0) {
                            str3 = str4;
                            if (cls3.getField("visible").getBoolean(next)) {
                                method2.invoke(invoke, Integer.valueOf(cls3.getField("taskId").getInt(next)), Integer.valueOf(i));
                                Log.i("LynkMove", "Moved at " + (SystemClock.elapsedRealtime() - elapsedRealtime) + " ms");
                                method = method3;
                                it = it2;
                                str5 = str2;
                                str4 = str3;
                                z3 = true;
                            }
                        } else {
                            str3 = str4;
                        }
                        if (i6 == i && componentName2.getClassName().endsWith("LynkCoTabMainActivity")) {
                            z4 = true;
                        }
                        method = method3;
                        it = it2;
                        str5 = str2;
                        str4 = str3;
                        z3 = true;
                    } else {
                        str = str4;
                    }
                } else {
                    str = str4;
                    str2 = str5;
                }
                method = method3;
                it = it2;
                str5 = str2;
                str4 = str;
            }
            Method method4 = method;
            String str6 = str4;
            String str7 = str5;
            long elapsedRealtime2 = SystemClock.elapsedRealtime();
            if (z3 || start.isAlive()) {
                j = 0;
            } else if (j == 0) {
                j = elapsedRealtime2;
            } else if (elapsedRealtime2 - j > 700 && i3 < 3) {
                i3++;
                Process start2 = processBuilder.start();
                Log.i("LynkMove", "Its page is gone, start again");
                elapsedRealtime = elapsedRealtime2;
                start = start2;
                j = 0;
            }
            i4 = z4 ? i5 + 1 : 0;
            if (i4 >= 10 && !start.isAlive() && start.exitValue() == 0) {
                return;
            }
            Thread.sleep(z4 ? 45L : 16L);
            inheritIO = processBuilder;
            method = method4;
            str5 = str7;
            str4 = str6;
        }
        throw new IllegalStateException("爱车页面未进入虚拟屏");
    }
}
