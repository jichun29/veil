.class Lcom/veil/rear/GestureEdgeLayer$1;
.super Landroid/os/Binder;
.source "GestureEdgeLayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/GestureEdgeLayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/GestureEdgeLayer;


# direct methods
.method constructor <init>(Lcom/veil/rear/GestureEdgeLayer;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/veil/rear/GestureEdgeLayer$1;->this$0:Lcom/veil/rear/GestureEdgeLayer;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/veil/rear/GestureEdgeLayer$1;->this$0:Lcom/veil/rear/GestureEdgeLayer;

    invoke-static {v0, p1, p2}, Lcom/veil/rear/GestureEdgeLayer;->-$$Nest$mhandleConnection(Lcom/veil/rear/GestureEdgeLayer;ILandroid/os/Parcel;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 76
    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1
.end method
