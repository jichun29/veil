.class public final synthetic Lcom/veil/rear/VeilGuard$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Class;

.field public final synthetic f$1:Ljava/lang/Object;

.field public final synthetic f$2:Landroid/os/Binder;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Binder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/VeilGuard$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Class;

    iput-object p2, p0, Lcom/veil/rear/VeilGuard$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    iput-object p3, p0, Lcom/veil/rear/VeilGuard$$ExternalSyntheticLambda1;->f$2:Landroid/os/Binder;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/veil/rear/VeilGuard$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Class;

    iget-object v1, p0, Lcom/veil/rear/VeilGuard$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    iget-object v2, p0, Lcom/veil/rear/VeilGuard$$ExternalSyntheticLambda1;->f$2:Landroid/os/Binder;

    invoke-static {v0, v1, v2}, Lcom/veil/rear/VeilGuard;->lambda$hold$1(Ljava/lang/Class;Ljava/lang/Object;Landroid/os/Binder;)V

    return-void
.end method
