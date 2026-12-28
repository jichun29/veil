.class Lcom/veil/rear/RearLayer$2;
.super Landroid/os/Binder;
.source "RearLayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/RearLayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/RearLayer;


# direct methods
.method constructor <init>(Lcom/veil/rear/RearLayer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/veil/rear/RearLayer$2;->this$0:Lcom/veil/rear/RearLayer;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onTransact$0$com-veil-rear-RearLayer$2(Landroid/os/IBinder;)V
    .locals 1

    .line 71
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/veil/rear/RearLayer$2;->this$0:Lcom/veil/rear/RearLayer;

    invoke-static {v0, p1}, Lcom/veil/rear/RearLayer;->-$$Nest$mconnected(Lcom/veil/rear/RearLayer;Landroid/os/IBinder;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/veil/rear/RearLayer$2;->this$0:Lcom/veil/rear/RearLayer;

    const-string v0, "backend disconnected"

    invoke-static {p1, v0}, Lcom/veil/rear/RearLayer;->-$$Nest$mfail(Lcom/veil/rear/RearLayer;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 68
    const v0, 0x5f4e5446

    if-ne p1, v0, :cond_0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 69
    :cond_0
    const-string p3, "moe.shizuku.server.IShizukuServiceConnection"

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 70
    const/4 p3, 0x1

    if-ne p1, p3, :cond_1

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 71
    :goto_0
    iget-object p2, p0, Lcom/veil/rear/RearLayer$2;->this$0:Lcom/veil/rear/RearLayer;

    invoke-static {p2}, Lcom/veil/rear/RearLayer;->-$$Nest$fgetmain(Lcom/veil/rear/RearLayer;)Landroid/os/Handler;

    move-result-object p2

    new-instance p4, Lcom/veil/rear/RearLayer$2$$ExternalSyntheticLambda0;

    invoke-direct {p4, p0, p1}, Lcom/veil/rear/RearLayer$2$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/RearLayer$2;Landroid/os/IBinder;)V

    invoke-virtual {p2, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 72
    return p3
.end method
