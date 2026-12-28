.class final Lcom/veil/rear/Shizuku;
.super Ljava/lang/Object;
.source "Shizuku.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/Shizuku$Listener;,
        Lcom/veil/rear/Shizuku$Result;
    }
.end annotation


# static fields
.field private static final CALLBACK:Lmoe/shizuku/server/IShizukuApplication$Stub;

.field private static final LINES:Ljava/lang/Object;

.field private static final MAIN:Landroid/os/Handler;

.field static final MANAGER_PKG:Ljava/lang/String; = "moe.shizuku.privileged.api"

.field private static final REQUEST_CODE:I = 0x1bbd

.field private static volatile binder:Landroid/os/IBinder;

.field private static volatile granted:Z

.field private static volatile keepAlive:Lmoe/shizuku/server/IRemoteProcess;

.field private static volatile keepAliveIn:Ljava/io/OutputStream;

.field private static lines:Lmoe/shizuku/server/IRemoteProcess;

.field private static volatile listener:Lcom/veil/rear/Shizuku$Listener;

.field private static volatile service:Lmoe/shizuku/server/IShizukuService;


# direct methods
.method static bridge synthetic -$$Nest$sfgetgranted()Z
    .locals 1

    sget-boolean v0, Lcom/veil/rear/Shizuku;->granted:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputgranted(Z)V
    .locals 0

    sput-boolean p0, Lcom/veil/rear/Shizuku;->granted:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smchanged()V
    .locals 0

    invoke-static {}, Lcom/veil/rear/Shizuku;->changed()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/veil/rear/Shizuku;->MAIN:Landroid/os/Handler;

    .line 40
    new-instance v0, Lcom/veil/rear/Shizuku$1;

    invoke-direct {v0}, Lcom/veil/rear/Shizuku$1;-><init>()V

    sput-object v0, Lcom/veil/rear/Shizuku;->CALLBACK:Lmoe/shizuku/server/IShizukuApplication$Stub;

    .line 217
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/veil/rear/Shizuku;->LINES:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static alive()Z
    .locals 1

    .line 80
    sget-object v0, Lcom/veil/rear/Shizuku;->binder:Landroid/os/IBinder;

    .line 81
    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/os/IBinder;->pingBinder()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static brief(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 156
    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 157
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u2026"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static changed()V
    .locals 4

    .line 70
    sget-object v0, Lcom/veil/rear/Shizuku;->binder:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-boolean v1, Lcom/veil/rear/Shizuku;->granted:Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "alive "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " granted "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VeilShizuku"

    invoke-static {v1, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    sget-object v0, Lcom/veil/rear/Shizuku;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/Shizuku$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/veil/rear/Shizuku$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 72
    return-void
.end method

.method static connect(Landroid/content/Context;)Z
    .locals 4

    .line 113
    invoke-static {}, Lcom/veil/rear/Shizuku;->alive()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 115
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "content://moe.shizuku.privileged.api.shizuku"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "getBinder"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 116
    if-eqz v0, :cond_1

    .line 117
    const-class v1, Lmoe/shizuku/api/BinderContainer;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 118
    const-string v1, "moe.shizuku.privileged.api.intent.extra.BINDER"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lmoe/shizuku/api/BinderContainer;

    .line 119
    if-eqz v0, :cond_1

    iget-object v0, v0, Lmoe/shizuku/api/BinderContainer;->binder:Landroid/os/IBinder;

    invoke-static {p0, v0}, Lcom/veil/rear/Shizuku;->onBinder(Landroid/content/Context;Landroid/os/IBinder;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 121
    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    .line 122
    invoke-static {}, Lcom/veil/rear/Shizuku;->alive()Z

    move-result p0

    return p0
.end method

.method static endLines()V
    .locals 2

    .line 211
    sget-object v0, Lcom/veil/rear/Shizuku;->LINES:Ljava/lang/Object;

    monitor-enter v0

    .line 212
    :try_start_0
    sget-object v1, Lcom/veil/rear/Shizuku;->lines:Lmoe/shizuku/server/IRemoteProcess;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    :try_start_1
    sget-object v1, Lcom/veil/rear/Shizuku;->lines:Lmoe/shizuku/server/IRemoteProcess;

    invoke-interface {v1}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 213
    :cond_0
    :goto_0
    const/4 v1, 0x0

    :try_start_2
    sput-object v1, Lcom/veil/rear/Shizuku;->lines:Lmoe/shizuku/server/IRemoteProcess;

    .line 214
    monitor-exit v0

    .line 215
    return-void

    .line 214
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method static granted()Z
    .locals 1

    .line 85
    invoke-static {}, Lcom/veil/rear/Shizuku;->alive()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 86
    :cond_0
    sget-boolean v0, Lcom/veil/rear/Shizuku;->granted:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    .line 87
    :cond_1
    :try_start_0
    sget-object v0, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-interface {v0}, Lmoe/shizuku/server/IShizukuService;->checkSelfPermission()Z

    move-result v0

    sput-boolean v0, Lcom/veil/rear/Shizuku;->granted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 88
    :goto_0
    sget-boolean v0, Lcom/veil/rear/Shizuku;->granted:Z

    return v0
.end method

.method static declared-synchronized guardCommand(Ljava/lang/String;)V
    .locals 3

    const-class v0, Lcom/veil/rear/Shizuku;

    monitor-enter v0

    .line 274
    :try_start_0
    sget-object v1, Lcom/veil/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/veil/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/OutputStream;->write([B)V

    sget-object p0, Lcom/veil/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 275
    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 276
    monitor-exit v0

    return-void
.end method

.method static varargs helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;
    .locals 12

    .line 162
    const-string v0, " \u2192 "

    const-string v1, "VeilShell"

    const-string v2, " "

    .line 164
    const/16 v3, 0xc8

    const/4 v4, 0x0

    :try_start_0
    sget-object v5, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-static {p0, p1}, Lcom/veil/rear/Shizuku;->helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-interface {v5, p0, v4, v4}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object v4

    .line 165
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 166
    invoke-interface {v4}, Lmoe/shizuku/server/IRemoteProcess;->getInputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/Shizuku;->readAll(Landroid/os/ParcelFileDescriptor;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v4}, Lmoe/shizuku/server/IRemoteProcess;->getErrorStream()Landroid/os/ParcelFileDescriptor;

    move-result-object v7

    invoke-static {v7}, Lcom/veil/rear/Shizuku;->readAll(Landroid/os/ParcelFileDescriptor;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 167
    new-instance v7, Lcom/veil/rear/Shizuku$Result;

    invoke-interface {v4}, Lmoe/shizuku/server/IRemoteProcess;->waitFor()I

    move-result v8

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v7, v8, p0}, Lcom/veil/rear/Shizuku$Result;-><init>(ILjava/lang/String;)V

    .line 168
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    sub-long/2addr v8, v5

    .line 169
    invoke-static {v2, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Lcom/veil/rear/Shizuku;->brief(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    iget v5, v7, Lcom/veil/rear/Shizuku$Result;->code:I

    iget-object v6, v7, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    const/16 v10, 0x190

    invoke-static {v6, v10}, Lcom/veil/rear/Shizuku;->brief(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 170
    const-wide/16 v10, 0x5dc

    cmp-long v10, v8, v10

    if-gez v10, :cond_0

    const-string v8, ""

    goto :goto_0

    :cond_0
    const-wide/16 v10, 0x64

    div-long/2addr v8, v10

    long-to-float v8, v8

    const/high16 v9, 0x41200000    # 10.0f

    div-float/2addr v8, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " ("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " s)"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_0
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 169
    invoke-static {v1, p0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 171
    nop

    .line 176
    if-eqz v4, :cond_1

    :try_start_1
    invoke-interface {v4}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 171
    :cond_1
    :goto_1
    return-object v7

    .line 172
    :catchall_1
    move-exception p0

    .line 173
    :try_start_2
    invoke-static {v2, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lcom/veil/rear/Shizuku;->brief(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    new-instance p1, Lcom/veil/rear/Shizuku$Result;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ERR:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, -0x1

    invoke-direct {p1, v0, p0}, Lcom/veil/rear/Shizuku$Result;-><init>(ILjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 176
    if-eqz v4, :cond_2

    :try_start_3
    invoke-interface {v4}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    .line 174
    :cond_2
    :goto_2
    return-object p1

    .line 176
    :catchall_3
    move-exception p0

    if-eqz v4, :cond_3

    :try_start_4
    invoke-interface {v4}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception p1

    .line 177
    :cond_3
    :goto_3
    throw p0
.end method

.method private static varargs helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .line 291
    array-length v0, p1

    const/4 v1, 0x5

    add-int/2addr v0, v1

    new-array v0, v0, [Ljava/lang/String;

    .line 292
    const-string v2, "sh"

    const/4 v3, 0x0

    aput-object v2, v0, v3

    .line 293
    const/4 v2, 0x1

    const-string v4, "-c"

    aput-object v4, v0, v2

    .line 294
    const-class v2, Lcom/veil/rear/RearHelper;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "export CLASSPATH=\"$1\"; shift; exec /system/bin/app_process /system/bin "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \"$@\""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v0, v4

    .line 295
    const/4 v2, 0x3

    const-string v4, "_"

    aput-object v4, v0, v2

    .line 296
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    const/4 v2, 0x4

    aput-object p0, v0, v2

    .line 297
    array-length p0, p1

    invoke-static {p1, v3, v0, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 298
    return-object v0
.end method

.method static varargs helperLine(Landroid/content/Context;Ljava/lang/String;J[Ljava/lang/String;)Ljava/lang/String;
    .locals 16

    .line 223
    move-wide/from16 v0, p2

    move-object/from16 v2, p4

    const-string v3, " \u2192 "

    const-string v4, " "

    const-string v5, "VeilShell"

    const/4 v6, 0x0

    :try_start_0
    sget-object v7, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    move-object/from16 v8, p0

    invoke-static {v8, v2}, Lcom/veil/rear/Shizuku;->helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v6, v6}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object v14

    .line 224
    new-instance v10, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    new-instance v8, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    .line 225
    invoke-interface {v14}, Lmoe/shizuku/server/IRemoteProcess;->getInputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v8, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v10, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 226
    new-instance v7, Ljava/util/concurrent/CountDownLatch;

    const/4 v8, 0x1

    invoke-direct {v7, v8}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 227
    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v15

    .line 228
    new-instance v13, Ljava/lang/Thread;

    new-instance v12, Lcom/veil/rear/Shizuku$$ExternalSyntheticLambda0;

    move-object v9, v12

    move-object v11, v15

    move-object v6, v12

    move-object/from16 v12, p1

    move-object v8, v13

    move-object v13, v7

    invoke-direct/range {v9 .. v14}, Lcom/veil/rear/Shizuku$$ExternalSyntheticLambda0;-><init>(Ljava/io/BufferedReader;[Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;Lmoe/shizuku/server/IRemoteProcess;)V

    const-string v9, "helper-out"

    invoke-direct {v8, v6, v9}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 236
    const/4 v6, 0x1

    invoke-virtual {v8, v6}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 237
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    .line 238
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v7, v0, v1, v6}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v6

    .line 239
    invoke-static {v4, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    aget-object v9, v15, v8

    if-eqz v9, :cond_0

    aget-object v0, v15, v8

    goto :goto_1

    :cond_0
    if-eqz v6, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ended without "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "no answer in "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_0

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    aget-object v0, v15, v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 241
    :catchall_0
    move-exception v0

    .line 242
    invoke-static {v4, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    const/4 v1, 0x0

    return-object v1
.end method

.method static varargs helperLines(Landroid/content/Context;Ljava/lang/String;Ljava/util/function/Consumer;[Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 194
    :try_start_0
    sget-object v0, Lcom/veil/rear/Shizuku;->LINES:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    .line 196
    :try_start_1
    sget-object v1, Lcom/veil/rear/Shizuku;->lines:Lmoe/shizuku/server/IRemoteProcess;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    if-eqz v1, :cond_0

    :try_start_2
    sget-object v1, Lcom/veil/rear/Shizuku;->lines:Lmoe/shizuku/server/IRemoteProcess;

    invoke-interface {v1}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 197
    :cond_0
    :goto_0
    :try_start_3
    sget-object v1, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-static {p0, p3}, Lcom/veil/rear/Shizuku;->helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 p3, 0x0

    invoke-interface {v1, p0, p3, p3}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object p0

    sput-object p0, Lcom/veil/rear/Shizuku;->lines:Lmoe/shizuku/server/IRemoteProcess;

    .line 198
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_8

    .line 199
    if-eqz p1, :cond_1

    :try_start_4
    new-instance p3, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    invoke-interface {p0}, Lmoe/shizuku/server/IRemoteProcess;->getOutputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    .line 200
    :try_start_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 201
    :try_start_6
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    goto :goto_2

    .line 199
    :catchall_1
    move-exception p0

    :try_start_7
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    .line 202
    :cond_1
    :goto_2
    :try_start_9
    new-instance p1, Ljava/io/BufferedReader;

    new-instance p3, Ljava/io/InputStreamReader;

    new-instance v0, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    .line 203
    invoke-interface {p0}, Lmoe/shizuku/server/IRemoteProcess;->getInputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p3, v0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {p1, p3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 204
    :goto_3
    :try_start_a
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_2

    invoke-interface {p2, p3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_3

    .line 205
    :cond_2
    :try_start_b
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :try_start_c
    invoke-interface {p0}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    .line 206
    :goto_4
    goto :goto_7

    .line 202
    :catchall_4
    move-exception p2

    :try_start_d
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception p1

    :try_start_e
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 205
    :catchall_6
    move-exception p1

    :try_start_f
    invoke-interface {p0}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    goto :goto_6

    :catchall_7
    move-exception p0

    :goto_6
    :try_start_10
    throw p1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    .line 198
    :catchall_8
    move-exception p0

    :try_start_11
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    :try_start_12
    throw p0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    .line 206
    :catchall_9
    move-exception p0

    const-string p1, "Veil"

    const-string p2, "helper lines"

    invoke-static {p1, p2, p0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 207
    :goto_7
    return-void
.end method

.method static varargs helperLines(Landroid/content/Context;Ljava/util/function/Consumer;[Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 189
    const/4 v0, 0x0

    invoke-static {p0, v0, p1, p2}, Lcom/veil/rear/Shizuku;->helperLines(Landroid/content/Context;Ljava/lang/String;Ljava/util/function/Consumer;[Ljava/lang/String;)V

    return-void
.end method

.method static varargs helperUntil(Landroid/content/Context;Ljava/lang/String;J[Ljava/lang/String;)Z
    .locals 0

    .line 185
    invoke-static {p0, p1, p2, p3, p4}, Lcom/veil/rear/Shizuku;->helperLine(Landroid/content/Context;Ljava/lang/String;J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static installed(Landroid/content/Context;)Z
    .locals 2

    .line 75
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v1, "moe.shizuku.privileged.api"

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    .line 76
    :catch_0
    move-exception p0

    return v0
.end method

.method static declared-synchronized keepAliveRunning()Z
    .locals 3

    const-class v0, Lcom/veil/rear/Shizuku;

    monitor-enter v0

    .line 279
    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lcom/veil/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    if-eqz v2, :cond_0

    sget-object v2, Lcom/veil/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    invoke-interface {v2}, Lmoe/shizuku/server/IRemoteProcess;->alive()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v2

    goto :goto_0
.end method

.method static synthetic lambda$changed$0()V
    .locals 1

    .line 71
    sget-object v0, Lcom/veil/rear/Shizuku;->listener:Lcom/veil/rear/Shizuku$Listener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/veil/rear/Shizuku$Listener;->onShizukuChanged()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$helperLine$2(Ljava/io/BufferedReader;[Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;Lmoe/shizuku/server/IRemoteProcess;)V
    .locals 3

    .line 230
    nop

    :cond_0
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 231
    const/4 v1, 0x0

    aget-object v2, p1, v1

    if-nez v2, :cond_0

    invoke-virtual {v0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    aput-object v0, p1, v1

    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 232
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 233
    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 234
    :try_start_1
    invoke-interface {p4}, Lmoe/shizuku/server/IRemoteProcess;->waitFor()I

    invoke-interface {p4}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 235
    :goto_1
    return-void
.end method

.method static synthetic lambda$onBinder$1()V
    .locals 2

    .line 96
    const/4 v0, 0x0

    sput-object v0, Lcom/veil/rear/Shizuku;->binder:Landroid/os/IBinder;

    sput-object v0, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/veil/rear/Shizuku;->granted:Z

    sput-object v0, Lcom/veil/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    invoke-static {}, Lcom/veil/rear/Shizuku;->changed()V

    return-void
.end method

.method static synthetic lambda$startKeepAlive$3(Lmoe/shizuku/server/IRemoteProcess;)V
    .locals 5

    .line 258
    const-string v0, "VeilGuard"

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    .line 259
    invoke-interface {p0}, Lmoe/shizuku/server/IRemoteProcess;->getInputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 260
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 261
    invoke-static {v0, v2}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    sget-object v3, Lcom/veil/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    if-ne v3, p0, :cond_0

    const-string v3, "LOG:picture_on_main"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/veil/rear/Panel;->pictureStrayed()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 264
    :cond_1
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 258
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 264
    :catchall_2
    move-exception v1

    .line 265
    :goto_2
    sget-object v1, Lcom/veil/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    if-ne v1, p0, :cond_2

    const-string p0, "guard ended by itself"

    goto :goto_3

    :cond_2
    const-string p0, "guard ended"

    :goto_3
    invoke-static {v0, p0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    return-void
.end method

.method static declared-synchronized onBinder(Landroid/content/Context;Landroid/os/IBinder;)V
    .locals 3

    const-class v0, Lcom/veil/rear/Shizuku;

    monitor-enter v0

    .line 92
    if-eqz p1, :cond_1

    :try_start_0
    invoke-interface {p1}, Landroid/os/IBinder;->pingBinder()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_3

    .line 93
    :cond_0
    sput-object p1, Lcom/veil/rear/Shizuku;->binder:Landroid/os/IBinder;

    .line 94
    invoke-static {p1}, Lmoe/shizuku/server/IShizukuService$Stub;->asInterface(Landroid/os/IBinder;)Lmoe/shizuku/server/IShizukuService;

    move-result-object v1

    sput-object v1, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 96
    :try_start_1
    new-instance v1, Lcom/veil/rear/Shizuku$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/veil/rear/Shizuku$$ExternalSyntheticLambda2;-><init>()V

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 97
    :catchall_0
    move-exception p1

    :goto_0
    nop

    .line 99
    :try_start_2
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 100
    const-string v1, "shizuku:attach-api-version"

    const/16 v2, 0xd

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 101
    const-string v1, "shizuku:attach-package-name"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    sget-object v1, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    sget-object v2, Lcom/veil/rear/Shizuku;->CALLBACK:Lmoe/shizuku/server/IShizukuApplication$Stub;

    invoke-interface {v1, v2, p1}, Lmoe/shizuku/server/IShizukuService;->attachApplication(Lmoe/shizuku/server/IShizukuApplication;Landroid/os/Bundle;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 105
    goto :goto_1

    .line 103
    :catchall_1
    move-exception p1

    .line 104
    :try_start_3
    sget-object p1, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    sget-object v1, Lcom/veil/rear/Shizuku;->CALLBACK:Lmoe/shizuku/server/IShizukuApplication$Stub;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Lmoe/shizuku/server/IShizukuService;->attachApplicationV11(Lmoe/shizuku/server/IShizukuApplication;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p1

    .line 106
    :goto_1
    :try_start_4
    sget-object p1, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-interface {p1}, Lmoe/shizuku/server/IShizukuService;->checkSelfPermission()Z

    move-result p1

    sput-boolean p1, Lcom/veil/rear/Shizuku;->granted:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    .line 107
    :goto_2
    :try_start_5
    invoke-static {}, Lcom/veil/rear/Shizuku;->changed()V

    .line 108
    invoke-static {p0}, Lcom/veil/rear/KeepAlive;->resume(Landroid/content/Context;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 109
    monitor-exit v0

    return-void

    .line 91
    :catchall_4
    move-exception p0

    monitor-exit v0

    throw p0

    .line 92
    :cond_1
    :goto_3
    monitor-exit v0

    return-void
.end method

.method static varargs output([Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    const-string v0, " "

    invoke-static {v0, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3c

    invoke-static {v0, v1}, Lcom/veil/rear/Shizuku;->brief(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "VeilShell"

    invoke-static {v1, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    nop

    .line 146
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-interface {v1, p0, v0, v0}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object v0

    .line 147
    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->getInputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/Shizuku;->readAll(Landroid/os/ParcelFileDescriptor;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 151
    if-eqz v0, :cond_0

    :try_start_1
    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 147
    :cond_0
    :goto_0
    return-object p0

    .line 148
    :catchall_1
    move-exception p0

    .line 149
    :try_start_2
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Shizuku \u547d\u4ee4\u5931\u8d25"

    invoke-direct {v1, v2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 151
    :catchall_2
    move-exception p0

    if-eqz v0, :cond_1

    :try_start_3
    invoke-interface {v0}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    .line 152
    :cond_1
    :goto_1
    throw p0
.end method

.method private static readAll(Landroid/os/ParcelFileDescriptor;)Ljava/lang/String;
    .locals 5

    .line 302
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 303
    :cond_0
    :try_start_0
    new-instance v1, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    invoke-direct {v1, p0}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 304
    :try_start_1
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 305
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 306
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 307
    :cond_1
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 308
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 307
    return-object p0

    .line 303
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 308
    :catchall_2
    move-exception p0

    .line 309
    return-object v0
.end method

.method static requestPermission(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 127
    invoke-static {p0}, Lcom/veil/rear/Shizuku;->installed(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "\u672a\u5b89\u88c5 Shizuku"

    return-object p0

    .line 128
    :cond_0
    invoke-static {p0}, Lcom/veil/rear/Shizuku;->connect(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "Shizuku \u672a\u8fd0\u884c\uff0c\u8bf7\u5148\u5728 Shizuku \u4e2d\u542f\u52a8\u670d\u52a1"

    return-object p0

    .line 129
    :cond_1
    invoke-static {}, Lcom/veil/rear/Shizuku;->granted()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 130
    :cond_2
    :try_start_0
    sget-object p0, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    const/16 v0, 0x1bbd

    invoke-interface {p0, v0}, Lmoe/shizuku/server/IShizukuService;->requestPermission(I)V

    const-string p0, "\u5df2\u53d1\u8d77\u6388\u6743\uff0c\u8bf7\u5728\u5f39\u7a97\u4e2d\u9009\u62e9\u300c\u59cb\u7ec8\u5141\u8bb8\u300d"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 131
    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6388\u6743\u8bf7\u6c42\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static setListener(Lcom/veil/rear/Shizuku$Listener;)V
    .locals 0

    .line 67
    sput-object p0, Lcom/veil/rear/Shizuku;->listener:Lcom/veil/rear/Shizuku$Listener;

    return-void
.end method

.method static shellBinder()Landroid/os/IBinder;
    .locals 1

    .line 60
    sget-object v0, Lcom/veil/rear/Shizuku;->binder:Landroid/os/IBinder;

    return-object v0
.end method

.method static varargs spawn(Landroid/content/Context;[Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 64
    sget-object v0, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    invoke-static {p0, p1}, Lcom/veil/rear/Shizuku;->helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {v0, p0, p1, p1}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object p0

    return-object p0
.end method

.method static startKeepAlive(Landroid/content/Context;IZ)V
    .locals 1

    .line 249
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Lcom/veil/rear/Shizuku;->startKeepAlive(Landroid/content/Context;IZZ)V

    return-void
.end method

.method static declared-synchronized startKeepAlive(Landroid/content/Context;IZZ)V
    .locals 3

    const-class v0, Lcom/veil/rear/Shizuku;

    monitor-enter v0

    .line 252
    :try_start_0
    invoke-static {}, Lcom/veil/rear/Shizuku;->stopKeepAlive()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 254
    :try_start_1
    sget-object v1, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    const-string v2, "guard"

    if-eqz p3, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_0
    const-string p3, "-"

    :goto_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_1

    const-string p2, "1"

    goto :goto_1

    :cond_1
    const-string p2, "0"

    :goto_1
    filled-new-array {v2, p3, p1, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/veil/rear/Shizuku;->helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {v1, p0, p1, p1}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object p0

    .line 255
    sput-object p0, Lcom/veil/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    .line 256
    new-instance p1, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    invoke-interface {p0}, Lmoe/shizuku/server/IRemoteProcess;->getOutputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    sput-object p1, Lcom/veil/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;

    .line 257
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/veil/rear/Shizuku$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/veil/rear/Shizuku$$ExternalSyntheticLambda1;-><init>(Lmoe/shizuku/server/IRemoteProcess;)V

    const-string p0, "guard-out"

    invoke-direct {p1, p2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 267
    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 268
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 269
    :catchall_0
    move-exception p0

    :try_start_2
    const-string p1, "VeilGuard"

    const-string p2, "not started"

    invoke-static {p1, p2, p0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_2
    nop

    .line 270
    monitor-exit v0

    return-void

    .line 251
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized stopKeepAlive()V
    .locals 4

    const-class v0, Lcom/veil/rear/Shizuku;

    monitor-enter v0

    .line 283
    :try_start_0
    sget-object v1, Lcom/veil/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;

    .line 284
    const/4 v2, 0x0

    sput-object v2, Lcom/veil/rear/Shizuku;->keepAlive:Lmoe/shizuku/server/IRemoteProcess;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 285
    :try_start_1
    sget-object v3, Lcom/veil/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;

    if-eqz v3, :cond_0

    sget-object v3, Lcom/veil/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    .line 286
    :cond_0
    :goto_0
    :try_start_2
    sput-object v2, Lcom/veil/rear/Shizuku;->keepAliveIn:Ljava/io/OutputStream;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 287
    if-eqz v1, :cond_1

    :try_start_3
    invoke-interface {v1}, Lmoe/shizuku/server/IRemoteProcess;->destroy()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    .line 288
    :cond_1
    :goto_1
    monitor-exit v0

    return-void

    .line 282
    :catchall_2
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static touchPipe(Landroid/content/Context;I)Ljava/io/OutputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    sget-object v0, Lcom/veil/rear/Shizuku;->service:Lmoe/shizuku/server/IShizukuService;

    const-string v1, "touch"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/veil/rear/Shizuku;->helperCommand(Landroid/content/Context;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {v0, p0, p1, p1}, Lmoe/shizuku/server/IShizukuService;->newProcess([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lmoe/shizuku/server/IRemoteProcess;

    move-result-object p0

    .line 57
    new-instance p1, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;

    invoke-interface {p0}, Lmoe/shizuku/server/IRemoteProcess;->getOutputStream()Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    invoke-direct {p1, p0}, Landroid/os/ParcelFileDescriptor$AutoCloseOutputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    return-object p1
.end method
