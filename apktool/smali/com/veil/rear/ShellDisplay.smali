.class final Lcom/veil/rear/ShellDisplay;
.super Ljava/lang/Object;
.source "ShellDisplay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/ShellDisplay$Codes;,
        Lcom/veil/rear/ShellDisplay$Wrapper;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.hardware.display.IDisplayManager"

.field private static final FLAG_ALWAYS_UNLOCKED:I = 0x1000

.field private static final FLAG_DESTROY_CONTENT_ON_REMOVAL:I = 0x100

.field private static final FLAG_OWN_CONTENT_ONLY:I = 0x8

.field private static final FLAG_OWN_DISPLAY_GROUP:I = 0x800

.field private static final FLAG_OWN_FOCUS:I = 0x4000

.field private static final FLAG_PUBLIC:I = 0x1

.field private static final FLAG_STEAL_TOP_FOCUS_DISABLED:I = 0x10000

.field private static final FLAG_TRUSTED:I = 0x400


# instance fields
.field private final codes:Lcom/veil/rear/ShellDisplay$Codes;

.field final id:I

.field private final manager:Landroid/os/IBinder;

.field private final token:Landroid/os/Binder;


# direct methods
.method private constructor <init>(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Landroid/os/Binder;I)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/veil/rear/ShellDisplay;->manager:Landroid/os/IBinder;

    iput-object p2, p0, Lcom/veil/rear/ShellDisplay;->codes:Lcom/veil/rear/ShellDisplay$Codes;

    iput-object p3, p0, Lcom/veil/rear/ShellDisplay;->token:Landroid/os/Binder;

    iput p4, p0, Lcom/veil/rear/ShellDisplay;->id:I

    .line 43
    return-void
.end method

.method static create(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Ljava/lang/String;IIILandroid/view/Surface;I)Lcom/veil/rear/ShellDisplay;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    move/from16 v7, p7

    invoke-static/range {v0 .. v8}, Lcom/veil/rear/ShellDisplay;->create(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Ljava/lang/String;IIILandroid/view/Surface;IZ)Lcom/veil/rear/ShellDisplay;

    move-result-object v0

    return-object v0
.end method

