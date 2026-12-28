package com.veil.rear;

import android.content.Context;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.RandomAccessFile;
import java.io.StringWriter;
import java.lang.Thread;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
final class Log {
    private static final int FILE_BYTES = 600000;
    private static final int LINE_CHARS = 2000;
    private static volatile File dir;
    private static int repeats;
    private static final ExecutorService WRITER = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: com.veil.rear.Log$$ExternalSyntheticLambda2
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return Log.lambda$static$0(runnable);
        }
    });
    private static final SimpleDateFormat TIME = new SimpleDateFormat("MM-dd HH:mm:ss.SSS", Locale.US);
    private static String last = "";

    static /* synthetic */ Thread lambda$static$0(Runnable runnable) {
        Thread thread = new Thread(runnable, "veil-log");
        thread.setDaemon(true);
        thread.setPriority(1);
        return thread;
    }

    private Log() {
    }

    static synchronized void open(Context context) {
        synchronized (Log.class) {
            if (dir != null) {
                return;
            }
            File file = new File(context.getFilesDir(), "log");
            file.mkdirs();
            dir = file;
            final Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: com.veil.rear.Log$$ExternalSyntheticLambda1
                @Override // java.lang.Thread.UncaughtExceptionHandler
                public final void uncaughtException(Thread thread, Throwable th) {
                    Log.lambda$open$1(defaultUncaughtExceptionHandler, thread, th);
                }
            });
        }
    }

    static /* synthetic */ void lambda$open$1(Thread.UncaughtExceptionHandler uncaughtExceptionHandler, Thread thread, Throwable th) {
        try {
            put("E", "VeilCrash", "thread " + thread.getName() + "\n" + trace(th), 20000);
            flush(1500L);
        } catch (Throwable th2) {
        }
        if (uncaughtExceptionHandler != null) {
            uncaughtExceptionHandler.uncaughtException(thread, th);
        }
    }

    static void i(String str, String str2) {
        android.util.Log.i(str, str2);
        put("I", str, str2, LINE_CHARS);
    }

    static void w(String str, String str2) {
        android.util.Log.w(str, str2);
        put("W", str, str2, LINE_CHARS);
    }

    static void w(String str, String str2, Throwable th) {
        android.util.Log.w(str, str2, th);
        put("W", str, str2 + "\n" + trace(th), 8000);
    }

    static void e(String str, String str2, Throwable th) {
        android.util.Log.e(str, str2, th);
        put("E", str, str2 + "\n" + trace(th), 8000);
    }

    private static String trace(Throwable th) {
        StringWriter stringWriter = new StringWriter();
        th.printStackTrace(new PrintWriter(stringWriter));
        return stringWriter.toString().trim();
    }

    private static void put(String str, String str2, String str3, int i) {
        if (dir == null) {
            return;
        }
        final long currentTimeMillis = System.currentTimeMillis();
        if (str3 == null) {
            str3 = "null";
        } else if (str3.length() > i) {
            str3 = str3.substring(0, i) + "…";
        }
        final String str4 = str + "/" + str2 + " " + str3;
        try {
            WRITER.execute(new Runnable() { // from class: com.veil.rear.Log$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    Log.write(currentTimeMillis, str4);
                }
            });
        } catch (RuntimeException e) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void write(long j, String str) {
        String str2;
        if (str.equals(last)) {
            repeats++;
            return;
        }
        if (repeats > 0) {
            str2 = "    （上一行又重复 " + repeats + " 次）\n";
        } else {
            str2 = "";
        }
        String str3 = str2 + TIME.format(new Date(j)) + " " + str + "\n";
        last = str;
        repeats = 0;
        File file = new File(dir, "veil.log");
        if (file.length() > 600000) {
            file.renameTo(new File(dir, "veil.1.log"));
        }
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file, true);
            try {
                fileOutputStream.write(str3.getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
            } finally {
            }
        } catch (IOException e) {
            android.util.Log.w("Veil", "log file", e);
        }
    }

    private static void flush(long j) {
        try {
            WRITER.submit(new Runnable() { // from class: com.veil.rear.Log$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    Log.lambda$flush$3();
                }
            }).get(j, TimeUnit.MILLISECONDS);
        } catch (Exception e) {
        }
    }

    static /* synthetic */ void lambda$flush$3() {
    }

    static String read(int i) {
        if (dir == null) {
            return "";
        }
        flush(2000L);
        String tail = tail(new File(dir, "veil.log"), i);
        int length = i - tail.length();
        if (length <= 0) {
            return tail;
        }
        return tail(new File(dir, "veil.1.log"), length) + tail;
    }

    private static String tail(File file, int i) {
        try {
            RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
            try {
                long max = Math.max(0L, randomAccessFile.length() - i);
                randomAccessFile.seek(max);
                byte[] bArr = new byte[(int) (randomAccessFile.length() - max)];
                randomAccessFile.readFully(bArr);
                String str = new String(bArr, StandardCharsets.UTF_8);
                if (max != 0) {
                    str = str.substring(str.indexOf(10) + 1);
                }
                randomAccessFile.close();
                return str;
            } finally {
            }
        } catch (IOException e) {
            return "";
        }
    }
}
