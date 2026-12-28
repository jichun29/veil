.class public final Lcom/veil/rear/DebugControl;
.super Landroid/content/BroadcastReceiver;
.source "DebugControl.java"


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.veil.app.DEBUG"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static synthetic lambda$onReceive$0([Ljava/lang/String;Lcom/veil/rear/Panel;Landroid/content/Intent;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 35
    :try_start_0
    invoke-virtual {p1, p2}, Lcom/veil/rear/Panel;->handleDebugCommand(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, p0, p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 37
    return-void

    .line 36
    :catchall_0
    move-exception p0

    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    throw p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .line 19
    if-eqz p2, :cond_5

    const-string p1, "com.veil.app.DEBUG"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_3

    .line 22
    :cond_0
    sget-object p1, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    .line 23
    if-eqz p1, :cond_4

    iget-boolean v0, p1, Lcom/veil/rear/Panel;->closed:Z

    if-eqz v0, :cond_1

    goto :goto_2

    .line 29
    :cond_1
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_2

    .line 30
    invoke-virtual {p1, p2}, Lcom/veil/rear/Panel;->handleDebugCommand(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 32
    :cond_2
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    .line 33
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v2, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 34
    iget-object v0, p1, Lcom/veil/rear/Panel;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/veil/rear/DebugControl$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, p1, p2, v2}, Lcom/veil/rear/DebugControl$$ExternalSyntheticLambda0;-><init>([Ljava/lang/String;Lcom/veil/rear/Panel;Landroid/content/Intent;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 38
    :try_start_0
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x3

    invoke-virtual {v2, v3, v4, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 39
    :goto_0
    const/4 p1, 0x0

    aget-object p2, v1, p1

    if-nez p2, :cond_3

    const-string p1, "{\"ok\":false,\"error\":\"timeout\"}"

    goto :goto_1

    :cond_3
    aget-object p1, v1, p1

    .line 41
    :goto_1
    const/16 p2, 0xc8

    invoke-virtual {p0, p2}, Lcom/veil/rear/DebugControl;->setResultCode(I)V

    .line 42
    invoke-virtual {p0, p1}, Lcom/veil/rear/DebugControl;->setResultData(Ljava/lang/String;)V

    .line 43
    const-string p2, "LynxDebug"

    invoke-static {p2, p1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    return-void

    .line 24
    :cond_4
    :goto_2
    const/16 p1, 0x194

    invoke-virtual {p0, p1}, Lcom/veil/rear/DebugControl;->setResultCode(I)V

    .line 25
    const-string p1, "{\"ok\":false,\"error\":\"Veil panel is not running\"}"

    invoke-virtual {p0, p1}, Lcom/veil/rear/DebugControl;->setResultData(Ljava/lang/String;)V

    .line 26
    return-void

    .line 19
    :cond_5
    :goto_3
    return-void
.end method
