.class public final synthetic Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Lcom/veil/rear/CarModel$Shot;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Lcom/veil/rear/CarModel$Shot;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda38;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda38;->f$1:Lcom/veil/rear/CarModel$Shot;

    iput-object p3, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda38;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda38;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda38;->f$1:Lcom/veil/rear/CarModel$Shot;

    iget-object v2, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda38;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/Panel;->lambdaU107$keepModelShot$2$com-veil-rear-Panel(Lcom/veil/rear/CarModel$Shot;Ljava/lang/String;)V

    return-void
.end method
