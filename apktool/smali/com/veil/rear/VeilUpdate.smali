.class public Lcom/veil/rear/VeilUpdate;
.super Ljava/lang/Object;
.source "VeilUpdate.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static volatile fetching:Z

.field private static volatile lastAutoStartMs:J

.field private static showingDialog:Landroid/app/Dialog;


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .registers 1

    sget-object v0, Lcom/veil/rear/VeilUpdate;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetshowingDialog()Landroid/app/Dialog;
    .registers 1

    sget-object v0, Lcom/veil/rear/VeilUpdate;->showingDialog:Landroid/app/Dialog;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputfetching(Z)V
    .registers 1

    sput-boolean p0, Lcom/veil/rear/VeilUpdate;->fetching:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputshowingDialog(Landroid/app/Dialog;)V
    .registers 1

    sput-object p0, Lcom/veil/rear/VeilUpdate;->showingDialog:Landroid/app/Dialog;

    return-void
.end method

.method static bridge synthetic -$$Nest$smfetch()Lorg/json/JSONObject;
    .registers 1

    invoke-static {}, Lcom/veil/rear/VeilUpdate;->fetch()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smopenDownload(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/veil/rear/VeilUpdate;->openDownload(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrefreshGroupCard(Landroid/app/Activity;)V
    .registers 1

    invoke-static {p0}, Lcom/veil/rear/VeilUpdate;->refreshGroupCard(Landroid/app/Activity;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 23
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/veil/rear/VeilUpdate;->MAIN:Landroid/os/Handler;

    .line 24
    const/4 v0, 0x0

    sput-boolean v0, Lcom/veil/rear/VeilUpdate;->fetching:Z

    .line 25
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/veil/rear/VeilUpdate;->lastAutoStartMs:J

    .line 26
    const/4 v0, 0x0

    sput-object v0, Lcom/veil/rear/VeilUpdate;->showingDialog:Landroid/app/Dialog;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static check(Landroid/app/Activity;Lcom/veil/rear/Ui;Ljava/util/concurrent/ExecutorService;Ljava/lang/Runnable;)V
    .registers 4

    .line 29
    const/4 p1, 0x0

    invoke-static {p0, p1, p2}, Lcom/veil/rear/VeilUpdate;->start(Landroid/app/Activity;ZLjava/util/concurrent/ExecutorService;)V

    .line 30
    return-void
.end method

.method public static checkManual(Landroid/app/Activity;)V
    .registers 3

    .line 33
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/veil/rear/VeilUpdate;->start(Landroid/app/Activity;ZLjava/util/concurrent/ExecutorService;)V

    .line 34
    return-void
.end method

.method private static fetch()Lorg/json/JSONObject;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 134
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://veil.jichun29.cc.cd/version.json?t="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 135
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 137
    const/16 v1, 0x1770

    :try_start_24
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 138
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 139
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 140
    const-string v2, "Cache-Control"

    const-string v3, "no-cache"

    invoke-virtual {v0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    const-string v2, "Accept"

    const-string v3, "application/json"

    invoke-virtual {v0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 143
    const/16 v3, 0xc8

    if-ne v2, v3, :cond_78

    .line 144
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 145
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 146
    const/16 v4, 0x800

    new-array v4, v4, [B

    .line 148
    move v5, v1

    .line 149
    :cond_52
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_61

    .line 150
    invoke-virtual {v3, v4, v1, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 151
    add-int/2addr v5, v6

    .line 152
    const/high16 v6, 0x10000

    if-le v5, v6, :cond_52

    .line 154
    :cond_61
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 155
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_74
    .catchall {:try_start_24 .. :try_end_74} :catchall_91

    .line 157
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 155
    return-object v1

    .line 143
    :cond_78
    :try_start_78
    new-instance v1, Ljava/lang/Exception;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HTTP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_91
    .catchall {:try_start_78 .. :try_end_91} :catchall_91

    .line 157
    :catchall_91
    move-exception v1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 158
    throw v1
.end method

.method private static openDownload(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 2

    .line 130
    invoke-static {p0, p1}, Lcom/veil/rear/VeilUI;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 131
    return-void
.end method

.method private static refreshGroupCard(Landroid/app/Activity;)V
    .registers 3

    .line 122
    :try_start_0
    instance-of v0, p0, Lcom/veil/rear/Panel;

    if-eqz v0, :cond_1e

    .line 123
    move-object v0, p0

    check-cast v0, Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    const-string v1, "veil_group_sub"

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 124
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_1e

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p0}, Lcom/veil/rear/VeilSupport;->groupSubtitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1c} :catch_1d

    goto :goto_1e

    .line 126
    :catch_1d
    move-exception p0

    :cond_1e
    :goto_1e
    nop

    .line 127
    return-void
.end method

.method private static start(Landroid/app/Activity;ZLjava/util/concurrent/ExecutorService;)V
    .registers 9

    .line 37
    if-nez p0, :cond_3

    return-void

    .line 38
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 39
    if-nez p1, :cond_2f

    .line 40
    instance-of v2, p0, Lcom/veil/rear/Panel;

    if-eqz v2, :cond_20

    .line 42
    :try_start_d
    move-object v2, p0

    check-cast v2, Lcom/veil/rear/Panel;

    iget-object v2, v2, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    .line 43
    if-eqz v2, :cond_1f

    const-string v3, "setupDone"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_1b} :catch_1e

    if-nez v2, :cond_1f

    return-void

    .line 44
    :catch_1e
    move-exception v2

    :cond_1f
    nop

    .line 46
    :cond_20
    sget-wide v2, Lcom/veil/rear/VeilUpdate;->lastAutoStartMs:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x2bf20

    cmp-long v2, v2, v4

    if-gez v2, :cond_2c

    return-void

    .line 47
    :cond_2c
    sput-wide v0, Lcom/veil/rear/VeilUpdate;->lastAutoStartMs:J

    goto :goto_39

    .line 48
    :cond_2f
    sget-boolean v0, Lcom/veil/rear/VeilUpdate;->fetching:Z

    if-eqz v0, :cond_39

    .line 49
    const-string p1, "\u6b63\u5728\u68c0\u67e5\u66f4\u65b0\uff0c\u8bf7\u7a0d\u5019"

    invoke-static {p0, p1}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 50
    return-void

    .line 52
    :cond_39
    :goto_39
    sget-boolean v0, Lcom/veil/rear/VeilUpdate;->fetching:Z

    if-eqz v0, :cond_3e

    return-void

    .line 53
    :cond_3e
    const/4 v0, 0x1

    sput-boolean v0, Lcom/veil/rear/VeilUpdate;->fetching:Z

    .line 55
    new-instance v1, Lcom/veil/rear/VeilUpdate$1;

    invoke-direct {v1, p0, p1}, Lcom/veil/rear/VeilUpdate$1;-><init>(Landroid/app/Activity;Z)V

    .line 112
    if-eqz p2, :cond_4d

    .line 113
    :try_start_48
    invoke-interface {p2, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_4b} :catch_4c

    return-void

    :catch_4c
    move-exception p0

    .line 115
    :cond_4d
    new-instance p0, Ljava/lang/Thread;

    const-string p1, "veil-update-check"

    invoke-direct {p0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 117
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 118
    return-void
.end method
