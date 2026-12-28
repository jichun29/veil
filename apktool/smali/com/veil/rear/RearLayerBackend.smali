.class public final Lcom/veil/rear/RearLayerBackend;
.super Landroid/os/Binder;
.source "RearLayerBackend.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/RearLayerBackend$Gl;
    }
.end annotation


# static fields
.field private static final ALONE_MS:J = 0x15f90L

.field static final CASTS:I = 0xc

.field static final DESCRIPTOR:Ljava/lang/String; = "com.veil.rear.RearLayer"

.field private static final DESTROY:I = 0xffff9b

.field static final FINGER:I = 0xe

.field static final FRAMES:I = 0x9

.field static final GEOMETRY:I = 0x4

.field static final HELD:I = 0x6

.field static final HOLD:I = 0x5

.field private static final LAYER:I = 0x7fffff30

.field static final LOOK:I = 0xa

.field static final NEAR:I = 0x3

.field static final PICTURE:I = 0xb

.field static final SCROLLED:I = 0x1

.field static final SHOW:I = 0x2

.field static final SLEEP:I = 0xf

.field static final SLIDE_MS:J = 0x258L

.field static final START:I = 0x1

.field private static final STIFF:F = 17.0f

.field static final STOP:I = 0x3

.field static final SWIPE:I = 0xd

.field static final SWIPED:I = 0x2

.field static final TOP:I = 0x7

.field static final WATCH:I = 0x8


# instance fields
.field private across:I

.field private aside:F

.field private asideTo:F

.field private final call:Ljava/lang/Runnable;

.field private final calls:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private cast:I

.field private castApp:Ljava/lang/String;

.field private castAwake:Ljava/lang/Runnable;

.field private client:Landroid/os/IBinder;

.field private content:Landroid/view/SurfaceControl;

.field private final context:Landroid/content/Context;

.field private corner:I

.field private display:I

.field private down:I

.field private dragged:Z

.field private final finger:Lcom/veil/rear/RearSwipe$Card;

.field private final frozen:Lcom/veil/rear/FrozenWatch;

.field private gl:Lcom/veil/rear/RearLayerBackend$Gl;

.field private final gone:Landroid/os/IBinder$DeathRecipient;

.field private final leave:Ljava/lang/Runnable;

.field private listener:Landroid/os/IBinder;

.field private final looks:Ljava/util/concurrent/ExecutorService;

.field private final main:Landroid/os/Handler;

.field private volatile makers:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private pack:Ljava/lang/Object;

.field private picture:Landroid/view/SurfaceControl;

.field private release:Ljava/lang/Runnable;

.field private root:Landroid/view/SurfaceControl;

.field private shown:Z

.field private slidAt:J

.field private final slide:Landroid/view/Choreographer$FrameCallback;

.field private sliding:Z

.field private final slow:Landroid/os/HandlerThread;

.field private speed:F

.field private volatile swiping:Z

.field private final token:Landroid/os/Binder;

