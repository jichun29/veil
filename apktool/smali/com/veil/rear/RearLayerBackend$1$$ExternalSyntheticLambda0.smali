.class public final synthetic Lcom/veil/rear/RearLayerBackend$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/RearLayerBackend;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/RearLayerBackend;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend$1$$ExternalSyntheticLambda0;->f$0:Lcom/veil/rear/RearLayerBackend;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$1$$ExternalSyntheticLambda0;->f$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v0}, Lcom/veil/rear/RearLayerBackend$1;->lambda$near$0(Lcom/veil/rear/RearLayerBackend;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
