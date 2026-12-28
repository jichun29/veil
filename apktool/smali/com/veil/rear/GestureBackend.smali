.class public final Lcom/veil/rear/GestureBackend;
.super Landroid/os/Binder;
.source "GestureBackend.java"


# static fields
.field static final DESCRIPTOR:Ljava/lang/String; = "com.veil.rear.IGestureBackend"

.field static final TRANSACTION_COVER:I = 0x3

.field private static final TRANSACTION_DESTROY:I = 0xffff9b

.field static final TRANSACTION_START:I = 0x1

.field static final TRANSACTION_STOP:I = 0x2


# instance fields
.field private client:Landroid/os/IBinder;

.field private final clientGone:Landroid/os/IBinder$DeathRecipient;

.field private layer:Lcom/veil/rear/GestureEdgeLayer$ShellLayer;


# direct methods
.method public static synthetic $r8$lambda$F17Jy6F8ExxcIBCvrBwsoKq7vHU(Lcom/veil/rear/GestureBackend;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/GestureBackend;->quit()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 21
    new-instance p1, Lcom/veil/rear/GestureBackend$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/veil/rear/GestureBackend$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/GestureBackend;)V

    iput-object p1, p0, Lcom/veil/rear/GestureBackend;->clientGone:Landroid/os/IBinder$DeathRecipient;

    .line 24
    const/4 p1, 0x0

    const-string v0, "com.veil.rear.IGestureBackend"

    invoke-virtual {p0, p1, v0}, Lcom/veil/rear/GestureBackend;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 25
    invoke-static {}, Lcom/veil/rear/GestureEdgeLayer;->prepareHiddenApi()V

    .line 26
    return-void
.end method

.method private declared-synchronized close()V
    .locals 2

    monitor-enter p0

    .line 98
    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/GestureBackend;->layer:Lcom/veil/rear/GestureEdgeLayer$ShellLayer;

    .line 99
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/veil/rear/GestureBackend;->layer:Lcom/veil/rear/GestureEdgeLayer$ShellLayer;

    .line 100
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    :cond_0
    monitor-exit p0

    return-void

    .line 97
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private quit()V
    .locals 2

    .line 91
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/veil/rear/GestureBackend;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 94
    nop

    .line 95
    return-void

    .line 93
    :catchall_0
    move-exception v1

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 94
    throw v1
.end method

.method private declared-synchronized start(Landroid/os/Parcel;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 63
    :try_start_0
    invoke-direct {p0}, Lcom/veil/rear/GestureBackend;->close()V

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    .line 68
    const-class v4, Lcom/veil/rear/GestureBackend;

    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v4

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    .line 70
    if-eqz v0, :cond_2

    .line 71
    if-eqz v3, :cond_1

    if-eqz v4, :cond_1

    if-eqz p1, :cond_1

    .line 74
    new-instance v5, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;

    invoke-direct {v5, v0, v1, v2, p1}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;-><init>(IIILandroid/os/IBinder;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 77
    :try_start_1
    invoke-virtual {v5, v3, v4}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->create(Landroid/os/IBinder;Landroid/os/Parcelable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    nop

    .line 82
    :try_start_2
    iput-object v5, p0, Lcom/veil/rear/GestureBackend;->layer:Lcom/veil/rear/GestureEdgeLayer$ShellLayer;

    .line 83
    iget-object v0, p0, Lcom/veil/rear/GestureBackend;->client:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/GestureBackend;->client:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/veil/rear/GestureBackend;->clientGone:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v0, v2, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 84
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/GestureBackend;->clientGone:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {p1, v0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 85
    iput-object p1, p0, Lcom/veil/rear/GestureBackend;->client:Landroid/os/IBinder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 86
    monitor-exit p0

    return-void

    .line 78
    :catchall_0
    move-exception p1

    .line 79
    :try_start_3
    invoke-virtual {v5}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->close()V

    .line 80
    throw p1

    .line 72
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "\u624b\u52bf\u542f\u52a8\u53c2\u6570\u4e0d\u5b8c\u6574"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 70
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "\u624b\u52bf\u5c42\u4e0d\u80fd\u6302\u5230\u4e3b\u5c4f"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 62
    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    const v0, 0x5f4e5446

    const-string v1, "com.veil.rear.IGestureBackend"

    const/4 v2, 0x1

    if-ne p1, v0, :cond_1

    .line 31
    if-eqz p3, :cond_0

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 32
    :cond_0
    return v2

    .line 34
    :cond_1
    const v0, 0xffff9b

    if-ne p1, v0, :cond_2

    .line 35
    invoke-direct {p0}, Lcom/veil/rear/GestureBackend;->quit()V

    .line 36
    return v2

    .line 38
    :cond_2
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 39
    if-ne p1, v2, :cond_3

    .line 41
    :try_start_0
    invoke-direct {p0, p2}, Lcom/veil/rear/GestureBackend;->start(Landroid/os/Parcel;)V

    .line 42
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    goto :goto_0

    .line 43
    :catchall_0
    move-exception p1

    .line 44
    const-string p2, "LynkGesture"

    const-string p4, "backend start failed"

    invoke-static {p2, p4, p1}, Lcom/veil/rear/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 45
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p3, p2}, Landroid/os/Parcel;->writeException(Ljava/lang/Exception;)V

    .line 47
    :goto_0
    return v2

    .line 49
    :cond_3
    const/4 v0, 0x3

    if-ne p1, v0, :cond_6

    .line 50
    iget-object p1, p0, Lcom/veil/rear/GestureBackend;->layer:Lcom/veil/rear/GestureEdgeLayer$ShellLayer;

    .line 51
    if-eqz p1, :cond_5

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_4

    move p2, v2

    goto :goto_1

    :cond_4
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {p1, p2}, Lcom/veil/rear/GestureEdgeLayer$ShellLayer;->cover(Z)V

    .line 52
    :cond_5
    return v2

    .line 54
    :cond_6
    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    .line 55
    invoke-direct {p0}, Lcom/veil/rear/GestureBackend;->close()V

    .line 56
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 57
    return v2

    .line 59
    :cond_7
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1
.end method
