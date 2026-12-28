.class public final synthetic Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/CastGpuView;

.field public final synthetic f$1:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/CastGpuView;Ljava/util/function/Consumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda3;->f$0:Lcom/veil/rear/CastGpuView;

    iput-object p2, p0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda3;->f$1:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda3;->f$0:Lcom/veil/rear/CastGpuView;

    iget-object v1, p0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda3;->f$1:Ljava/util/function/Consumer;

    invoke-virtual {v0, v1}, Lcom/veil/rear/CastGpuView;->lambda$watchScroll$2$com-veil-rear-CastGpuView(Ljava/util/function/Consumer;)V

    return-void
.end method
