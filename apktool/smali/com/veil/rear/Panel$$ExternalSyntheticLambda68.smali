.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda68;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/veil/rear/ShellDisplay;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;ILcom/veil/rear/ShellDisplay;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda68;->f$0:Lcom/veil/rear/Panel;

    iput p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda68;->f$1:I

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda68;->f$2:Lcom/veil/rear/ShellDisplay;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda68;->f$0:Lcom/veil/rear/Panel;

    iget v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda68;->f$1:I

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda68;->f$2:Lcom/veil/rear/ShellDisplay;

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/Panel;->lambda$openSurface$169$com-veil-rear-Panel(ILcom/veil/rear/ShellDisplay;)V

    return-void
.end method
