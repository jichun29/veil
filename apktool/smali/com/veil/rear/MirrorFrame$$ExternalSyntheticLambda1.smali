.class public final synthetic Lcom/veil/rear/MirrorFrame$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/MirrorFrame;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/MirrorFrame;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/MirrorFrame$$ExternalSyntheticLambda1;->f$0:Lcom/veil/rear/MirrorFrame;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/MirrorFrame$$ExternalSyntheticLambda1;->f$0:Lcom/veil/rear/MirrorFrame;

    invoke-virtual {v0}, Lcom/veil/rear/MirrorFrame;->lambda$show$0$com-veil-rear-MirrorFrame()V

    return-void
.end method
