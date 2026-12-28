.class public final synthetic Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda116;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Lcom/veil/rear/ShellDisplay;

.field public final synthetic f$2:Lcom/veil/rear/PageRow;

.field public final synthetic f$3:F

.field public final synthetic f$4:F


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Lcom/veil/rear/ShellDisplay;Lcom/veil/rear/PageRow;FF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda116;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda116;->f$1:Lcom/veil/rear/ShellDisplay;

    iput-object p3, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda116;->f$2:Lcom/veil/rear/PageRow;

    iput p4, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda116;->f$3:F

    iput p5, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda116;->f$4:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda116;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda116;->f$1:Lcom/veil/rear/ShellDisplay;

    iget-object v2, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda116;->f$2:Lcom/veil/rear/PageRow;

    iget v3, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda116;->f$3:F

    iget v4, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda116;->f$4:F

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/veil/rear/Panel;->lambdaU107$rowSeen$108$com-veil-rear-Panel(Lcom/veil/rear/ShellDisplay;Lcom/veil/rear/PageRow;FF)V

    return-void
.end method
