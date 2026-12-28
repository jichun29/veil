.class public final synthetic Lcom/veil/rear/CarModel$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/CarModel;

.field public final synthetic f$1:Lcom/veil/rear/CarModel$Look;

.field public final synthetic f$2:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/CarModel;Lcom/veil/rear/CarModel$Look;Ljava/util/function/Consumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda0;->f$0:Lcom/veil/rear/CarModel;

    iput-object p2, p0, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda0;->f$1:Lcom/veil/rear/CarModel$Look;

    iput-object p3, p0, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda0;->f$2:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda0;->f$0:Lcom/veil/rear/CarModel;

    iget-object v1, p0, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda0;->f$1:Lcom/veil/rear/CarModel$Look;

    iget-object v2, p0, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda0;->f$2:Ljava/util/function/Consumer;

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/CarModel;->lambda$shoot$1$com-veil-rear-CarModel(Lcom/veil/rear/CarModel$Look;Ljava/util/function/Consumer;)V

    return-void
.end method