.field private touches:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$6sNYqFfp9ll1gQ2Z2inT-4Ahgzs(Lcom/veil/rear/RearLayerBackend;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->alone()V

    return-void
.end method

.method public static synthetic $r8$lambda$MBm8jqN5XmMan4k0nvAxvMCT2qc(Lcom/veil/rear/RearLayerBackend;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->call()V

    return-void
.end method

.method public static synthetic $r8$lambda$MKqUrukiIV4Tzd2zCVI-JrIln-8(Lcom/veil/rear/RearLayerBackend;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/veil/rear/RearLayerBackend;->slide(J)V

    return-void
.end method

.method public static synthetic $r8$lambda$ObZMJhkBkzmrL24mIyHG4yrSZaM(Lcom/veil/rear/RearLayerBackend;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/RearLayerBackend;->scrolled(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$Y-qXPzmmwt28J9O4PBx2gmvcVp8(Lcom/veil/rear/RearLayerBackend;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->watchTouches()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetlooks(Lcom/veil/rear/RearLayerBackend;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/RearLayerBackend;->looks:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/veil/rear/RearLayerBackend;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/RearLayerBackend;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmakers(Lcom/veil/rear/RearLayerBackend;)Ljava/util/concurrent/Future;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/RearLayerBackend;->makers:Ljava/util/concurrent/Future;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetroot(Lcom/veil/rear/RearLayerBackend;)Landroid/view/SurfaceControl;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshown(Lcom/veil/rear/RearLayerBackend;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/veil/rear/RearLayerBackend;->shown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsliding(Lcom/veil/rear/RearLayerBackend;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/veil/rear/RearLayerBackend;->sliding:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetswiping(Lcom/veil/rear/RearLayerBackend;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/veil/rear/RearLayerBackend;->swiping:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputaside(Lcom/veil/rear/RearLayerBackend;F)V
    .locals 0

    iput p1, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputasideTo(Lcom/veil/rear/RearLayerBackend;F)V
    .locals 0

    iput p1, p0, Lcom/veil/rear/RearLayerBackend;->asideTo:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputdragged(Lcom/veil/rear/RearLayerBackend;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/veil/rear/RearLayerBackend;->dragged:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmakers(Lcom/veil/rear/RearLayerBackend;Ljava/util/concurrent/Future;)V
    .locals 0

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend;->makers:Ljava/util/concurrent/Future;

    return-void
.end method

.method static bridge synthetic -$$Nest$mmakersPage(Lcom/veil/rear/RearLayerBackend;)Z
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->makersPage()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshow(Lcom/veil/rear/RearLayerBackend;ZZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/veil/rear/RearLayerBackend;->show(ZZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mslides(Lcom/veil/rear/RearLayerBackend;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->slides()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtell(Lcom/veil/rear/RearLayerBackend;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/veil/rear/RearLayerBackend;->tell(IZ)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 58
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 41
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->main:Landroid/os/Handler;

    .line 42
    new-instance v0, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda3;-><init>(Lcom/veil/rear/RearLayerBackend;)V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->leave:Ljava/lang/Runnable;

    .line 46
    new-instance v0, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda4;-><init>(Lcom/veil/rear/RearLayerBackend;)V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->gone:Landroid/os/IBinder$DeathRecipient;

    .line 50
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->token:Landroid/os/Binder;

    .line 51
    const/4 v0, -0x1

    iput v0, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    .line 52
    const-string v0, ""

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->castApp:Ljava/lang/String;

    .line 55
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "rear-slow"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->slow:Landroid/os/HandlerThread;

    .line 198
    new-instance v0, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda5;-><init>(Lcom/veil/rear/RearLayerBackend;)V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->slide:Landroid/view/Choreographer$FrameCallback;

    .line 263
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->looks:Ljava/util/concurrent/ExecutorService;

    .line 302
    new-instance v0, Lcom/veil/rear/RearLayerBackend$1;

    invoke-direct {v0, p0}, Lcom/veil/rear/RearLayerBackend$1;-><init>(Lcom/veil/rear/RearLayerBackend;)V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->finger:Lcom/veil/rear/RearSwipe$Card;

    .line 397
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->calls:Ljava/util/ArrayDeque;

    .line 398
    new-instance v0, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda6;-><init>(Lcom/veil/rear/RearLayerBackend;)V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->call:Ljava/lang/Runnable;

    .line 59
    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend;->context:Landroid/content/Context;

    .line 60
    const/4 v0, 0x0

    const-string v1, "com.veil.rear.RearLayer"

    invoke-virtual {p0, v0, v1}, Lcom/veil/rear/RearLayerBackend;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 61
    invoke-static {}, Lcom/veil/rear/GestureEdgeLayer;->prepareHiddenApi()V

    .line 62
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->slow:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 63
    new-instance v0, Lcom/veil/rear/FrozenWatch;

    new-instance v1, Landroid/os/Handler;

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->slow:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p1, v1}, Lcom/veil/rear/FrozenWatch;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->frozen:Lcom/veil/rear/FrozenWatch;

    .line 65
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->frozen:Lcom/veil/rear/FrozenWatch;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/veil/rear/FrozenWatch;->watch([Ljava/lang/String;)V

    .line 66
    return-void
.end method

.method private declared-synchronized alone()V
    .locals 4

    monitor-enter p0

    .line 415
    :try_start_0
    const-string v0, "VeilLayer"

    iget v1, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "app gone, cast "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->dropPage()V

    .line 417
    iget v0, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    if-gez v0, :cond_0

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->quit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p0

    return-void

    .line 418
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->picture:Landroid/view/SurfaceControl;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/veil/rear/RearLayerBackend;->visible(Landroid/view/SurfaceControl;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 419
    :goto_0
    :try_start_2
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->leave:Ljava/lang/Runnable;

    const-wide/32 v2, 0x15f90

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 420
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->call:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 421
    monitor-exit p0

    return-void

    .line 414
    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized awake(Z)V
    .locals 3

    monitor-enter p0

    .line 384
    :try_start_0
    invoke-direct {p0, p1}, Lcom/veil/rear/RearLayerBackend;->holdCast(Z)V

    .line 385
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->release:Ljava/lang/Runnable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-ne p1, v0, :cond_1

    monitor-exit p0

    return-void

    .line 386
    :cond_1
    if-nez p1, :cond_2

    :try_start_1
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->release:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend;->release:Ljava/lang/Runnable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-void

    .line 387
    :cond_2
    :try_start_2
    iget p1, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    invoke-static {p1}, Lcom/veil/rear/VeilGuard;->hold(I)Ljava/lang/Runnable;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend;->release:Ljava/lang/Runnable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_3
    const-string v0, "VeilLayer"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "awake "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 388
    :goto_1
    monitor-exit p0

    return-void

    .line 383
    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static backGesture()Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 355
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "input"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 356
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    .line 357
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    const/4 v5, 0x0

    aget-object v6, v1, v5

    invoke-direct {v4, v6}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 358
    const/4 v3, 0x1

    :try_start_0
    aget-object v4, v1, v3

    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    new-array v6, v5, [Ljava/lang/String;

    invoke-interface {v0, v4, v6}, Landroid/os/IBinder;->dumpAsync(Ljava/io/FileDescriptor;[Ljava/lang/String;)V

    .line 359
    aget-object v0, v1, v3

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 360
    :cond_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 361
    const-string v1, "SubScreenGestureBack,"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "NOT_VISIBLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 362
    xor-int/2addr v0, v3

    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 361
    return v0

    .line 362
    :cond_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 363
    return v5

    .line 357
    :catchall_0
    move-exception v0

    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v0
.end method

.method private call()V
    .locals 13

    .line 400
    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->ended()Z

    move-result v0

    const-string v1, "VeilLayer"

    if-eqz v0, :cond_0

    const-string v0, "stopped by the user"

    invoke-static {v1, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->quit()V

    return-void

    .line 401
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 402
    :goto_0
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->calls:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->calls:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long v4, v2, v4

    const-wide/32 v6, 0x2bf20

    cmp-long v0, v4, v6

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->calls:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    goto :goto_0

    .line 403
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->calls:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    const/4 v4, 0x4

    if-lt v0, v4, :cond_2

    const-string v0, "ends again and again, left alone"

    invoke-static {v1, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->quit()V

    return-void

    .line 404
    :cond_2
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->calls:Ljava/util/ArrayDeque;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 406
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    const-string v2, "am"

    const-string v3, "start"

    const-string v4, "--display"

    const-string v5, "0"

    const-string v6, "-f"

    const-string v7, "0x10010000"

    const-string v8, "-n"

    iget-object v9, p0, Lcom/veil/rear/RearLayerBackend;->context:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    const-class v10, Lcom/veil/rear/Panel;

    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "/"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "--ez"

    const-string v11, "quiet"

    const-string v12, "true"

    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 407
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    const-string v3, "/dev/null"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/ProcessBuilder;->redirectOutput(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    .line 408
    const-string v0, "app called back"

    invoke-static {v1, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 409
    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "call "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    :goto_1
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->call:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 411
    return-void
.end method

.method private static varargs call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 429
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 430
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    return-void
.end method

.method private declared-synchronized casts(ILjava/lang/String;)V
    .locals 4

    monitor-enter p0

    .line 181
    :try_start_0
    iget v0, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    if-eq p1, v0, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/veil/rear/RearLayerBackend;->holdCast(Z)V

    .line 182
    :cond_0
    iput p1, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    .line 183
    iput-object p2, p0, Lcom/veil/rear/RearLayerBackend;->castApp:Ljava/lang/String;

    .line 185
    if-gez p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->frozen:Lcom/veil/rear/FrozenWatch;

    iget-object p2, p0, Lcom/veil/rear/RearLayerBackend;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/veil/rear/FrozenWatch;->watch([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 186
    :cond_1
    const/4 v0, 0x1

    :try_start_1
    invoke-direct {p0, v0}, Lcom/veil/rear/RearLayerBackend;->holdCast(Z)V

    .line 188
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->release:Ljava/lang/Runnable;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->main:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda2;-><init>(Lcom/veil/rear/RearLayerBackend;I)V

    const-wide/16 v2, 0x61a8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 189
    :cond_2
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->frozen:Lcom/veil/rear/FrozenWatch;

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0, p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/veil/rear/FrozenWatch;->watch([Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 190
    monitor-exit p0

    return-void

    .line 180
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 450
    const/4 v0, 0x1

    :try_start_0
    invoke-direct {p0, v0}, Lcom/veil/rear/RearLayerBackend;->close(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 450
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private close(Z)V
    .locals 3

    .line 452
    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->dropPage()V

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/veil/rear/RearLayerBackend;->awake(Z)V

    .line 453
    :cond_0
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->gl:Lcom/veil/rear/RearLayerBackend$Gl;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->gl:Lcom/veil/rear/RearLayerBackend$Gl;

    invoke-virtual {p1}, Lcom/veil/rear/RearLayerBackend$Gl;->close()V

    .line 454
    :cond_1
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend;->gl:Lcom/veil/rear/RearLayerBackend$Gl;

    .line 455
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    if-eqz v0, :cond_2

    .line 456
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    :try_start_0
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->picture:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1, p1}, Landroid/view/SurfaceControl$Transaction;->reparent(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    invoke-virtual {v1, v2, p1}, Landroid/view/SurfaceControl$Transaction;->reparent(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->close()V

    .line 457
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->picture:Landroid/view/SurfaceControl;

    invoke-virtual {v0}, Landroid/view/SurfaceControl;->release()V

    .line 458
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    invoke-virtual {v0}, Landroid/view/SurfaceControl;->release()V

    goto :goto_1

    .line 456
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1

    .line 460
    :cond_2
    :goto_1
    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend;->picture:Landroid/view/SurfaceControl;

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    .line 461
    return-void
.end method

.method private static displayInfo(I)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 434
    const-string v0, "android.hardware.display.DisplayManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 435
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getDisplayInfo"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    const-string v4, "getInstance"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v3, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private dropPage()V
    .locals 5

    .line 439
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->client:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->client:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->gone:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v0, v2, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 440
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->listener:Landroid/os/IBinder;

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->client:Landroid/os/IBinder;

    .line 441
    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->gl:Lcom/veil/rear/RearLayerBackend$Gl;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->gl:Lcom/veil/rear/RearLayerBackend$Gl;

    invoke-virtual {v2, v0}, Lcom/veil/rear/RearLayerBackend$Gl;->watchScroll(Ljava/util/function/Consumer;)V

    .line 442
    :cond_1
    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->content:Landroid/view/SurfaceControl;

    if-eqz v2, :cond_2

    .line 443
    :try_start_1
    new-instance v2, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v2}, Landroid/view/SurfaceControl$Transaction;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    iget-object v3, p0, Lcom/veil/rear/RearLayerBackend;->content:Landroid/view/SurfaceControl;

    invoke-virtual {v2, v3, v0}, Landroid/view/SurfaceControl$Transaction;->reparent(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-virtual {v2}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v2

    :try_start_5
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception v2

    .line 444
    :goto_2
    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->content:Landroid/view/SurfaceControl;

    invoke-virtual {v2}, Landroid/view/SurfaceControl;->release()V

    .line 445
    :try_start_6
    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->pack:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "release"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v3, p0, Lcom/veil/rear/RearLayerBackend;->pack:Ljava/lang/Object;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception v1

    .line 447
    :cond_2
    :goto_3
    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->content:Landroid/view/SurfaceControl;

    .line 448
    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->pack:Ljava/lang/Object;

    .line 449
    return-void
.end method

.method private ended()Z
    .locals 4

    .line 392
    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/high16 v2, 0x200000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    return v0

    .line 393
    :catch_0
    move-exception v1

    return v0
.end method

.method private holdCast(Z)V
    .locals 2

    .line 175
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->castAwake:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eq p1, v0, :cond_3

    if-eqz p1, :cond_1

    iget v0, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    if-gez v0, :cond_1

    goto :goto_2

    .line 176
    :cond_1
    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->castAwake:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend;->castAwake:Ljava/lang/Runnable;

    return-void

    .line 177
    :cond_2
    :try_start_0
    iget p1, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    invoke-static {p1}, Lcom/veil/rear/VeilGuard;->hold(I)Ljava/lang/Runnable;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend;->castAwake:Ljava/lang/Runnable;

    iget p1, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    invoke-static {p1}, Lcom/veil/rear/VeilGuard;->wake(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cast awake "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "VeilLayer"

    invoke-static {v0, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    :goto_1
    return-void

    .line 175
    :cond_3
    :goto_2
    return-void
.end method

.method private inWindows()Z
    .locals 6

    .line 162
    const-string v0, "VeilLayer"

    :try_start_0
    const-string v1, "android.os.ServiceManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v2, "accessibility"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    .line 163
    const-string v2, "android.view.accessibility.IAccessibilityManager$Stub"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "asInterface"

    const-class v5, Landroid/os/IBinder;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 164
    const-string v2, "android.view.accessibility.IAccessibilityManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "attachAccessibilityOverlayToDisplay"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v5, Landroid/view/SurfaceControl;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    .line 165
    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget v3, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    const-string v1, "among the windows"

    invoke-static {v0, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 167
    const/4 v0, 0x1

    return v0

    .line 168
    :catchall_0
    move-exception v1

    .line 169
    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    :cond_0
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "beside the windows: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    const/4 v0, 0x0

    return v0
.end method

.method private makersPage()Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 341
    const-string v0, " ms"

    const-string v1, ", "

    const-string v2, "rear page: "

    const-string v3, "VeilLayer"

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 342
    const-string v6, "screen off"

    .line 344
    :try_start_0
    iget-object v7, p0, Lcom/veil/rear/RearLayerBackend;->context:Landroid/content/Context;

    const-class v8, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v7, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/display/DisplayManager;

    iget v8, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    invoke-virtual {v7, v8}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/Display;->getState()I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v8, 0x2

    const/4 v9, 0x0

    if-eq v7, v8, :cond_0

    .line 351
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    return v9

    .line 345
    :cond_0
    :try_start_1
    iget v7, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    invoke-static {v7}, Lcom/veil/rear/VeilGuard;->topOn(I)Ljava/lang/String;

    move-result-object v6

    .line 346
    const-string v7, ".SubScreenLauncher"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v7, :cond_1

    .line 351
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    return v9

    .line 347
    :cond_1
    :try_start_2
    const-string v6, "something is open on it"

    .line 348
    invoke-static {}, Lcom/veil/rear/RearLayerBackend;->backGesture()Z

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v7, :cond_2

    .line 351
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    return v9

    .line 349
    :cond_2
    :try_start_3
    const-string v6, "free"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 350
    nop

    .line 351
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    const/4 v0, 0x1

    return v0

    .line 351
    :catchall_0
    move-exception v7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    throw v7
.end method

.method private open(II)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 135
    iget v0, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    invoke-static {v0}, Lcom/veil/rear/RearLayerBackend;->displayInfo(I)Ljava/lang/Object;

    move-result-object v0

    .line 136
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 137
    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->context:Landroid/content/Context;

    const-class v3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/display/DisplayManager;

    iget v3, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    invoke-virtual {v2, v3}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 138
    iget v2, v1, Landroid/graphics/Point;->x:I

    iput v2, p0, Lcom/veil/rear/RearLayerBackend;->across:I

    .line 139
    iget v2, v1, Landroid/graphics/Point;->y:I

    iput v2, p0, Lcom/veil/rear/RearLayerBackend;->down:I

    .line 140
    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->context:Landroid/content/Context;

    const-class v3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/display/DisplayManager;

    iget v3, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    invoke-virtual {v2, v3}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/Display;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object v2

    .line 141
    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Landroid/view/RoundedCorner;->getRadius()I

    move-result v2

    :goto_0
    iput v2, p0, Lcom/veil/rear/RearLayerBackend;->corner:I

    .line 142
    new-instance v2, Landroid/view/SurfaceControl$Builder;

    invoke-direct {v2}, Landroid/view/SurfaceControl$Builder;-><init>()V

    const-string v4, "VeilRear root"

    invoke-virtual {v2, v4}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    .line 143
    const-class v4, Landroid/view/SurfaceControl$Builder;

    const-string v5, "setContainerLayer"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    invoke-virtual {v2}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    move-result-object v2

    iput-object v2, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    .line 145
    new-instance v2, Landroid/view/SurfaceControl$Builder;

    invoke-direct {v2}, Landroid/view/SurfaceControl$Builder;-><init>()V

    const-string v4, "VeilRear picture"

    invoke-virtual {v2, v4}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    iget-object v4, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    invoke-virtual {v2, v4}, Landroid/view/SurfaceControl$Builder;->setParent(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    iget v4, v1, Landroid/graphics/Point;->x:I

    iget v5, v1, Landroid/graphics/Point;->y:I

    .line 146
    invoke-virtual {v2, v4, v5}, Landroid/view/SurfaceControl$Builder;->setBufferSize(II)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/view/SurfaceControl$Builder;->setFormat(I)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/SurfaceControl$Builder;->setOpaque(Z)Landroid/view/SurfaceControl$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    move-result-object v2

    iput-object v2, p0, Lcom/veil/rear/RearLayerBackend;->picture:Landroid/view/SurfaceControl;

    .line 147
    new-instance v2, Lcom/veil/rear/RearLayerBackend$Gl;

    iget-object v6, p0, Lcom/veil/rear/RearLayerBackend;->picture:Landroid/view/SurfaceControl;

    iget v7, v1, Landroid/graphics/Point;->x:I

    iget v8, v1, Landroid/graphics/Point;->y:I

    move-object v5, v2

    move v9, p1

    move v10, p2

    invoke-direct/range {v5 .. v10}, Lcom/veil/rear/RearLayerBackend$Gl;-><init>(Landroid/view/SurfaceControl;IIII)V

    iput-object v2, p0, Lcom/veil/rear/RearLayerBackend;->gl:Lcom/veil/rear/RearLayerBackend$Gl;

    .line 148
    new-instance p1, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {p1}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 149
    :try_start_0
    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->inWindows()Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "setLayerStack"

    const-class v1, Landroid/view/SurfaceControl;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "layerStack"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, p2, v1, v0}, Lcom/veil/rear/RearLayerBackend;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 150
    :cond_1
    const-string p2, "setTrustedOverlay"

    const-class v0, Landroid/view/SurfaceControl;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, p2, v0, v1}, Lcom/veil/rear/RearLayerBackend;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)V

    .line 151
    iget-object p2, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    const v0, 0x7fffff30

    invoke-virtual {p1, p2, v0}, Landroid/view/SurfaceControl$Transaction;->setLayer(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    move-result-object p2

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->picture:Landroid/view/SurfaceControl;

    invoke-virtual {p2, v0, v3}, Landroid/view/SurfaceControl$Transaction;->setLayer(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    move-result-object p2

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->picture:Landroid/view/SurfaceControl;

    invoke-virtual {p2, v0, v4}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    invoke-virtual {p1}, Landroid/view/SurfaceControl$Transaction;->close()V

    .line 153
    return-void

    .line 148
    :catchall_0
    move-exception p2

    :try_start_1
    invoke-virtual {p1}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
.end method

.method private place(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;
    .locals 6

    .line 253
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    iget v1, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    iget v2, p0, Lcom/veil/rear/RearLayerBackend;->across:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/SurfaceControl$Transaction;->setPosition(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 255
    const/4 v0, 0x0

    :try_start_0
    const-class v1, Landroid/view/SurfaceControl$Transaction;

    const-string v3, "setCornerRadius"

    const-class v4, Landroid/view/SurfaceControl;

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v3, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    iget v4, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    cmpl-float v4, v4, v2

    if-lez v4, :cond_0

    iget v2, p0, Lcom/veil/rear/RearLayerBackend;->corner:I

    int-to-float v2, v2

    :cond_0
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    const-class v1, Landroid/view/SurfaceControl$Transaction;

    const-string v2, "setCrop"

    const-class v3, Landroid/view/SurfaceControl;

    const-class v4, Landroid/graphics/Rect;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    new-instance v3, Landroid/graphics/Rect;

    iget v4, p0, Lcom/veil/rear/RearLayerBackend;->across:I

    iget v5, p0, Lcom/veil/rear/RearLayerBackend;->down:I

    invoke-direct {v3, v0, v0, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 257
    goto :goto_0

    :catch_0
    move-exception v1

    iget v2, p0, Lcom/veil/rear/RearLayerBackend;->corner:I

    if-lez v2, :cond_1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no round corners: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VeilLayer"

    invoke-static {v2, v1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iput v0, p0, Lcom/veil/rear/RearLayerBackend;->corner:I

    .line 258
    :goto_0
    return-object p1
.end method

.method private pretend(I)V
    .locals 10

    .line 291
    new-instance v6, Lcom/veil/rear/RearSwipe;

    const/16 v4, 0x23c

    iget-object v5, p0, Lcom/veil/rear/RearLayerBackend;->finger:Lcom/veil/rear/RearSwipe$Card;

    const/16 v1, 0x387

    const/16 v2, 0x23b

    const/16 v3, 0x388

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/veil/rear/RearSwipe;-><init>(IIIILcom/veil/rear/RearSwipe$Card;)V

    .line 292
    nop

    .line 293
    const/16 v2, 0x39

    const/4 v3, 0x1

    const/4 v1, 0x3

    const-wide/32 v7, 0xf4240

    move-wide v4, v7

    invoke-virtual/range {v0 .. v5}, Lcom/veil/rear/RearSwipe;->event(IIIJ)V

    .line 294
    const/4 v0, 0x0

    move-wide v8, v7

    move v7, v0

    :goto_0
    const/16 v0, 0x32

    if-gt v7, v0, :cond_0

    .line 295
    add-int/lit16 v1, p1, -0x320

    mul-int/2addr v1, v7

    div-int/2addr v1, v0

    add-int/lit16 v3, v1, 0x320

    const/4 v1, 0x3

    const/16 v2, 0x35

    move-object v0, v6

    move-wide v4, v8

    invoke-virtual/range {v0 .. v5}, Lcom/veil/rear/RearSwipe;->event(IIIJ)V

    .line 296
    const/16 v2, 0x36

    const/16 v3, 0x12c

    invoke-virtual/range {v0 .. v5}, Lcom/veil/rear/RearSwipe;->event(IIIJ)V

    .line 297
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v1, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/veil/rear/RearSwipe;->event(IIIJ)V

    .line 298
    const-wide/16 v0, 0x8

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 294
    add-int/lit8 v7, v7, 0x1

    add-long/2addr v8, v0

    goto :goto_0

    .line 300
    :cond_0
    const/16 v2, 0x39

    const/4 v3, -0x1

    const/4 v1, 0x3

    move-object v0, v6

    move-wide v4, v8

    invoke-virtual/range {v0 .. v5}, Lcom/veil/rear/RearSwipe;->event(IIIJ)V

    .line 301
    return-void
.end method

.method private quit()V
    .locals 2

    .line 463
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->close()V

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->frozen:Lcom/veil/rear/FrozenWatch;

    invoke-virtual {v1}, Lcom/veil/rear/FrozenWatch;->end()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    return-void

    :catchall_0
    move-exception v1

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    throw v1
.end method

.method private scrolled(Z)V
    .locals 1

    .line 370
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/veil/rear/RearLayerBackend;->tell(IZ)V

    return-void
.end method

.method private declared-synchronized show(ZZ)V
    .locals 4

    monitor-enter p0

    .line 201
    const/4 v0, 0x0

    if-eqz p2, :cond_0

    :try_start_0
    iget-boolean v1, p0, Lcom/veil/rear/RearLayerBackend;->shown:Z

    if-ne p1, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    .line 200
    :catchall_0
    move-exception p1

    goto :goto_4

    .line 201
    :cond_0
    move v1, v0

    .line 202
    :goto_0
    if-nez v1, :cond_4

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    if-eqz v2, :cond_4

    .line 203
    const/4 v2, 0x0

    if-eqz p2, :cond_3

    .line 204
    const/high16 p2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_1

    iget-boolean v3, p0, Lcom/veil/rear/RearLayerBackend;->sliding:Z

    if-nez v3, :cond_1

    iput p2, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    .line 205
    :cond_1
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v2, p2

    :goto_1
    iput v2, p0, Lcom/veil/rear/RearLayerBackend;->asideTo:F

    .line 206
    iput-boolean v0, p0, Lcom/veil/rear/RearLayerBackend;->dragged:Z

    .line 207
    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->slides()V

    goto :goto_3

    .line 209
    :cond_3
    iput-boolean v0, p0, Lcom/veil/rear/RearLayerBackend;->dragged:Z

    iput-boolean v0, p0, Lcom/veil/rear/RearLayerBackend;->sliding:Z

    .line 210
    iput v2, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    .line 211
    new-instance p2, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {p2}, Landroid/view/SurfaceControl$Transaction;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    invoke-virtual {p2, v0, p1}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    invoke-direct {p0, p2}, Lcom/veil/rear/RearLayerBackend;->place(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {p2}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_3
    invoke-virtual {p2}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1

    .line 214
    :cond_4
    :goto_3
    iput-boolean p1, p0, Lcom/veil/rear/RearLayerBackend;->shown:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 215
    if-eqz v1, :cond_5

    monitor-exit p0

    return-void

    .line 217
    :cond_5
    if-eqz p1, :cond_6

    :try_start_5
    iget p2, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    invoke-static {p2}, Lcom/veil/rear/VeilGuard;->wake(I)V

    .line 218
    :cond_6
    invoke-direct {p0, p1}, Lcom/veil/rear/RearLayerBackend;->awake(Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 219
    monitor-exit p0

    return-void

    .line 200
    :goto_4
    monitor-exit p0

    throw p1
.end method

.method private sleep()V
    .locals 4

    .line 367
    const-string v0, "rear screen off "

    const-string v1, "VeilLayer"

    :try_start_0
    iget v2, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    invoke-static {v2}, Lcom/veil/rear/VeilGuard;->sleep(I)Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 368
    goto :goto_0

    :catchall_0
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    :cond_0
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    :goto_0
    return-void
.end method

.method private declared-synchronized slide(J)V
    .locals 7

    monitor-enter p0

    .line 230
    :try_start_0
    iget-boolean v0, p0, Lcom/veil/rear/RearLayerBackend;->sliding:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 231
    :cond_0
    iget-wide v0, p0, Lcom/veil/rear/RearLayerBackend;->slidAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    const v0, 0x3c888889

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/veil/rear/RearLayerBackend;->slidAt:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    const v1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v1

    const v1, 0x3a83126f    # 0.001f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x3d4ccccd    # 0.05f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 232
    :goto_0
    iput-wide p1, p0, Lcom/veil/rear/RearLayerBackend;->slidAt:J

    .line 233
    iget-boolean p1, p0, Lcom/veil/rear/RearLayerBackend;->dragged:Z

    const/4 p2, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    .line 234
    iget p1, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    iget v3, p0, Lcom/veil/rear/RearLayerBackend;->asideTo:F

    iget v4, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    sub-float/2addr v3, v4

    const/high16 v4, 0x3f400000    # 0.75f

    mul-float/2addr v3, v4

    add-float/2addr p1, v3

    .line 235
    iget v3, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    sub-float v3, p1, v3

    div-float/2addr v3, v0

    iput v3, p0, Lcom/veil/rear/RearLayerBackend;->speed:F

    .line 236
    iput p1, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    .line 237
    goto :goto_1

    .line 239
    :cond_2
    iget p1, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    iget v3, p0, Lcom/veil/rear/RearLayerBackend;->asideTo:F

    sub-float/2addr p1, v3

    iget v3, p0, Lcom/veil/rear/RearLayerBackend;->speed:F

    const/high16 v4, 0x41880000    # 17.0f

    mul-float v5, p1, v4

    add-float/2addr v3, v5

    const/high16 v5, -0x3e780000    # -17.0f

    mul-float/2addr v5, v0

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v5

    double-to-float v5, v5

    .line 240
    iget v6, p0, Lcom/veil/rear/RearLayerBackend;->asideTo:F

    mul-float/2addr v0, v3

    add-float/2addr p1, v0

    mul-float v0, p1, v5

    add-float/2addr v6, v0

    iput v6, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    .line 241
    mul-float/2addr p1, v4

    sub-float/2addr v3, p1

    mul-float/2addr v3, v5

    iput v3, p0, Lcom/veil/rear/RearLayerBackend;->speed:F

    .line 242
    iget p1, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    cmpg-float p1, p1, v2

    if-ltz p1, :cond_3

    iget p1, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    cmpl-float p1, p1, v1

    if-gtz p1, :cond_3

    iget p1, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    iget v0, p0, Lcom/veil/rear/RearLayerBackend;->asideTo:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x3ac49ba6    # 0.0015f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_4

    :cond_3
    iget p1, p0, Lcom/veil/rear/RearLayerBackend;->asideTo:F

    iput p1, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    iput-boolean p2, p0, Lcom/veil/rear/RearLayerBackend;->sliding:Z

    .line 244
    :cond_4
    :goto_1
    new-instance p1, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {p1}, Landroid/view/SurfaceControl$Transaction;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 245
    :try_start_1
    iget-boolean v0, p0, Lcom/veil/rear/RearLayerBackend;->sliding:Z

    if-nez v0, :cond_5

    iget v0, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_5

    iput v2, p0, Lcom/veil/rear/RearLayerBackend;->aside:F

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v0, p2}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    .line 246
    :cond_5
    invoke-direct {p0, p1}, Lcom/veil/rear/RearLayerBackend;->place(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 247
    :try_start_2
    invoke-virtual {p1}, Landroid/view/SurfaceControl$Transaction;->close()V

    .line 248
    iget-boolean p1, p0, Lcom/veil/rear/RearLayerBackend;->sliding:Z

    if-eqz p1, :cond_6

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    iget-object p2, p0, Lcom/veil/rear/RearLayerBackend;->slide:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {p1, p2}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 249
    :cond_6
    monitor-exit p0

    return-void

    .line 244
    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {p1}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 230
    :cond_7
    :goto_3
    monitor-exit p0

    return-void

    .line 229
    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized slides()V
    .locals 4

    monitor-enter p0

    .line 222
    :try_start_0
    iget-boolean v0, p0, Lcom/veil/rear/RearLayerBackend;->sliding:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    if-nez v0, :cond_0

    goto :goto_1

    .line 223
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/RearLayerBackend;->sliding:Z

    .line 224
    const/4 v1, 0x0

    iput v1, p0, Lcom/veil/rear/RearLayerBackend;->speed:F

    .line 225
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/veil/rear/RearLayerBackend;->slidAt:J

    .line 226
    new-instance v1, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v1}, Landroid/view/SurfaceControl$Transaction;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-direct {p0, v1}, Lcom/veil/rear/RearLayerBackend;->place(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v2

    iget-object v3, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    invoke-virtual {v2, v3, v0}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Landroid/view/SurfaceControl$Transaction;->close()V

    .line 227
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->main:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/RearLayerBackend;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 228
    monitor-exit p0

    return-void

    .line 226
    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {v1}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 222
    :cond_1
    :goto_1
    monitor-exit p0

    return-void

    .line 221
    :catchall_2
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized start(Landroid/os/Parcel;Landroid/os/Parcel;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 103
    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->leave:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 104
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->call:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 105
    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->dropPage()V

    .line 106
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 107
    invoke-virtual {p1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/RearLayerBackend;->client:Landroid/os/IBinder;

    .line 108
    iget v1, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    if-gez v1, :cond_0

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->frozen:Lcom/veil/rear/FrozenWatch;

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/veil/rear/FrozenWatch;->watch([Ljava/lang/String;)V

    .line 109
    :cond_0
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->client:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->gone:Landroid/os/IBinder$DeathRecipient;

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 110
    const-class v1, Landroid/view/SurfaceControl;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/RearLayerBackend;->pack:Ljava/lang/Object;

    .line 111
    invoke-virtual {p1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/RearLayerBackend;->listener:Landroid/os/IBinder;

    .line 112
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 113
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    const/4 v4, 0x1

    if-eqz p1, :cond_1

    move p1, v4

    goto :goto_0

    :cond_1
    move p1, v3

    .line 114
    :goto_0
    if-eqz v0, :cond_4

    .line 115
    iget-object v5, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    if-eqz v5, :cond_2

    iget v5, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    if-ne v0, v5, :cond_2

    iget-object v5, p0, Lcom/veil/rear/RearLayerBackend;->gl:Lcom/veil/rear/RearLayerBackend$Gl;

    if-eqz v5, :cond_2

    iget-object v5, p0, Lcom/veil/rear/RearLayerBackend;->gl:Lcom/veil/rear/RearLayerBackend$Gl;

    invoke-virtual {v5, v1, v2}, Lcom/veil/rear/RearLayerBackend$Gl;->fits(II)Z

    move-result v5

    if-nez v5, :cond_3

    .line 116
    :cond_2
    invoke-direct {p0, v3}, Lcom/veil/rear/RearLayerBackend;->close(Z)V

    .line 117
    iput v0, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    .line 118
    invoke-direct {p0, v1, v2}, Lcom/veil/rear/RearLayerBackend;->open(II)V

    .line 120
    :cond_3
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->pack:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getSurfaceControl"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->pack:Ljava/lang/Object;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceControl;

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend;->content:Landroid/view/SurfaceControl;

    .line 121
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 122
    :try_start_1
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->content:Landroid/view/SurfaceControl;

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->root:Landroid/view/SurfaceControl;

    invoke-virtual {v0, v1, v2}, Landroid/view/SurfaceControl$Transaction;->reparent(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->content:Landroid/view/SurfaceControl;

    invoke-virtual {v1, v2, v4}, Landroid/view/SurfaceControl$Transaction;->setLayer(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->content:Landroid/view/SurfaceControl;

    invoke-virtual {v1, v2, v4}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 123
    :try_start_2
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->close()V

    .line 124
    invoke-direct {p0, p1, v3}, Lcom/veil/rear/RearLayerBackend;->show(ZZ)V

    .line 125
    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    .line 126
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->gl:Lcom/veil/rear/RearLayerBackend$Gl;

    iget-object p1, p1, Lcom/veil/rear/RearLayerBackend$Gl;->input:Landroid/view/Surface;

    invoke-virtual {p1, p2, v3}, Landroid/view/Surface;->writeToParcel(Landroid/os/Parcel;I)V

    .line 127
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->gl:Lcom/veil/rear/RearLayerBackend$Gl;

    iget-object p1, p1, Lcom/veil/rear/RearLayerBackend$Gl;->output:Landroid/view/Surface;

    invoke-virtual {p1, p2, v3}, Landroid/view/Surface;->writeToParcel(Landroid/os/Parcel;I)V

    .line 128
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->token:Landroid/os/Binder;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 129
    iget p1, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 130
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->castApp:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 131
    const-string p1, "VeilLayer"

    iget p2, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->castApp:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "page on, cast "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 132
    monitor-exit p0

    return-void

    .line 121
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1

    .line 114
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "main display"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 102
    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized swipes(Z)V
    .locals 2

    monitor-enter p0

    .line 267
    :try_start_0
    iput-boolean p1, p0, Lcom/veil/rear/RearLayerBackend;->swiping:Z

    .line 268
    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->touches:Ljava/lang/Thread;

    if-eqz p1, :cond_0

    goto :goto_0

    .line 269
    :cond_0
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/RearLayerBackend;)V

    const-string v1, "rear-swipe"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend;->touches:Ljava/lang/Thread;

    .line 270
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->touches:Ljava/lang/Thread;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 271
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->touches:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 272
    monitor-exit p0

    return-void

    .line 268
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 266
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private tell(IZ)V
    .locals 3

    .line 372
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->listener:Landroid/os/IBinder;

    .line 373
    if-nez v0, :cond_0

    return-void

    .line 374
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 376
    const/4 v2, 0x1

    if-eqz p2, :cond_1

    move p2, v2

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    :try_start_0
    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 377
    const/4 p2, 0x0

    invoke-interface {v0, p1, v1, p2, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 378
    :catchall_0
    move-exception p1

    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 379
    return-void
.end method

.method private static visible(Landroid/view/SurfaceControl;Z)V
    .locals 1

    .line 424
    if-nez p0, :cond_0

    return-void

    .line 425
    :cond_0
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    :try_start_0
    invoke-virtual {v0, p0, p1}, Landroid/view/SurfaceControl$Transaction;->setVisibility(Landroid/view/SurfaceControl;Z)Landroid/view/SurfaceControl$Transaction;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/SurfaceControl$Transaction;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->close()V

    .line 426
    return-void

    .line 425
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method private watchTouches()V
    .locals 14

    .line 275
    const-string v0, "VeilLayer"

    :try_start_0
    invoke-static {}, Lcom/veil/rear/VeilGuard;->rearTouch()[Ljava/lang/String;

    move-result-object v1

    .line 276
    if-nez v1, :cond_0

    const-string v1, "no rear touch panel"

    invoke-static {v0, v1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 277
    :cond_0
    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend;->context:Landroid/content/Context;

    const-class v3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/display/DisplayManager;

    iget v3, p0, Lcom/veil/rear/RearLayerBackend;->display:I

    invoke-virtual {v2, v3}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v2

    invoke-static {v2}, Lcom/veil/rear/Panel;->sizeOf(Landroid/view/Display;)Landroid/graphics/Point;

    move-result-object v2

    .line 278
    new-instance v9, Lcom/veil/rear/RearSwipe;

    const/4 v3, 0x1

    aget-object v3, v1, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/4 v3, 0x2

    aget-object v3, v1, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iget v6, v2, Landroid/graphics/Point;->x:I

    iget v7, v2, Landroid/graphics/Point;->y:I

    iget-object v8, p0, Lcom/veil/rear/RearLayerBackend;->finger:Lcom/veil/rear/RearSwipe$Card;

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/veil/rear/RearSwipe;-><init>(IIIILcom/veil/rear/RearSwipe$Card;)V

    .line 279
    const-string v2, " "

    invoke-static {v2, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "swipes on "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    new-instance v2, Ljava/io/FileInputStream;

    const/4 v10, 0x0

    aget-object v1, v1, v10

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 281
    const/16 v1, 0x600

    :try_start_1
    new-array v1, v1, [B

    .line 282
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 283
    :cond_1
    invoke-virtual {v2, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v12

    if-lez v12, :cond_2

    .line 284
    move v3, v10

    :goto_0
    add-int/lit8 v13, v3, 0x18

    if-gt v13, v12, :cond_1

    .line 285
    add-int/lit8 v4, v3, 0x10

    invoke-virtual {v11, v4}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v4

    add-int/lit8 v5, v3, 0x12

    invoke-virtual {v11, v5}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v5

    add-int/lit8 v3, v3, 0x14

    invoke-virtual {v11, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    move-object v3, v9

    invoke-virtual/range {v3 .. v8}, Lcom/veil/rear/RearSwipe;->event(IIIJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 284
    move v3, v13

    goto :goto_0

    .line 286
    :cond_2
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 287
    goto :goto_2

    .line 280
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 287
    :catchall_2
    move-exception v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "swipes ended: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    :goto_2
    return-void
.end method


# virtual methods
.method synthetic lambda$casts$2$com-veil-rear-RearLayerBackend(I)V
    .locals 1

    .line 188
    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/veil/rear/RearLayerBackend;->cast:I

    if-ne v0, p1, :cond_0

    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend;->release:Ljava/lang/Runnable;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/veil/rear/RearLayerBackend;->holdCast(Z)V

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method synthetic lambda$new$0$com-veil-rear-RearLayerBackend()V
    .locals 2

    .line 42
    const-string v0, "VeilLayer"

    const-string v1, "nobody came back"

    invoke-static {v0, v1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->quit()V

    return-void
.end method

.method synthetic lambda$onTransact$1$com-veil-rear-RearLayerBackend(I)V
    .locals 0

    .line 79
    invoke-direct {p0, p1}, Lcom/veil/rear/RearLayerBackend;->pretend(I)V

    return-void
.end method

.method synthetic lambda$slides$3$com-veil-rear-RearLayerBackend()V
    .locals 2

    .line 227
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->slide:Landroid/view/Choreographer$FrameCallback;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void
.end method

.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 69
    const v0, 0x5f4e5446

    const-string v1, "com.veil.rear.RearLayer"

    const/4 v2, 0x1

    if-ne p1, v0, :cond_1

    if-eqz p3, :cond_0

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :cond_0
    return v2

    .line 70
    :cond_1
    const v0, 0xffff9b

    if-ne p1, v0, :cond_2

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->quit()V

    return v2

    .line 71
    :cond_2
    if-lt p1, v2, :cond_11

    const/16 v0, 0xf

    if-le p1, v0, :cond_3

    goto/16 :goto_9

    .line 72
    :cond_3
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 74
    const/4 p4, 0x0

    if-ne p1, v2, :cond_4

    :try_start_0
    invoke-direct {p0, p2, p3}, Lcom/veil/rear/RearLayerBackend;->start(Landroid/os/Parcel;Landroid/os/Parcel;)V

    return v2

    .line 75
    :cond_4
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend;->gl:Lcom/veil/rear/RearLayerBackend$Gl;

    .line 76
    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_6

    .line 80
    :pswitch_1
    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->sleep()V

    goto/16 :goto_6

    .line 79
    :pswitch_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, p2}, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda7;-><init>(Lcom/veil/rear/RearLayerBackend;I)V

    invoke-direct {v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto/16 :goto_6

    .line 78
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_5

    move p2, v2

    goto :goto_0

    :cond_5
    move p2, p4

    :goto_0
    invoke-direct {p0, p2}, Lcom/veil/rear/RearLayerBackend;->swipes(Z)V

    goto/16 :goto_6

    .line 82
    :pswitch_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, v1, p2}, Lcom/veil/rear/RearLayerBackend;->casts(ILjava/lang/String;)V

    goto/16 :goto_6

    .line 81
    :pswitch_5
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend;->picture:Landroid/view/SurfaceControl;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_6

    move p2, v2

    goto :goto_1

    :cond_6
    move p2, p4

    :goto_1
    invoke-static {v1, p2}, Lcom/veil/rear/RearLayerBackend;->visible(Landroid/view/SurfaceControl;Z)V

    goto/16 :goto_6

    .line 89
    :pswitch_6
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/veil/rear/RearLayerBackend$Gl;->lookForFrame()V

    goto/16 :goto_6

    .line 88
    :pswitch_7
    if-eqz v0, :cond_b

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_7

    new-instance p2, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0}, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda8;-><init>(Lcom/veil/rear/RearLayerBackend;)V

    goto :goto_2

    :cond_7
    const/4 p2, 0x0

    :goto_2
    invoke-virtual {v0, p2}, Lcom/veil/rear/RearLayerBackend$Gl;->watchScroll(Ljava/util/function/Consumer;)V

    goto :goto_6

    .line 87
    :pswitch_8
    if-eqz v0, :cond_b

    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result p2

    invoke-virtual {v0, p2}, Lcom/veil/rear/RearLayerBackend$Gl;->rememberTop(F)V

    goto :goto_6

    .line 86
    :pswitch_9
    if-eqz v0, :cond_b

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_8

    move p2, v2

    goto :goto_3

    :cond_8
    move p2, p4

    :goto_3
    invoke-virtual {v0, p2}, Lcom/veil/rear/RearLayerBackend$Gl;->held(Z)V

    goto :goto_6

    .line 85
    :pswitch_a
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/veil/rear/RearLayerBackend$Gl;->holdForPageChange()V

    goto :goto_6

    .line 84
    :pswitch_b
    if-eqz v0, :cond_b

    invoke-virtual {p2}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v1

    iput-object v1, v0, Lcom/veil/rear/RearLayerBackend$Gl;->cover:[F

    invoke-virtual {p2}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/veil/rear/RearLayerBackend$Gl;->geometry([F)V

    goto :goto_6

    .line 83
    :pswitch_c
    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend;->close()V

    goto :goto_6

    .line 77
    :pswitch_d
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_9

    move v1, v2

    goto :goto_4

    :cond_9
    move v1, p4

    :goto_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_a

    move p2, v2

    goto :goto_5

    :cond_a
    move p2, p4

    :goto_5
    invoke-direct {p0, v1, p2}, Lcom/veil/rear/RearLayerBackend;->show(ZZ)V

    .line 92
    :cond_b
    :goto_6
    if-eqz p3, :cond_c

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 93
    :cond_c
    const/16 p2, 0x9

    if-ne p1, p2, :cond_e

    if-eqz p3, :cond_e

    if-nez v0, :cond_d

    const-wide/16 v0, 0x0

    goto :goto_7

    :cond_d
    iget-wide v0, v0, Lcom/veil/rear/RearLayerBackend$Gl;->frames:J

    :goto_7
    invoke-virtual {p3, v0, v1}, Landroid/os/Parcel;->writeLong(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    :cond_e
    goto :goto_8

    .line 94
    :catchall_0
    move-exception p2

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "backend "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "VeilLayer"

    invoke-static {v0, p1, p2}, Lcom/veil/rear/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 96
    if-eqz p3, :cond_10

    invoke-virtual {p3, p4}, Landroid/os/Parcel;->setDataPosition(I)V

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p4

    if-eqz p4, :cond_f

    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    :cond_f
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeException(Ljava/lang/Exception;)V

    .line 98
    :cond_10
    :goto_8
    return v2

    .line 71
    :cond_11
    :goto_9
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
