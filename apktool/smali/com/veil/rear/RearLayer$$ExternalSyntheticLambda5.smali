.class public final synthetic Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/RearLayer;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/RearLayer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda5;->f$0:Lcom/veil/rear/RearLayer;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/RearLayer$$ExternalSyntheticLambda5;->f$0:Lcom/veil/rear/RearLayer;

    invoke-virtual {v0}, Lcom/veil/rear/RearLayer;->lambda$connected$2$com-veil-rear-RearLayer()V

    return-void
.end method
