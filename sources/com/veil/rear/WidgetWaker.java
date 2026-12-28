package com.veil.rear;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentSender;
import android.media.Image;
import android.media.ImageReader;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import com.veil.rear.ShellDisplay;
import com.veil.rear.Shizuku;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Consumer;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
final class WidgetWaker {
    static final int LINK_WAIT_MS = 30000;
    private static final int LOOK_MS = 20000;
    private static final String NAME = "VeilWaker";
    private static final int PRESS_TRIES = 55;
    private static final String SLOW = "VEIL_SLOW";
    private boolean busy;
    private ShellDisplay display;
    private ImageReader output;
    private final Panel panel;
    private int run;
    private static final String TOP_ONLY = "com.nio.alps";
    private static final String ENDS_WITH_PAGE = "com.chery.exeed";
    private static final Set<String> NEEDED = Set.of("com.zeekrlife.mobile", TOP_ONLY, ENDS_WITH_PAGE);
    private static final Set<String> BY_LINK = Set.of(TOP_ONLY, ENDS_WITH_PAGE);
    private static final Map<String, String> CAR_LINKS = Map.of("com.zeekrlife.mobile", "com.zeekrlife.mobile/com.zeekrlife.main.SchemeFilterActivity -d 'zeekr://app.zeekrlife.com/main/MainActivity?moduleIndex=2&selectIndex=0'", TOP_ONLY, "com.nio.alps/com.nio.alps.main.deeplink.DeepLinkActivity -d 'onvo://page/home?tab=iCar'", ENDS_WITH_PAGE, "com.chery.exeed/com.chery.exeed.SplashActivity -d 'cherye0x://com.chery.exeed?type=MYCAR&from=appwidget'");
    private static final Pattern TASK = Pattern.compile("(?m)^(#\\d+) (\\d+)$");
    private final Handler main = new Handler(Looper.getMainLooper());
    private final List<Consumer<Boolean>> waiting = new ArrayList();
    private String pkg = "";
    private long released = -10000;
    private final Runnable rest = new Runnable() { // from class: com.veil.rear.WidgetWaker$$ExternalSyntheticLambda0
        @Override // java.lang.Runnable
        public final void run() {
            WidgetWaker.this.m322lambda$new$4$comveilrearWidgetWaker();
        }
    };

    private static String carLink(String str, int i) {
        return "am start --display " + i + " -f 0x10000000 -a android.intent.action.VIEW -n " + CAR_LINKS.get(str) + " 2>&1";
    }

    static void carPage(Context context, String str, int i) {
        if (CAR_LINKS.containsKey(str)) {
            Shizuku.Result helper = Shizuku.helper(context, "sh", "-c", waitUp(str) + "sleep 0.5; " + carLink(str, i));
            Log.i(NAME, "car page on " + i + ": " + helper.code + " " + helper.out);
            return;
        }
        if (!"com.lynkco.customer".equals(str)) {
            Log.i(NAME, "car tab of " + str + " on " + i + ": " + Shizuku.helper(context, "carpage", Integer.toString(i), str).out.trim());
        }
    }

    private static String waitUp(String str) {
        return waitUp(str, 24);
    }

    private static String waitUp(String str, int i) {
        return "i=0; until " + up(str) + "; do i=$((i+1)); [ $i -ge " + i + " ] && { echo VEIL_SLOW; exit 1; }; sleep 0.4; done; ";
    }

    static boolean needs(String str) {
        return NEEDED.contains(str);
    }

    static boolean byLink(String str) {
        return BY_LINK.contains(str);
    }

    WidgetWaker(Panel panel) {
        this.panel = panel;
    }

