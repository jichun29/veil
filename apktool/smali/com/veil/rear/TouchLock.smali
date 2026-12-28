.class final Lcom/veil/rear/TouchLock;
.super Ljava/lang/Object;
.source "TouchLock.java"


# static fields
.field private static final HOLD_MS:J = 0x28aL

.field static final KEY:Ljava/lang/String; = "touchLock"

.field private static final OPEN_MS:J = 0x2710L

.field static final STATIC:Ljava/lang/String; = "staticLock"

.field private static final WAIT_MS:J = 0x5dcL


# instance fields
.field private final close:Ljava/lang/Runnable;

.field private downAt:J

.field private downX:F

.field private downY:F

.field private final fresh:Ljava/util/function/BooleanSupplier;

.field private held:Z

.field private final main:Landroid/os/Handler;

.field private open:Z

.field private final opening:Ljava/lang/Runnable;

.field private final pin:Ljava/util/function/BooleanSupplier;

.field private final say:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private view:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$W24HAGHHaE2oQmJg1f_w9xbEtnc(Lcom/veil/rear/TouchLock;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/TouchLock;->shut()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetdownAt(Lcom/veil/rear/TouchLock;)J
    .locals 2

    iget-wide v0, p0, Lcom/veil/rear/TouchLock;->downAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetfresh(Lcom/veil/rear/TouchLock;)Ljava/util/function/BooleanSupplier;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/TouchLock;->fresh:Ljava/util/function/BooleanSupplier;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetheld(Lcom/veil/rear/TouchLock;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/veil/rear/TouchLock;->held:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/veil/rear/TouchLock;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/TouchLock;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpin(Lcom/veil/rear/TouchLock;)Ljava/util/function/BooleanSupplier;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/TouchLock;->pin:Ljava/util/function/BooleanSupplier;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetview(Lcom/veil/rear/TouchLock;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/TouchLock;->view:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputheld(Lcom/veil/rear/TouchLock;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/veil/rear/TouchLock;->held:Z

    return-void
.end method

.method constructor <init>(Ljava/util/function/BooleanSupplier;Ljava/util/function/BooleanSupplier;Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BooleanSupplier;",
            "Ljava/util/function/BooleanSupplier;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/veil/rear/TouchLock;->main:Landroid/os/Handler;

    .line 32
    new-instance v0, Lcom/veil/rear/TouchLock$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/veil/rear/TouchLock$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/TouchLock;)V

    iput-object v0, p0, Lcom/veil/rear/TouchLock;->close:Ljava/lang/Runnable;

    .line 33
    new-instance v0, Lcom/veil/rear/TouchLock$1;

    invoke-direct {v0, p0}, Lcom/veil/rear/TouchLock$1;-><init>(Lcom/veil/rear/TouchLock;)V

    iput-object v0, p0, Lcom/veil/rear/TouchLock;->opening:Ljava/lang/Runnable;

    .line 46
    iput-object p2, p0, Lcom/veil/rear/TouchLock;->pin:Ljava/util/function/BooleanSupplier;

    iput-object p1, p0, Lcom/veil/rear/TouchLock;->fresh:Ljava/util/function/BooleanSupplier;

    iput-object p3, p0, Lcom/veil/rear/TouchLock;->say:Ljava/util/function/Consumer;

    return-void
.end method

.method static on(Landroid/content/SharedPreferences;)Z
    .locals 2

    .line 19
    const-string v0, "touchLock"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private shut()V
    .locals 2

    .line 83
    iget-boolean v0, p0, Lcom/veil/rear/TouchLock;->open:Z

    if-nez v0, :cond_0

    return-void

    .line 84
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/TouchLock;->open:Z

    .line 85
    const-string v0, "VeilLock"

    const-string v1, "locked"

    invoke-static {v0, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    iget-object v0, p0, Lcom/veil/rear/TouchLock;->say:Ljava/util/function/Consumer;

    const-string v1, "\u5df2\u9501\u5b9a"

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 87
    return-void
.end method

.method private used()V
    .locals 4

    .line 89
    iget-object v0, p0, Lcom/veil/rear/TouchLock;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/TouchLock;->close:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 90
    iget-object v0, p0, Lcom/veil/rear/TouchLock;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/TouchLock;->close:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 91
    return-void
.end method


# virtual methods
.method allows(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    .line 50
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 51
    if-nez v0, :cond_0

    iget-boolean v1, p0, Lcom/veil/rear/TouchLock;->open:Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "down open="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " device="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VeilLock"

    invoke-static {v2, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    :cond_0
    iget-boolean v1, p0, Lcom/veil/rear/TouchLock;->open:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/veil/rear/TouchLock;->held:Z

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/veil/rear/TouchLock;->used()V

    return v2

    .line 53
    :cond_1
    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 64
    :pswitch_1
    iget-boolean p1, p0, Lcom/veil/rear/TouchLock;->open:Z

    if-nez p1, :cond_6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v2, p0, Lcom/veil/rear/TouchLock;->downX:F

    sub-float/2addr p1, v2

    float-to-double v2, p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget p2, p0, Lcom/veil/rear/TouchLock;->downY:F

    sub-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    const-wide/high16 v2, 0x4040000000000000L    # 32.0

    cmpg-double p1, p1, v2

    if-gtz p1, :cond_2

    goto :goto_0

    .line 69
    :cond_2
    :pswitch_2
    iget-boolean p1, p0, Lcom/veil/rear/TouchLock;->held:Z

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/veil/rear/TouchLock;->open:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/veil/rear/TouchLock;->say:Ljava/util/function/Consumer;

    const-string p2, "\u957f\u6309\u89e3\u9501\u540e\u518d\u64cd\u4f5c"

    invoke-interface {p1, p2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 70
    :cond_3
    const/4 p1, 0x5

    if-ne v0, p1, :cond_4

    iget-boolean p1, p0, Lcom/veil/rear/TouchLock;->open:Z

    if-nez p1, :cond_5

    :cond_4
    iput-boolean v1, p0, Lcom/veil/rear/TouchLock;->held:Z

    .line 71
    :cond_5
    iget-object p1, p0, Lcom/veil/rear/TouchLock;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/veil/rear/TouchLock;->opening:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 72
    goto :goto_0

    .line 55
    :pswitch_3
    iput-object p1, p0, Lcom/veil/rear/TouchLock;->view:Landroid/view/View;

    .line 56
    iput-boolean v2, p0, Lcom/veil/rear/TouchLock;->held:Z

    .line 57
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/TouchLock;->downX:F

    .line 58
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/TouchLock;->downY:F

    .line 59
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/veil/rear/TouchLock;->downAt:J

    .line 60
    iget-object p1, p0, Lcom/veil/rear/TouchLock;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/veil/rear/TouchLock;->opening:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 61
    iget-object p1, p0, Lcom/veil/rear/TouchLock;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/veil/rear/TouchLock;->opening:Ljava/lang/Runnable;

    const-wide/16 v2, 0x28a

    invoke-virtual {p1, p2, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 62
    nop

    .line 75
    :cond_6
    :goto_0
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method open()Z
    .locals 1

    .line 97
    iget-boolean v0, p0, Lcom/veil/rear/TouchLock;->open:Z

    return v0
.end method

.method reset()V
    .locals 2

    .line 94
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/TouchLock;->held:Z

    iput-boolean v0, p0, Lcom/veil/rear/TouchLock;->open:Z

    .line 95
    iget-object v0, p0, Lcom/veil/rear/TouchLock;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 96
    return-void
.end method

.method unlock()V
    .locals 2

    .line 78
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/TouchLock;->open:Z

    .line 79
    iget-object v0, p0, Lcom/veil/rear/TouchLock;->say:Ljava/util/function/Consumer;

    const-string v1, "\u5df2\u89e3\u9501"

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 80
    invoke-direct {p0}, Lcom/veil/rear/TouchLock;->used()V

    .line 81
    return-void
.end method
