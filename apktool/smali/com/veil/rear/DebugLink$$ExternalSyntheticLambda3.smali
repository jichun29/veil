.class public final synthetic Lcom/veil/rear/DebugLink$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/DebugLink;

.field public final synthetic f$1:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/DebugLink;Ljava/util/concurrent/CompletableFuture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/DebugLink$$ExternalSyntheticLambda3;->f$0:Lcom/veil/rear/DebugLink;

    iput-object p2, p0, Lcom/veil/rear/DebugLink$$ExternalSyntheticLambda3;->f$1:Ljava/util/concurrent/CompletableFuture;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/veil/rear/DebugLink$$ExternalSyntheticLambda3;->f$0:Lcom/veil/rear/DebugLink;

    iget-object v1, p0, Lcom/veil/rear/DebugLink$$ExternalSyntheticLambda3;->f$1:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v1}, Lcom/veil/rear/DebugLink;->lambda$trusted$5$com-veil-rear-DebugLink(Ljava/util/concurrent/CompletableFuture;)V

    return-void
.end method
