.class final Lcom/veil/rear/GestureEdgeLayer$ShellLayer;
.super Ljava/lang/Object;
.source "GestureEdgeLayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/GestureEdgeLayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ShellLayer"
.end annotation


# instance fields
.field private axis:I

.field private final callback:Landroid/os/IBinder;

.field private channel:Landroid/view/InputChannel;

.field private channelSurface:Landroid/view/SurfaceControl;

.field private channelToken:Landroid/os/IBinder;

.field private final clientToken:Landroid/os/Binder;

.field private closed:Z

.field private final displayId:I

.field private downX:F

.field private downY:F

.field private final handler:Landroid/os/Handler;

.field private final height:I

.field private part:I

.field private receiver:Landroid/view/InputEventReceiver;

.field private stack:I

.field private final thread:Landroid/os/HandlerThread;

.field private topSurface:Landroid/view/SurfaceControl;

.field private final width:I

.field private zone:I


# direct methods
.method public static synthetic $r8$lambda$hGcwVp0sngK-TY366URXN6H93BU(Lcom/veil/rear/GestureEdgeLayer$ShellLayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->createReceiver()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetclosed(Lcom/veil/rear/GestureEdgeLayer$ShellLayer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->closed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandle(Lcom/veil/rear/GestureEdgeLayer$ShellLayer;Landroid/view/MotionEvent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->handle(Landroid/view/MotionEvent;)V

    return-void
.end method

.method constructor <init>(IIILandroid/os/IBinder;)V
    .locals 1

    .line 420
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 405
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->clientToken:Landroid/os/Binder;

    .line 573
    const/4 v0, 0x0

    iput v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->part:I

    .line 421
    iput p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->displayId:I

    .line 422
    iput p2, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->width:I

    .line 423
    iput p3, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->height:I

    .line 424
    iput-object p4, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->callback:Landroid/os/IBinder;

    .line 425
    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "lynk-edge"

    const/4 p3, -0x4

    invoke-direct {p1, p2, p3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->thread:Landroid/os/HandlerThread;

    .line 426
    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 427
    new-instance p1, Landroid/os/Handler;

    iget-object p2, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->handler:Landroid/os/Handler;

    .line 428
    return-void
.end method

.method private bindChannelWindow()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 528
    const-string v0, "android.view.InputApplicationHandle"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 529
    const-class v1, Landroid/os/IBinder;

    const-class v2, Ljava/lang/String;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 531
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 532
    iget-object v3, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->clientToken:Landroid/os/Binder;

    const-wide/16 v4, 0x1388

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-string v5, "VeilRear gesture channel"

    filled-new-array {v3, v5, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 534
    const-string v3, "android.view.InputWindowHandle"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 535
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v5}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 536
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 537
    iget v2, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->displayId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 538
    const-string v1, "name"

    const-string v2, "VeilRear gesture channel native"

    invoke-static {v3, v0, v1, v2}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 539
    const-string v1, "token"

    invoke-direct {p0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v3, v0, v1, v2}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 540
    const-string v1, "packageName"

    const-string v2, "com.android.shell"

    invoke-static {v3, v0, v1, v2}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 541
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ownerPid"

    invoke-static {v3, v0, v2, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 542
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ownerUid"

    invoke-static {v3, v0, v2, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 543
    const-string v1, "dispatchingTimeoutMillis"

    invoke-static {v3, v0, v1, v4}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 544
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "scaleFactor"

    invoke-static {v3, v0, v2, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 545
    const/16 v1, 0x7f6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "layoutParamsType"

    invoke-static {v3, v0, v2, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 546
    const/16 v1, 0x28

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "layoutParamsFlags"

    invoke-static {v3, v0, v2, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 547
    const-string v1, "frame"

    invoke-static {v3, v0, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smgetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    const/16 v2, 0x1e8

    const/16 v4, 0x48

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v5, v2, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 548
    const-string v1, "touchableRegion"

    invoke-static {v3, v0, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smgetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Region;

    invoke-virtual {v1}, Landroid/graphics/Region;->setEmpty()V

    .line 550
    const-string v1, "android.os.InputConfig"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 551
    const-string v2, "TRUSTED_OVERLAY"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    .line 552
    const-string v5, "NOT_FOCUSABLE"

    invoke-virtual {v1, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    or-int/2addr v2, v5

    .line 553
    const-string v5, "NOT_TOUCHABLE"

    invoke-virtual {v1, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v1, v2

    .line 554
    const-string v2, "inputConfig"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3, v0, v2, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 556
    new-instance v1, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v3, v0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda4;-><init>(Lcom/veil/rear/GestureEdgeLayer$ShellLayer;Ljava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smapply(Lcom/veil/rear/GestureEdgeLayer$TransactionAction;)V

    .line 564
    return-void
.end method

.method private bindGestureWindow(I)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 577
    iput p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->stack:I

    .line 578
    const-string v0, "android.view.InputApplicationHandle"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 579
    const-class v1, Landroid/os/IBinder;

    const-class v2, Ljava/lang/String;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 581
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 582
    iget-object v3, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->clientToken:Landroid/os/Binder;

    const-wide/16 v4, 0x1388

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-string v5, "VeilRear gesture channel"

    filled-new-array {v3, v5, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 584
    const-string v3, "android.view.InputWindowHandle"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 585
    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v5}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 586
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 587
    iget v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->displayId:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v1, v5}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 588
    const-string v1, "name"

    const-string v5, "VeilRear top gesture"

    invoke-static {v3, v0, v1, v5}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 589
    const-string v1, "token"

    invoke-direct {p0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelToken()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v3, v0, v1, v5}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 590
    const-string v1, "packageName"

    const-string v5, "com.android.shell"

    invoke-static {v3, v0, v1, v5}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 591
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v5, "ownerPid"

    invoke-static {v3, v0, v5, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 592
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v5, "ownerUid"

    invoke-static {v3, v0, v5, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 593
    const-string v1, "dispatchingTimeoutMillis"

    invoke-static {v3, v0, v1, v4}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 594
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v4, "scaleFactor"

    invoke-static {v3, v0, v4, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 595
    const/16 v1, 0x7f6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v4, "layoutParamsType"

    invoke-static {v3, v0, v4, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 596
    const/16 v1, 0x28

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v4, "layoutParamsFlags"

    invoke-static {v3, v0, v4, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 597
    const-string v1, "frame"

    invoke-static {v3, v0, v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smgetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    iget v4, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->width:I

    iget v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->height:I

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v6, v4, v5}, Landroid/graphics/Rect;->set(IIII)V

    .line 599
    iget v1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->height:I

    invoke-static {v1}, Lcom/veil/rear/GestureEdgeLayer;->edgeThickness(I)I

    move-result v1

    .line 600
    const-string v4, "touchableRegion"

    invoke-static {v3, v0, v4}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smgetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Region;

    .line 601
    iget v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->part:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_0

    invoke-virtual {v4}, Landroid/graphics/Region;->setEmpty()V

    goto :goto_1

    .line 602
    :cond_0
    new-instance v5, Landroid/graphics/Rect;

    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->part:I

    if-ne v7, v2, :cond_1

    move v2, v6

    goto :goto_0

    :cond_1
    iget v2, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->height:I

    sub-int/2addr v2, v1

    :goto_0
    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->width:I

    iget v8, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->height:I

    invoke-direct {v5, v6, v2, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v4, v5}, Landroid/graphics/Region;->set(Landroid/graphics/Rect;)Z

    .line 604
    :goto_1
    const-string v2, "android.os.InputConfig"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 605
    const-string v4, "TRUSTED_OVERLAY"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    .line 606
    const-string v6, "NOT_FOCUSABLE"

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v6

    or-int/2addr v4, v6

    .line 607
    const-string v6, "CLONE"

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    or-int/2addr v2, v4

    .line 608
    const-string v4, "inputConfig"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3, v0, v4, v2}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 610
    new-instance v2, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, p1, v3, v0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda7;-><init>(Lcom/veil/rear/GestureEdgeLayer$ShellLayer;ILjava/lang/Class;Ljava/lang/Object;)V

    invoke-static {v2}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smapply(Lcom/veil/rear/GestureEdgeLayer$TransactionAction;)V

    .line 622
    iget p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->displayId:I

    iget v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->width:I

    iget v2, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->height:I

    .line 623
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "input window bound display="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, " bottomEdge="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " size="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " uid="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 622
    const-string v0, "LynkGesture"

    invoke-static {v0, p1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 624
    return-void
.end method

.method private channelToken()Landroid/os/IBinder;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 569
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelToken:Landroid/os/IBinder;

    if-nez v0, :cond_0

    .line 570
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channel:Landroid/view/InputChannel;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getToken"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channel:Landroid/view/InputChannel;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelToken:Landroid/os/IBinder;

    .line 571
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelToken:Landroid/os/IBinder;

    return-object v0
.end method

.method private createChannelSurface(I)Landroid/view/SurfaceControl;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 505
    const-string v0, "android.view.SurfaceControl$Builder"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 506
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 507
    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setName"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string v4, "VeilRear gesture channel"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 508
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setBufferSize"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 509
    const/16 v4, 0x1e8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, 0x48

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setFormat"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    const-string v3, "build"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceControl;

    .line 513
    :try_start_0
    new-instance v1, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda0;-><init>(Landroid/view/SurfaceControl;I)V

    invoke-static {v1}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smapply(Lcom/veil/rear/GestureEdgeLayer$TransactionAction;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 523
    nop

    .line 524
    return-object v0

    .line 520
    :catchall_0
    move-exception p1

    .line 521
    invoke-virtual {v0}, Landroid/view/SurfaceControl;->release()V

    .line 522
    throw p1
.end method

.method private createContainerSurface(Ljava/lang/String;I)Landroid/view/SurfaceControl;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 484
    const-string v0, "android.view.SurfaceControl$Builder"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 485
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 486
    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "setName"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v3, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    const-string p1, "setContainerLayer"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 488
    const-string p1, "build"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/SurfaceControl;

    .line 490
    :try_start_0
    new-instance v0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1, p2}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda5;-><init>(Landroid/view/SurfaceControl;I)V

    invoke-static {v0}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smapply(Lcom/veil/rear/GestureEdgeLayer$TransactionAction;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 500
    nop

    .line 501
    return-object p1

    .line 497
    :catchall_0
    move-exception p2

    .line 498
    invoke-virtual {p1}, Landroid/view/SurfaceControl;->release()V

    .line 499
    throw p2
.end method

.method private createReceiver()V
    .locals 3

    .line 646
    :try_start_0
    new-instance v0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$1;

    iget-object v1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channel:Landroid/view/InputChannel;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$1;-><init>(Lcom/veil/rear/GestureEdgeLayer$ShellLayer;Landroid/view/InputChannel;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->receiver:Landroid/view/InputEventReceiver;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 660
    goto :goto_0

    .line 657
    :catchall_0
    move-exception v0

    .line 658
    const-string v1, "LynkGesture"

    const-string v2, "receiver"

    invoke-static {v1, v2, v0}, Lcom/veil/rear/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 659
    invoke-virtual {p0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->close()V

    .line 661
    :goto_0
    return-void
.end method

.method private grantInputChannel(Landroid/os/IBinder;Landroid/os/Parcelable;)Landroid/view/InputChannel;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 445
    const-string v0, "android.view.IWindowSession$Stub"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Landroid/os/IBinder;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    .line 446
    const-string v2, "asInterface"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 447
    nop

    .line 448
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x1

    if-ge v4, v2, :cond_2

    aget-object v6, v0, v4

    .line 449
    const-string v7, "grantInputChannel"

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    goto :goto_1

    .line 450
    :cond_0
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 451
    array-length v8, v7

    if-ne v8, v5, :cond_1

    aget-object v7, v7, v3

    .line 452
    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "android.view.WindowInputChannelParams"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 453
    nop

    .line 454
    move-object v1, v6

    goto :goto_2

    .line 448
    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 457
    :cond_2
    :goto_2
    if-eqz v1, :cond_4

    .line 459
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    aget-object v0, v0, v3

    .line 460
    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 461
    iget v4, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->displayId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v6, "displayId"

    invoke-static {v0, v2, v6, v4}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 462
    const-string v4, "surface"

    iget-object v6, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelSurface:Landroid/view/SurfaceControl;

    invoke-static {v0, v2, v4, v6}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 463
    const-string v4, "clientToken"

    iget-object v6, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->clientToken:Landroid/os/Binder;

    invoke-static {v0, v2, v4, v6}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 464
    const-string v4, "hostInputTransferToken"

    invoke-static {v0, v2, v4, p2}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 465
    nop

    .line 466
    const/16 p2, 0x38

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 465
    const-string v4, "flags"

    invoke-static {v0, v2, v4, p2}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 467
    const/16 p2, 0x7f6

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v4, "type"

    invoke-static {v0, v2, v4, p2}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 468
    new-instance p2, Landroid/os/Binder;

    invoke-direct {p2}, Landroid/os/Binder;-><init>()V

    const-string v4, "windowToken"

    invoke-static {v0, v2, v4, p2}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 469
    const-string p2, "inputTransferToken"

    invoke-virtual {v0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    .line 470
    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 471
    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 472
    new-array v3, v3, [Ljava/lang/Object;

    .line 473
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 472
    invoke-static {v0, v2, p2, v3}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 474
    const-string p2, "inputHandleName"

    const-string v3, "VeilRear gesture channel"

    invoke-static {v0, v2, p2, v3}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 476
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 477
    instance-of p2, p1, Landroid/view/InputChannel;

    if-eqz p2, :cond_3

    .line 480
    check-cast p1, Landroid/view/InputChannel;

    return-object p1

    .line 478
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "grantInputChannel \u672a\u8fd4\u56de InputChannel"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 457
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u7cfb\u7edf\u4e0d\u652f\u6301 WindowInputChannelParams"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private handle(Landroid/view/MotionEvent;)V
    .locals 11

    .line 664
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 665
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    .line 666
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    .line 667
    const-string v3, "LynkGesture"

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x1

    if-nez v0, :cond_3

    .line 668
    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->part:I

    if-eq v7, v6, :cond_1

    iget v6, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->height:I

    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->height:I

    invoke-static {v7}, Lcom/veil/rear/GestureEdgeLayer;->edgeThickness(I)I

    move-result v7

    sub-int/2addr v6, v7

    int-to-float v6, v6

    cmpl-float v6, v2, v6

    if-ltz v6, :cond_0

    goto :goto_0

    :cond_0
    move v6, v4

    goto :goto_1

    :cond_1
    :goto_0
    move v6, v5

    :goto_1
    iput v6, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->zone:I

    .line 669
    iput v4, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->axis:I

    .line 670
    iput v1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->downX:F

    .line 671
    iput v2, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->downY:F

    .line 672
    iget v4, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->zone:I

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "down zone="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " x="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " y="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 673
    iget v1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->zone:I

    if-ne v1, v5, :cond_2

    invoke-direct {p0, p1, v0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->sendTouch(Landroid/view/MotionEvent;I)V

    .line 674
    :cond_2
    return-void

    .line 676
    :cond_3
    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->zone:I

    if-eq v7, v5, :cond_4

    return-void

    .line 677
    :cond_4
    iget v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->axis:I

    if-nez v5, :cond_6

    iget v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->downX:F

    sub-float v5, v1, v5

    float-to-double v7, v5

    iget v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->downY:F

    sub-float v5, v2, v5

    float-to-double v9, v5

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    const-wide/high16 v9, 0x402c000000000000L    # 14.0

    cmpl-double v5, v7, v9

    if-ltz v5, :cond_6

    .line 678
    iget v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->downY:F

    sub-float/2addr v5, v2

    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->downX:F

    sub-float v7, v1, v7

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpl-float v5, v5, v7

    if-lez v5, :cond_5

    move v5, v6

    goto :goto_2

    :cond_5
    const/4 v5, 0x2

    :goto_2
    iput v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->axis:I

    .line 680
    :cond_6
    const/4 v5, 0x3

    if-eq v0, v6, :cond_7

    if-eq v0, v5, :cond_7

    .line 681
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->sendTouch(Landroid/view/MotionEvent;I)V

    .line 682
    return-void

    .line 684
    :cond_7
    if-ne v0, v6, :cond_9

    .line 685
    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->downX:F

    sub-float/2addr v1, v7

    .line 686
    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->downY:F

    sub-float/2addr v2, v7

    .line 687
    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->axis:I

    if-ne v7, v6, :cond_8

    iget v6, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->downY:F

    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->height:I

    int-to-float v7, v7

    const/high16 v8, 0x42400000    # 48.0f

    sub-float/2addr v7, v8

    cmpl-float v6, v6, v7

    if-ltz v6, :cond_8

    .line 688
    iget v6, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->zone:I

    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->width:I

    int-to-float v7, v7

    iget v8, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->height:I

    int-to-float v8, v8

    invoke-static {v6, v1, v2, v7, v8}, Lcom/veil/rear/GestureEdgeLayer;->recognize(IFFFF)Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_8
    const/4 v6, 0x0

    .line 689
    :goto_3
    iget v7, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->zone:I

    iget v8, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->axis:I

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "up zone="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " axis="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " dx="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " dy="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " result="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 691
    if-eqz v6, :cond_9

    .line 692
    invoke-direct {p0, v6}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->sendResult(Ljava/lang/String;)V

    .line 693
    move v0, v5

    .line 696
    :cond_9
    invoke-direct {p0, p1, v0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->sendTouch(Landroid/view/MotionEvent;I)V

    .line 697
    iput v4, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->zone:I

    .line 698
    return-void
.end method

.method static synthetic lambda$createChannelSurface$1(Landroid/view/SurfaceControl;ILjava/lang/Object;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 514
    const-class v2, Landroid/view/SurfaceControl;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 515
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 514
    const-string v1, "setLayerStack"

    move-object v0, p2

    move-object v4, p0

    invoke-static/range {v0 .. v5}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 516
    const-class v8, Landroid/view/SurfaceControl;

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 517
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    .line 516
    const-string v7, "setTrustedOverlay"

    move-object v6, p2

    move-object v10, p0

    invoke-static/range {v6 .. v11}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 518
    const-string p1, "show"

    const-class v0, Landroid/view/SurfaceControl;

    invoke-static {p2, p1, v0, p0}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 519
    return-void
.end method

.method static synthetic lambda$createContainerSurface$0(Landroid/view/SurfaceControl;ILjava/lang/Object;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 491
    const-class v2, Landroid/view/SurfaceControl;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 492
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 491
    const-string v1, "setLayerStack"

    move-object v0, p2

    move-object v4, p0

    invoke-static/range {v0 .. v5}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 493
    const-class v8, Landroid/view/SurfaceControl;

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 494
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    .line 493
    const-string v7, "setTrustedOverlay"

    move-object v6, p2

    move-object v10, p0

    invoke-static/range {v6 .. v11}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 495
    const-string p1, "show"

    const-class v0, Landroid/view/SurfaceControl;

    invoke-static {p2, p1, v0, p0}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 496
    return-void
.end method

.method static synthetic lambda$releaseSurface$6(Landroid/view/SurfaceControl;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 748
    const-string v0, "remove"

    const-class v1, Landroid/view/SurfaceControl;

    invoke-static {p1, v0, v1, p0}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    return-void
.end method

.method private static releaseSurface(Landroid/view/SurfaceControl;)V
    .locals 3

    .line 746
    if-nez p0, :cond_0

    return-void

    .line 748
    :cond_0
    :try_start_0
    new-instance v0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda3;-><init>(Landroid/view/SurfaceControl;)V

    invoke-static {v0}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smapply(Lcom/veil/rear/GestureEdgeLayer$TransactionAction;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 751
    goto :goto_0

    .line 749
    :catchall_0
    move-exception v0

    .line 750
    const-string v1, "LynkGesture"

    const-string v2, "remove surface"

    invoke-static {v1, v2, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 752
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Landroid/view/SurfaceControl;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    .line 753
    :goto_1
    return-void
.end method

.method private sendResult(Ljava/lang/String;)V
    .locals 3

    .line 718
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->callback:Landroid/os/IBinder;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->callback:Landroid/os/IBinder;

    invoke-interface {v0}, Landroid/os/IBinder;->pingBinder()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 719
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 721
    :try_start_0
    const-string v1, "com.veil.rear.IGestureCallback"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 722
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 723
    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->callback:Landroid/os/IBinder;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-interface {p1, v2, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 724
    :catchall_0
    move-exception p1

    .line 725
    :try_start_1
    const-string v1, "LynkGesture"

    const-string v2, "gesture callback"

    invoke-static {v1, v2, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 727
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 728
    nop

    .line 729
    return-void

    .line 727
    :catchall_1
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 728
    throw p1

    .line 718
    :cond_1
    :goto_1
    return-void
.end method

.method private sendTouch(Landroid/view/MotionEvent;I)V
    .locals 4

    .line 701
    invoke-static {p1}, Landroid/view/MotionEvent;->obtainNoHistory(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    .line 702
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 704
    :try_start_0
    invoke-virtual {v0, p2}, Landroid/view/MotionEvent;->setAction(I)V

    .line 705
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-virtual {v0, p2, p1}, Landroid/view/MotionEvent;->setLocation(FF)V

    .line 706
    const-string p1, "com.veil.rear.IGestureCallback"

    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 707
    const/4 p1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/view/MotionEvent;->writeToParcel(Landroid/os/Parcel;I)V

    .line 708
    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->callback:Landroid/os/IBinder;

    const/4 p2, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    invoke-interface {p1, v3, v1, p2, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 712
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 709
    :catch_0
    move-exception p1

    .line 710
    :try_start_1
    const-string p2, "LynkGesture"

    const-string v2, "gesture touch callback"

    invoke-static {p2, v2, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 712
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 713
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 714
    nop

    .line 715
    return-void

    .line 712
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 713
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 714
    throw p1
.end method

.method private setCrop(Ljava/lang/Object;Landroid/view/SurfaceControl;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 636
    :try_start_0
    const-string v1, "setCrop"

    const-class v2, Landroid/view/SurfaceControl;

    const-class v3, Landroid/graphics/Rect;

    new-instance v5, Landroid/graphics/Rect;

    iget v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->width:I

    iget v4, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->height:I

    const/4 v6, 0x0

    invoke-direct {v5, v6, v6, v0, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object v0, p1

    move-object v4, p2

    invoke-static/range {v0 .. v5}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 641
    goto :goto_0

    .line 638
    :catch_0
    move-exception v0

    .line 639
    const-class v3, Landroid/view/SurfaceControl;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->width:I

    .line 640
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 639
    const-string v2, "setWindowCrop"

    move-object v1, p1

    move-object v5, p2

    invoke-static/range {v1 .. v6}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 642
    :goto_0
    return-void
.end method


# virtual methods
.method close()V
    .locals 2

    .line 732
    iget-boolean v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 733
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->closed:Z

    .line 734
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda2;-><init>(Lcom/veil/rear/GestureEdgeLayer$ShellLayer;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 743
    return-void
.end method

.method cover(I)V
    .locals 2

    .line 627
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/GestureEdgeLayer$ShellLayer;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 632
    return-void
.end method

.method create(Landroid/os/IBinder;Landroid/os/Parcelable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 431
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 434
    iget v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->displayId:I

    invoke-static {v0}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$smdisplayLayerStack(I)I

    move-result v0

    .line 435
    invoke-direct {p0, v0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->createChannelSurface(I)Landroid/view/SurfaceControl;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelSurface:Landroid/view/SurfaceControl;

    .line 436
    invoke-direct {p0, p1, p2}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->grantInputChannel(Landroid/os/IBinder;Landroid/os/Parcelable;)Landroid/view/InputChannel;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channel:Landroid/view/InputChannel;

    .line 437
    invoke-direct {p0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->bindChannelWindow()V

    .line 438
    const-string p1, "VeilRear top gesture"

    invoke-direct {p0, p1, v0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->createContainerSurface(Ljava/lang/String;I)Landroid/view/SurfaceControl;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->topSurface:Landroid/view/SurfaceControl;

    .line 439
    invoke-direct {p0, v0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->bindGestureWindow(I)V

    .line 440
    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->handler:Landroid/os/Handler;

    new-instance p2, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer$$ExternalSyntheticLambda6;-><init>(Lcom/veil/rear/GestureEdgeLayer$ShellLayer;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 441
    return-void

    .line 432
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u8f93\u5165\u5bbf\u4e3b\u672a\u8fd4\u56de session/token"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method synthetic lambda$bindChannelWindow$2$com-veil-rear-GestureEdgeLayer$ShellLayer(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 557
    const-class v2, Landroid/view/SurfaceControl;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget-object v4, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelSurface:Landroid/view/SurfaceControl;

    .line 558
    const v0, 0x7fffff55

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 557
    const-string v1, "setLayer"

    move-object v0, p3

    invoke-static/range {v0 .. v5}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 559
    const-class v8, Landroid/view/SurfaceControl;

    iget-object v10, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelSurface:Landroid/view/SurfaceControl;

    const-string v7, "setInputWindowInfo"

    move-object v6, p3

    move-object v9, p1

    move-object v11, p2

    invoke-static/range {v6 .. v11}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 561
    const-class v2, Landroid/view/SurfaceControl;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    iget-object v4, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelSurface:Landroid/view/SurfaceControl;

    .line 562
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 561
    const-string v1, "setTrustedOverlay"

    invoke-static/range {v0 .. v5}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 563
    return-void
.end method

.method synthetic lambda$bindGestureWindow$3$com-veil-rear-GestureEdgeLayer$ShellLayer(ILjava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 611
    const-class v3, Landroid/view/SurfaceControl;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget-object v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->topSurface:Landroid/view/SurfaceControl;

    .line 612
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 611
    const-string v2, "setLayerStack"

    move-object v1, p4

    invoke-static/range {v1 .. v6}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 613
    const-class v3, Landroid/view/SurfaceControl;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    iget-object v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->topSurface:Landroid/view/SurfaceControl;

    .line 614
    const v1, 0x7fffff50

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 613
    const-string v2, "setLayer"

    move-object v1, p4

    invoke-static/range {v1 .. v6}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 615
    iget-object v1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->topSurface:Landroid/view/SurfaceControl;

    invoke-direct {p0, p4, v1}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->setCrop(Ljava/lang/Object;Landroid/view/SurfaceControl;)V

    .line 616
    const-class v3, Landroid/view/SurfaceControl;

    iget-object v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->topSurface:Landroid/view/SurfaceControl;

    const-string v2, "setInputWindowInfo"

    move-object v1, p4

    move-object v4, p2

    move-object v6, p3

    invoke-static/range {v1 .. v6}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 618
    const-class v3, Landroid/view/SurfaceControl;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    iget-object v5, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->topSurface:Landroid/view/SurfaceControl;

    .line 619
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    .line 618
    const-string v2, "setTrustedOverlay"

    move-object v1, p4

    invoke-static/range {v1 .. v6}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 620
    const-class v1, Landroid/view/SurfaceControl;

    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->topSurface:Landroid/view/SurfaceControl;

    const-string v2, "show"

    invoke-static {p4, v2, v1, v0}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 621
    return-void
.end method

.method synthetic lambda$close$5$com-veil-rear-GestureEdgeLayer$ShellLayer()V
    .locals 1

    .line 735
    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->receiver:Landroid/view/InputEventReceiver;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->receiver:Landroid/view/InputEventReceiver;

    invoke-virtual {v0}, Landroid/view/InputEventReceiver;->dispose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 736
    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channel:Landroid/view/InputChannel;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channel:Landroid/view/InputChannel;

    invoke-virtual {v0}, Landroid/view/InputChannel;->dispose()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 737
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelSurface:Landroid/view/SurfaceControl;

    invoke-static {v0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->releaseSurface(Landroid/view/SurfaceControl;)V

    .line 738
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->topSurface:Landroid/view/SurfaceControl;

    invoke-static {v0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->releaseSurface(Landroid/view/SurfaceControl;)V

    .line 739
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->channelSurface:Landroid/view/SurfaceControl;

    .line 740
    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->topSurface:Landroid/view/SurfaceControl;

    .line 741
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 742
    return-void
.end method

.method synthetic lambda$cover$4$com-veil-rear-GestureEdgeLayer$ShellLayer(I)V
    .locals 2

    .line 628
    iget-boolean v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->closed:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->part:I

    if-ne v0, p1, :cond_0

    goto :goto_1

    .line 629
    :cond_0
    iput p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->part:I

    .line 630
    :try_start_0
    iget p1, p0, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->stack:I

    invoke-direct {p0, p1}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->bindGestureWindow(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "LynkGesture"

    const-string v1, "cover"

    invoke-static {v0, v1, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 631
    :goto_0
    return-void

    .line 628
    :cond_1
    :goto_1
    return-void
.end method
