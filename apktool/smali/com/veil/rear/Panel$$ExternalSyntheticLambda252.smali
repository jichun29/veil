.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda252;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Lcom/veil/rear/ShellDisplay;

.field public final synthetic f$2:Lcom/veil/rear/PageRow;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Lcom/veil/rear/ShellDisplay;Lcom/veil/rear/PageRow;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda252;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda252;->f$1:Lcom/veil/rear/ShellDisplay;

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda252;->f$2:Lcom/veil/rear/PageRow;

    iput-object p4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda252;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda252;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda252;->f$1:Lcom/veil/rear/ShellDisplay;

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda252;->f$2:Lcom/veil/rear/PageRow;

    iget-object v3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda252;->f$3:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/veil/rear/Panel;->lambda$watchPrompts$136$com-veil-rear-Panel(Lcom/veil/rear/ShellDisplay;Lcom/veil/rear/PageRow;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
