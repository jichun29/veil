.class Lcom/veil/rear/Panel$13;
.super Landroid/widget/FrameLayout;
.source "Panel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/Panel;->attach(Lcom/veil/rear/Screen;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/Panel;


# direct methods
.method constructor <init>(Lcom/veil/rear/Panel;Landroid/content/Context;)V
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

    .line 3832
    iput-object p1, p0, Lcom/veil/rear/Panel$13;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 3834
    iget-object v0, p0, Lcom/veil/rear/Panel$13;->this$0:Lcom/veil/rear/Panel;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/veil/rear/Panel;->rearTouched:J

    .line 3835
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
