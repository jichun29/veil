.class Lcom/veil/rear/BackgroundPicker$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "BackgroundPicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/BackgroundPicker;->dismiss()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/BackgroundPicker;


# direct methods
.method constructor <init>(Lcom/veil/rear/BackgroundPicker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 127
    iput-object p1, p0, Lcom/veil/rear/BackgroundPicker$1;->this$0:Lcom/veil/rear/BackgroundPicker;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 129
    iget-object p1, p0, Lcom/veil/rear/BackgroundPicker$1;->this$0:Lcom/veil/rear/BackgroundPicker;

    invoke-static {p1}, Lcom/veil/rear/BackgroundPicker;->-$$Nest$fgetopen(Lcom/veil/rear/BackgroundPicker;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 130
    :cond_0
    iget-object p1, p0, Lcom/veil/rear/BackgroundPicker$1;->this$0:Lcom/veil/rear/BackgroundPicker;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/veil/rear/BackgroundPicker;->setVisibility(I)V

    .line 131
    iget-object p1, p0, Lcom/veil/rear/BackgroundPicker$1;->this$0:Lcom/veil/rear/BackgroundPicker;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Lcom/veil/rear/BackgroundPicker;->setAlpha(F)V

    .line 132
    iget-object p1, p0, Lcom/veil/rear/BackgroundPicker$1;->this$0:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {p1, v0}, Lcom/veil/rear/BackgroundPicker;->setScaleX(F)V

    .line 133
    iget-object p1, p0, Lcom/veil/rear/BackgroundPicker$1;->this$0:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {p1, v0}, Lcom/veil/rear/BackgroundPicker;->setScaleY(F)V

    .line 134
    iget-object p1, p0, Lcom/veil/rear/BackgroundPicker$1;->this$0:Lcom/veil/rear/BackgroundPicker;

    invoke-static {p1}, Lcom/veil/rear/BackgroundPicker;->-$$Nest$mrecyclePreviews(Lcom/veil/rear/BackgroundPicker;)V

    .line 135
    iget-object p1, p0, Lcom/veil/rear/BackgroundPicker$1;->this$0:Lcom/veil/rear/BackgroundPicker;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/veil/rear/BackgroundPicker;->-$$Nest$fputcloseAnimator(Lcom/veil/rear/BackgroundPicker;Landroid/animation/ValueAnimator;)V

    .line 136
    return-void
.end method
