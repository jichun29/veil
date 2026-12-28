.class Lcom/veil/rear/Panel$5;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/Panel;->buildSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field lastX:F

.field lastY:F

.field final synthetic this$0:Lcom/veil/rear/Panel;


# direct methods
.method constructor <init>(Lcom/veil/rear/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1675
    iput-object p1, p0, Lcom/veil/rear/Panel$5;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    .line 1678
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 1679
    iget-object v0, p0, Lcom/veil/rear/Panel$5;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetpicking(Lcom/veil/rear/Panel;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/Panel$5;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0, p1, p2}, Lcom/veil/rear/Panel;->-$$Nest$mpickTouch(Lcom/veil/rear/Panel;Landroid/view/View;Landroid/view/MotionEvent;)V

    return v1

    .line 1680
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 1681
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x44620000    # 904.0f

    div-float/2addr v0, p1

    .line 1682
    iget-object p1, p0, Lcom/veil/rear/Panel$5;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/Panel;->-$$Nest$fgetwidgetMode(Lcom/veil/rear/Panel;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1683
    iget-object p1, p0, Lcom/veil/rear/Panel$5;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/Panel;->-$$Nest$fgetwidgetX(Lcom/veil/rear/Panel;)F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/veil/rear/Panel$5;->lastX:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    invoke-static {p1, v2}, Lcom/veil/rear/Panel;->-$$Nest$fputwidgetX(Lcom/veil/rear/Panel;F)V

    .line 1684
    iget-object p1, p0, Lcom/veil/rear/Panel$5;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/Panel;->-$$Nest$fgetwidgetY(Lcom/veil/rear/Panel;)F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/veil/rear/Panel$5;->lastY:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    invoke-static {p1, v2}, Lcom/veil/rear/Panel;->-$$Nest$fputwidgetY(Lcom/veil/rear/Panel;F)V

    .line 1685
    iget-object p1, p0, Lcom/veil/rear/Panel$5;->this$0:Lcom/veil/rear/Panel;

    invoke-static {p1, v1}, Lcom/veil/rear/Panel;->-$$Nest$mapplyWidgetPlacement(Lcom/veil/rear/Panel;Z)V

    .line 1686
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/Panel$5;->lastX:F

    .line 1687
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/Panel$5;->lastY:F

    .line 1688
    return v1

    .line 1690
    :cond_1
    iget-object p1, p0, Lcom/veil/rear/Panel$5;->this$0:Lcom/veil/rear/Panel;

    iget v2, p1, Lcom/veil/rear/Panel;->left:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/veil/rear/Panel$5;->lastX:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    iput v2, p1, Lcom/veil/rear/Panel;->left:F

    .line 1691
    iget-object p1, p0, Lcom/veil/rear/Panel$5;->this$0:Lcom/veil/rear/Panel;

    iget v2, p1, Lcom/veil/rear/Panel;->top:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/veil/rear/Panel$5;->lastY:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    iput v2, p1, Lcom/veil/rear/Panel;->top:F

    .line 1692
    iget-object p1, p0, Lcom/veil/rear/Panel$5;->this$0:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->apply()V

    .line 1694
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/Panel$5;->lastX:F

    .line 1695
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/Panel$5;->lastY:F

    .line 1696
    return v1
.end method
