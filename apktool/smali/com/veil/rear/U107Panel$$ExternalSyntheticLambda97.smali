.class public final synthetic Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda97;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lcom/veil/rear/ShellDisplay;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;JLcom/veil/rear/ShellDisplay;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda97;->f$0:Lcom/veil/rear/Panel;

    iput-wide p2, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda97;->f$1:J

    iput-object p4, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda97;->f$2:Lcom/veil/rear/ShellDisplay;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda97;->f$0:Lcom/veil/rear/Panel;

    iget-wide v1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda97;->f$1:J

    iget-object v3, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda97;->f$2:Lcom/veil/rear/ShellDisplay;

    invoke-virtual {v0, v1, v2, v3}, Lcom/veil/rear/Panel;->lambdaU107$watchPrompts$114$com-veil-rear-Panel(JLcom/veil/rear/ShellDisplay;)V

    return-void
.end method
