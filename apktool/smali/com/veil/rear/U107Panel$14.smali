.class Lcom/veil/rear/U107Panel$14;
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

    .line 3242
    iput-object p1, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambdaU107$run$0$com-veil-rear-Panel$14(Lcom/veil/rear/CastGpuView;Landroid/graphics/Bitmap;I)V
    .locals 1

    .line 3261
    iget-object v0, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->video:Lcom/veil/rear/CastGpuView;

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-boolean p1, p1, Lcom/veil/rear/Panel;->running:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object p1, p1, Lcom/veil/rear/Panel;->surface:Landroid/view/Surface;

    if-nez p1, :cond_0

    goto :goto_0

    .line 3262
    :cond_0
    if-nez p3, :cond_1

    iget-object p1, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iput-object p2, p1, Lcom/veil/rear/Panel;->lastFrame:Landroid/graphics/Bitmap;

    iget-object p1, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->renderPreview()V

    .line 3263
    :cond_1
    iget-object p1, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object p1, p1, Lcom/veil/rear/Panel;->handler:Landroid/os/Handler;

    const-wide/16 p2, 0x15e

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3264
    return-void

    .line 3261
    :cond_2
    :goto_0
    return-void
.end method

.method public run()V
    .locals 4

    .line 3244
    iget-object v0, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v0, v0, Lcom/veil/rear/Panel;->running:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetwidgetMode(Lcom/veil/rear/Panel;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetrearWidgetCanvas(Lcom/veil/rear/Panel;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 3245
    iget-object v0, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v0, v0, Lcom/veil/rear/Panel;->shown:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->renderPreview()V

    .line 3246
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3247
    return-void

    .line 3249
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->video:Lcom/veil/rear/CastGpuView;

    .line 3250
    iget-object v1, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v1, v1, Lcom/veil/rear/Panel;->running:Z

    if-eqz v1, :cond_5

    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object v1, v1, Lcom/veil/rear/Panel;->surface:Landroid/view/Surface;

    if-nez v1, :cond_2

    goto :goto_0

    .line 3251
    :cond_2
    iget-object v1, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v1, v1, Lcom/veil/rear/Panel;->shown:Z

    const-wide/16 v2, 0x15e

    if-nez v1, :cond_3

    .line 3252
    iget-object v0, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3253
    return-void

    .line 3255
    :cond_3
    invoke-virtual {v0}, Lcom/veil/rear/CastGpuView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-nez v1, :cond_4

    .line 3256
    iget-object v0, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3257
    return-void

    .line 3259
    :cond_4
    const/16 v1, 0x23c

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v3, 0x388

    invoke-static {v3, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 3260
    new-instance v2, Lcom/veil/rear/U107Panel$14$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, v1}, Lcom/veil/rear/U107Panel$14$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/U107Panel$14;Lcom/veil/rear/CastGpuView;Landroid/graphics/Bitmap;)V

    iget-object v3, p0, Lcom/veil/rear/U107Panel$14;->this$0:Lcom/veil/rear/Panel;

    iget-object v3, v3, Lcom/veil/rear/Panel;->handler:Landroid/os/Handler;

    invoke-static {v0, v1, v2, v3}, Landroid/view/PixelCopy;->request(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V

    .line 3265
    return-void

    .line 3250
    :cond_5
    :goto_0
    return-void
.end method
