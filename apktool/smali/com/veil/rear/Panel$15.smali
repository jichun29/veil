.class Lcom/veil/rear/Panel$15;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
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

    .line 3919
    iput-object p1, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$com-veil-rear-Panel$15(Lcom/veil/rear/CastPicture;Landroid/graphics/Bitmap;Ljava/lang/Boolean;)V
    .locals 1

    .line 3934
    iget-object v0, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->video:Lcom/veil/rear/CastPicture;

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-boolean p1, p1, Lcom/veil/rear/Panel;->running:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-object p1, p1, Lcom/veil/rear/Panel;->surface:Landroid/view/Surface;

    if-nez p1, :cond_0

    goto :goto_0

    .line 3935
    :cond_0
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iput-object p2, p1, Lcom/veil/rear/Panel;->lastFrame:Landroid/graphics/Bitmap;

    iget-object p1, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->renderPreview()V

    .line 3936
    :cond_1
    iget-object p1, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-object p1, p1, Lcom/veil/rear/Panel;->handler:Landroid/os/Handler;

    const-wide/16 p2, 0x15e

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3937
    return-void

    .line 3934
    :cond_2
    :goto_0
    return-void
.end method

.method public run()V
    .locals 4

    .line 3921
    iget-object v0, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v0, v0, Lcom/veil/rear/Panel;->running:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetwidgetMode(Lcom/veil/rear/Panel;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetrearWidgetCanvas(Lcom/veil/rear/Panel;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 3922
    iget-object v0, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v0, v0, Lcom/veil/rear/Panel;->shown:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->renderPreview()V

    .line 3923
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3924
    return-void

    .line 3926
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->video:Lcom/veil/rear/CastPicture;

    .line 3927
    iget-object v1, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v1, v1, Lcom/veil/rear/Panel;->running:Z

    if-eqz v1, :cond_4

    if-eqz v0, :cond_4

    iget-object v1, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-object v1, v1, Lcom/veil/rear/Panel;->surface:Landroid/view/Surface;

    if-nez v1, :cond_2

    goto :goto_0

    .line 3928
    :cond_2
    iget-object v1, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v1, v1, Lcom/veil/rear/Panel;->shown:Z

    if-nez v1, :cond_3

    .line 3929
    iget-object v0, p0, Lcom/veil/rear/Panel$15;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x15e

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3930
    return-void

    .line 3932
    :cond_3
    const/16 v1, 0x23c

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v3, 0x388

    invoke-static {v3, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 3933
    new-instance v2, Lcom/veil/rear/Panel$15$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, v1}, Lcom/veil/rear/Panel$15$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/Panel$15;Lcom/veil/rear/CastPicture;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/CastPicture;->copy(Landroid/graphics/Bitmap;Ljava/util/function/Consumer;)V

    .line 3938
    return-void

    .line 3927
    :cond_4
    :goto_0
    return-void
.end method
