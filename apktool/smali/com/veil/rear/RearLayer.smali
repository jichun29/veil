.class final Lcom/veil/rear/RearLayer;
.super Ljava/lang/Object;
.source "RearLayer.java"


# static fields
.field private static final CONNECTION:Ljava/lang/String; = "moe.shizuku.server.IShizukuServiceConnection"

.field private static final SERVICE:Ljava/lang/String; = "moe.shizuku.server.IShizukuService"

.field static broken:Z


# instance fields
.field private final app:Landroid/content/Context;

.field private volatile backend:Landroid/os/IBinder;

.field cast:I

.field castApp:Ljava/lang/String;

.field private volatile closed:Z

.field private final connection:Landroid/os/Binder;

.field final context:Landroid/content/Context;

.field private final display:Landroid/view/Display;

.field private final events:Landroid/os/Binder;

.field private final height:I

.field private final hide:Ljava/lang/Runnable;

.field private host:Landroid/view/SurfaceControlViewHost;

.field private hostView:Landroid/view/View;

.field private hostWindows:Landroid/view/WindowManager;

.field volatile input:Landroid/view/Surface;

.field private kept:Z

.field private final life:Landroid/os/Binder;

.field private final lost:Ljava/lang/Runnable;

.field private final main:Landroid/os/Handler;

.field volatile output:Landroid/view/Surface;

.field private pack:Landroid/view/SurfaceControlViewHost$SurfacePackage;

.field final page:Landroid/widget/FrameLayout;

.field private volatile ready:Z

.field private volatile scrolled:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field silent:Z

.field private volatile swiped:Ljava/lang/Runnable;

.field token:Landroid/os/IBinder;

.field private final up:Ljava/lang/Runnable;

.field private visible:Z

.field private final width:I