.method static create(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Ljava/lang/String;IIILandroid/view/Surface;IZ)Lcom/veil/rear/ShellDisplay;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getService"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "display"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 52
    new-instance v1, Lcom/veil/rear/ShellDisplay$Wrapper;

    invoke-direct {v1, p0, v0}, Lcom/veil/rear/ShellDisplay$Wrapper;-><init>(Landroid/os/IBinder;Landroid/os/IBinder;)V

    .line 53
    new-instance p0, Landroid/os/Binder;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 54
    nop

    .line 55
    const/4 v0, 0x0

    if-eqz p8, :cond_0

    move p8, v0

    goto :goto_0

    :cond_0
    const/high16 p8, 0x10000

    :goto_0
    or-int/lit16 p8, p8, 0x4509

    or-int/lit16 p8, p8, 0x800

    or-int/lit16 p8, p8, 0x1000

    .line 56
    new-instance v3, Landroid/hardware/display/VirtualDisplayConfig$Builder;

    invoke-direct {v3, p2, p3, p4, p5}, Landroid/hardware/display/VirtualDisplayConfig$Builder;-><init>(Ljava/lang/String;III)V

    .line 57
    invoke-virtual {v3, p8}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->setFlags(I)Landroid/hardware/display/VirtualDisplayConfig$Builder;

    move-result-object p2

    .line 58
    invoke-virtual {p2, p6}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->setSurface(Landroid/view/Surface;)Landroid/hardware/display/VirtualDisplayConfig$Builder;

    move-result-object p2

    .line 59
    if-lez p7, :cond_1

    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x22

    if-lt p3, p4, :cond_1

    int-to-float p3, p7

    invoke-virtual {p2, p3}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->setRequestedRefreshRate(F)Landroid/hardware/display/VirtualDisplayConfig$Builder;

    .line 60
    :cond_1
    invoke-virtual {p2}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->build()Landroid/hardware/display/VirtualDisplayConfig;

    move-result-object p2

    .line 61
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p3

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p4

    .line 63
    :try_start_0
    const-string p5, "android.hardware.display.IDisplayManager"

    invoke-virtual {p3, p5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 64
    invoke-virtual {p3, p2, v0}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 65
    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 66
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 67
    const-string p2, "com.android.shell"

    invoke-virtual {p3, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 68
    iget p2, p1, Lcom/veil/rear/ShellDisplay$Codes;->create:I

    invoke-interface {v1, p2, p3, p4, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 69
    invoke-virtual {p4}, Landroid/os/Parcel;->readException()V

    .line 70
    invoke-virtual {p4}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 71
    if-ltz p2, :cond_2

    .line 72
    new-instance p5, Lcom/veil/rear/ShellDisplay;

    invoke-direct {p5, v1, p1, p0, p2}, Lcom/veil/rear/ShellDisplay;-><init>(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Landroid/os/Binder;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    invoke-virtual {p3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {p4}, Landroid/os/Parcel;->recycle()V

    .line 72
    return-object p5

    .line 71
    :cond_2
    :try_start_1
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "\u865a\u62df\u5c4f\u521b\u5efa\u5931\u8d25 "

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    :catchall_0
    move-exception p0

    invoke-virtual {p3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {p4}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method static send(Landroid/os/IBinder;Landroid/content/IntentSender;Landroid/content/Intent;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 104
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 106
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1, v0, v2}, Landroid/content/IntentSender;->writeToParcel(Landroid/os/Parcel;I)V

    .line 107
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 108
    invoke-virtual {v0}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    .line 109
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v3

    .line 110
    invoke-virtual {v3, p3}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 112
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 113
    const/16 v4, 0x22

    const/4 v5, 0x1

    if-lt p3, v4, :cond_1

    const/16 v4, 0x24

    if-lt p3, v4, :cond_0

    const/4 p3, 0x3

    goto :goto_0

    .line 114
    :cond_0
    move p3, v5

    .line 113
    :goto_0
    invoke-virtual {v3, p3}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 115
    :cond_1
    const-string p3, "android.content.IIntentSender"

    invoke-virtual {v1, p3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 116
    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 117
    invoke-virtual {v1, p2, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 118
    const/4 p2, 0x0

    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 119
    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 120
    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 121
    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v3}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p3

    invoke-virtual {v1, p3, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 123
    new-instance p3, Lcom/veil/rear/ShellDisplay$Wrapper;

    invoke-direct {p3, p0, p1}, Lcom/veil/rear/ShellDisplay$Wrapper;-><init>(Landroid/os/IBinder;Landroid/os/IBinder;)V

    invoke-virtual {p3, v5, v1, p2, v5}, Lcom/veil/rear/ShellDisplay$Wrapper;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 125
    return-void

    .line 124
    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method


# virtual methods
.method release()V
    .locals 6

    .line 89
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 91
    :try_start_0
    const-string v2, "android.hardware.display.IDisplayManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 92
    iget-object v2, p0, Lcom/veil/rear/ShellDisplay;->token:Landroid/os/Binder;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 93
    iget-object v2, p0, Lcom/veil/rear/ShellDisplay;->manager:Landroid/os/IBinder;

    iget-object v3, p0, Lcom/veil/rear/ShellDisplay;->codes:Lcom/veil/rear/ShellDisplay$Codes;

    iget v3, v3, Lcom/veil/rear/ShellDisplay$Codes;->release:I

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 94
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    goto :goto_1

    .line 95
    :catchall_0
    move-exception v2

    :try_start_1
    const-string v3, "LynkSurface"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "release "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 97
    :goto_1
    return-void

    .line 96
    :catchall_1
    move-exception v2

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw v2
.end method

.method setSurface(Landroid/view/Surface;)V
    .locals 5

    .line 77
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 79
    :try_start_0
    const-string v2, "android.hardware.display.IDisplayManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 80
    iget-object v2, p0, Lcom/veil/rear/ShellDisplay;->token:Landroid/os/Binder;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 81
    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 82
    iget-object p1, p0, Lcom/veil/rear/ShellDisplay;->manager:Landroid/os/IBinder;

    iget-object v3, p0, Lcom/veil/rear/ShellDisplay;->codes:Lcom/veil/rear/ShellDisplay$Codes;

    iget v3, v3, Lcom/veil/rear/ShellDisplay$Codes;->surface:I

    invoke-interface {p1, v3, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 83
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    goto :goto_1

    .line 84
    :catchall_0
    move-exception p1

    :try_start_1
    const-string v2, "LynkSurface"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setSurface "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 86
    :goto_1
    return-void

    .line 85
    :catchall_1
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method
