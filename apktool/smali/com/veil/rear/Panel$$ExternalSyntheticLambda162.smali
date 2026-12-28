.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda162;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Lcom/veil/rear/ShellDisplay;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Lcom/veil/rear/ShellDisplay;Ljava/lang/String;IZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda162;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda162;->f$1:Lcom/veil/rear/ShellDisplay;

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda162;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda162;->f$3:I

    iput-boolean p5, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda162;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda162;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda162;->f$1:Lcom/veil/rear/ShellDisplay;

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda162;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda162;->f$3:I

    iget-boolean v4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda162;->f$4:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/veil/rear/Panel;->lambda$showCarPage$177$com-veil-rear-Panel(Lcom/veil/rear/ShellDisplay;Ljava/lang/String;IZ)V

    return-void
.end method
