.class Lcom/veil/rear/RearLayer$1;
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

    .line 43
    iput-object p1, p0, Lcom/veil/rear/RearLayer$1;->this$0:Lcom/veil/rear/RearLayer;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onTransact$0$com-veil-rear-RearLayer$1(Z)V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/veil/rear/RearLayer$1;->this$0:Lcom/veil/rear/RearLayer;

    invoke-static {v0, p1}, Lcom/veil/rear/RearLayer;->-$$Nest$mnear(Lcom/veil/rear/RearLayer;Z)V

    return-void
.end method

.method synthetic lambda$onTransact$1$com-veil-rear-RearLayer$1()V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/veil/rear/RearLayer$1;->this$0:Lcom/veil/rear/RearLayer;

    invoke-static {v0}, Lcom/veil/rear/RearLayer;->-$$Nest$fgetswiped(Lcom/veil/rear/RearLayer;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onTransact$2$com-veil-rear-RearLayer$1(Z)V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/veil/rear/RearLayer$1;->this$0:Lcom/veil/rear/RearLayer;

    invoke-static {v0}, Lcom/veil/rear/RearLayer;->-$$Nest$fgetscrolled(Lcom/veil/rear/RearLayer;)Ljava/util/function/Consumer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p1, v2, :cond_0

    if-eq p1, v1, :cond_0

    if-eq p1, v0, :cond_0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 46
    :cond_0
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p3

    const/16 p4, 0x7d0

    const/4 v3, 0x0

    if-eq p3, p4, :cond_1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p3

    if-eqz p3, :cond_1

    return v3

    .line 47
    :cond_1
    if-ne p1, v0, :cond_3

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_2

    move v3, v2

    :cond_2
    iget-object p1, p0, Lcom/veil/rear/RearLayer$1;->this$0:Lcom/veil/rear/RearLayer;

    invoke-static {p1}, Lcom/veil/rear/RearLayer;->-$$Nest$fgetmain(Lcom/veil/rear/RearLayer;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/veil/rear/RearLayer$1$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, v3}, Lcom/veil/rear/RearLayer$1$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/RearLayer$1;Z)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v2

    .line 48
    :cond_3
    if-ne p1, v1, :cond_4

    iget-object p1, p0, Lcom/veil/rear/RearLayer$1;->this$0:Lcom/veil/rear/RearLayer;

    invoke-static {p1}, Lcom/veil/rear/RearLayer;->-$$Nest$fgetmain(Lcom/veil/rear/RearLayer;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/veil/rear/RearLayer$1$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/veil/rear/RearLayer$1$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/RearLayer$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v2

    .line 49
    :cond_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_5

    move v3, v2

    .line 50
    :cond_5
    iget-object p1, p0, Lcom/veil/rear/RearLayer$1;->this$0:Lcom/veil/rear/RearLayer;

    invoke-static {p1}, Lcom/veil/rear/RearLayer;->-$$Nest$fgetmain(Lcom/veil/rear/RearLayer;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/veil/rear/RearLayer$1$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, v3}, Lcom/veil/rear/RearLayer$1$$ExternalSyntheticLambda2;-><init>(Lcom/veil/rear/RearLayer$1;Z)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 51
    return v2
.end method
