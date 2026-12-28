.class public final synthetic Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/RearLayerBackend$Gl;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:[Ljava/lang/Throwable;

.field public final synthetic f$4:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/RearLayerBackend$Gl;II[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;->f$0:Lcom/veil/rear/RearLayerBackend$Gl;

    iput p2, p0, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;->f$1:I

    iput p3, p0, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;->f$2:I

    iput-object p4, p0, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;->f$3:[Ljava/lang/Throwable;

    iput-object p5, p0, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;->f$4:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;->f$0:Lcom/veil/rear/RearLayerBackend$Gl;

    iget v1, p0, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;->f$1:I

    iget v2, p0, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;->f$2:I

    iget-object v3, p0, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;->f$3:[Ljava/lang/Throwable;

    iget-object v4, p0, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;->f$4:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/veil/rear/RearLayerBackend$Gl;->lambda$new$0$com-veil-rear-RearLayerBackend$Gl(II[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method
