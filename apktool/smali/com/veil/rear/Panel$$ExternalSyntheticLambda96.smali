.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda96;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/veil/rear/Shizuku$Listener;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda96;->f$0:Lcom/veil/rear/Panel;

    return-void
.end method


# virtual methods
.method public final onShizukuChanged()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda96;->f$0:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->lambda$onCreate$15$com-veil-rear-Panel()V

    return-void
.end method