    void wake(final String str, Consumer<Boolean> consumer) {
        if (!needs(str) || byLink(str)) {
            consumer.accept(true);
            return;
        }
        if (this.busy && !str.equals(this.pkg)) {
            close();
        }
        this.waiting.add(consumer);
        if (this.busy) {
            return;
        }
        this.busy = true;
        if (!str.equals(this.pkg)) {
            release();
            this.pkg = str;
        }
        final int i = this.run + 1;
        this.run = i;
        this.main.removeCallbacks(this.rest);
        new Thread(new Runnable() { // from class: com.veil.rear.WidgetWaker$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                WidgetWaker.this.m328lambda$wake$3$comveilrearWidgetWaker(str, i);
            }
        }, "waker").start();
    }

    /* renamed from: lambda$wake$3$com-veil-rear-WidgetWaker, reason: not valid java name */
    /* synthetic */ void m328lambda$wake$3$comveilrearWidgetWaker(final String str, final int i) {
        final boolean z = sh(up(str)).code == 0;
        Matcher matcher = TASK.matcher(z ? "" : sh(task(str)).out);
        final String[] strArr = matcher.find() ? new String[]{matcher.group(1), matcher.group(2)} : new String[0];
        final ShellDisplay.Codes displayCodes = z ? null : this.panel.displayCodes();
        this.main.post(new Runnable() { // from class: com.veil.rear.WidgetWaker$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                WidgetWaker.this.m327lambda$wake$2$comveilrearWidgetWaker(i, z, strArr, displayCodes, str);
            }
        });
    }

    /* renamed from: lambda$wake$2$com-veil-rear-WidgetWaker, reason: not valid java name */
    /* synthetic */ void m327lambda$wake$2$comveilrearWidgetWaker(final int i, boolean z, String[] strArr, ShellDisplay.Codes codes, final String str) {
        if (i != this.run) {
            return;
        }
        if (z) {
            finish(true);
            return;
        }
        boolean z2 = strArr.length == 2;
        if (!z2) {
            release();
        }
        try {
            open(codes, false);
            final int i2 = this.display.id;
            final ComponentName resolveLauncher = this.panel.resolveLauncher(str);
            if (resolveLauncher == null) {
                finish(false);
            } else {
                final String str2 = !z2 ? "start" : strArr[0].equals(new StringBuilder().append("#").append(i2).toString()) ? "resume" : "move " + strArr[1];
                new Thread(new Runnable() { // from class: com.veil.rear.WidgetWaker$$ExternalSyntheticLambda10
                    @Override // java.lang.Runnable
                    public final void run() {
                        WidgetWaker.this.m326lambda$wake$1$comveilrearWidgetWaker(str, resolveLauncher, i2, str2, i);
                    }
                }, "waker").start();
            }
        } catch (Exception e) {
            Log.w(NAME, "display", e);
            finish(false);
        }
    }

    /* renamed from: lambda$wake$1$com-veil-rear-WidgetWaker, reason: not valid java name */
    /* synthetic */ void m326lambda$wake$1$comveilrearWidgetWaker(String str, ComponentName componentName, int i, String str2, final int i2) {
        long elapsedRealtime = SystemClock.elapsedRealtime();
        final Shizuku.Result sh = sh(script(str, componentName.flattenToString(), i, str2));
        Log.i(NAME, str2 + " " + str + " on " + i + ": " + sh.code + " in " + (SystemClock.elapsedRealtime() - elapsedRealtime) + " ms " + sh.out);
        this.main.post(new Runnable() { // from class: com.veil.rear.WidgetWaker$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                WidgetWaker.this.m325lambda$wake$0$comveilrearWidgetWaker(i2, sh);
            }
        });
    }

    /* renamed from: lambda$wake$0$com-veil-rear-WidgetWaker, reason: not valid java name */
    /* synthetic */ void m325lambda$wake$0$comveilrearWidgetWaker(int i, Shizuku.Result result) {
        if (i == this.run) {
            finish(result.code == 0);
        }
    }

    private void finish(boolean z) {
        this.busy = false;
        ArrayList arrayList = new ArrayList(this.waiting);
        this.waiting.clear();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((Consumer) it.next()).accept(Boolean.valueOf(z));
        }
        this.main.postDelayed(this.rest, 20000L);
    }

    /* renamed from: lambda$new$4$com-veil-rear-WidgetWaker, reason: not valid java name */
    /* synthetic */ void m322lambda$new$4$comveilrearWidgetWaker() {
        if (this.display == null || this.busy) {
            return;
        }
        if (!byLink(this.pkg)) {
            this.display.setSurface(null);
        } else {
            release();
            this.pkg = "";
        }
    }

    void open(String str, IntentSender intentSender, Intent intent) {
        open(str, intentSender, intent, true);
    }

    void look(String str, IntentSender intentSender, Intent intent) {
        open(str, intentSender, intent, false);
    }

    private void open(final String str, final IntentSender intentSender, final Intent intent, final boolean z) {
        close();
        final boolean equals = ENDS_WITH_PAGE.equals(str);
        final boolean z2 = equals && SystemClock.elapsedRealtime() - this.released < 2000;
        this.pkg = str;
        final int i = this.run;
        new Thread(new Runnable() { // from class: com.veil.rear.WidgetWaker$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                WidgetWaker.this.m324lambda$open$6$comveilrearWidgetWaker(str, z2, z, equals, i, intentSender, intent);
            }
        }, "waker").start();
    }

    /* renamed from: lambda$open$6$com-veil-rear-WidgetWaker, reason: not valid java name */
    /* synthetic */ void m324lambda$open$6$comveilrearWidgetWaker(final String str, boolean z, final boolean z2, boolean z3, final int i, final IntentSender intentSender, final Intent intent) {
        String str2;
        final ShellDisplay.Codes displayCodes = this.panel.displayCodes();
        if (z2) {
            str2 = "";
        } else {
            str2 = "echo \"$a\" | awk '/^Display #/{d=$2} /topResumedActivity=/&&d==\"#0\"&&index($0,\" u0 " + str + "/\"){f=1} END{exit !f}' && { echo VEIL_IN_USE; exit 0; }; ";
        }
        final Shizuku.Result sh = sh("p=$(pidof " + str + "); n=" + (z ? 1 : 0) + "; a=$(dumpsys activity activities); " + str2 + "for t in $(echo \"$a\" | sed -n 's/.*Task{[^ ]* #\\([0-9]*\\) type=standard A=[0-9]*:" + str.replace(".", "\\.") + " U=0 .*/\\1/p' | sort -u); do am stack remove $t; n=1; done" + (z3 ? "; [ $n = 1 ] && for i in $(seq 20); do for x in $p; do [ -d /proc/$x ] || { sleep 0.3; echo VEIL_ENDED $i; break 2; }; done; sleep 0.2; done; true" : ""));
        KeepAlive.letOpen(this.panel.getApplicationContext(), str);
        this.main.post(new Runnable() { // from class: com.veil.rear.WidgetWaker$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                WidgetWaker.this.m323lambda$open$5$comveilrearWidgetWaker(i, sh, displayCodes, z2, str, intentSender, intent);
            }
        });
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x006d A[Catch: Exception -> 0x001e, TRY_LEAVE, TryCatch #0 {Exception -> 0x001e, blocks: (B:23:0x0014, B:8:0x0021, B:10:0x006d), top: B:22:0x0014 }] */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0083  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0087  */
    /* renamed from: lambda$open$5$com-veil-rear-WidgetWaker, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m323lambda$open$5$comveilrearWidgetWaker(int r2, com.veil.rear.Shizuku.Result r3, com.veil.rear.ShellDisplay.Codes r4, boolean r5, java.lang.String r6, android.content.IntentSender r7, android.content.Intent r8) {
        /*
            r1 = this;
            int r0 = r1.run
            if (r2 != r0) goto L8d
            java.lang.String r2 = r3.out
            java.lang.String r0 = "VEIL_IN_USE"
            boolean r2 = r2.contains(r0)
            if (r2 == 0) goto L10
            goto L8d
        L10:
            java.lang.String r2 = "VeilWaker"
            if (r5 == 0) goto L20
            java.lang.String r0 = "com.nio.alps"
            boolean r0 = r0.equals(r6)     // Catch: java.lang.Exception -> L1e
            if (r0 == 0) goto L20
            r0 = 1
            goto L21
        L1e:
            r3 = move-exception
            goto L71
        L20:
            r0 = 0
        L21:
            r1.open(r4, r0)     // Catch: java.lang.Exception -> L1e
            android.os.IBinder r4 = com.veil.rear.Shizuku.shellBinder()     // Catch: java.lang.Exception -> L1e
            com.veil.rear.ShellDisplay r0 = r1.display     // Catch: java.lang.Exception -> L1e
            int r0 = r0.id     // Catch: java.lang.Exception -> L1e
            com.veil.rear.ShellDisplay.send(r4, r7, r8, r0)     // Catch: java.lang.Exception -> L1e
            com.veil.rear.ShellDisplay r4 = r1.display     // Catch: java.lang.Exception -> L1e
            int r4 = r4.id     // Catch: java.lang.Exception -> L1e
            java.lang.String r3 = r3.out     // Catch: java.lang.Exception -> L1e
            r7 = 10
            r8 = 32
            java.lang.String r3 = r3.replace(r7, r8)     // Catch: java.lang.Exception -> L1e
            java.lang.String r3 = r3.trim()     // Catch: java.lang.Exception -> L1e
            java.lang.StringBuilder r7 = new java.lang.StringBuilder     // Catch: java.lang.Exception -> L1e
            r7.<init>()     // Catch: java.lang.Exception -> L1e
            java.lang.String r8 = "link of "
            java.lang.StringBuilder r7 = r7.append(r8)     // Catch: java.lang.Exception -> L1e
            java.lang.StringBuilder r6 = r7.append(r6)     // Catch: java.lang.Exception -> L1e
            java.lang.String r7 = " on "
            java.lang.StringBuilder r6 = r6.append(r7)     // Catch: java.lang.Exception -> L1e
            java.lang.StringBuilder r4 = r6.append(r4)     // Catch: java.lang.Exception -> L1e
            java.lang.String r6 = " "
            java.lang.StringBuilder r4 = r4.append(r6)     // Catch: java.lang.Exception -> L1e
            java.lang.StringBuilder r3 = r4.append(r3)     // Catch: java.lang.Exception -> L1e
            java.lang.String r3 = r3.toString()     // Catch: java.lang.Exception -> L1e
            com.veil.rear.Log.i(r2, r3)     // Catch: java.lang.Exception -> L1e
            if (r5 == 0) goto L70
            r1.answerPrompts()     // Catch: java.lang.Exception -> L1e
        L70:
            goto L76
        L71:
            java.lang.String r4 = "link"
            com.veil.rear.Log.w(r2, r4, r3)
        L76:
            android.os.Handler r2 = r1.main
            java.lang.Runnable r3 = r1.rest
            r2.removeCallbacks(r3)
            android.os.Handler r2 = r1.main
            java.lang.Runnable r3 = r1.rest
            if (r5 == 0) goto L87
            r4 = 35000(0x88b8, double:1.72923E-319)
            goto L89
        L87:
            r4 = 20000(0x4e20, double:9.8813E-320)
        L89:
            r2.postDelayed(r3, r4)
            return
        L8d:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.veil.rear.WidgetWaker.m323lambda$open$5$comveilrearWidgetWaker(int, com.veil.rear.Shizuku$Result, com.veil.rear.ShellDisplay$Codes, boolean, java.lang.String, android.content.IntentSender, android.content.Intent):void");
    }

    void answerPrompts() {
        if (this.display == null) {
            return;
        }
        final int i = this.run;
        final int i2 = this.display.id;
        final String str = this.pkg;
        new Thread(new Runnable() { // from class: com.veil.rear.WidgetWaker$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                WidgetWaker.this.m321lambda$answerPrompts$9$comveilrearWidgetWaker(i, i2, str);
            }
        }, "prompts").start();
    }

    /* renamed from: lambda$answerPrompts$9$com-veil-rear-WidgetWaker, reason: not valid java name */
    /* synthetic */ void m321lambda$answerPrompts$9$comveilrearWidgetWaker(final int i, int i2, String str) {
        Shizuku.helperLines(this.panel.getApplicationContext(), new Consumer() { // from class: com.veil.rear.WidgetWaker$$ExternalSyntheticLambda9
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                WidgetWaker.this.m320lambda$answerPrompts$8$comveilrearWidgetWaker(i, (String) obj);
            }
        }, "prompt", String.valueOf(i2), str, "press", "15000");
    }

    /* renamed from: lambda$answerPrompts$8$com-veil-rear-WidgetWaker, reason: not valid java name */
    /* synthetic */ void m320lambda$answerPrompts$8$comveilrearWidgetWaker(final int i, final String str) {
        Log.i(NAME, "prompt " + str);
        if (str.startsWith("TELL:")) {
            this.main.post(new Runnable() { // from class: com.veil.rear.WidgetWaker$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    WidgetWaker.this.m319lambda$answerPrompts$7$comveilrearWidgetWaker(i, str);
                }
            });
        }
    }

    /* renamed from: lambda$answerPrompts$7$com-veil-rear-WidgetWaker, reason: not valid java name */
    /* synthetic */ void m319lambda$answerPrompts$7$comveilrearWidgetWaker(int i, String str) {
        if (i == this.run) {
            this.panel.promptOpen(str.substring(5));
        }
    }

    void answered() {
        if (byLink(this.pkg)) {
            this.main.removeCallbacks(this.rest);
            this.main.postDelayed(this.rest, 2000L);
        }
    }

    private void open(ShellDisplay.Codes codes, boolean z) throws Exception {
        if (codes == null) {
            throw new IllegalStateException("codes");
        }
        if (this.display != null) {
            this.display.setSurface(this.output.getSurface());
            return;
        }
        this.output = ImageReader.newInstance(608, 1324, 1, 3);
        this.output.setOnImageAvailableListener(new ImageReader.OnImageAvailableListener() { // from class: com.veil.rear.WidgetWaker$$ExternalSyntheticLambda3
            @Override // android.media.ImageReader.OnImageAvailableListener
            public final void onImageAvailable(ImageReader imageReader) {
                WidgetWaker.lambda$open$10(imageReader);
            }
        }, this.main);
        this.display = ShellDisplay.create(Shizuku.shellBinder(), codes, NAME, 608, 1324, 259, this.output.getSurface(), 30, z);
    }

    static /* synthetic */ void lambda$open$10(ImageReader imageReader) {
        try {
            Image acquireLatestImage = imageReader.acquireLatestImage();
            if (acquireLatestImage != null) {
                acquireLatestImage.close();
            }
        } catch (IllegalStateException e) {
        }
    }

    private void release() {
        this.main.removeCallbacks(this.rest);
        if (this.display != null) {
            try {
                this.released = SystemClock.elapsedRealtime();
                this.display.release();
            } catch (RuntimeException e) {
            }
        }
        if (this.output != null) {
            this.output.close();
        }
        this.display = null;
        this.output = null;
    }

    void close() {
        this.run++;
        this.busy = false;
        ArrayList arrayList = new ArrayList(this.waiting);
        this.waiting.clear();
        release();
        this.pkg = "";
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((Consumer) it.next()).accept(false);
        }
    }

    private Shizuku.Result sh(String str) {
        return Shizuku.helper(this.panel.getApplicationContext(), "sh", "-c", str);
    }

    private static String up(String str) {
        return "dumpsys activity activities | grep 'topResumedActivity=.* u0 " + str.replace(".", "\\.") + "/' | grep -qv Splash";
    }

    private static String task(String str) {
        return "dumpsys activity activities | awk '/^Display #/{d=$2} /\\* Hist /{h=index($0,\" u0 " + str + "/\")?$0:\"\"} /app=ProcessRecord/&&h!=\"\"&&!f{if(match(h,/ t[0-9]+/)){print d,substr(h,RSTART+2,RLENGTH-2);f=1}}'";
    }

    private static String script(String str, String str2, int i, String str3) {
        String str4;
        String str5 = "";
        if (CAR_LINKS.containsKey(str)) {
            str4 = "sleep 0.5; " + carLink(str, i) + "; sleep 1; " + waitUp(str, PRESS_TRIES);
        } else {
            str4 = "";
        }
        String str6 = "s(){ o=$(am start --display " + i + " -f $1 -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n '" + str2 + "' 2>&1); case \"$o\" in *Error*|*Exception*) echo \"$o\"; exit 1;; esac; }; w(){ i=0; until " + up(str) + "; do i=$((i+1)); [ $i -ge $1 ] && return 1; sleep 0.4; done; }; old(){ dumpsys activity activities | awk '/^Display #/{d=$2} /\\* Hist /&&index($0,\" u0 " + str + "/\")&&match($0,/ t[0-9]+/){t=substr($0,RSTART+2,RLENGTH-2); if(d==\"#" + i + "\")m[t]=1; else o[t]=1} END{for(t in o)if(!(t in m))print t}'; }; up(){ w 24 && return 0; t=$(old); if [ -n \"$t\" ]; then echo VEIL_AGAIN; for x in $t; do am stack remove $x; done; sleep 0.5; s 0x18800000; fi; w 55 && return 0; echo VEIL_SLOW; exit 1; }; ";
        String str7 = "input -d " + i + " keyevent KEYCODE_WAKEUP; ";
        if (str3.equals("start")) {
            return str6 + str7 + "s 0x18800000; up; " + str4 + "sleep 1";
        }
        if (str3.startsWith("move ")) {
            str5 = "cmd activity display move-stack " + str3.substring(5) + " " + i + "; ";
        }
        return str6 + str7 + str5 + "w 6 && { sleep 0.3; exit 0; }; s 0x10800000; up; sleep 0.5";
    }
}
