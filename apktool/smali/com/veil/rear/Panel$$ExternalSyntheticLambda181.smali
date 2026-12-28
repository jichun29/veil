.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda181;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/content/ComponentName;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Ljava/lang/String;Landroid/content/ComponentName;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda181;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda181;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda181;->f$2:Landroid/content/ComponentName;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda181;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda181;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda181;->f$2:Landroid/content/ComponentName;

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/Panel;->lambda$openTwin$201$com-veil-rear-Panel(Ljava/lang/String;Landroid/content/ComponentName;)V

    return-void
.end method
