.class final Lcom/veil/rear/WidgetWaker;
.super Ljava/lang/Object;
.source "WidgetWaker.java"


# static fields
.field private static final BY_LINK:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CAR_LINKS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final ENDS_WITH_PAGE:Ljava/lang/String; = "com.chery.exeed"

.field static final LINK_WAIT_MS:I = 0x7530

.field private static final LOOK_MS:I = 0x4e20

.field private static final NAME:Ljava/lang/String; = "VeilWaker"

.field private static final NEEDED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final OPENS_PAGES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PRESS_TRIES:I = 0x37

.field private static final SLOW:Ljava/lang/String; = "VEIL_SLOW"

.field private static final TASK:Ljava/util/regex/Pattern;

.field private static final TOP_ONLY:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private busy:Z

.field private display:Lcom/veil/rear/ShellDisplay;

.field private final main:Landroid/os/Handler;

.field private output:Landroid/media/ImageReader;

.field private final panel:Lcom/veil/rear/Panel;

.field private pkg:Ljava/lang/String;

.field private released:J

.field private final rest:Ljava/lang/Runnable;

.field private run:I

.field private final waiting:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 19
    const-string v0, "com.zeekrlife.mobile"

    const-string v1, "com.nio.alps"

    const-string v2, "com.chery.exeed"

    const-string v3, "cn.com.weilaihui3"

    const-string v4, "deepal.com.cn.app"

    invoke-static {v0, v1, v2, v3, v4}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/WidgetWaker;->NEEDED:Ljava/util/Set;

    .line 20
    invoke-static {v1, v2, v3}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/WidgetWaker;->BY_LINK:Ljava/util/Set;

    .line 22
    invoke-static {v1, v3}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/WidgetWaker;->TOP_ONLY:Ljava/util/Set;

    .line 34
    const-string v13, "com.chery.exeed"

    const-string v14, "com.chery.exeed/com.chery.exeed.SplashActivity -d \'cherye0x://com.chery.exeed?type=MYCAR&from=appwidget\'"

    const-string v5, "com.zeekrlife.mobile"

    const-string v6, "com.zeekrlife.mobile/com.zeekrlife.main.SchemeFilterActivity -d \'zeekr://app.zeekrlife.com/main/MainActivity?moduleIndex=2&selectIndex=0\'"

    const-string v7, "com.nio.alps"

    const-string v8, "com.nio.alps/com.nio.alps.main.deeplink.DeepLinkActivity -d \'onvo://page/home?tab=iCar\'"

    const-string v9, "cn.com.weilaihui3"

    const-string v10, "cn.com.weilaihui3/.app.ui.activity.HomeActivity -d \'nio://tab/vehicle\'"

    const-string v11, "deepal.com.cn.app"

    const-string v12, "deepal.com.cn.app/deepal.com.cn.app.main.EmptyLoginActivity -d \'deepalwidget://appwidget/carwidget?widgetType=Medium&widgetClickType=&widgetControlValue=empty_instruction\'"

    invoke-static/range {v5 .. v14}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/WidgetWaker;->CAR_LINKS:Ljava/util/Map;

    .line 223
    invoke-static {v4}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/WidgetWaker;->OPENS_PAGES:Ljava/util/Set;

    .line 270
    const-string v0, "(?m)^(#\\d+) (\\d+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/WidgetWaker;->TASK:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Lcom/veil/rear/Panel;)V
    .locals 2

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/WidgetWaker;->waiting:Ljava/util/List;

    .line 76
    const-string v0, ""

    iput-object v0, p0, Lcom/veil/rear/WidgetWaker;->pkg:Ljava/lang/String;

    .line 79
    const-wide/16 v0, -0x2710

    iput-wide v0, p0, Lcom/veil/rear/WidgetWaker;->released:J

    .line 132
    new-instance v0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/WidgetWaker;)V

    iput-object v0, p0, Lcom/veil/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    .line 80
    iput-object p1, p0, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    return-void
.end method

