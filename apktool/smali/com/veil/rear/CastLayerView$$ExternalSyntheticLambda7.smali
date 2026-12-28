.class public final synthetic Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:[F

.field public final synthetic f$1:[F


# direct methods
.method public synthetic constructor <init>([F[F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda7;->f$0:[F

    iput-object p2, p0, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda7;->f$1:[F

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda7;->f$0:[F

    iget-object v1, p0, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda7;->f$1:[F

    check-cast p1, Landroid/os/Parcel;

    invoke-static {v0, v1, p1}, Lcom/veil/rear/CastLayerView;->lambda$geometry$2([F[FLandroid/os/Parcel;)V

    return-void
.end method
