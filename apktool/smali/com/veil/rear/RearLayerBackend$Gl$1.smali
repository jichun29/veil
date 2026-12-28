.class Lcom/veil/rear/RearLayerBackend$Gl$1;
.super Ljava/lang/Object;
.source "RearLayerBackend.java"

# interfaces
.implements Lcom/veil/rear/CastGl$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/RearLayerBackend$Gl;-><init>(Landroid/view/SurfaceControl;IIII[Landroid/view/Surface;Ljava/util/concurrent/CountDownLatch;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$made:[Landroid/view/Surface;

.field final synthetic val$ready:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor <init>([Landroid/view/Surface;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 482
    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend$Gl$1;->val$made:[Landroid/view/Surface;

    iput-object p2, p0, Lcom/veil/rear/RearLayerBackend$Gl$1;->val$ready:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public gone(Landroid/view/Surface;)V
    .locals 0

    .line 484
    return-void
.end method

.method public ready(Landroid/view/Surface;)V
    .locals 2

    .line 483
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl$1;->val$made:[Landroid/view/Surface;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend$Gl$1;->val$ready:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