.method static byLink(Ljava/lang/String;)Z
    .locals 1

    .line 69
    sget-object v0, Lcom/veil/rear/WidgetWaker;->BY_LINK:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static carLink(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 42
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/veil/rear/WidgetWaker;->carLink(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static carLink(Ljava/lang/String;II)Ljava/lang/String;
    .locals 2

    .line 44
    sget-object v0, Lcom/veil/rear/WidgetWaker;->CAR_LINKS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "am start --user "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " --display "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " -f 0x10000000 -a android.intent.action.VIEW -n "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " 2>&1"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static carPage(Landroid/content/Context;Ljava/lang/String;II)V
    .locals 3

    .line 51
    sget-object v0, Lcom/veil/rear/WidgetWaker;->CAR_LINKS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ": "

    const-string v2, "VeilWaker"

    if-eqz v0, :cond_0

    .line 52
    const/16 v0, 0x18

    invoke-static {p1, v0, p3}, Lcom/veil/rear/WidgetWaker;->waitUp(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, p3}, Lcom/veil/rear/WidgetWaker;->carLink(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "sleep 0.5; "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "sh"

    const-string v0, "-c"

    filled-new-array {p3, v0, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object p0

    .line 53
    iget p1, p0, Lcom/veil/rear/Shizuku$Result;->code:I

    iget-object p0, p0, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "car page on "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 54
    :cond_0
    const-string p3, "com.lynkco.customer"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 56
    invoke-static {}, Lcom/veil/rear/Shizuku;->endLines()V

    .line 57
    const-string p3, "carpage"

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {p3, v0, p1}, [Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object p0

    .line 58
    iget-object p0, p0, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "car tab of "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " on "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 54
    :cond_1
    :goto_0
    nop

    .line 60
    :goto_1
    return-void
.end method

.method private finish(Z)V
    .locals 3

    .line 121
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/WidgetWaker;->busy:Z

    .line 122
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/veil/rear/WidgetWaker;->waiting:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 123
    iget-object v1, p0, Lcom/veil/rear/WidgetWaker;->waiting:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 124
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_0

    .line 126
    :cond_0
    iget-object p1, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    const-wide/16 v1, 0x4e20

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 127
    return-void
.end method

.method static synthetic lambda$open$15(Landroid/media/ImageReader;)V
    .locals 0

    .line 233
    :try_start_0
    invoke-virtual {p0}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/media/Image;->close()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 234
    :cond_0
    :goto_0
    return-void
.end method

.method static linksToCar(Ljava/lang/String;)Z
    .locals 1

    .line 41
    sget-object v0, Lcom/veil/rear/WidgetWaker;->CAR_LINKS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static needs(Ljava/lang/String;)Z
    .locals 1

    .line 67
    sget-object v0, Lcom/veil/rear/WidgetWaker;->NEEDED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private open(Lcom/veil/rear/ShellDisplay$Codes;Z)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 229
    if-eqz p1, :cond_1

    .line 230
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    iget-object p2, p0, Lcom/veil/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    invoke-virtual {p2}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/veil/rear/ShellDisplay;->setSurface(Landroid/view/Surface;)V

    return-void

    .line 231
    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x3

    const/16 v2, 0x260

    const/16 v3, 0x52c

    invoke-static {v2, v3, v0, v1}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v0

    iput-object v0, p0, Lcom/veil/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    .line 232
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    new-instance v1, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda3;-><init>()V

    iget-object v2, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 235
    invoke-static {}, Lcom/veil/rear/Shizuku;->shellBinder()Landroid/os/IBinder;

    move-result-object v3

    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v9

    const/16 v10, 0x1e

    const-string v5, "VeilWaker"

    const/16 v6, 0x260

    const/16 v7, 0x52c

    const/16 v8, 0x103

    move-object v4, p1

    move v11, p2

    invoke-static/range {v3 .. v11}, Lcom/veil/rear/ShellDisplay;->create(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Ljava/lang/String;IIILandroid/view/Surface;IZ)Lcom/veil/rear/ShellDisplay;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    .line 236
    return-void

    .line 229
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "codes"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private open(Ljava/lang/String;Landroid/content/IntentSender;Landroid/content/Intent;Z)V
    .locals 11

    .line 147
    invoke-virtual {p0}, Lcom/veil/rear/WidgetWaker;->close()V

    .line 148
    const-string v0, "com.chery.exeed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/veil/rear/WidgetWaker;->released:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move v4, v0

    .line 149
    iput-object p1, p0, Lcom/veil/rear/WidgetWaker;->pkg:Ljava/lang/String;

    .line 150
    iget v7, p0, Lcom/veil/rear/WidgetWaker;->run:I

    .line 151
    new-instance v0, Ljava/lang/Thread;

    new-instance v10, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda12;

    move-object v1, v10

    move-object v2, p0

    move-object v3, p1

    move v5, p4

    move-object v8, p2

    move-object v9, p3

    invoke-direct/range {v1 .. v9}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda12;-><init>(Lcom/veil/rear/WidgetWaker;Ljava/lang/String;ZZZILandroid/content/IntentSender;Landroid/content/Intent;)V

    const-string p1, "waker"

    invoke-direct {v0, v10, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 172
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 173
    return-void
.end method

.method private release()V
    .locals 2

    .line 238
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 239
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/veil/rear/WidgetWaker;->released:J

    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    invoke-virtual {v0}, Lcom/veil/rear/ShellDisplay;->release()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 240
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    .line 241
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    .line 242
    iput-object v0, p0, Lcom/veil/rear/WidgetWaker;->output:Landroid/media/ImageReader;

    .line 243
    return-void
.end method

.method private revive(Ljava/lang/String;IZ)V
    .locals 9

    .line 179
    iget v2, p0, Lcom/veil/rear/WidgetWaker;->run:I

    .line 180
    sget-object v0, Lcom/veil/rear/WidgetWaker;->CAR_LINKS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    .line 181
    if-nez v5, :cond_0

    return-void

    .line 182
    :cond_0
    new-instance v7, Ljava/lang/Thread;

    new-instance v8, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;

    move-object v0, v8

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda15;-><init>(Lcom/veil/rear/WidgetWaker;ILjava/lang/String;ILjava/lang/String;Z)V

    const-string p1, "revive"

    invoke-direct {v7, v8, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 189
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    .line 190
    return-void
.end method

.method private static script(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 276
    sget-object v0, Lcom/veil/rear/WidgetWaker;->CAR_LINKS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    invoke-static {p0, p2}, Lcom/veil/rear/WidgetWaker;->carLink(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x37

    invoke-static {p0, v2}, Lcom/veil/rear/WidgetWaker;->waitUp(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sleep 0.5; "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "; sleep 1; "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 277
    :goto_0
    nop

    .line 279
    invoke-static {p0}, Lcom/veil/rear/WidgetWaker;->up(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "s(){ o=$(am start --display "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " -f $1 -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -n \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "\' 2>&1); case \"$o\" in *Error*|*Exception*) echo \"$o\"; exit 1;; esac; }; w(){ i=0; until "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "; do i=$((i+1)); [ $i -ge $1 ] && return 1; sleep 0.4; done; }; old(){ dumpsys activity activities | awk \'/^Display #/{d=$2} /\\* Hist /&&index($0,\" u0 "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/\")&&match($0,/ t[0-9]+/){t=substr($0,RSTART+2,RLENGTH-2); if(d==\"#"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\")m[t]=1; else o[t]=1} END{for(t in o)if(!(t in m))print t}\'; }; up(){ w 24 && return 0; t=$(old); if [ -n \"$t\" ]; then echo VEIL_AGAIN; for x in $t; do am stack remove $x; done; sleep 0.5; s 0x18800000; fi; w 55 && return 0; echo VEIL_SLOW; exit 1; }; "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 286
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "input -d "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " keyevent KEYCODE_WAKEUP; "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 287
    const-string v2, "start"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "s 0x18800000; up; "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "sleep 1"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 289
    :cond_1
    const-string v0, "move "

    invoke-virtual {p3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x5

    invoke-virtual {p3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cmd activity display move-stack "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "; "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "w 6 && { sleep 0.3; exit 0; }; s 0x10800000; up; sleep 0.5"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private sh(Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;
    .locals 3

    .line 255
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "sh"

    const-string v2, "-c"

    filled-new-array {v1, v2, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object p1

    return-object p1
.end method

.method private static task(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dumpsys activity activities | awk \'/^Display #/{d=$2} /\\* Hist /{h=index($0,\" u0 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/\")?$0:\"\"} /app=ProcessRecord/&&h!=\"\"&&!f{if(match(h,/ t[0-9]+/)){print d,substr(h,RSTART+2,RLENGTH-2);f=1}}\'"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static up(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 260
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/veil/rear/WidgetWaker;->up(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static up(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 262
    const-string v0, "."

    const-string v1, "\\."

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dumpsys activity activities | grep \'topResumedActivity=.* u"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/\' | grep -qv Splash"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static waitUp(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 61
    const/16 v0, 0x18

    invoke-static {p0, v0}, Lcom/veil/rear/WidgetWaker;->waitUp(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static waitUp(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 62
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/veil/rear/WidgetWaker;->waitUp(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static waitUp(Ljava/lang/String;II)Ljava/lang/String;
    .locals 1

    .line 63
    invoke-static {p0, p2}, Lcom/veil/rear/WidgetWaker;->up(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "i=0; until "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "; do i=$((i+1)); [ $i -ge "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " ] && { echo VEIL_SLOW; exit 1; }; sleep 0.4; done; "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method answerPrompts()V
    .locals 9

    .line 196
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    if-nez v0, :cond_0

    return-void

    .line 197
    :cond_0
    iget v5, p0, Lcom/veil/rear/WidgetWaker;->run:I

    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    iget v7, v0, Lcom/veil/rear/ShellDisplay;->id:I

    .line 198
    iget-object v6, p0, Lcom/veil/rear/WidgetWaker;->pkg:Ljava/lang/String;

    .line 199
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 200
    invoke-static {v3, v6}, Lcom/veil/rear/AppCode;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 201
    new-instance v0, Ljava/lang/Thread;

    new-instance v8, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;

    move-object v1, v8

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/WidgetWaker;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;I)V

    const-string v1, "prompts"

    invoke-direct {v0, v8, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 213
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 214
    return-void
.end method

.method answered()V
    .locals 4

    .line 217
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->pkg:Ljava/lang/String;

    invoke-static {v0}, Lcom/veil/rear/WidgetWaker;->byLink(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 219
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 220
    return-void
.end method

.method close()V
    .locals 4

    .line 246
    iget v0, p0, Lcom/veil/rear/WidgetWaker;->run:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/veil/rear/WidgetWaker;->run:I

    .line 247
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/WidgetWaker;->busy:Z

    .line 248
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/veil/rear/WidgetWaker;->waiting:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 249
    iget-object v2, p0, Lcom/veil/rear/WidgetWaker;->waiting:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 250
    invoke-direct {p0}, Lcom/veil/rear/WidgetWaker;->release()V

    .line 251
    const-string v2, ""

    iput-object v2, p0, Lcom/veil/rear/WidgetWaker;->pkg:Ljava/lang/String;

    .line 252
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/function/Consumer;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_0

    .line 253
    :cond_0
    return-void
.end method

.method synthetic lambda$answerPrompts$10$com-veil-rear-WidgetWaker()V
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->codeRefused()V

    return-void
.end method

.method synthetic lambda$answerPrompts$11$com-veil-rear-WidgetWaker(I)V
    .locals 1

    .line 211
    iget v0, p0, Lcom/veil/rear/WidgetWaker;->run:I

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->passwordOpen()V

    :cond_0
    return-void
.end method

.method synthetic lambda$answerPrompts$12$com-veil-rear-WidgetWaker(ILjava/lang/String;)V
    .locals 1

    .line 212
    iget v0, p0, Lcom/veil/rear/WidgetWaker;->run:I

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    const/4 v0, 0x5

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/veil/rear/Panel;->promptOpen(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$answerPrompts$13$com-veil-rear-WidgetWaker(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "prompt "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VeilWaker"

    invoke-static {v1, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    const-string v0, "NOCODE:"

    invoke-virtual {p4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 204
    iget-object p2, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    new-instance p3, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda8;

    invoke-direct {p3, p0, p1}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda8;-><init>(Lcom/veil/rear/WidgetWaker;I)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 205
    return-void

    .line 207
    :cond_0
    const-string v0, "WRONG"

    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 208
    invoke-static {p2, p3}, Lcom/veil/rear/AppCode;->refuse(Landroid/content/Context;Ljava/lang/String;)V

    .line 209
    iget-object p2, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    new-instance p3, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda9;

    invoke-direct {p3, p0}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda9;-><init>(Lcom/veil/rear/WidgetWaker;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 211
    :cond_1
    const-string p2, "PASSWORD:"

    invoke-virtual {p4, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    new-instance p3, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda10;

    invoke-direct {p3, p0, p1}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda10;-><init>(Lcom/veil/rear/WidgetWaker;I)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 212
    :cond_2
    const-string p2, "TELL:"

    invoke-virtual {p4, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    new-instance p3, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda11;

    invoke-direct {p3, p0, p1, p4}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda11;-><init>(Lcom/veil/rear/WidgetWaker;ILjava/lang/String;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 213
    :cond_3
    :goto_0
    return-void
.end method

.method synthetic lambda$answerPrompts$14$com-veil-rear-WidgetWaker(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;I)V
    .locals 3

    .line 201
    new-instance v0, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p3, p1, p4}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda4;-><init>(Lcom/veil/rear/WidgetWaker;ILandroid/content/Context;Ljava/lang/String;)V

    .line 213
    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    if-nez p2, :cond_0

    const-string p5, "press"

    goto :goto_0

    :cond_0
    const-string p5, "fill"

    :goto_0
    invoke-static {p4}, Lcom/veil/rear/WidgetWaker;->byLink(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "28000"

    goto :goto_1

    :cond_1
    const-string v1, "15000"

    :goto_1
    const-string v2, "prompt"

    filled-new-array {v2, p3, p4, p5, v1}, [Ljava/lang/String;

    move-result-object p3

    .line 201
    invoke-static {p1, p2, v0, p3}, Lcom/veil/rear/Shizuku;->helperLines(Landroid/content/Context;Ljava/lang/String;Ljava/util/function/Consumer;[Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$answerPrompts$9$com-veil-rear-WidgetWaker(I)V
    .locals 1

    .line 204
    iget v0, p0, Lcom/veil/rear/WidgetWaker;->run:I

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->codeMissing()V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$4$com-veil-rear-WidgetWaker()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/veil/rear/WidgetWaker;->busy:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->pkg:Ljava/lang/String;

    invoke-static {v0}, Lcom/veil/rear/WidgetWaker;->byLink(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/veil/rear/WidgetWaker;->release()V

    const-string v0, ""

    iput-object v0, p0, Lcom/veil/rear/WidgetWaker;->pkg:Ljava/lang/String;

    goto :goto_0

    .line 135
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/veil/rear/ShellDisplay;->setSurface(Landroid/view/Surface;)V

    .line 136
    :goto_0
    return-void

    .line 133
    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$open$5$com-veil-rear-WidgetWaker(ILcom/veil/rear/Shizuku$Result;Lcom/veil/rear/ShellDisplay$Codes;ZLjava/lang/String;Landroid/content/IntentSender;Landroid/content/Intent;)V
    .locals 1

    .line 161
    iget v0, p0, Lcom/veil/rear/WidgetWaker;->run:I

    if-ne p1, v0, :cond_4

    iget-object p1, p2, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    const-string v0, "VEIL_IN_USE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_4

    .line 163
    :cond_0
    const-string p1, "VeilWaker"

    if-eqz p4, :cond_1

    :try_start_0
    sget-object v0, Lcom/veil/rear/WidgetWaker;->TOP_ONLY:Ljava/util/Set;

    invoke-interface {v0, p5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    .line 168
    :catch_0
    move-exception p2

    goto :goto_1

    .line 163
    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, p3, v0}, Lcom/veil/rear/WidgetWaker;->open(Lcom/veil/rear/ShellDisplay$Codes;Z)V

    .line 164
    invoke-static {}, Lcom/veil/rear/Shizuku;->shellBinder()Landroid/os/IBinder;

    move-result-object p3

    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    iget v0, v0, Lcom/veil/rear/ShellDisplay;->id:I

    invoke-static {p3, p6, p7, v0}, Lcom/veil/rear/ShellDisplay;->send(Landroid/os/IBinder;Landroid/content/IntentSender;Landroid/content/Intent;I)V

    .line 165
    iget-object p3, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    iget p3, p3, Lcom/veil/rear/ShellDisplay;->id:I

    iget-object p2, p2, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    const/16 p6, 0xa

    const/16 p7, 0x20

    invoke-virtual {p2, p6, p7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    const-string p7, "link of "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    const-string p7, " on "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p6, " "

    invoke-virtual {p3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    if-eqz p4, :cond_2

    invoke-virtual {p0}, Lcom/veil/rear/WidgetWaker;->answerPrompts()V

    .line 167
    :cond_2
    iget-object p2, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    iget p2, p2, Lcom/veil/rear/ShellDisplay;->id:I

    invoke-direct {p0, p5, p2, p4}, Lcom/veil/rear/WidgetWaker;->revive(Ljava/lang/String;IZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 168
    goto :goto_2

    :goto_1
    const-string p3, "link"

    invoke-static {p1, p3, p2}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 169
    :goto_2
    iget-object p1, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/veil/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 170
    iget-object p1, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/veil/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    if-eqz p4, :cond_3

    const-wide/32 p3, 0x88b8

    goto :goto_3

    :cond_3
    const-wide/16 p3, 0x4e20

    :goto_3
    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 171
    return-void

    .line 161
    :cond_4
    :goto_4
    return-void
.end method

.method synthetic lambda$open$6$com-veil-rear-WidgetWaker(Ljava/lang/String;ZZZILandroid/content/IntentSender;Landroid/content/Intent;)V
    .locals 11

    .line 152
    move-object v1, p0

    move-object v6, p1

    iget-object v0, v1, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->displayCodes()Lcom/veil/rear/ShellDisplay$Codes;

    move-result-object v4

    .line 154
    const-string v0, ""

    if-eqz p3, :cond_0

    move-object v2, v0

    goto :goto_0

    .line 155
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "echo \"$a\" | awk \'/^Display #/{d=$2} /topResumedActivity=/&&d==\"#0\"&&index($0,\" u0 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/\"){f=1} END{exit !f}\' && { echo VEIL_IN_USE; exit 0; }; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    nop

    .line 156
    const-string v3, "."

    const-string v5, "\\."

    invoke-virtual {p1, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 158
    if-eqz p4, :cond_1

    const-string v0, "; [ $n = 1 ] && for i in $(seq 20); do for x in $p; do [ -d /proc/$x ] || { sleep 0.3; echo VEIL_ENDED $i; break 2; }; done; sleep 0.2; done; true"

    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "p=$(pidof "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "); n="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move v7, p2

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "; a=$(dumpsys activity activities); "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "for t in $(echo \"$a\" | sed -n \'s/.*Task{[^ ]* #\\([0-9]*\\) type=standard A=[0-9]*:"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " U=0 .*/\\1/p\' | sort -u); do am stack remove $t; n=1; done"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-direct {p0, v0}, Lcom/veil/rear/WidgetWaker;->sh(Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v3

    .line 159
    iget-object v0, v1, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/veil/rear/KeepAlive;->letOpen(Landroid/content/Context;Ljava/lang/String;)V

    .line 160
    iget-object v9, v1, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    new-instance v10, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;

    move-object v0, v10

    move-object v1, p0

    move/from16 v2, p5

    move v5, p3

    move-object v6, p1

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda2;-><init>(Lcom/veil/rear/WidgetWaker;ILcom/veil/rear/Shizuku$Result;Lcom/veil/rear/ShellDisplay$Codes;ZLjava/lang/String;Landroid/content/IntentSender;Landroid/content/Intent;)V

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 172
    return-void
.end method

.method synthetic lambda$revive$7$com-veil-rear-WidgetWaker(ILcom/veil/rear/Shizuku$Result;)V
    .locals 1

    .line 188
    iget v0, p0, Lcom/veil/rear/WidgetWaker;->run:I

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    iget p2, p2, Lcom/veil/rear/Shizuku$Result;->code:I

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Lcom/veil/rear/Panel;->linksDead(Z)V

    :cond_1
    return-void
.end method

.method synthetic lambda$revive$8$com-veil-rear-WidgetWaker(ILjava/lang/String;ILjava/lang/String;Z)V
    .locals 3

    .line 183
    const-wide/16 v0, 0xfa0

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 184
    iget v0, p0, Lcom/veil/rear/WidgetWaker;->run:I

    if-ne p1, v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pidof "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/veil/rear/WidgetWaker;->sh(Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v0

    iget v0, v0, Lcom/veil/rear/Shizuku$Result;->code:I

    if-nez v0, :cond_0

    goto :goto_0

    .line 185
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " was not started by its link: the card\'s links are dead"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VeilWaker"

    invoke-static {v1, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    invoke-static {p2}, Lcom/veil/rear/WidgetWaker;->waitUp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "am start --display "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " -f 0x18800000 -a android.intent.action.VIEW -n "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "; "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/veil/rear/WidgetWaker;->sh(Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object p2

    .line 187
    iget p3, p2, Lcom/veil/rear/Shizuku$Result;->code:I

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "opened for its card: "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    if-eqz p5, :cond_1

    iget-object p3, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    new-instance p4, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda13;

    invoke-direct {p4, p0, p1, p2}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda13;-><init>(Lcom/veil/rear/WidgetWaker;ILcom/veil/rear/Shizuku$Result;)V

    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 189
    :cond_1
    return-void

    .line 184
    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$wake$0$com-veil-rear-WidgetWaker(ILcom/veil/rear/Shizuku$Result;)V
    .locals 1

    .line 115
    iget v0, p0, Lcom/veil/rear/WidgetWaker;->run:I

    if-ne p1, v0, :cond_1

    iget p1, p2, Lcom/veil/rear/Shizuku$Result;->code:I

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/veil/rear/WidgetWaker;->finish(Z)V

    :cond_1
    return-void
.end method

.method synthetic lambda$wake$1$com-veil-rear-WidgetWaker(Ljava/lang/String;Landroid/content/ComponentName;ILjava/lang/String;I)V
    .locals 5

    .line 111
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 112
    invoke-virtual {p2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p3, p4}, Lcom/veil/rear/WidgetWaker;->script(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/veil/rear/WidgetWaker;->sh(Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object p2

    .line 113
    iget v2, p2, Lcom/veil/rear/Shizuku$Result;->code:I

    .line 114
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v0

    iget-object v0, p2, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, " "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, " on "

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ": "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " in "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " ms "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 113
    const-string p3, "VeilWaker"

    invoke-static {p3, p1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    iget-object p1, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    new-instance p3, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda5;

    invoke-direct {p3, p0, p5, p2}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda5;-><init>(Lcom/veil/rear/WidgetWaker;ILcom/veil/rear/Shizuku$Result;)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 116
    return-void
.end method

.method synthetic lambda$wake$2$com-veil-rear-WidgetWaker(IZ[Ljava/lang/String;Lcom/veil/rear/ShellDisplay$Codes;Ljava/lang/String;)V
    .locals 10

    .line 98
    iget v0, p0, Lcom/veil/rear/WidgetWaker;->run:I

    if-eq p1, v0, :cond_0

    return-void

    .line 99
    :cond_0
    const/4 v0, 0x1

    if-eqz p2, :cond_1

    invoke-direct {p0, v0}, Lcom/veil/rear/WidgetWaker;->finish(Z)V

    return-void

    .line 100
    :cond_1
    array-length p2, p3

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne p2, v1, :cond_2

    move p2, v0

    goto :goto_0

    :cond_2
    move p2, v2

    .line 102
    :goto_0
    if-nez p2, :cond_3

    invoke-direct {p0}, Lcom/veil/rear/WidgetWaker;->release()V

    .line 103
    :cond_3
    :try_start_0
    invoke-direct {p0, p4, v2}, Lcom/veil/rear/WidgetWaker;->open(Lcom/veil/rear/ShellDisplay$Codes;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    nop

    .line 105
    iget-object p4, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    iget v7, p4, Lcom/veil/rear/ShellDisplay;->id:I

    .line 107
    iget-object p4, p0, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p4, p5}, Lcom/veil/rear/Panel;->resolveLauncher(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v6

    .line 108
    if-nez v6, :cond_4

    invoke-direct {p0, v2}, Lcom/veil/rear/WidgetWaker;->finish(Z)V

    return-void

    .line 109
    :cond_4
    if-nez p2, :cond_5

    const-string p2, "start"

    :goto_1
    move-object v8, p2

    goto :goto_2

    :cond_5
    aget-object p2, p3, v2

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "#"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    const-string p2, "resume"

    goto :goto_1

    :cond_6
    aget-object p2, p3, v0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "move "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 110
    :goto_2
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda14;

    move-object v3, p3

    move-object v4, p0

    move-object v5, p5

    move v9, p1

    invoke-direct/range {v3 .. v9}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda14;-><init>(Lcom/veil/rear/WidgetWaker;Ljava/lang/String;Landroid/content/ComponentName;ILjava/lang/String;I)V

    const-string p1, "waker"

    invoke-direct {p2, p3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 116
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 117
    return-void

    .line 104
    :catch_0
    move-exception p1

    const-string p2, "VeilWaker"

    const-string p3, "display"

    invoke-static {p2, p3, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v2}, Lcom/veil/rear/WidgetWaker;->finish(Z)V

    return-void
.end method

.method synthetic lambda$wake$3$com-veil-rear-WidgetWaker(Ljava/lang/String;I)V
    .locals 10

    .line 93
    invoke-static {p1}, Lcom/veil/rear/WidgetWaker;->up(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/veil/rear/WidgetWaker;->sh(Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v0

    iget v0, v0, Lcom/veil/rear/Shizuku$Result;->code:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v6, v1

    goto :goto_0

    :cond_0
    move v6, v2

    .line 94
    :goto_0
    sget-object v0, Lcom/veil/rear/WidgetWaker;->TASK:Ljava/util/regex/Pattern;

    if-eqz v6, :cond_1

    const-string v3, ""

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lcom/veil/rear/WidgetWaker;->task(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/veil/rear/WidgetWaker;->sh(Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object v3

    iget-object v3, v3, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v1

    move-object v7, v4

    goto :goto_2

    :cond_2
    new-array v0, v2, [Ljava/lang/String;

    move-object v7, v0

    .line 96
    :goto_2
    if-eqz v6, :cond_3

    const/4 v0, 0x0

    goto :goto_3

    :cond_3
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->displayCodes()Lcom/veil/rear/ShellDisplay$Codes;

    move-result-object v0

    :goto_3
    move-object v8, v0

    .line 97
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda7;

    move-object v3, v1

    move-object v4, p0

    move v5, p2

    move-object v9, p1

    invoke-direct/range {v3 .. v9}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda7;-><init>(Lcom/veil/rear/WidgetWaker;IZ[Ljava/lang/String;Lcom/veil/rear/ShellDisplay$Codes;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 118
    return-void
.end method

.method look(Ljava/lang/String;Landroid/content/IntentSender;Landroid/content/Intent;)V
    .locals 1

    .line 145
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/veil/rear/WidgetWaker;->open(Ljava/lang/String;Landroid/content/IntentSender;Landroid/content/Intent;Z)V

    return-void
.end method

.method open(Ljava/lang/String;Landroid/content/IntentSender;Landroid/content/Intent;)V
    .locals 1

    .line 143
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/veil/rear/WidgetWaker;->open(Ljava/lang/String;Landroid/content/IntentSender;Landroid/content/Intent;Z)V

    return-void
.end method

.method pagesOn()I
    .locals 2

    .line 225
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/veil/rear/WidgetWaker;->OPENS_PAGES:Ljava/util/Set;

    iget-object v1, p0, Lcom/veil/rear/WidgetWaker;->pkg:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->display:Lcom/veil/rear/ShellDisplay;

    iget v0, v0, Lcom/veil/rear/ShellDisplay;->id:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method wake(Ljava/lang/String;Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 84
    invoke-static {p1}, Lcom/veil/rear/WidgetWaker;->needs(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    invoke-static {p1}, Lcom/veil/rear/WidgetWaker;->byLink(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 85
    :cond_0
    iget-boolean v0, p0, Lcom/veil/rear/WidgetWaker;->busy:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->pkg:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/veil/rear/WidgetWaker;->close()V

    .line 86
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->waiting:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    iget-boolean p2, p0, Lcom/veil/rear/WidgetWaker;->busy:Z

    if-eqz p2, :cond_2

    return-void

    .line 88
    :cond_2
    iput-boolean v1, p0, Lcom/veil/rear/WidgetWaker;->busy:Z

    .line 89
    iget-object p2, p0, Lcom/veil/rear/WidgetWaker;->pkg:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    invoke-direct {p0}, Lcom/veil/rear/WidgetWaker;->release()V

    iput-object p1, p0, Lcom/veil/rear/WidgetWaker;->pkg:Ljava/lang/String;

    .line 90
    :cond_3
    iget p2, p0, Lcom/veil/rear/WidgetWaker;->run:I

    add-int/2addr p2, v1

    iput p2, p0, Lcom/veil/rear/WidgetWaker;->run:I

    .line 91
    iget-object v0, p0, Lcom/veil/rear/WidgetWaker;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/WidgetWaker;->rest:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 92
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2}, Lcom/veil/rear/WidgetWaker$$ExternalSyntheticLambda6;-><init>(Lcom/veil/rear/WidgetWaker;Ljava/lang/String;I)V

    const-string p1, "waker"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 118
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 119
    return-void

    .line 84
    :cond_4
    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method