# direct methods
.method public static synthetic $r8$lambda$SMUWsDsm1UCLuYzgQbFU_gDN4KU(Lcom/veil/rear/RearLayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/RearLayer;->embed()V

    return-void
.end method

.method public static synthetic $r8$lambda$WQugFr3zIRTm3S1gASiaBVZ7C8w(Lcom/veil/rear/RearLayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/RearLayer;->hidePage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/veil/rear/RearLayer;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/RearLayer;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrolled(Lcom/veil/rear/RearLayer;)Ljava/util/function/Consumer;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/RearLayer;->scrolled:Ljava/util/function/Consumer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetswiped(Lcom/veil/rear/RearLayer;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/RearLayer;->swiped:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mconnected(Lcom/veil/rear/RearLayer;Landroid/os/IBinder;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/RearLayer;->connected(Landroid/os/IBinder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfail(Lcom/veil/rear/RearLayer;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/RearLayer;->fail(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnear(Lcom/veil/rear/RearLayer;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/RearLayer;->near(Z)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;IIZLjava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 2

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/veil/rear/RearLayer;->main:Landroid/os/Handler;

    .line 40
    const/4 v0, -0x1

    iput v0, p0, Lcom/veil/rear/RearLayer;->cast:I

    .line 41
    const-string v0, ""

    iput-object v0, p0, Lcom/veil/rear/RearLayer;->castApp:Ljava/lang/String;

    .line 43
    new-instance v0, Lcom/veil/rear/RearLayer$1;

    invoke-direct {v0, p0}, Lcom/veil/rear/RearLayer$1;-><init>(Lcom/veil/rear/RearLayer;)V

    iput-object v0, p0, Lcom/veil/rear/RearLayer;->events:Landroid/os/Binder;

    .line 64
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/RearLayer;->visible:Z

    .line 65
    new-instance v1, Landroid/os/Binder;

    invoke-direct {v1}, Landroid/os/Binder;-><init>()V

    iput-object v1, p0, Lcom/veil/rear/RearLayer;->life:Landroid/os/Binder;

    .line 66
    new-instance v1, Lcom/veil/rear/RearLayer$2;

    invoke-direct {v1, p0}, Lcom/veil/rear/RearLayer$2;-><init>(Lcom/veil/rear/RearLayer;)V

    iput-object v1, p0, Lcom/veil/rear/RearLayer;->connection:Landroid/os/Binder;

    .line 204
    new-instance v1, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/RearLayer;)V

    iput-object v1, p0, Lcom/veil/rear/RearLayer;->hide:Ljava/lang/Runnable;

    .line 78
    iput-boolean p4, p0, Lcom/veil/rear/RearLayer;->visible:Z

    .line 79
    iput p2, p0, Lcom/veil/rear/RearLayer;->width:I

    .line 80
    iput p3, p0, Lcom/veil/rear/RearLayer;->height:I

    .line 81
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/RearLayer;->app:Landroid/content/Context;

    .line 82
    iput-object p5, p0, Lcom/veil/rear/RearLayer;->up:Ljava/lang/Runnable;

    .line 83
    iput-object p6, p0, Lcom/veil/rear/RearLayer;->lost:Ljava/lang/Runnable;

    .line 84
    iget-object p1, p0, Lcom/veil/rear/RearLayer;->app:Landroid/content/Context;

    const-class p2, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p1, v0}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/RearLayer;->display:Landroid/view/Display;

    .line 85
    new-instance p1, Landroid/content/res/Configuration;

    invoke-direct {p1}, Landroid/content/res/Configuration;-><init>()V

    .line 86
    iget-object p2, p0, Lcom/veil/rear/RearLayer;->app:Landroid/content/Context;

    invoke-static {p2}, Lcom/veil/rear/Panel;->rearFit(Landroid/content/Context;)Lcom/veil/rear/RearFit;

    move-result-object p2

    invoke-virtual {p2}, Lcom/veil/rear/RearFit;->dpi()I

    move-result p2

    iput p2, p1, Landroid/content/res/Configuration;->densityDpi:I

    .line 87
    new-instance p2, Landroid/view/ContextThemeWrapper;

    iget-object p3, p0, Lcom/veil/rear/RearLayer;->app:Landroid/content/Context;

    iget-object p5, p0, Lcom/veil/rear/RearLayer;->display:Landroid/view/Display;

    invoke-virtual {p3, p5}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p1

    iget-object p3, p0, Lcom/veil/rear/RearLayer;->app:Landroid/content/Context;

    invoke-virtual {p3}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p3

    iget p3, p3, Landroid/content/pm/ApplicationInfo;->theme:I

    invoke-direct {p2, p1, p3}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/veil/rear/RearLayer;->context:Landroid/content/Context;

    .line 88
    new-instance p1, Landroid/widget/FrameLayout;

    iget-object p2, p0, Lcom/veil/rear/RearLayer;->context:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/veil/rear/RearLayer;->page:Landroid/widget/FrameLayout;

    .line 89
    iget-object p1, p0, Lcom/veil/rear/RearLayer;->page:Landroid/widget/FrameLayout;

    if-eqz p4, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const/4 p2, 0x4

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 90
    iget-object p1, p0, Lcom/veil/rear/RearLayer;->connection:Landroid/os/Binder;

    const/4 p2, 0x0

    const-string p3, "moe.shizuku.server.IShizukuServiceConnection"

    invoke-virtual {p1, p2, p3}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 91
    return-void
.end method

.method private args(Z)Landroid/os/Bundle;
    .locals 4

    .line 133
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 134
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/veil/rear/RearLayer;->app:Landroid/content/Context;

    const-class v3, Lcom/veil/rear/RearLayerBackend;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "shizuku:user-service-arg-component"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 135
    const-string v1, "shizuku:user-service-arg-tag"

    const-string v2, "veil_layer"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    const/4 v1, 0x1

    if-eqz p1, :cond_0

    const-string p1, "shizuku:user-service-remove"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object v0

    .line 137
    :cond_0
    const-string p1, "shizuku:user-service-arg-debuggable"

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 138
    const-string p1, "shizuku:user-service-arg-version-code"

    invoke-direct {p0}, Lcom/veil/rear/RearLayer;->version()I

    move-result v3

    invoke-virtual {v0, p1, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 139
    const-string p1, "shizuku:user-service-arg-daemon"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 140
    const-string p1, "shizuku:user-service-arg-use-32-bit-app-process"

    invoke-virtual {v0, p1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 141
    const-string p1, "shizuku:user-service-arg-process-name"

    const-string v1, "rear_layer"

    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    return-object v0
.end method

.method private bind()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->connection:Landroid/os/Binder;

    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-direct {p0, v2, v0, v1}, Lcom/veil/rear/RearLayer;->service(ILandroid/os/IBinder;Z)V

    return-void
.end method

.method private connected(Landroid/os/IBinder;)V
    .locals 5

    .line 167
    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->closed:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/veil/rear/RearLayer;->backend:Landroid/os/IBinder;

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 168
    :cond_0
    iput-object p1, p0, Lcom/veil/rear/RearLayer;->backend:Landroid/os/IBinder;

    .line 169
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 171
    :try_start_0
    new-instance v2, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda5;-><init>(Lcom/veil/rear/RearLayer;)V

    const/4 v3, 0x0

    invoke-interface {p1, v2, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 172
    const-string v2, "com.veil.rear.RearLayer"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 173
    iget-object v2, p0, Lcom/veil/rear/RearLayer;->display:Landroid/view/Display;

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 174
    iget-object v2, p0, Lcom/veil/rear/RearLayer;->life:Landroid/os/Binder;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 175
    iget-object v2, p0, Lcom/veil/rear/RearLayer;->host:Landroid/view/SurfaceControlViewHost;

    invoke-virtual {v2}, Landroid/view/SurfaceControlViewHost;->getSurfacePackage()Landroid/view/SurfaceControlViewHost$SurfacePackage;

    move-result-object v2

    iput-object v2, p0, Lcom/veil/rear/RearLayer;->pack:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    .line 176
    iget-object v2, p0, Lcom/veil/rear/RearLayer;->pack:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    invoke-virtual {v0, v2, v3}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 177
    iget-object v2, p0, Lcom/veil/rear/RearLayer;->events:Landroid/os/Binder;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 178
    iget v2, p0, Lcom/veil/rear/RearLayer;->width:I

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 179
    iget v2, p0, Lcom/veil/rear/RearLayer;->height:I

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 180
    iget-boolean v2, p0, Lcom/veil/rear/RearLayer;->visible:Z

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 181
    invoke-interface {p1, v4, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 182
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 183
    sget-object p1, Landroid/view/Surface;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/Surface;

    iput-object p1, p0, Lcom/veil/rear/RearLayer;->input:Landroid/view/Surface;

    .line 184
    sget-object p1, Landroid/view/Surface;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/Surface;

    iput-object p1, p0, Lcom/veil/rear/RearLayer;->output:Landroid/view/Surface;

    .line 185
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/RearLayer;->token:Landroid/os/IBinder;

    .line 186
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/veil/rear/RearLayer;->cast:I

    .line 187
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/RearLayer;->castApp:Ljava/lang/String;

    .line 188
    iput-boolean v4, p0, Lcom/veil/rear/RearLayer;->ready:Z

    .line 189
    const-string p1, "VeilLayer"

    const-string v2, "on the rear display"

    invoke-static {p1, v2}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    iget-object p1, p0, Lcom/veil/rear/RearLayer;->up:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 191
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "start "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/veil/rear/RearLayer;->fail(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 192
    :goto_1
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 193
    return-void

    .line 192
    :catchall_1
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p1

    .line 167
    :cond_2
    :goto_2
    return-void
.end method

.method private embed()V
    .locals 11

    .line 116
    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 118
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->display:Landroid/view/Display;

    invoke-static {v0}, Lcom/veil/rear/Panel;->sizeOf(Landroid/view/Display;)Landroid/graphics/Point;

    move-result-object v0

    .line 119
    new-instance v1, Landroid/view/SurfaceControlViewHost;

    iget-object v2, p0, Lcom/veil/rear/RearLayer;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/veil/rear/RearLayer;->display:Landroid/view/Display;

    iget-object v4, p0, Lcom/veil/rear/RearLayer;->hostView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getRootSurfaceControl()Landroid/view/AttachedSurfaceControl;

    move-result-object v4

    invoke-interface {v4}, Landroid/view/AttachedSurfaceControl;->getInputTransferToken()Landroid/window/InputTransferToken;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Landroid/view/SurfaceControlViewHost;-><init>(Landroid/content/Context;Landroid/view/Display;Landroid/window/InputTransferToken;)V

    iput-object v1, p0, Lcom/veil/rear/RearLayer;->host:Landroid/view/SurfaceControlViewHost;

    .line 120
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    iget v6, v0, Landroid/graphics/Point;->x:I

    iget v7, v0, Landroid/graphics/Point;->y:I

    const v9, 0x1000008

    const/4 v10, -0x3

    const/4 v8, 0x2

    move-object v5, v1

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 122
    const-class v0, Landroid/view/SurfaceControlViewHost;

    const-string v2, "setView"

    const-class v3, Landroid/view/View;

    const-class v4, Landroid/view/WindowManager$LayoutParams;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/veil/rear/RearLayer;->host:Landroid/view/SurfaceControlViewHost;

    iget-object v3, p0, Lcom/veil/rear/RearLayer;->page:Landroid/widget/FrameLayout;

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    invoke-direct {p0}, Lcom/veil/rear/RearLayer;->bind()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    :cond_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "embed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/veil/rear/RearLayer;->fail(Ljava/lang/String;)V

    .line 125
    :goto_0
    return-void
.end method

.method private fail(Ljava/lang/String;)V
    .locals 1

    .line 251
    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 252
    :cond_0
    const-string v0, "VeilLayer"

    invoke-static {v0, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    invoke-virtual {p0}, Lcom/veil/rear/RearLayer;->close()V

    .line 254
    iget-object p1, p0, Lcom/veil/rear/RearLayer;->lost:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 255
    return-void
.end method

.method private hidePage()V
    .locals 2

    .line 205
    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->kept:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/RearLayer;->page:Landroid/widget/FrameLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$casts$4(ILjava/lang/String;Landroid/os/Parcel;)V
    .locals 0

    .line 246
    invoke-virtual {p2, p0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$send$5(ILandroid/os/Parcel;)V
    .locals 0

    .line 248
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method static synthetic lambda$show$3(ZZLandroid/os/Parcel;)V
    .locals 0

    .line 220
    invoke-virtual {p2, p0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method private near(Z)V
    .locals 2

    .line 199
    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->visible:Z

    if-eqz v0, :cond_0

    return-void

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearLayer;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 201
    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/RearLayer;->page:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    .line 202
    :cond_1
    invoke-direct {p0}, Lcom/veil/rear/RearLayer;->hidePage()V

    .line 203
    :goto_0
    return-void
.end method

.method private send(II)V
    .locals 1

    .line 248
    new-instance v0, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda6;

    invoke-direct {v0, p2}, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda6;-><init>(I)V

    invoke-virtual {p0, p1, v0}, Lcom/veil/rear/RearLayer;->send(ILjava/util/function/Consumer;)V

    return-void
.end method

.method private service(ILandroid/os/IBinder;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 152
    invoke-static {}, Lcom/veil/rear/Shizuku;->shellBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 153
    if-eqz v0, :cond_0

    .line 154
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 156
    :try_start_0
    const-string v3, "moe.shizuku.server.IShizukuService"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 157
    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 158
    const/4 p2, 0x1

    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 159
    invoke-direct {p0, p3}, Lcom/veil/rear/RearLayer;->args(Z)Landroid/os/Bundle;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p2, v1, p3}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    .line 160
    invoke-interface {v0, p1, v1, v2, p3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 161
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 162
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 163
    return-void

    .line 162
    :catchall_0
    move-exception p1

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw p1

    .line 153
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "no Shizuku"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private version()I
    .locals 4

    .line 147
    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/veil/rear/RearLayer;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-wide v0, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    long-to-int v0, v0

    return v0

    .line 148
    :catch_0
    move-exception v0

    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method alive()Z
    .locals 1

    .line 195
    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->ready:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method casts(ILjava/lang/String;)V
    .locals 1

    .line 246
    iput p1, p0, Lcom/veil/rear/RearLayer;->cast:I

    new-instance v0, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1, p2}, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda2;-><init>(ILjava/lang/String;)V

    const/16 p1, 0xc

    invoke-virtual {p0, p1, v0}, Lcom/veil/rear/RearLayer;->send(ILjava/util/function/Consumer;)V

    return-void
.end method

.method close()V
    .locals 3

    .line 258
    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 259
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/RearLayer;->closed:Z

    .line 260
    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/veil/rear/RearLayer;->send(II)V

    .line 261
    iget-object v1, p0, Lcom/veil/rear/RearLayer;->page:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 262
    const/16 v1, 0xd

    const/4 v2, 0x0

    :try_start_0
    invoke-direct {p0, v1, v2, v0}, Lcom/veil/rear/RearLayer;->service(ILandroid/os/IBinder;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 263
    :goto_0
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->pack:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/RearLayer;->pack:Landroid/view/SurfaceControlViewHost$SurfacePackage;

    invoke-virtual {v0}, Landroid/view/SurfaceControlViewHost$SurfacePackage;->release()V

    .line 264
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->host:Landroid/view/SurfaceControlViewHost;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/veil/rear/RearLayer;->host:Landroid/view/SurfaceControlViewHost;

    invoke-virtual {v0}, Landroid/view/SurfaceControlViewHost;->release()V

    .line 265
    :cond_2
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->hostView:Landroid/view/View;

    if-eqz v0, :cond_3

    :try_start_1
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->hostWindows:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/veil/rear/RearLayer;->hostView:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 266
    :cond_3
    :goto_1
    const-string v0, "VeilLayer"

    const-string v1, "closed"

    invoke-static {v0, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    return-void
.end method

.method frames()J
    .locals 7

    .line 235
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->backend:Landroid/os/IBinder;

    .line 236
    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    .line 237
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 239
    :try_start_0
    const-string v5, "com.veil.rear.RearLayer"

    invoke-virtual {v3, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 240
    const/16 v5, 0x9

    const/4 v6, 0x0

    invoke-interface {v0, v5, v3, v4, v6}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 241
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 242
    invoke-virtual {v4}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 243
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 242
    return-wide v0

    .line 243
    :catchall_0
    move-exception v0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    return-wide v1
.end method

.method insets()V
    .locals 3

    .line 129
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->page:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/view/WindowInsets$Builder;

    invoke-direct {v1}, Landroid/view/WindowInsets$Builder;-><init>()V

    iget-object v2, p0, Lcom/veil/rear/RearLayer;->display:Landroid/view/Display;

    invoke-virtual {v2}, Landroid/view/Display;->getCutout()Landroid/view/DisplayCutout;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/WindowInsets$Builder;->setDisplayCutout(Landroid/view/DisplayCutout;)Landroid/view/WindowInsets$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/WindowInsets$Builder;->build()Landroid/view/WindowInsets;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->dispatchApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 130
    return-void
.end method

.method keep(Z)V
    .locals 1

    .line 209
    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->kept:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 210
    :cond_0
    iput-boolean p1, p0, Lcom/veil/rear/RearLayer;->kept:Z

    .line 211
    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/RearLayer;->page:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    .line 212
    :cond_1
    iget-boolean p1, p0, Lcom/veil/rear/RearLayer;->visible:Z

    if-nez p1, :cond_2

    invoke-direct {p0}, Lcom/veil/rear/RearLayer;->hidePage()V

    .line 213
    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$connected$1$com-veil-rear-RearLayer()V
    .locals 1

    .line 171
    const-string v0, "backend died"

    invoke-direct {p0, v0}, Lcom/veil/rear/RearLayer;->fail(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$connected$2$com-veil-rear-RearLayer()V
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->main:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda7;-><init>(Lcom/veil/rear/RearLayer;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$open$0$com-veil-rear-RearLayer()V
    .locals 1

    .line 111
    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->ready:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/RearLayer;->silent:Z

    const-string v0, "no answer in 20 s"

    invoke-direct {p0, v0}, Lcom/veil/rear/RearLayer;->fail(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method open()V
    .locals 8

    .line 100
    :try_start_0
    sget-boolean v0, Lcom/veil/rear/RearLayer;->broken:Z

    if-nez v0, :cond_0

    .line 101
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->app:Landroid/content/Context;

    iget-object v1, p0, Lcom/veil/rear/RearLayer;->app:Landroid/content/Context;

    const-class v2, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    move-result-object v0

    const/16 v1, 0x7f6

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0

    .line 102
    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iput-object v1, p0, Lcom/veil/rear/RearLayer;->hostWindows:Landroid/view/WindowManager;

    .line 103
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/veil/rear/RearLayer;->hostView:Landroid/view/View;

    .line 104
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v6, 0x18

    const/4 v7, -0x3

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/16 v5, 0x7f6

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 106
    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 107
    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 108
    const-string v1, "VeilRear host"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 109
    iget-object v1, p0, Lcom/veil/rear/RearLayer;->hostWindows:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/veil/rear/RearLayer;->hostView:Landroid/view/View;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->hostView:Landroid/view/View;

    new-instance v1, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda3;-><init>(Lcom/veil/rear/RearLayer;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 111
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->main:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda4;-><init>(Lcom/veil/rear/RearLayer;)V

    const-wide/16 v2, 0x4e20

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 112
    goto :goto_0

    .line 100
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "debug"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 112
    :catchall_0
    move-exception v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "open "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/veil/rear/RearLayer;->fail(Ljava/lang/String;)V

    .line 113
    :goto_0
    return-void
.end method

.method scrolled(Ljava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 54
    iput-object p1, p0, Lcom/veil/rear/RearLayer;->scrolled:Ljava/util/function/Consumer;

    return-void
.end method

.method send(ILjava/util/function/Consumer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Consumer<",
            "Landroid/os/Parcel;",
            ">;)V"
        }
    .end annotation

    .line 225
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->backend:Landroid/os/IBinder;

    .line 226
    if-nez v0, :cond_0

    return-void

    .line 227
    :cond_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 229
    :try_start_0
    const-string v2, "com.veil.rear.RearLayer"

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 230
    invoke-interface {p2, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 231
    const/4 p2, 0x0

    const/4 v2, 0x1

    invoke-interface {v0, p1, v1, p2, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 232
    :catchall_0
    move-exception p1

    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 233
    return-void
.end method

.method show(ZZ)V
    .locals 4

    .line 215
    iput-boolean p1, p0, Lcom/veil/rear/RearLayer;->visible:Z

    .line 216
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearLayer;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 217
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/veil/rear/RearLayer;->page:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    .line 218
    :cond_0
    if-eqz p2, :cond_1

    iget-object v0, p0, Lcom/veil/rear/RearLayer;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearLayer;->hide:Ljava/lang/Runnable;

    const-wide/16 v2, 0x280

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 219
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/RearLayer;->hide:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 220
    :goto_0
    new-instance v0, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2}, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda0;-><init>(ZZ)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/veil/rear/RearLayer;->send(ILjava/util/function/Consumer;)V

    .line 221
    return-void
.end method

.method sleep()V
    .locals 2

    .line 247
    const/16 v0, 0xf

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/RearLayer;->send(II)V

    return-void
.end method

.method swipes(Ljava/lang/Runnable;)V
    .locals 1

    .line 57
    iput-object p1, p0, Lcom/veil/rear/RearLayer;->swiped:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/16 v0, 0xd

    invoke-direct {p0, v0, p1}, Lcom/veil/rear/RearLayer;->send(II)V

    return-void
.end method

.method visible()Z
    .locals 1

    .line 222
    iget-boolean v0, p0, Lcom/veil/rear/RearLayer;->visible:Z

    return v0
.end method
