.class public final synthetic Lcom/veil/rear/StaticView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/StaticView;

.field public final synthetic f$1:Landroid/view/MotionEvent;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/StaticView;Landroid/view/MotionEvent;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda1;->f$0:Lcom/veil/rear/StaticView;

    iput-object p2, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda1;->f$1:Landroid/view/MotionEvent;

    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda1;->f$0:Lcom/veil/rear/StaticView;

    iget-object v1, p0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda1;->f$1:Landroid/view/MotionEvent;

    invoke-virtual {v0, v1}, Lcom/veil/rear/StaticView;->lambda$dispatchTouchEvent$11$com-veil-rear-StaticView(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method
