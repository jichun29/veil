.class public Lcom/veil/rear/LogExport;
.super Ljava/lang/Object;
.source "LogExport.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static volatile working:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .registers 1

    sget-object v0, Lcom/veil/rear/LogExport;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputworking(Z)V
    .registers 1

    sput-boolean p0, Lcom/veil/rear/LogExport;->working:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smbuildReport(Lcom/veil/rear/Panel;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/veil/rear/LogExport;->buildReport(Lcom/veil/rear/Panel;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smshareFile(Landroid/app/Activity;Ljava/io/File;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/veil/rear/LogExport;->shareFile(Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smstartExport(Lcom/veil/rear/Panel;Z)V
    .registers 2

    invoke-static {p0, p1}, Lcom/veil/rear/LogExport;->startExport(Lcom/veil/rear/Panel;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/veil/rear/LogExport;->MAIN:Landroid/os/Handler;

    .line 33
    const/4 v0, 0x0

    sput-boolean v0, Lcom/veil/rear/LogExport;->working:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ask(Lcom/veil/rear/Panel;)V
    .registers 11

    .line 36
    if-eqz p0, :cond_5a

    invoke-virtual {p0}, Lcom/veil/rear/Panel;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_5a

    .line 37
    :cond_9
    invoke-static {p0}, Lcom/veil/rear/VeilConfig;->qqGroup(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 38
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2d

    .line 39
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\n\n\u5f53\u524d QQ \u7fa4\u53f7\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff08\u5bfc\u51fa\u540e\u628a\u65e5\u5fd7\u6587\u4ef6\u53d1\u8fdb\u7fa4\u7ed9\u7ba1\u7406\u5458\u5373\u53ef\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2f

    .line 40
    :cond_2d
    const-string v0, "\n\nQQ \u7fa4\u53f7\u5373\u5c06\u516c\u5e03\uff1b\u73b0\u5728\u53ef\u4ee5\u628a\u65e5\u5fd7\u6587\u4ef6\u53d1\u7ed9\u7ef4\u62a4\u8005\uff0c\u6216\u5148\u590d\u5236\u6587\u672c\u5907\u7528\u3002"

    .line 41
    :goto_2f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4f1a\u751f\u6210\u672c\u5730\u8bca\u65ad\u65e5\u5fd7\u6587\u4ef6\uff0c\u5305\u542b Veil \u8fd0\u884c\u65e5\u5fd7\u3001\u8fd1\u671f\u7cfb\u7edf\u65e5\u5fd7\u3001\u624b\u673a\u578b\u53f7\u4e0e\u7cfb\u7edf\u7248\u672c\u3001APP \u7248\u672c\u4e0e\u5f53\u524d\u9884\u8bbe\u3002\u624b\u673a\u53f7\u3001\u8f66\u67b6\u53f7\u3001\u4ee4\u724c\u7b49\u4f1a\u81ea\u52a8\u9690\u53bb\u3002\n\n\u65e5\u5fd7\u53ea\u4fdd\u5b58\u5728\u672c\u673a\uff0c\u7531\u4f60\u4e3b\u52a8\u53d1\u9001\u7ed9\u7ba1\u7406\u5458\uff0c\u4e0d\u518d\u4e0a\u4f20\u5230\u4efb\u4f55\u670d\u52a1\u5668\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 44
    new-instance v5, Lcom/veil/rear/LogExport$1;

    invoke-direct {v5, p0}, Lcom/veil/rear/LogExport$1;-><init>(Lcom/veil/rear/Panel;)V

    new-instance v7, Lcom/veil/rear/LogExport$2;

    invoke-direct {v7, p0}, Lcom/veil/rear/LogExport$2;-><init>(Lcom/veil/rear/Panel;)V

    const-string v8, "\u53d6\u6d88"

    const/4 v9, 0x0

    const-string v2, "\u4e0a\u62a5\u65e5\u5fd7"

    const-string v4, "\u751f\u6210\u5e76\u5206\u4eab\u65e5\u5fd7\u6587\u4ef6"

    const-string v6, "\u4ec5\u590d\u5236\u65e5\u5fd7\u6587\u672c"

    move-object v1, p0

    invoke-static/range {v1 .. v9}, Lcom/veil/rear/VeilUI;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/app/Dialog;

    .line 52
    return-void

    .line 36
    :cond_5a
    :goto_5a
    return-void
.end method

.method private static buildReport(Lcom/veil/rear/Panel;)Ljava/lang/String;
    .registers 10

    .line 145
    const-string v0, " ("

    const-string v1, ""

    const-string v2, ")\n"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 146
    const-string v4, "Veil \u8bca\u65ad\u65e5\u5fd7\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    const-string v4, "\u65f6\u95f4: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v6, "yyyy-MM-dd HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 149
    :try_start_33
    invoke-virtual {p0}, Lcom/veil/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {p0}, Lcom/veil/rear/Panel;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 150
    const-string v6, "\u7248\u672c: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_5b} :catch_5c

    goto :goto_5d

    .line 151
    :catch_5c
    move-exception v4

    :goto_5d
    nop

    .line 152
    const-string v4, "\u8bbe\u5907: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v6, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0x20

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v6, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 153
    const-string v6, " / Android "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v6, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " (API "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    :try_start_91
    invoke-virtual {p0}, Lcom/veil/rear/Panel;->activePreset()Lcom/veil/rear/PresetStore$Preset;

    move-result-object v4

    .line 156
    if-eqz v4, :cond_b2

    const-string v6, "\u5f53\u524d\u9884\u8bbe: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v4, Lcom/veil/rear/PresetStore$Preset;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, v4, Lcom/veil/rear/PresetStore$Preset;->id:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_b0
    .catch Ljava/lang/Exception; {:try_start_91 .. :try_end_b0} :catch_b1

    goto :goto_b2

    .line 157
    :catch_b1
    move-exception v0

    :cond_b2
    :goto_b2
    nop

    .line 158
    const-string v0, "\u9875\u9762: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/veil/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 160
    nop

    .line 161
    const p0, 0x61a80

    :try_start_c6
    invoke-static {p0}, Lcom/veil/rear/Log;->read(I)Ljava/lang/String;

    move-result-object p0
    :try_end_ca
    .catchall {:try_start_c6 .. :try_end_ca} :catchall_cb

    goto :goto_cd

    :catchall_cb
    move-exception p0

    move-object p0, v1

    .line 162
    :goto_cd
    const-string v0, "\n===== Veil \u8fd0\u884c\u65e5\u5fd7 =====\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p0, :cond_d6

    goto :goto_d7

    :cond_d6
    move-object v1, p0

    :goto_d7
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 164
    invoke-static {}, Lcom/veil/rear/LogExport;->readLogcat()Ljava/lang/String;

    move-result-object p0

    .line 165
    const-string v0, "\n===== \u8fd1\u671f\u7cfb\u7edf\u65e5\u5fd7 =====\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 167
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 168
    :try_start_f3
    invoke-static {p0}, Lcom/veil/rear/Redact;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_f7
    .catchall {:try_start_f3 .. :try_end_f7} :catchall_f8

    goto :goto_f9

    :catchall_f8
    move-exception v0

    .line 169
    :goto_f9
    invoke-static {p0}, Lcom/veil/rear/LogExport;->extraRedact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static extraRedact(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 173
    const-string v0, "(?i)Bearer\\s+[A-Za-z0-9._\\-]{8,}"

    const-string v1, "Bearer ***"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 174
    const-string v0, "(?i)(token|password|passwd|secret|authorization)([\\s:=\"]+)([^\\s,;\"]{4,})"

    const-string v1, "$1$2***"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 175
    const-string v0, "(?<!\\d)1[3-9]\\d{9}(?!\\d)"

    const-string v1, "1**********"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 176
    return-object p0
.end method

.method private static readLogcat()Ljava/lang/String;
    .registers 7

    .line 180
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    new-array v2, v1, [B

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 181
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Process;

    .line 182
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lcom/veil/rear/LogExport$4;

    invoke-direct {v5, v3, v0}, Lcom/veil/rear/LogExport$4;-><init>([Ljava/lang/Process;Ljava/util/concurrent/atomic/AtomicReference;)V

    const-string v6, "veil-logcat-read"

    invoke-direct {v4, v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 200
    invoke-virtual {v4, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 201
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 202
    const-wide/16 v5, 0x1b58

    :try_start_1f
    invoke-virtual {v4, v5, v6}, Ljava/lang/Thread;->join(J)V
    :try_end_22
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_22} :catch_23

    goto :goto_24

    :catch_23
    move-exception v2

    .line 203
    :goto_24
    aget-object v1, v3, v1

    .line 204
    invoke-virtual {v4}, Ljava/lang/Thread;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_33

    if-eqz v1, :cond_33

    .line 205
    :try_start_2e
    invoke-virtual {v1}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_32

    goto :goto_33

    :catch_32
    move-exception v1

    .line 207
    :cond_33
    :goto_33
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 209
    :try_start_39
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_40} :catch_41

    return-object v1

    .line 210
    :catch_41
    move-exception v0

    .line 211
    const-string v0, ""

    return-object v0
.end method

.method private static shareFile(Landroid/app/Activity;Ljava/io/File;)V
    .registers 7

    .line 124
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://com.veil.app.logfiles/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 126
    :try_start_1b
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 127
    const-string v2, "text/plain"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 128
    const-string v2, "android.intent.extra.STREAM"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 129
    const-string v0, "android.intent.extra.SUBJECT"

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Veil \u8bca\u65ad\u65e5\u5fd7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 130
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 131
    const-string v0, "\u53d1\u9001\u65e5\u5fd7\u7ed9\u7fa4\u7ba1\u7406\u5458\u6216\u7ef4\u62a4\u8005"

    invoke-static {v1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    .line 132
    const v1, 0x10000001

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 133
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 134
    const-string v0, "\u65e5\u5fd7\u5df2\u751f\u6210\uff0c\u8bf7\u53d1\u7ed9\u7fa4\u7ba1\u7406\u5458\uff08\u7fa4\u53f7\u5728\u300c\u6211\u7684 \u2192 QQ \u4ea4\u6d41\u7fa4\u300d\u67e5\u770b\uff09"

    invoke-static {p0, v0}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_60} :catch_61

    .line 141
    goto :goto_96

    .line 135
    :catch_61
    move-exception v0

    .line 137
    :try_start_62
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 138
    if-eqz v0, :cond_7b

    const-string v1, "\u65e5\u5fd7\u8def\u5f84"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_79} :catch_7a

    goto :goto_7b

    .line 139
    :catch_7a
    move-exception v0

    :cond_7b
    :goto_7b
    nop

    .line 140
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u4fdd\u5b58\u65e5\u5fd7\u6587\u4ef6\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 142
    :goto_96
    return-void
.end method

.method private static startExport(Lcom/veil/rear/Panel;Z)V
    .registers 9

    .line 55
    sget-boolean v0, Lcom/veil/rear/LogExport;->working:Z

    if-eqz v0, :cond_a

    .line 56
    const-string p1, "\u6b63\u5728\u751f\u6210\u65e5\u5fd7\uff0c\u8bf7\u7a0d\u5019"

    invoke-static {p0, p1}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 57
    return-void

    .line 59
    :cond_a
    const/4 v0, 0x1

    sput-boolean v0, Lcom/veil/rear/LogExport;->working:Z

    .line 60
    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 61
    invoke-virtual {v1, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 62
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 63
    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {p0, v3}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {p0, v5}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v3}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v5}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 64
    const/high16 v3, 0x41a00000    # 20.0f

    const v4, 0x33ffffff

    const v5, -0xe3e2de

    invoke-static {p0, v5, v3, v4}, Lcom/veil/rear/VeilUI;->bg(Landroid/content/Context;IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 65
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 66
    const-string v4, "\u6b63\u5728\u751f\u6210\u65e5\u5fd7\uff0c\u8bf7\u7a0d\u5019\u2026"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 68
    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 69
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 71
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_6c

    .line 72
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 74
    :cond_6c
    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 75
    :try_start_6f
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_72} :catch_73

    goto :goto_74

    :catch_73
    move-exception v2

    .line 77
    :goto_74
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/veil/rear/LogExport$3;

    invoke-direct {v3, p0, p1, v1}, Lcom/veil/rear/LogExport$3;-><init>(Lcom/veil/rear/Panel;ZLandroid/app/Dialog;)V

    const-string p0, "veil-log-export"

    invoke-direct {v2, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 119
    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 120
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 121
    return-void
.end method
