.class final Lcom/veil/rear/StaticView$Ctl;
.super Landroid/view/View;
.source "StaticView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/StaticView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Ctl"
.end annotation


# instance fields
.field available:Z

.field busy:Z

.field private downX:F

.field private downY:F

.field private final holdRunnable:Ljava/lang/Runnable;

.field icon:Landroid/graphics/Bitmap;

.field key:Ljava/lang/String;

.field label:Ljava/lang/String;

.field opening:Z

.field private final paint:Landroid/graphics/Paint;

.field pending:Z

.field pendingSince:J

.field plain:Z

.field final synthetic this$0:Lcom/veil/rear/StaticView;

.field private touched:Z

.field waiting:Z


# direct methods
.method public static synthetic $r8$lambda$yRwWLl4tKS2I3kdSNKYVS2Yf5S0(Lcom/veil/rear/StaticView$Ctl;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/StaticView$Ctl;->onHold()V

    return-void
.end method

.method constructor <init>(Lcom/veil/rear/StaticView;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1007
    iput-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 996
    const-string p1, ""

    iput-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->label:Ljava/lang/String;

    iput-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->key:Ljava/lang/String;

    .line 1004
    new-instance p1, Lcom/veil/rear/StaticView$Ctl$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/veil/rear/StaticView$Ctl$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/StaticView$Ctl;)V

    iput-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    .line 1005
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->paint:Landroid/graphics/Paint;

    .line 1007
    return-void
.end method

.method private onHold()V
    .locals 1

    .line 1084
    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->touched:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/veil/rear/StaticView$Ctl;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1085
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->touched:Z

    .line 1086
    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView$Ctl;->performHapticFeedback(I)Z

    .line 1087
    invoke-direct {p0}, Lcom/veil/rear/StaticView$Ctl;->operate()V

    .line 1088
    return-void

    .line 1084
    :cond_1
    :goto_0
    return-void
.end method

.method private operate()V
    .locals 2

    .line 1092
    invoke-virtual {p0}, Lcom/veil/rear/StaticView$Ctl;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1093
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v0}, Lcom/veil/rear/StaticView;->-$$Nest$fgetpanel(Lcom/veil/rear/StaticView;)Lcom/veil/rear/Panel;

    move-result-object v0

    iget-object v0, v0, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/veil/rear/PinPad;->on(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v0, p0}, Lcom/veil/rear/StaticView;->-$$Nest$mshowControlConfirmation(Lcom/veil/rear/StaticView;Lcom/veil/rear/StaticView$Ctl;)V

    return-void

    .line 1094
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v0}, Lcom/veil/rear/StaticView;->-$$Nest$mcancelControlConfirmation(Lcom/veil/rear/StaticView;)V

    .line 1095
    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v0}, Lcom/veil/rear/StaticView;->-$$Nest$fgetpanel(Lcom/veil/rear/StaticView;)Lcom/veil/rear/Panel;

    move-result-object v0

    iget-object v0, v0, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lcom/veil/rear/PinPad;->needed(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v0, p0}, Lcom/veil/rear/StaticView;->-$$Nest$mpress(Lcom/veil/rear/StaticView;Lcom/veil/rear/StaticView$Ctl;)V

    return-void

    .line 1096
    :cond_2
    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v0}, Lcom/veil/rear/StaticView;->-$$Nest$fgetpanel(Lcom/veil/rear/StaticView;)Lcom/veil/rear/Panel;

    move-result-object v0

    iget-object v0, v0, Lcom/veil/rear/Panel;->pinPad:Lcom/veil/rear/PinPad;

    if-nez v0, :cond_3

    return-void

    .line 1097
    :cond_3
    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v0}, Lcom/veil/rear/StaticView;->-$$Nest$fgetpanel(Lcom/veil/rear/StaticView;)Lcom/veil/rear/Panel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->wakeForWidget()V

    .line 1098
    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v0}, Lcom/veil/rear/StaticView;->-$$Nest$fgetpanel(Lcom/veil/rear/StaticView;)Lcom/veil/rear/Panel;

    move-result-object v0

    iget-object v0, v0, Lcom/veil/rear/Panel;->pinPad:Lcom/veil/rear/PinPad;

    new-instance v1, Lcom/veil/rear/StaticView$Ctl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/veil/rear/StaticView$Ctl$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/StaticView$Ctl;)V

    invoke-virtual {v0, v1}, Lcom/veil/rear/PinPad;->ask(Ljava/lang/Runnable;)V

    .line 1099
    return-void

    .line 1092
    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$operate$0$com-veil-rear-StaticView$Ctl()V
    .locals 1

    .line 1098
    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v0, p0}, Lcom/veil/rear/StaticView;->-$$Nest$mpress(Lcom/veil/rear/StaticView;Lcom/veil/rear/StaticView$Ctl;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 1111
    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView$Ctl;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1112
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 1113
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 1040
    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 1041
    :cond_0
    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/veil/rear/StaticView$Ctl;->opening()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/veil/rear/StaticView$Ctl;->pendingSince:J

    sub-long/2addr v2, v4

    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v0}, Lcom/veil/rear/StaticView;->-$$Nest$fgetpanel(Lcom/veil/rear/StaticView;)Lcom/veil/rear/Panel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->widgetWaitMs()I

    move-result v0

    int-to-long v4, v0

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    iput-boolean v1, p0, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    .line 1042
    :cond_1
    invoke-virtual {p0}, Lcom/veil/rear/StaticView$Ctl;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/veil/rear/StaticView$Ctl;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v3}, Lcom/veil/rear/StaticView;->-$$Nest$fgetrem(Lcom/veil/rear/StaticView;)F

    move-result v3

    const v4, 0x4020f5c3    # 2.515f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v3}, Lcom/veil/rear/StaticView;->-$$Nest$miconHalf(Lcom/veil/rear/StaticView;)F

    move-result v3

    .line 1043
    iget-boolean v4, p0, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    if-nez v4, :cond_2

    iget-boolean v4, p0, Lcom/veil/rear/StaticView$Ctl;->busy:Z

    if-eqz v4, :cond_3

    :cond_2
    const/4 v1, 0x1

    .line 1044
    :cond_3
    invoke-virtual {p0}, Lcom/veil/rear/StaticView$Ctl;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/veil/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v4

    .line 1045
    iget-object v5, p0, Lcom/veil/rear/StaticView$Ctl;->paint:Landroid/graphics/Paint;

    iget-object v6, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v6}, Lcom/veil/rear/StaticView;->-$$Nest$fgetarmedControl(Lcom/veil/rear/StaticView;)Lcom/veil/rear/StaticView$Ctl;

    move-result-object v6

    if-ne v6, p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v4, -0x1

    :goto_0
    invoke-virtual {p0, v4}, Lcom/veil/rear/StaticView$Ctl;->tint(I)Landroid/graphics/ColorFilter;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1046
    iget-object v4, p0, Lcom/veil/rear/StaticView$Ctl;->paint:Landroid/graphics/Paint;

    if-eqz v1, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    long-to-double v5, v5

    const-wide/high16 v7, 0x4074000000000000L    # 320.0

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    const-wide v7, 0x405fc00000000000L    # 127.0

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4060000000000000L    # 128.0

    add-double/2addr v5, v7

    double-to-int v5, v5

    goto :goto_1

    :cond_5
    const/16 v5, 0xff

    :goto_1
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1047
    iget-object v4, p0, Lcom/veil/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/RectF;

    sub-float v6, v0, v3

    sub-float v7, v2, v3

    add-float/2addr v0, v3

    add-float/2addr v2, v3

    invoke-direct {v5, v6, v7, v0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v4, v2, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1048
    if-eqz v1, :cond_6

    const-wide/16 v0, 0x28

    invoke-virtual {p0, v0, v1}, Lcom/veil/rear/StaticView$Ctl;->postInvalidateDelayed(J)V

    .line 1049
    :cond_6
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 1052
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    .line 1079
    return v2

    .line 1076
    :pswitch_0
    iput-boolean v1, p0, Lcom/veil/rear/StaticView$Ctl;->touched:Z

    .line 1077
    iget-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView$Ctl;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1078
    return v2

    .line 1062
    :pswitch_1
    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->touched:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v3, p0, Lcom/veil/rear/StaticView$Ctl;->downX:F

    sub-float/2addr v0, v3

    float-to-double v3, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lcom/veil/rear/StaticView$Ctl;->downY:F

    sub-float/2addr p1, v0

    float-to-double v5, p1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    .line 1063
    invoke-virtual {p0}, Lcom/veil/rear/StaticView$Ctl;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3e3851ec    # 0.18f

    mul-float/2addr p1, v0

    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    float-to-double v5, p1

    cmpl-double p1, v3, v5

    if-lez p1, :cond_0

    .line 1064
    iput-boolean v1, p0, Lcom/veil/rear/StaticView$Ctl;->touched:Z

    .line 1065
    iget-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView$Ctl;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1067
    :cond_0
    return v2

    .line 1069
    :pswitch_2
    iget-boolean p1, p0, Lcom/veil/rear/StaticView$Ctl;->touched:Z

    .line 1070
    iput-boolean v1, p0, Lcom/veil/rear/StaticView$Ctl;->touched:Z

    .line 1071
    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView$Ctl;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1073
    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {p1}, Lcom/veil/rear/StaticView;->-$$Nest$fgetpanel(Lcom/veil/rear/StaticView;)Lcom/veil/rear/Panel;

    move-result-object p1

    iget-object p1, p1, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1}, Lcom/veil/rear/PinPad;->on(Landroid/content/SharedPreferences;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/veil/rear/StaticView$Ctl;->operate()V

    .line 1074
    :cond_1
    return v2

    .line 1054
    :pswitch_3
    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_2

    move v1, v2

    :cond_2
    iput-boolean v1, p0, Lcom/veil/rear/StaticView$Ctl;->touched:Z

    .line 1055
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/veil/rear/StaticView$Ctl;->downX:F

    .line 1056
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/StaticView$Ctl;->downY:F

    .line 1057
    iget-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView$Ctl;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1058
    iget-boolean p1, p0, Lcom/veil/rear/StaticView$Ctl;->touched:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->holdRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0x28a

    invoke-virtual {p0, p1, v0, v1}, Lcom/veil/rear/StaticView$Ctl;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1059
    :cond_3
    iget-boolean p1, p0, Lcom/veil/rear/StaticView$Ctl;->available:Z

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->waiting:Z

    if-eqz v0, :cond_4

    const-string v0, "\u6b63\u5728\u8bfb\u53d6\u5c0f\u7ec4\u4ef6\uff0c\u7a0d\u7b49\u4e00\u4e0b"

    goto :goto_0

    :cond_4
    const-string v0, "\u5c0f\u7ec4\u4ef6\u6309\u94ae\u73b0\u5728\u4e0d\u53ef\u7528"

    :goto_0
    invoke-virtual {p1, v0}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 1060
    :cond_5
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method opening()Z
    .locals 4

    .line 1032
    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->opening:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/veil/rear/StaticView$Ctl;->pendingSince:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x11170

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method pending(Z)V
    .locals 2

    .line 1034
    iput-boolean p1, p0, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    .line 1035
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/veil/rear/StaticView$Ctl;->pendingSince:J

    .line 1036
    invoke-virtual {p0}, Lcom/veil/rear/StaticView$Ctl;->invalidate()V

    .line 1037
    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 1102
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    .line 1103
    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    if-nez v0, :cond_0

    .line 1104
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView$Ctl;->performHapticFeedback(I)Z

    .line 1105
    invoke-direct {p0}, Lcom/veil/rear/StaticView$Ctl;->operate()V

    .line 1107
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method set(Lcom/veil/rear/CarWidgetButtons$Button;)V
    .locals 7

    .line 1010
    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->key:Ljava/lang/String;

    iget-object v3, p1, Lcom/veil/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    iget-object v3, p1, Lcom/veil/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v3}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    .line 1011
    :goto_1
    iget-object v3, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v3}, Lcom/veil/rear/StaticView;->-$$Nest$fgetarmedControl(Lcom/veil/rear/StaticView;)Lcom/veil/rear/StaticView$Ctl;

    move-result-object v3

    if-ne v3, p0, :cond_3

    if-nez v0, :cond_2

    iget-boolean v3, p1, Lcom/veil/rear/CarWidgetButtons$Button;->enabled:Z

    if-nez v3, :cond_3

    :cond_2
    iget-object v3, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v3}, Lcom/veil/rear/StaticView;->-$$Nest$mcancelControlConfirmation(Lcom/veil/rear/StaticView;)V

    .line 1012
    :cond_3
    if-eqz v0, :cond_4

    iget-boolean v3, p0, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v3}, Lcom/veil/rear/StaticView;->-$$Nest$fgetpanel(Lcom/veil/rear/StaticView;)Lcom/veil/rear/Panel;

    move-result-object v3

    invoke-virtual {v3}, Lcom/veil/rear/Panel;->widgetAnswered()V

    .line 1013
    :cond_4
    invoke-virtual {p0}, Lcom/veil/rear/StaticView$Ctl;->opening()Z

    move-result v3

    if-nez v3, :cond_6

    if-nez v0, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/veil/rear/StaticView$Ctl;->pendingSince:J

    sub-long/2addr v3, v5

    iget-object v5, p0, Lcom/veil/rear/StaticView$Ctl;->this$0:Lcom/veil/rear/StaticView;

    invoke-static {v5}, Lcom/veil/rear/StaticView;->-$$Nest$fgetpanel(Lcom/veil/rear/StaticView;)Lcom/veil/rear/Panel;

    move-result-object v5

    invoke-virtual {v5}, Lcom/veil/rear/Panel;->widgetWaitMs()I

    move-result v5

    int-to-long v5, v5

    cmp-long v3, v3, v5

    if-lez v3, :cond_6

    :cond_5
    iput-boolean v2, p0, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    .line 1014
    :cond_6
    if-eqz v0, :cond_7

    iget-object v3, p1, Lcom/veil/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    invoke-static {v3}, Lcom/veil/rear/CarWidgetButtons;->plain(Landroid/graphics/Bitmap;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/veil/rear/StaticView$Ctl;->plain:Z

    .line 1015
    :cond_7
    iget-object v3, p1, Lcom/veil/rear/CarWidgetButtons$Button;->key:Ljava/lang/String;

    iput-object v3, p0, Lcom/veil/rear/StaticView$Ctl;->key:Ljava/lang/String;

    .line 1016
    iget-object v3, p1, Lcom/veil/rear/CarWidgetButtons$Button;->label:Ljava/lang/String;

    iput-object v3, p0, Lcom/veil/rear/StaticView$Ctl;->label:Ljava/lang/String;

    .line 1017
    iget-object v3, p1, Lcom/veil/rear/CarWidgetButtons$Button;->icon:Landroid/graphics/Bitmap;

    iput-object v3, p0, Lcom/veil/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    .line 1018
    iget-boolean v3, p1, Lcom/veil/rear/CarWidgetButtons$Button;->busy:Z

    iput-boolean v3, p0, Lcom/veil/rear/StaticView$Ctl;->busy:Z

    .line 1019
    iget-boolean v3, p1, Lcom/veil/rear/CarWidgetButtons$Button;->enabled:Z

    if-nez v3, :cond_9

    iget-boolean v3, p1, Lcom/veil/rear/CarWidgetButtons$Button;->busy:Z

    if-eqz v3, :cond_8

    goto :goto_2

    :cond_8
    move v1, v2

    :cond_9
    :goto_2
    iput-boolean v1, p0, Lcom/veil/rear/StaticView$Ctl;->available:Z

    .line 1020
    iget-boolean p1, p1, Lcom/veil/rear/CarWidgetButtons$Button;->waiting:Z

    iput-boolean p1, p0, Lcom/veil/rear/StaticView$Ctl;->waiting:Z

    .line 1022
    iget-boolean p1, p0, Lcom/veil/rear/StaticView$Ctl;->waiting:Z

    if-eqz p1, :cond_a

    if-eqz v0, :cond_d

    :cond_a
    iget-boolean p1, p0, Lcom/veil/rear/StaticView$Ctl;->available:Z

    if-eqz p1, :cond_b

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_b
    iget-boolean p1, p0, Lcom/veil/rear/StaticView$Ctl;->waiting:Z

    if-eqz p1, :cond_c

    const p1, 0x3f19999a    # 0.6f

    goto :goto_3

    :cond_c
    const p1, 0x3eb33333    # 0.35f

    :goto_3
    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView$Ctl;->setAlpha(F)V

    .line 1023
    :cond_d
    iget-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->label:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_e

    const-string p1, "\u8f66\u63a7\u6309\u94ae"

    goto :goto_4

    :cond_e
    iget-object p1, p0, Lcom/veil/rear/StaticView$Ctl;->label:Ljava/lang/String;

    :goto_4
    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView$Ctl;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1024
    invoke-virtual {p0}, Lcom/veil/rear/StaticView$Ctl;->invalidate()V

    .line 1025
    return-void
.end method

.method tint(I)Landroid/graphics/ColorFilter;
    .locals 2

    .line 1028
    iget-boolean v0, p0, Lcom/veil/rear/StaticView$Ctl;->plain:Z

    if-eqz v0, :cond_0

    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, p1, v1}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method
