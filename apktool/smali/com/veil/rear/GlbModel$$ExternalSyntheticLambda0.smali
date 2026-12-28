.class public final synthetic Lcom/veil/rear/GlbModel$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lcom/veil/rear/GlbModel$Placed;

    check-cast p2, Lcom/veil/rear/GlbModel$Placed;

    invoke-static {p1, p2}, Lcom/veil/rear/GlbModel;->lambda$fill$0(Lcom/veil/rear/GlbModel$Placed;Lcom/veil/rear/GlbModel$Placed;)I

    move-result p1

    return p1
.end method
