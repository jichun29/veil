.class public final synthetic Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda21;->f$0:Lcom/veil/rear/Panel;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda21;->f$0:Lcom/veil/rear/Panel;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Lcom/veil/rear/Panel;->lambdaU107$buildStaticBox$160$com-veil-rear-Panel(Ljava/lang/Boolean;)V

    return-void
.end method
