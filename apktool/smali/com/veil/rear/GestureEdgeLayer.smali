.class final Lcom/veil/rear/GestureEdgeLayer;
.super Ljava/lang/Object;
.source "GestureEdgeLayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/GestureEdgeLayer$TransactionAction;,
        Lcom/veil/rear/GestureEdgeLayer$ShellLayer;
    }
.end annotation


# static fields
.field private static final AXIS_SLOP:F = 14.0f

.field static final BOTTOM:I = 0x0

.field private static final CALLBACK_DESCRIPTOR:Ljava/lang/String; = "com.veil.rear.IGestureCallback"

.field private static final CALLBACK_EVENT:I = 0x1

.field private static final CALLBACK_TOUCH:I = 0x2

.field private static final CHANNEL_NAME:Ljava/lang/String; = "VeilRear gesture channel"

.field private static final CONNECTION_DESCRIPTOR:Ljava/lang/String; = "moe.shizuku.server.IShizukuServiceConnection"

.field private static final HOME_START:F = 48.0f

.field private static final HOST_FLAGS:I = 0x118

.field private static final INPUT_FLAGS:I = 0x28

.field static final NOTHING:I = 0x2

.field private static final SERVICE_DESCRIPTOR:Ljava/lang/String; = "moe.shizuku.server.IShizukuService"

.field private static final TAG:Ljava/lang/String; = "LynkGesture"

.field private static final TOP_LAYER:I = 0x7fffff50

.field private static final TOP_NAME:Ljava/lang/String; = "VeilRear top gesture"

.field private static final TRANSACTION_ADD_USER_SERVICE:I = 0xc

.field private static final TRANSACTION_REMOVE_USER_SERVICE:I = 0xd

.field static final WHOLE:I = 0x1

.field private static final WINDOW_TYPE_OVERLAY:I = 0x7f6

.field private static swept:Z


# instance fields
.field private final applicationContext:Landroid/content/Context;

.field private backend:Landroid/os/IBinder;

.field private final callback:Landroid/os/Binder;

.field private volatile closed:Z

.field private final connection:Landroid/os/Binder;

.field private volatile covered:I

.field private final displayId:I

.field private final height:I

.field private hostContext:Landroid/content/Context;

.field private hostView:Landroid/view/View;

.field private hostWindowManager:Landroid/view/WindowManager;

.field private final mainHandler:Landroid/os/Handler;

.field private final onBack:Ljava/lang/Runnable;

.field private final onHome:Ljava/lang/Runnable;

.field private final onTouch:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Landroid/view/MotionEvent;",
            ">;"
        }
    .end annotation
.end field

.field private startThread:Ljava/lang/Thread;

.field private final width:I


