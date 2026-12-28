.class public final synthetic Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/RearLayerBackend;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/RearLayerBackend;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda8;->f$0:Lcom/veil/rear/RearLayerBackend;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$$ExternalSyntheticLambda8;->f$0:Lcom/veil/rear/RearLayerBackend;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {v0, p1}, Lcom/veil/rear/RearLayerBackend;->$r8$lambda$ObZMJhkBkzmrL24mIyHG4yrSZaM(Lcom/veil/rear/RearLayerBackend;Z)V

    return-void
.end method
