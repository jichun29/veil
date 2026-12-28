.class public final synthetic Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/CastGl$Listener;

.field public final synthetic f$1:Lcom/veil/rear/RearLayer;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/CastGl$Listener;Lcom/veil/rear/RearLayer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda4;->f$0:Lcom/veil/rear/CastGl$Listener;

    iput-object p2, p0, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda4;->f$1:Lcom/veil/rear/RearLayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda4;->f$0:Lcom/veil/rear/CastGl$Listener;

    iget-object v1, p0, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda4;->f$1:Lcom/veil/rear/RearLayer;

    invoke-static {v0, v1}, Lcom/veil/rear/CastLayerView;->lambda$new$1(Lcom/veil/rear/CastGl$Listener;Lcom/veil/rear/RearLayer;)V

    return-void
.end method
