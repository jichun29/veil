.class final Lcom/veil/rear/DoubleTap;
.super Ljava/lang/Object;
.source "DoubleTap.java"


# static fields
.field private static final BETWEEN_MS:J = 0x12cL

.field private static final TAP_MS:J = 0xfaL


# instance fields
.field private downAt:J

.field private lastUp:J

.field private lastX:F

.field private lastY:F

.field private final near:F

.field private second:Z

.field private final slop:F

.field private tap:Z

.field private x:F

.field private y:F


# direct methods
.method constructor <init>(F)V
    .locals 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const-wide/16 v0, -0x2710

    iput-wide v0, p0, Lcom/veil/rear/DoubleTap;->lastUp:J

    .line 11
    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/veil/rear/DoubleTap;->slop:F

    const/high16 v0, 0x42200000    # 40.0f

    mul-float/2addr p1, v0

    iput p1, p0, Lcom/veil/rear/DoubleTap;->near:F

    return-void
.end method


# virtual methods
.method cancel()V
    .locals 2

    .line 23
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/DoubleTap;->tap:Z

    const-wide/16 v0, -0x2710

    iput-wide v0, p0, Lcom/veil/rear/DoubleTap;->lastUp:J

    return-void
.end method

.method down(JFFZ)V
    .locals 4

    .line 15
    if-eqz p5, :cond_0

    iget-wide v0, p0, Lcom/veil/rear/DoubleTap;->lastUp:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x12c

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/veil/rear/DoubleTap;->lastX:F

    sub-float v0, p3, v0

    float-to-double v0, v0

    iget v2, p0, Lcom/veil/rear/DoubleTap;->lastY:F

    sub-float v2, p4, v2

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    iget v2, p0, Lcom/veil/rear/DoubleTap;->near:F

    float-to-double v2, v2

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/veil/rear/DoubleTap;->second:Z

    .line 16
    iput-boolean p5, p0, Lcom/veil/rear/DoubleTap;->tap:Z

    .line 17
    iput p3, p0, Lcom/veil/rear/DoubleTap;->x:F

    .line 18
    iput p4, p0, Lcom/veil/rear/DoubleTap;->y:F

    .line 19
    iput-wide p1, p0, Lcom/veil/rear/DoubleTap;->downAt:J

    .line 20
    const-wide/16 p1, -0x2710

    iput-wide p1, p0, Lcom/veil/rear/DoubleTap;->lastUp:J

    .line 21
    return-void
.end method

.method event(Landroid/view/MotionEvent;Ljava/util/function/BooleanSupplier;)Z
    .locals 8

    .line 38
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    .line 42
    invoke-virtual {p0}, Lcom/veil/rear/DoubleTap;->cancel()V

    return v1

    .line 40
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0, p2, p1}, Lcom/veil/rear/DoubleTap;->move(FF)V

    return v1

    .line 41
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0, v0, v1, p2, p1}, Lcom/veil/rear/DoubleTap;->up(JFF)Z

    move-result p1

    return p1

    .line 39
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    invoke-interface {p2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v7

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/veil/rear/DoubleTap;->down(JFFZ)V

    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method move(FF)V
    .locals 2

    .line 22
    iget v0, p0, Lcom/veil/rear/DoubleTap;->x:F

    sub-float/2addr p1, v0

    float-to-double v0, p1

    iget p1, p0, Lcom/veil/rear/DoubleTap;->y:F

    sub-float/2addr p2, p1

    float-to-double p1, p2

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p1

    iget v0, p0, Lcom/veil/rear/DoubleTap;->slop:F

    float-to-double v0, v0

    cmpl-double p1, p1, v0

    if-lez p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/veil/rear/DoubleTap;->tap:Z

    :cond_0
    return-void
.end method

.method up(JFF)Z
    .locals 7

    .line 26
    invoke-virtual {p0, p3, p4}, Lcom/veil/rear/DoubleTap;->move(FF)V

    .line 27
    iget-boolean v0, p0, Lcom/veil/rear/DoubleTap;->tap:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-wide v3, p0, Lcom/veil/rear/DoubleTap;->downAt:J

    sub-long v3, p1, v3

    const-wide/16 v5, 0xfa

    cmp-long v0, v3, v5

    if-gtz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 28
    :goto_0
    iput-boolean v2, p0, Lcom/veil/rear/DoubleTap;->tap:Z

    .line 29
    if-nez v0, :cond_1

    return v2

    .line 30
    :cond_1
    iget-boolean v0, p0, Lcom/veil/rear/DoubleTap;->second:Z

    if-eqz v0, :cond_2

    return v1

    .line 31
    :cond_2
    iput-wide p1, p0, Lcom/veil/rear/DoubleTap;->lastUp:J

    .line 32
    iput p3, p0, Lcom/veil/rear/DoubleTap;->lastX:F

    .line 33
    iput p4, p0, Lcom/veil/rear/DoubleTap;->lastY:F

    .line 34
    return v2
.end method
