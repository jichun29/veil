.class public final synthetic Lcom/veil/rear/CarModel$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:[F


# direct methods
.method public synthetic constructor <init>([F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda2;->f$0:[F

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda2;->f$0:[F

    check-cast p1, Lcom/veil/rear/GlbModel$Part;

    check-cast p2, Lcom/veil/rear/GlbModel$Part;

    invoke-static {v0, p1, p2}, Lcom/veil/rear/CarModel;->lambda$picture$4([FLcom/veil/rear/GlbModel$Part;Lcom/veil/rear/GlbModel$Part;)I

    move-result p1

    return p1
.end method
