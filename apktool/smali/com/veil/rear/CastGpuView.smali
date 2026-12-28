.class final Lcom/veil/rear/CastGpuView;
.super Lcom/veil/rear/CastPicture;
.source "CastGpuView.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# instance fields
.field private final gl:Lcom/veil/rear/CastGl;

.field private final main:Landroid/os/Handler;

.field private final view:Landroid/opengl/GLSurfaceView;


# direct methods
.method static bridge synthetic -$$Nest$fgetgl(Lcom/veil/rear/CastGpuView;)Lcom/veil/rear/CastGl;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/veil/rear/CastGpuView;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/CastGpuView;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetview(Lcom/veil/rear/CastGpuView;)Landroid/opengl/GLSurfaceView;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/CastGpuView;->view:Landroid/opengl/GLSurfaceView;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;IILcom/veil/rear/CastGl$Listener;)V
    .locals 2

    .line 18
    invoke-direct {p0, p1}, Lcom/veil/rear/CastPicture;-><init>(Landroid/content/Context;)V

    .line 14
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/veil/rear/CastGpuView;->main:Landroid/os/Handler;

    .line 19
    new-instance v0, Lcom/veil/rear/CastGpuView$1;

    invoke-direct {v0, p0, p1}, Lcom/veil/rear/CastGpuView$1;-><init>(Lcom/veil/rear/CastGpuView;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/veil/rear/CastGpuView;->view:Landroid/opengl/GLSurfaceView;

    .line 23
    new-instance p1, Lcom/veil/rear/CastGpuView$2;

    invoke-direct {p1, p0, p2, p3, p4}, Lcom/veil/rear/CastGpuView$2;-><init>(Lcom/veil/rear/CastGpuView;IILcom/veil/rear/CastGl$Listener;)V

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    .line 29
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->view:Landroid/opengl/GLSurfaceView;

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/opengl/GLSurfaceView;->setEGLContextClientVersion(I)V

    .line 30
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->view:Landroid/opengl/GLSurfaceView;

    invoke-virtual {p1, p0}, Landroid/opengl/GLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 31
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->view:Landroid/opengl/GLSurfaceView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/opengl/GLSurfaceView;->setRenderMode(I)V

    .line 32
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->view:Landroid/opengl/GLSurfaceView;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/veil/rear/CastGpuView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 33
    return-void
.end method

.method static synthetic lambda$copy$0(Ljava/util/function/Consumer;I)V
    .locals 0

    .line 47
    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method copy(Landroid/graphics/Bitmap;Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->view:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->view:Landroid/opengl/GLSurfaceView;

    new-instance v1, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Consumer;)V

    iget-object p2, p0, Lcom/veil/rear/CastGpuView;->main:Landroid/os/Handler;

    invoke-static {v0, p1, v1, p2}, Landroid/view/PixelCopy;->request(Landroid/view/SurfaceView;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V

    .line 48
    return-void
.end method

.method frames()J
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    iget-wide v0, v0, Lcom/veil/rear/CastGl;->frames:J

    return-wide v0
.end method

.method geometry([F[F)V
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    iput-object p2, v0, Lcom/veil/rear/CastGl;->cover:[F

    iget-object p2, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    invoke-virtual {p2, p1}, Lcom/veil/rear/CastGl;->geometry([F)V

    return-void
.end method

.method held(Z)V
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    invoke-virtual {v0, p1}, Lcom/veil/rear/CastGl;->held(Z)V

    return-void
.end method

.method holdForPageChange()V
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    invoke-virtual {v0}, Lcom/veil/rear/CastGl;->holdForPageChange()V

    return-void
.end method

.method lookForFrame()V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    invoke-virtual {v0}, Lcom/veil/rear/CastGl;->lookForFrame()V

    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 0

    .line 36
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    invoke-virtual {p1}, Lcom/veil/rear/CastGl;->draw()V

    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 0

    .line 35
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    invoke-virtual {p1, p2, p3}, Lcom/veil/rear/CastGl;->sized(II)V

    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 0

    .line 34
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    invoke-virtual {p1}, Lcom/veil/rear/CastGl;->created()V

    return-void
.end method

.method rememberTop(F)V
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    invoke-virtual {v0, p1}, Lcom/veil/rear/CastGl;->rememberTop(F)V

    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 50
    invoke-super {p0, p1}, Lcom/veil/rear/CastPicture;->setVisibility(I)V

    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->view:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v0, p1}, Landroid/opengl/GLSurfaceView;->setVisibility(I)V

    return-void
.end method

.method topFrom(Lcom/veil/rear/CastPicture;)V
    .locals 1

    .line 41
    instance-of v0, p1, Lcom/veil/rear/CastGpuView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    check-cast p1, Lcom/veil/rear/CastGpuView;

    iget-object p1, p1, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    invoke-virtual {v0, p1}, Lcom/veil/rear/CastGl;->topFrom(Lcom/veil/rear/CastGl;)V

    :cond_0
    return-void
.end method

.method watchScroll(Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->gl:Lcom/veil/rear/CastGl;

    invoke-virtual {v0, p1}, Lcom/veil/rear/CastGl;->watchScroll(Ljava/util/function/Consumer;)V

    return-void
.end method
