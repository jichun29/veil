.class public final synthetic Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/StaticView;

.field public final synthetic f$1:Lcom/veil/rear/StaticView$Ctl;

.field public final synthetic f$2:J

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/StaticView;Lcom/veil/rear/StaticView$Ctl;JLjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;->f$0:Lcom/veil/rear/StaticView;

    iput-object p2, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;->f$1:Lcom/veil/rear/StaticView$Ctl;

    iput-wide p3, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;->f$2:J

    iput-object p5, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;->f$0:Lcom/veil/rear/StaticView;

    iget-object v1, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;->f$1:Lcom/veil/rear/StaticView$Ctl;

    iget-wide v2, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;->f$2:J

    iget-object v4, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/veil/rear/StaticView;->lambda$press$13$com-veil-rear-StaticView(Lcom/veil/rear/StaticView$Ctl;JLjava/lang/String;)V

    return-void
.end method
