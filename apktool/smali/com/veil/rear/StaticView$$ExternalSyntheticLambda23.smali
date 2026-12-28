.class public final synthetic Lcom/veil/rear/StaticView$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/StaticView;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/StaticView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda23;->f$0:Lcom/veil/rear/StaticView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda23;->f$0:Lcom/veil/rear/StaticView;

    invoke-virtual {v0}, Lcom/veil/rear/StaticView;->lambda$startGestureLayer$8$com-veil-rear-StaticView()V

    return-void
.end method
