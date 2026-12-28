.class final Lcom/veil/rear/RearLayerBackend$Gl;
.super Lcom/veil/rear/CastGl;
.source "RearLayerBackend.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/RearLayerBackend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Gl"
.end annotation


# instance fields
.field private volatile closed:Z

.field private context:Landroid/opengl/EGLContext;

.field private final draw:Ljava/lang/Runnable;

.field private egl:Landroid/opengl/EGLDisplay;

.field private final handler:Landroid/os/Handler;

.field volatile input:Landroid/view/Surface;

.field final output:Landroid/view/Surface;

.field private final sourceHeight:I

.field private final sourceWidth:I

.field private final thread:Landroid/os/HandlerThread;

.field private window:Landroid/opengl/EGLSurface;


# direct methods
.method public static synthetic $r8$lambda$j8HVS1Eht5qArlqrsuY3RaHI-8k(Lcom/veil/rear/RearLayerBackend$Gl;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend$Gl;->drawNow()V

    return-void
.end method

.method constructor <init>(Landroid/view/SurfaceControl;IIII)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 479
    const/4 v0, 0x1

    new-array v7, v0, [Landroid/view/Surface;

    new-instance v8, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v8, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v8}, Lcom/veil/rear/RearLayerBackend$Gl;-><init>(Landroid/view/SurfaceControl;IIII[Landroid/view/Surface;Ljava/util/concurrent/CountDownLatch;)V

    .line 480
    return-void
.end method

.method private constructor <init>(Landroid/view/SurfaceControl;IIII[Landroid/view/Surface;Ljava/util/concurrent/CountDownLatch;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 482
    new-instance v0, Lcom/veil/rear/RearLayerBackend$Gl$1;

    invoke-direct {v0, p6, p7}, Lcom/veil/rear/RearLayerBackend$Gl$1;-><init>([Landroid/view/Surface;Ljava/util/concurrent/CountDownLatch;)V

    invoke-direct {p0, p4, p5, v0}, Lcom/veil/rear/CastGl;-><init>(IILcom/veil/rear/CastGl$Listener;)V

    .line 467
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "rear-gl"

    const/4 v2, -0x4

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->thread:Landroid/os/HandlerThread;

    .line 476
    new-instance v0, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/RearLayerBackend$Gl;)V

    iput-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->draw:Ljava/lang/Runnable;

    .line 486
    iput p4, p0, Lcom/veil/rear/RearLayerBackend$Gl;->sourceWidth:I

    .line 487
    iput p5, p0, Lcom/veil/rear/RearLayerBackend$Gl;->sourceHeight:I

    .line 488
    new-instance p4, Landroid/view/Surface;

    invoke-direct {p4, p1}, Landroid/view/Surface;-><init>(Landroid/view/SurfaceControl;)V

    iput-object p4, p0, Lcom/veil/rear/RearLayerBackend$Gl;->output:Landroid/view/Surface;

    .line 489
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 490
    new-instance p1, Landroid/os/Handler;

    iget-object p4, p0, Lcom/veil/rear/RearLayerBackend$Gl;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p4}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p4

    invoke-direct {p1, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->handler:Landroid/os/Handler;

    .line 491
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Throwable;

    .line 492
    iget-object p4, p0, Lcom/veil/rear/RearLayerBackend$Gl;->handler:Landroid/os/Handler;

    new-instance p5, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;

    move-object v0, p5

    move-object v1, p0

    move v2, p2

    move v3, p3

    move-object v4, p1

    move-object v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda2;-><init>(Lcom/veil/rear/RearLayerBackend$Gl;II[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p4, p5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 496
    const-wide/16 p2, 0x4

    sget-object p4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p7, p2, p3, p4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p2

    .line 497
    const/4 p3, 0x0

    aget-object p4, p1, p3

    if-nez p4, :cond_0

    if-eqz p2, :cond_0

    .line 498
    aget-object p1, p6, p3

    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->input:Landroid/view/Surface;

    .line 499
    return-void

    .line 497
    :cond_0
    invoke-virtual {p0}, Lcom/veil/rear/RearLayerBackend$Gl;->close()V

    new-instance p2, Ljava/lang/IllegalStateException;

    aget-object p1, p1, p3

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "GL "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private static check(ZLjava/lang/String;)V
    .locals 3

    .line 516
    if-eqz p0, :cond_0

    .line 517
    return-void

    .line 516
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "EGL "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " 0x"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private drawNow()V
    .locals 2

    .line 519
    iget-boolean v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 520
    :cond_0
    invoke-virtual {p0}, Lcom/veil/rear/RearLayerBackend$Gl;->draw()V

    .line 521
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->egl:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->window:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 522
    return-void
.end method

.method private open()V
    .locals 13

    .line 501
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->egl:Landroid/opengl/EGLDisplay;

    .line 502
    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 503
    iget-object v3, p0, Lcom/veil/rear/RearLayerBackend$Gl;->egl:Landroid/opengl/EGLDisplay;

    const/4 v4, 0x1

    invoke-static {v3, v2, v0, v2, v4}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v2

    const-string v3, "init"

    invoke-static {v2, v3}, Lcom/veil/rear/RearLayerBackend$Gl;->check(ZLjava/lang/String;)V

    .line 504
    const/16 v2, 0xd

    new-array v6, v2, [I

    fill-array-data v6, :array_0

    .line 506
    new-array v2, v4, [Landroid/opengl/EGLConfig;

    .line 507
    new-array v3, v4, [I

    .line 508
    iget-object v5, p0, Lcom/veil/rear/RearLayerBackend$Gl;->egl:Landroid/opengl/EGLDisplay;

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v8, v2

    move-object v11, v3

    invoke-static/range {v5 .. v12}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v5

    if-eqz v5, :cond_0

    aget v3, v3, v0

    if-lez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v0

    :goto_0
    const-string v5, "config"

    invoke-static {v3, v5}, Lcom/veil/rear/RearLayerBackend$Gl;->check(ZLjava/lang/String;)V

    .line 509
    iget-object v3, p0, Lcom/veil/rear/RearLayerBackend$Gl;->egl:Landroid/opengl/EGLDisplay;

    aget-object v5, v2, v0

    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/16 v7, 0x3098

    const/16 v8, 0x3038

    filled-new-array {v7, v1, v8}, [I

    move-result-object v1

    invoke-static {v3, v5, v6, v1, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->context:Landroid/opengl/EGLContext;

    .line 510
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->context:Landroid/opengl/EGLContext;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->context:Landroid/opengl/EGLContext;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v1, v3, :cond_1

    move v1, v4

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    const-string v3, "context"

    invoke-static {v1, v3}, Lcom/veil/rear/RearLayerBackend$Gl;->check(ZLjava/lang/String;)V

    .line 511
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->egl:Landroid/opengl/EGLDisplay;

    aget-object v2, v2, v0

    iget-object v3, p0, Lcom/veil/rear/RearLayerBackend$Gl;->output:Landroid/view/Surface;

    filled-new-array {v8}, [I

    move-result-object v5

    invoke-static {v1, v2, v3, v5, v0}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->window:Landroid/opengl/EGLSurface;

    .line 512
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->window:Landroid/opengl/EGLSurface;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->window:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v1, v2, :cond_2

    move v0, v4

    :cond_2
    const-string v1, "window"

    invoke-static {v0, v1}, Lcom/veil/rear/RearLayerBackend$Gl;->check(ZLjava/lang/String;)V

    .line 513
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->egl:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->window:Landroid/opengl/EGLSurface;

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend$Gl;->window:Landroid/opengl/EGLSurface;

    iget-object v3, p0, Lcom/veil/rear/RearLayerBackend$Gl;->context:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v0

    const-string v1, "current"

    invoke-static {v0, v1}, Lcom/veil/rear/RearLayerBackend$Gl;->check(ZLjava/lang/String;)V

    .line 514
    return-void

    nop

    :array_0
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3040
        0x4
        0x3033
        0x4
        0x3038
    .end array-data
.end method


# virtual methods
.method close()V
    .locals 2

    .line 529
    iget-boolean v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 530
    :cond_0
    invoke-virtual {p0}, Lcom/veil/rear/RearLayerBackend$Gl;->end()V

    .line 531
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->closed:Z

    .line 532
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/veil/rear/RearLayerBackend$Gl$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/RearLayerBackend$Gl;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 543
    return-void
.end method

.method fits(II)Z
    .locals 1

    .line 523
    iget-boolean v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->closed:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->sourceWidth:I

    if-ne p1, v0, :cond_0

    iget p1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->sourceHeight:I

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method synthetic lambda$close$1$com-veil-rear-RearLayerBackend$Gl()V
    .locals 4

    .line 534
    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->egl:Landroid/opengl/EGLDisplay;

    if-eqz v0, :cond_1

    .line 535
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->egl:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 536
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->window:Landroid/opengl/EGLSurface;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->egl:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->window:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 537
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->context:Landroid/opengl/EGLContext;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->egl:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->context:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 539
    :catchall_0
    move-exception v0

    :cond_1
    :goto_0
    nop

    .line 540
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->output:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 541
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 542
    return-void
.end method

.method synthetic lambda$new$0$com-veil-rear-RearLayerBackend$Gl(II[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 493
    :try_start_0
    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend$Gl;->open()V

    invoke-virtual {p0}, Lcom/veil/rear/RearLayerBackend$Gl;->created()V

    invoke-virtual {p0, p1, p2}, Lcom/veil/rear/RearLayerBackend$Gl;->sized(II)V

    invoke-direct {p0}, Lcom/veil/rear/RearLayerBackend$Gl;->drawNow()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 494
    goto :goto_0

    :catchall_0
    move-exception p1

    const/4 p2, 0x0

    aput-object p1, p3, p2

    invoke-virtual {p4}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 495
    :goto_0
    return-void
.end method

.method postDelayed(Ljava/lang/Runnable;J)V
    .locals 1

    .line 526
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method queueEvent(Ljava/lang/Runnable;)V
    .locals 1

    .line 525
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method removeCallbacks(Ljava/lang/Runnable;)V
    .locals 1

    .line 527
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->handler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method requestRender()V
    .locals 2

    .line 524
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->draw:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$Gl;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$Gl;->draw:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
