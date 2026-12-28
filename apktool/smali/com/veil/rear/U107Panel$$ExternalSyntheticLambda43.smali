.class public final synthetic Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda43;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:[F

.field public final synthetic f$1:[F

.field public final synthetic f$2:Ljava/lang/Runnable;

.field public final synthetic f$3:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>([F[FLjava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda43;->f$0:[F

    iput-object p2, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda43;->f$1:[F

    iput-object p3, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda43;->f$2:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda43;->f$3:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda43;->f$0:[F

    iget-object v1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda43;->f$1:[F

    iget-object v2, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda43;->f$2:Ljava/lang/Runnable;

    iget-object v3, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda43;->f$3:Ljava/lang/Runnable;

    move-object v4, p1

    move-object v5, p2

    invoke-static/range {v0 .. v5}, Lcom/veil/rear/Panel;->lambdaU107$showModel$175([F[FLjava/lang/Runnable;Ljava/lang/Runnable;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