# direct methods
.method public static synthetic $r8$lambda$eL4AGukXI-XVeBj_NCykNrr4GsE(Lcom/veil/rear/GestureEdgeLayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/GestureEdgeLayer;->startBackend()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleCallback(Lcom/veil/rear/GestureEdgeLayer;ILandroid/os/Parcel;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/veil/rear/GestureEdgeLayer;->handleCallback(ILandroid/os/Parcel;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleConnection(Lcom/veil/rear/GestureEdgeLayer;ILandroid/os/Parcel;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/veil/rear/GestureEdgeLayer;->handleConnection(ILandroid/os/Parcel;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smapply(Lcom/veil/rear/GestureEdgeLayer$TransactionAction;)V
    .locals 0

    invoke-static {p0}, Lcom/veil/rear/GestureEdgeLayer;->apply(Lcom/veil/rear/GestureEdgeLayer$TransactionAction;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdisplayLayerStack(I)I
    .locals 0

    invoke-static {p0}, Lcom/veil/rear/GestureEdgeLayer;->displayLayerStack(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/veil/rear/GestureEdgeLayer;->getField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/veil/rear/GestureEdgeLayer;->invoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminvoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/veil/rear/GestureEdgeLayer;->invoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsetField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/veil/rear/GestureEdgeLayer;->setField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;IIILjava/lang/Runnable;Ljava/lang/Runnable;Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "III",
            "Ljava/lang/Runnable;",
            "Ljava/lang/Runnable;",
            "Ljava/util/function/Consumer<",
            "Landroid/view/MotionEvent;",
            ">;)V"
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->mainHandler:Landroid/os/Handler;

    .line 72
    new-instance v0, Lcom/veil/rear/GestureEdgeLayer$1;

    invoke-direct {v0, p0}, Lcom/veil/rear/GestureEdgeLayer$1;-><init>(Lcom/veil/rear/GestureEdgeLayer;)V

    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    .line 79
    new-instance v0, Lcom/veil/rear/GestureEdgeLayer$2;

    invoke-direct {v0, p0}, Lcom/veil/rear/GestureEdgeLayer$2;-><init>(Lcom/veil/rear/GestureEdgeLayer;)V

    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->callback:Landroid/os/Binder;

    .line 278
    const/4 v0, 0x0

    iput v0, p0, Lcom/veil/rear/GestureEdgeLayer;->covered:I

    .line 99
    iput-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->applicationContext:Landroid/content/Context;

    .line 100
    iput p2, p0, Lcom/veil/rear/GestureEdgeLayer;->displayId:I

    .line 101
    iput p3, p0, Lcom/veil/rear/GestureEdgeLayer;->width:I

    .line 102
    iput p4, p0, Lcom/veil/rear/GestureEdgeLayer;->height:I

    .line 103
    iput-object p5, p0, Lcom/veil/rear/GestureEdgeLayer;->onBack:Ljava/lang/Runnable;

    .line 104
    iput-object p6, p0, Lcom/veil/rear/GestureEdgeLayer;->onHome:Ljava/lang/Runnable;

    .line 105
    iput-object p7, p0, Lcom/veil/rear/GestureEdgeLayer;->onTouch:Ljava/util/function/Consumer;

    .line 106
    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    const-string p2, "moe.shizuku.server.IShizukuServiceConnection"

    const/4 p3, 0x0

    invoke-virtual {p1, p3, p2}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 107
    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->callback:Landroid/os/Binder;

    const-string p2, "com.veil.rear.IGestureCallback"

    invoke-virtual {p1, p3, p2}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 108
    return-void
.end method

.method private static apply(Lcom/veil/rear/GestureEdgeLayer$TransactionAction;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 780
    const-string v0, "close"

    const-string v1, "android.view.SurfaceControl$Transaction"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 781
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 783
    :try_start_0
    invoke-interface {p0, v3}, Lcom/veil/rear/GestureEdgeLayer$TransactionAction;->run(Ljava/lang/Object;)V

    .line 784
    const-string p0, "apply"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 786
    :try_start_1
    new-array p0, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v0, p0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 787
    nop

    .line 788
    :goto_0
    return-void

    .line 786
    :catchall_1
    move-exception p0

    :try_start_2
    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 787
    :goto_1
    throw p0
.end method

.method private bindBackend(Landroid/os/IBinder;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 207
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 208
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 210
    :try_start_0
    const-string v2, "moe.shizuku.server.IShizukuService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 211
    iget-object v2, p0, Lcom/veil/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 212
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 213
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/veil/rear/GestureEdgeLayer;->serviceArgs(Z)Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 214
    const/16 v3, 0xc

    invoke-interface {p1, v3, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 215
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 216
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 218
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 219
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 220
    nop

    .line 221
    return-void

    .line 218
    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 219
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 220
    throw p1
.end method

.method private createInputHost(Landroid/content/Context;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 135
    const-string v0, "display"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 137
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 138
    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {p1, v0}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    move-result-object p1

    .line 141
    const/16 v0, 0x7f6

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->hostContext:Landroid/content/Context;

    .line 142
    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->hostContext:Landroid/content/Context;

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->hostWindowManager:Landroid/view/WindowManager;

    .line 143
    new-instance p1, Landroid/view/View;

    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->hostContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    .line 144
    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 146
    new-instance p1, Landroid/view/WindowManager$LayoutParams;

    const/16 v5, 0x118

    const/4 v6, -0x3

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/16 v4, 0x7f6

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 148
    const/16 v0, 0x33

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 149
    const/4 v0, 0x0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 150
    const-string v0, "VeilRear input host"

    invoke-virtual {p1, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 151
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->hostWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/veil/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    invoke-interface {v0, v1, p1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    return-void

    .line 138
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "\u4e3b\u5c4f\u4e0d\u53ef\u7528"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static displayLayerStack(I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 768
    const-string v0, "android.hardware.display.DisplayManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 769
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 770
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getDisplayInfo"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 771
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 772
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "layerStack"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static edgeThickness(I)I
    .locals 1

    .line 764
    int-to-float p0, p0

    const v0, 0x3e19999a    # 0.15f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static getField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 801
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 802
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private handleCallback(ILandroid/os/Parcel;)Z
    .locals 3

    .line 335
    const v0, 0x5f4e5446

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    return v1

    .line 336
    :cond_0
    const-string v0, "com.veil.rear.IGestureCallback"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 337
    const/4 v0, 0x2

    const/4 v2, 0x1

    if-ne p1, v0, :cond_1

    .line 338
    sget-object p1, Landroid/view/MotionEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/MotionEvent;

    .line 339
    iget-object p2, p0, Lcom/veil/rear/GestureEdgeLayer;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/veil/rear/GestureEdgeLayer$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/veil/rear/GestureEdgeLayer$$ExternalSyntheticLambda2;-><init>(Lcom/veil/rear/GestureEdgeLayer;Landroid/view/MotionEvent;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 346
    return v2

    .line 348
    :cond_1
    if-eq p1, v2, :cond_2

    return v1

    .line 349
    :cond_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 350
    const-string p2, "back"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/veil/rear/GestureEdgeLayer;->onBack:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 351
    :cond_3
    const-string p2, "home"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/veil/rear/GestureEdgeLayer;->onHome:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 352
    :cond_4
    :goto_0
    return v2
.end method

.method private handleConnection(ILandroid/os/Parcel;)Z
    .locals 2

    .line 313
    const v0, 0x5f4e5446

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    return v1

    .line 314
    :cond_0
    const-string v0, "moe.shizuku.server.IShizukuServiceConnection"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 315
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 316
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    .line 317
    iget-object p2, p0, Lcom/veil/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    monitor-enter p2

    .line 318
    :try_start_0
    iput-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    .line 319
    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 320
    monitor-exit p2

    .line 321
    return v0

    .line 320
    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 323
    :cond_1
    const/4 p2, 0x2

    if-ne p1, p2, :cond_3

    .line 324
    iget-object p1, p0, Lcom/veil/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    monitor-enter p1

    .line 325
    const/4 p2, 0x0

    :try_start_1
    iput-object p2, p0, Lcom/veil/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    .line 326
    iget-object p2, p0, Lcom/veil/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    .line 327
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 328
    iget-boolean p1, p0, Lcom/veil/rear/GestureEdgeLayer;->closed:Z

    if-nez p1, :cond_2

    const-string p1, "LynkGesture"

    const-string p2, "gesture backend disconnected"

    invoke-static {p1, p2}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    :cond_2
    return v0

    .line 327
    :catchall_1
    move-exception p2

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p2

    .line 331
    :cond_3
    return v1
.end method

.method private hostInputToken()Landroid/os/Parcelable;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 372
    const-class v0, Landroid/view/View;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getRootSurfaceControl"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/veil/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 373
    const/4 v2, 0x0

    if-nez v0, :cond_0

    return-object v2

    .line 374
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getInputTransferToken"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 375
    instance-of v1, v0, Landroid/os/Parcelable;

    if-eqz v1, :cond_1

    move-object v2, v0

    check-cast v2, Landroid/os/Parcelable;

    :cond_1
    return-object v2
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 792
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    filled-new-array {p2, p3}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {p4, p5}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 793
    return-void
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 797
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 798
    return-void
.end method

.method static prepareHiddenApi()V
    .locals 5

    .line 126
    :try_start_0
    const-string v0, "Landroid/view/"

    const-string v1, "Landroid/window/"

    const-string v2, "Landroid/os/"

    const-string v3, "Landroid/hardware/display/"

    const-string v4, "Landroid/app/"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lsposed/hiddenapibypass/HiddenApiBypass;->addHiddenApiExemptions([Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 131
    goto :goto_0

    .line 129
    :catchall_0
    move-exception v0

    .line 130
    const-string v1, "LynkGesture"

    const-string v2, "hiddenapi bypass"

    invoke-static {v1, v2, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 132
    :goto_0
    return-void
.end method

.method static recognize(IFFFF)Ljava/lang/String;
    .locals 1

    .line 757
    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    neg-float p0, p2

    const p2, 0x3e3851ec    # 0.18f

    mul-float/2addr p4, p2

    const/high16 p2, 0x42700000    # 60.0f

    invoke-static {p2, p4}, Ljava/lang/Math;->min(FF)F

    move-result p2

    cmpl-float p0, p0, p2

    if-lez p0, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p1, 0x3ecccccd    # 0.4f

    mul-float/2addr p3, p1

    cmpg-float p0, p0, p3

    if-gez p0, :cond_0

    .line 758
    const-string p0, "home"

    return-object p0

    .line 760
    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private serviceArgs(Z)Landroid/os/Bundle;
    .locals 4

    .line 190
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 191
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/veil/rear/GestureEdgeLayer;->applicationContext:Landroid/content/Context;

    const-class v3, Lcom/veil/rear/GestureBackend;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "shizuku:user-service-arg-component"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 193
    const-string v1, "shizuku:user-service-arg-tag"

    const-string v2, "lynk_gesture"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    if-eqz p1, :cond_0

    .line 195
    const-string p1, "shizuku:user-service-remove"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 196
    return-object v0

    .line 198
    :cond_0
    const-string p1, "shizuku:user-service-arg-debuggable"

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 199
    const-string p1, "shizuku:user-service-arg-version-code"

    const/16 v2, 0x63

    invoke-virtual {v0, p1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 200
    const-string p1, "shizuku:user-service-arg-daemon"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 201
    const-string p1, "shizuku:user-service-arg-use-32-bit-app-process"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 202
    const-string p1, "shizuku:user-service-arg-process-name"

    const-string v1, "gesture_bridge"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    return-object v0
.end method

.method private static setField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 807
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 808
    invoke-virtual {p0, p1, p3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 809
    return-void
.end method

.method static start(Landroid/view/View;IIILjava/lang/Runnable;Ljava/lang/Runnable;Ljava/util/function/Consumer;)Lcom/veil/rear/GestureEdgeLayer;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "III",
            "Ljava/lang/Runnable;",
            "Ljava/lang/Runnable;",
            "Ljava/util/function/Consumer<",
            "Landroid/view/MotionEvent;",
            ">;)",
            "Lcom/veil/rear/GestureEdgeLayer;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 112
    if-eqz p1, :cond_1

    .line 113
    invoke-static {}, Lcom/veil/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    new-instance v0, Lcom/veil/rear/GestureEdgeLayer;

    .line 116
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    move-object v1, v0

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/veil/rear/GestureEdgeLayer;-><init>(Landroid/content/Context;IIILjava/lang/Runnable;Ljava/lang/Runnable;Ljava/util/function/Consumer;)V

    .line 117
    iget-object p0, v0, Lcom/veil/rear/GestureEdgeLayer;->applicationContext:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/veil/rear/GestureEdgeLayer;->createInputHost(Landroid/content/Context;)V

    .line 118
    new-instance p0, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/veil/rear/GestureEdgeLayer$$ExternalSyntheticLambda1;

    invoke-direct {p1, v0}, Lcom/veil/rear/GestureEdgeLayer$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/GestureEdgeLayer;)V

    const-string p2, "lynk-gesture-start"

    invoke-direct {p0, p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object p0, v0, Lcom/veil/rear/GestureEdgeLayer;->startThread:Ljava/lang/Thread;

    .line 119
    iget-object p0, v0, Lcom/veil/rear/GestureEdgeLayer;->startThread:Ljava/lang/Thread;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 120
    iget-object p0, v0, Lcom/veil/rear/GestureEdgeLayer;->startThread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 121
    return-object v0

    .line 113
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Shizuku \u672a\u6388\u6743"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 112
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u624b\u52bf\u5c42\u4e0d\u80fd\u6302\u5230\u4e3b\u5c4f"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private startBackend()V
    .locals 6

    .line 156
    const-string v0, "LynkGesture"

    :try_start_0
    invoke-direct {p0}, Lcom/veil/rear/GestureEdgeLayer;->waitForHost()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 157
    invoke-static {}, Lcom/veil/rear/GestureEdgeLayer;->windowSession()Landroid/os/IBinder;

    move-result-object v1

    .line 158
    invoke-direct {p0}, Lcom/veil/rear/GestureEdgeLayer;->hostInputToken()Landroid/os/Parcelable;

    move-result-object v2

    .line 159
    if-eqz v2, :cond_1

    .line 162
    invoke-static {}, Lcom/veil/rear/Shizuku;->shellBinder()Landroid/os/IBinder;

    move-result-object v3

    .line 163
    if-eqz v3, :cond_0

    .line 164
    iget-object v4, p0, Lcom/veil/rear/GestureEdgeLayer;->applicationContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/veil/rear/GestureEdgeLayer;->sweep(Landroid/content/Context;)V

    .line 165
    invoke-direct {p0, v3}, Lcom/veil/rear/GestureEdgeLayer;->bindBackend(Landroid/os/IBinder;)V

    .line 166
    invoke-direct {p0}, Lcom/veil/rear/GestureEdgeLayer;->waitForBackend()V

    .line 167
    invoke-direct {p0, v1, v2}, Lcom/veil/rear/GestureEdgeLayer;->startLayer(Landroid/os/IBinder;Landroid/os/Parcelable;)V

    .line 168
    iget v1, p0, Lcom/veil/rear/GestureEdgeLayer;->displayId:I

    iget v2, p0, Lcom/veil/rear/GestureEdgeLayer;->width:I

    iget v3, p0, Lcom/veil/rear/GestureEdgeLayer;->height:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "gesture backend ready display="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " size="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    goto :goto_0

    .line 163
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Shizuku \u670d\u52a1\u4e0d\u53ef\u7528"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 160
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "\u8f93\u5165\u5bbf\u4e3b\u672a\u63d0\u4f9b InputTransferToken"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 156
    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "\u8f93\u5165\u5bbf\u4e3b\u672a\u5b8c\u6210\u6302\u8f7d"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 170
    :catchall_0
    move-exception v1

    .line 171
    iget-boolean v2, p0, Lcom/veil/rear/GestureEdgeLayer;->closed:Z

    if-nez v2, :cond_3

    const-string v2, "gesture bridge failed"

    invoke-static {v0, v2, v1}, Lcom/veil/rear/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 172
    :cond_3
    invoke-virtual {p0}, Lcom/veil/rear/GestureEdgeLayer;->close()V

    .line 174
    :goto_0
    return-void
.end method

.method private startLayer(Landroid/os/IBinder;Landroid/os/Parcelable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 254
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 255
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 257
    :try_start_0
    const-string v2, "com.veil.rear.IGestureBackend"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 258
    iget v2, p0, Lcom/veil/rear/GestureEdgeLayer;->displayId:I

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 259
    iget v2, p0, Lcom/veil/rear/GestureEdgeLayer;->width:I

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 260
    iget v2, p0, Lcom/veil/rear/GestureEdgeLayer;->height:I

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 261
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 262
    const/4 p1, 0x0

    invoke-virtual {v0, p2, p1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 263
    iget-object p2, p0, Lcom/veil/rear/GestureEdgeLayer;->callback:Landroid/os/Binder;

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 264
    iget-object p2, p0, Lcom/veil/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    const/4 v2, 0x1

    invoke-interface {p2, v2, v0, v1, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 265
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 267
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 268
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 269
    nop

    .line 270
    iget p1, p0, Lcom/veil/rear/GestureEdgeLayer;->covered:I

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/veil/rear/GestureEdgeLayer;->covered:I

    invoke-virtual {p0, p1}, Lcom/veil/rear/GestureEdgeLayer;->cover(I)V

    .line 271
    :cond_0
    return-void

    .line 267
    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 268
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 269
    throw p1
.end method

.method private stopLayer()V
    .locals 5

    .line 296
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    .line 297
    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroid/os/IBinder;->pingBinder()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 298
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 299
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 301
    :try_start_0
    const-string v3, "com.veil.rear.IGestureBackend"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 302
    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v0, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 303
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 307
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 308
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 309
    goto :goto_1

    .line 304
    :catchall_0
    move-exception v0

    .line 305
    :try_start_1
    const-string v3, "LynkGesture"

    const-string v4, "stop backend layer"

    invoke-static {v3, v4, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 310
    :goto_1
    return-void

    .line 307
    :catchall_1
    move-exception v0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 308
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 309
    throw v0

    .line 297
    :cond_1
    :goto_2
    return-void
.end method

.method private static declared-synchronized sweep(Landroid/content/Context;)V
    .locals 5

    const-class v0, Lcom/veil/rear/GestureEdgeLayer;

    monitor-enter v0

    .line 180
    :try_start_0
    sget-boolean v1, Lcom/veil/rear/GestureEdgeLayer;->swept:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 181
    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/veil/rear/GestureEdgeLayer;->swept:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 183
    :try_start_2
    const-string v1, "pkill"

    const-string v2, "-f"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "^"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, ":gesture_bridge"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/Shizuku;->output([Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 186
    goto :goto_0

    .line 184
    :catch_0
    move-exception p0

    .line 185
    :try_start_3
    const-string v1, "LynkGesture"

    const-string v2, "sweep"

    invoke-static {v1, v2, p0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 187
    :goto_0
    monitor-exit v0

    return-void

    .line 179
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private unbindBackend()V
    .locals 5

    .line 224
    invoke-static {}, Lcom/veil/rear/Shizuku;->shellBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 225
    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroid/os/IBinder;->pingBinder()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 226
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 227
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 229
    :try_start_0
    const-string v3, "moe.shizuku.server.IShizukuService"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 230
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 231
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 232
    invoke-direct {p0, v3}, Lcom/veil/rear/GestureEdgeLayer;->serviceArgs(Z)Landroid/os/Bundle;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 233
    const/16 v3, 0xd

    invoke-interface {v0, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 234
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 235
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 236
    :catchall_0
    move-exception v0

    .line 237
    :try_start_1
    const-string v3, "LynkGesture"

    const-string v4, "unbind backend"

    invoke-static {v3, v4, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 239
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 240
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 241
    nop

    .line 242
    return-void

    .line 239
    :catchall_1
    move-exception v0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 240
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 241
    throw v0

    .line 225
    :cond_1
    :goto_1
    return-void
.end method

.method private waitForBackend()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    monitor-enter v0

    .line 246
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x12c

    if-ge v1, v2, :cond_0

    :try_start_0
    iget-object v2, p0, Lcom/veil/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    if-nez v2, :cond_0

    iget-boolean v2, p0, Lcom/veil/rear/GestureEdgeLayer;->closed:Z

    if-nez v2, :cond_0

    .line 247
    iget-object v2, p0, Lcom/veil/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    const-wide/16 v3, 0x32

    invoke-virtual {v2, v3, v4}, Ljava/lang/Object;->wait(J)V

    .line 246
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 249
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 250
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    if-eqz v0, :cond_1

    .line 251
    return-void

    .line 250
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u624b\u52bf\u540e\u7aef\u672a\u542f\u52a8"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 249
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private waitForHost()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 356
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x64

    if-ge v1, v2, :cond_1

    iget-boolean v2, p0, Lcom/veil/rear/GestureEdgeLayer;->closed:Z

    if-nez v2, :cond_1

    .line 357
    iget-object v2, p0, Lcom/veil/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/veil/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_0

    iget-object v2, p0, Lcom/veil/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    .line 358
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :cond_0

    const/4 v0, 0x1

    return v0

    .line 359
    :cond_0
    const-wide/16 v2, 0x14

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 356
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 361
    :cond_1
    return v0
.end method

.method private static windowSession()Landroid/os/IBinder;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 365
    const-string v0, "android.view.WindowManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    .line 366
    const-string v3, "getWindowSession"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 367
    instance-of v1, v0, Landroid/os/IInterface;

    if-eqz v1, :cond_0

    .line 368
    check-cast v0, Landroid/os/IInterface;

    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0

    .line 367
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "IWindowSession \u4e0d\u53ef\u7528"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method close()V
    .locals 2

    .line 379
    iget-boolean v0, p0, Lcom/veil/rear/GestureEdgeLayer;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 380
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/GestureEdgeLayer;->closed:Z

    .line 381
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    monitor-enter v0

    .line 382
    :try_start_0
    iget-object v1, p0, Lcom/veil/rear/GestureEdgeLayer;->connection:Landroid/os/Binder;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 383
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 384
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->startThread:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->startThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 385
    :cond_1
    invoke-direct {p0}, Lcom/veil/rear/GestureEdgeLayer;->stopLayer()V

    .line 386
    invoke-direct {p0}, Lcom/veil/rear/GestureEdgeLayer;->unbindBackend()V

    .line 387
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    .line 388
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/GestureEdgeLayer$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/veil/rear/GestureEdgeLayer$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/GestureEdgeLayer;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 396
    return-void

    .line 383
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method cover(I)V
    .locals 4

    .line 280
    iput p1, p0, Lcom/veil/rear/GestureEdgeLayer;->covered:I

    .line 281
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    .line 282
    iget-boolean v1, p0, Lcom/veil/rear/GestureEdgeLayer;->closed:Z

    if-nez v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_3

    .line 283
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 285
    :try_start_0
    const-string v2, "com.veil.rear.IGestureBackend"

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 286
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 287
    const/4 p1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x3

    invoke-interface {v0, v3, v1, p1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 292
    goto :goto_1

    .line 291
    :catchall_0
    move-exception p1

    goto :goto_2

    .line 288
    :catch_0
    move-exception p1

    .line 289
    :try_start_1
    const-string v0, "LynkGesture"

    const-string v2, "cover"

    invoke-static {v0, v2, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 293
    :goto_1
    return-void

    .line 291
    :goto_2
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 292
    throw p1

    .line 282
    :cond_1
    :goto_3
    return-void
.end method

.method dead()Z
    .locals 1

    .line 93
    iget-boolean v0, p0, Lcom/veil/rear/GestureEdgeLayer;->closed:Z

    return v0
.end method

.method synthetic lambda$close$1$com-veil-rear-GestureEdgeLayer()V
    .locals 2

    .line 389
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->hostWindowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    .line 390
    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->hostWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/veil/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 392
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->hostView:Landroid/view/View;

    .line 393
    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->hostWindowManager:Landroid/view/WindowManager;

    .line 394
    iput-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->hostContext:Landroid/content/Context;

    .line 395
    return-void
.end method

.method synthetic lambda$handleCallback$0$com-veil-rear-GestureEdgeLayer(Landroid/view/MotionEvent;)V
    .locals 1

    .line 341
    :try_start_0
    iget-boolean v0, p0, Lcom/veil/rear/GestureEdgeLayer;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->onTouch:Ljava/util/function/Consumer;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 343
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 344
    nop

    .line 345
    return-void

    .line 343
    :catchall_0
    move-exception v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 344
    throw v0
.end method

.method up()Z
    .locals 1

    .line 95
    iget-boolean v0, p0, Lcom/veil/rear/GestureEdgeLayer;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer;->backend:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
