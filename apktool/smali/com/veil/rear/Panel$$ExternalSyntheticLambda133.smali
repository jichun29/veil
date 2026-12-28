.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda133;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:F

.field public final synthetic f$2:[F

.field public final synthetic f$3:F


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;F[FF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda133;->f$0:Lcom/veil/rear/Panel;

    iput p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda133;->f$1:F

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda133;->f$2:[F

    iput p4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda133;->f$3:F

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda133;->f$0:Lcom/veil/rear/Panel;

    iget v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda133;->f$1:F

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda133;->f$2:[F

    iget v3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda133;->f$3:F

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/veil/rear/Panel;->lambda$rowSeen$132$com-veil-rear-Panel(F[FFLandroid/animation/ValueAnimator;)V

    return-void
.end method
