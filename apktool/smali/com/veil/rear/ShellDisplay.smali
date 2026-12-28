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

.field private final token:Landroid/os/IBinder;


# direct methods
.method private constructor <init>(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Landroid/os/IBinder;I)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/veil/rear/ShellDisplay;->manager:Landroid/os/IBinder;

    iput-object p2, p0, Lcom/veil/rear/ShellDisplay;->codes:Lcom/veil/rear/ShellDisplay$Codes;

    iput-object p3, p0, Lcom/veil/rear/ShellDisplay;->token:Landroid/os/IBinder;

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
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    new-instance v9, Landroid/os/Binder;

    invoke-direct {v9}, Landroid/os/Binder;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-static/range {v0 .. v9}, Lcom/veil/rear/ShellDisplay;->create(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Ljava/lang/String;IIILandroid/view/Surface;IZLandroid/os/IBinder;)Lcom/veil/rear/ShellDisplay;

    move-result-object v0

    return-object v0
.end method

.method static create(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Ljava/lang/String;IIILandroid/view/Surface;IZLandroid/os/IBinder;)Lcom/veil/rear/ShellDisplay;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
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

    .line 57
    new-instance v1, Lcom/veil/rear/ShellDisplay$Wrapper;

    invoke-direct {v1, p0, v0}, Lcom/veil/rear/ShellDisplay$Wrapper;-><init>(Landroid/os/IBinder;Landroid/os/IBinder;)V

    .line 58
    nop

    .line 59
    const/4 p0, 0x0

    if-eqz p8, :cond_0

    move p8, p0

    goto :goto_0

    :cond_0
    const/high16 p8, 0x10000

    :goto_0
    or-int/lit16 p8, p8, 0x4509

    or-int/lit16 p8, p8, 0x800

    or-int/lit16 p8, p8, 0x1000

    .line 60
    new-instance v0, Landroid/hardware/display/VirtualDisplayConfig$Builder;

    invoke-direct {v0, p2, p3, p4, p5}, Landroid/hardware/display/VirtualDisplayConfig$Builder;-><init>(Ljava/lang/String;III)V

    .line 61
    invoke-virtual {v0, p8}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->setFlags(I)Landroid/hardware/display/VirtualDisplayConfig$Builder;

    move-result-object p2

    .line 62
    invoke-virtual {p2, p6}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->setSurface(Landroid/view/Surface;)Landroid/hardware/display/VirtualDisplayConfig$Builder;

    move-result-object p2

    .line 63
    if-lez p7, :cond_1

    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x22

    if-lt p3, p4, :cond_1

    int-to-float p3, p7

    invoke-virtual {p2, p3}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->setRequestedRefreshRate(F)Landroid/hardware/display/VirtualDisplayConfig$Builder;

    .line 64
    :cond_1
    invoke-virtual {p2}, Landroid/hardware/display/VirtualDisplayConfig$Builder;->build()Landroid/hardware/display/VirtualDisplayConfig;

    move-result-object p2

    .line 65
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p3

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p4

    .line 67
    :try_start_0
    const-string p5, "android.hardware.display.IDisplayManager"

    invoke-virtual {p3, p5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 68
    invoke-virtual {p3, p2, p0}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 69
    invoke-virtual {p3, p9}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 70
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 71
    const-string p2, "com.android.shell"

    invoke-virtual {p3, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 72
    iget p2, p1, Lcom/veil/rear/ShellDisplay$Codes;->create:I

    invoke-interface {v1, p2, p3, p4, p0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 73
    invoke-virtual {p4}, Landroid/os/Parcel;->readException()V

    .line 74
    invoke-virtual {p4}, Landroid/os/Parcel;->readInt()I

    move-result p0

    .line 75
    if-ltz p0, :cond_2

    .line 76
    new-instance p2, Lcom/veil/rear/ShellDisplay;

    invoke-direct {p2, v1, p1, p9, p0}, Lcom/veil/rear/ShellDisplay;-><init>(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Landroid/os/IBinder;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    invoke-virtual {p3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {p4}, Landroid/os/Parcel;->recycle()V

    .line 76
    return-object p2

    .line 75
    :cond_2
    :try_start_1
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "\u865a\u62df\u5c4f\u521b\u5efa\u5931\u8d25 "

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    :catchall_0
    move-exception p0

    invoke-virtual {p3}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {p4}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method static existing(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Landroid/os/IBinder;I)Lcom/veil/rear/ShellDisplay;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 82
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

    .line 83
    new-instance v1, Lcom/veil/rear/ShellDisplay;

    new-instance v2, Lcom/veil/rear/ShellDisplay$Wrapper;

    invoke-direct {v2, p0, v0}, Lcom/veil/rear/ShellDisplay$Wrapper;-><init>(Landroid/os/IBinder;Landroid/os/IBinder;)V

    invoke-direct {v1, v2, p1, p2, p3}, Lcom/veil/rear/ShellDisplay;-><init>(Landroid/os/IBinder;Lcom/veil/rear/ShellDisplay$Codes;Landroid/os/IBinder;I)V

    return-object v1
.end method

.method static send(Landroid/os/IBinder;Landroid/content/IntentSender;Landroid/content/Intent;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 114
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 116
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1, v0, v2}, Landroid/content/IntentSender;->writeToParcel(Landroid/os/Parcel;I)V

    .line 117
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 118
    invoke-virtual {v0}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    .line 119
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v3

    .line 120
    invoke-virtual {v3, p3}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 122
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 123
    const/16 v4, 0x22

    const/4 v5, 0x1

    if-lt p3, v4, :cond_1

    const/16 v4, 0x24

    if-lt p3, v4, :cond_0

    const/4 p3, 0x3

    goto :goto_0

    .line 124
    :cond_0
    move p3, v5

    .line 123
    :goto_0
    invoke-virtual {v3, p3}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    .line 125
    :cond_1
    const-string p3, "android.content.IIntentSender"

    invoke-virtual {v1, p3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 126
    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 127
    invoke-virtual {v1, p2, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 128
    const/4 p2, 0x0

    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 129
    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 130
    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 131
    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v3}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p3

    invoke-virtual {v1, p3, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 133
    new-instance p3, Lcom/veil/rear/ShellDisplay$Wrapper;

    invoke-direct {p3, p0, p1}, Lcom/veil/rear/ShellDisplay$Wrapper;-><init>(Landroid/os/IBinder;Landroid/os/IBinder;)V

    invoke-virtual {p3, v5, v1, p2, v5}, Lcom/veil/rear/ShellDisplay$Wrapper;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 134
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 135
    return-void

    .line 134
    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method


# virtual methods
.method release()V
    .locals 6

    .line 99
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 101
    :try_start_0
    const-string v2, "android.hardware.display.IDisplayManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 102
    iget-object v2, p0, Lcom/veil/rear/ShellDisplay;->token:Landroid/os/IBinder;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 103
    iget-object v2, p0, Lcom/veil/rear/ShellDisplay;->manager:Landroid/os/IBinder;

    iget-object v3, p0, Lcom/veil/rear/ShellDisplay;->codes:Lcom/veil/rear/ShellDisplay$Codes;

    iget v3, v3, Lcom/veil/rear/ShellDisplay$Codes;->release:I

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 104
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    goto :goto_1

    .line 105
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

    .line 107
    :goto_1
    return-void

    .line 106
    :catchall_1
    move-exception v2

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw v2
.end method

.method setSurface(Landroid/view/Surface;)V
    .locals 5

    .line 87
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 89
    :try_start_0
    const-string v2, "android.hardware.display.IDisplayManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 90
    iget-object v2, p0, Lcom/veil/rear/ShellDisplay;->token:Landroid/os/IBinder;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 91
    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 92
    iget-object p1, p0, Lcom/veil/rear/ShellDisplay;->manager:Landroid/os/IBinder;

    iget-object v3, p0, Lcom/veil/rear/ShellDisplay;->codes:Lcom/veil/rear/ShellDisplay$Codes;

    iget v3, v3, Lcom/veil/rear/ShellDisplay$Codes;->surface:I

    invoke-interface {p1, v3, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 93
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 95
    :goto_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    goto :goto_1

    .line 94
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

    .line 96
    :goto_1
    return-void

    .line 95
    :catchall_1
    move-exception p1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method
