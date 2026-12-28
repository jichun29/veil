.class final Lcom/veil/rear/LoopVideo;
.super Landroid/view/TextureView;
.source "LoopVideo.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# instance fields
.field private final asset:Ljava/lang/String;

.field private player:Landroid/media/MediaPlayer;

.field private ready:Z

.field private surface:Landroid/view/Surface;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 19
    iput-object p2, p0, Lcom/veil/rear/LoopVideo;->asset:Ljava/lang/String;

    .line 20
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/veil/rear/LoopVideo;->setOpaque(Z)V

    .line 21
    invoke-virtual {p0, p0}, Lcom/veil/rear/LoopVideo;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 22
    return-void
.end method

.method private close()V
    .locals 1

    .line 57
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/LoopVideo;->ready:Z

    .line 58
    iget-object v0, p0, Lcom/veil/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 59
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/LoopVideo;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/LoopVideo;->surface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 60
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    .line 61
    iput-object v0, p0, Lcom/veil/rear/LoopVideo;->surface:Landroid/view/Surface;

    .line 62
    return-void
.end method

.method private play()V
    .locals 1

    .line 50
    iget-boolean v0, p0, Lcom/veil/rear/LoopVideo;->ready:Z

    if-nez v0, :cond_0

    return-void

    .line 52
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/veil/rear/LoopVideo;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/veil/rear/LoopVideo;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    .line 53
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v0

    invoke-direct {p0}, Lcom/veil/rear/LoopVideo;->close()V

    .line 55
    :goto_1
    return-void
.end method


# virtual methods
.method synthetic lambda$onSurfaceTextureAvailable$0$com-veil-rear-LoopVideo(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/veil/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/veil/rear/LoopVideo;->ready:Z

    invoke-direct {p0}, Lcom/veil/rear/LoopVideo;->play()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onSurfaceTextureAvailable$1$com-veil-rear-LoopVideo(Landroid/media/MediaPlayer;II)Z
    .locals 0

    .line 33
    iget-object p2, p0, Lcom/veil/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    if-ne p1, p2, :cond_0

    invoke-direct {p0}, Lcom/veil/rear/LoopVideo;->close()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/veil/rear/LoopVideo;->close()V

    .line 26
    new-instance p2, Landroid/view/Surface;

    invoke-direct {p2, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p2, p0, Lcom/veil/rear/LoopVideo;->surface:Landroid/view/Surface;

    .line 27
    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/LoopVideo;->player:Landroid/media/MediaPlayer;

    .line 28
    :try_start_0
    invoke-virtual {p0}, Lcom/veil/rear/LoopVideo;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    iget-object p3, p0, Lcom/veil/rear/LoopVideo;->asset:Ljava/lang/String;

    invoke-virtual {p2, p3}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    :try_start_1
    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/res/AssetFileDescriptor;)V

    .line 30
    iget-object p3, p0, Lcom/veil/rear/LoopVideo;->surface:Landroid/view/Surface;

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 31
    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 32
    new-instance p3, Lcom/veil/rear/LoopVideo$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/veil/rear/LoopVideo$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/LoopVideo;)V

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 33
    new-instance p3, Lcom/veil/rear/LoopVideo$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Lcom/veil/rear/LoopVideo$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/LoopVideo;)V

    invoke-virtual {p1, p3}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 34
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 35
    if-eqz p2, :cond_0

    :try_start_2
    invoke-virtual {p2}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 38
    :cond_0
    goto :goto_1

    .line 28
    :catchall_0
    move-exception p1

    if-eqz p2, :cond_1

    :try_start_3
    invoke-virtual {p2}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 35
    :catch_0
    move-exception p1

    .line 36
    const-string p2, "LoopVideo"

    iget-object p3, p0, Lcom/veil/rear/LoopVideo;->asset:Ljava/lang/String;

    invoke-static {p2, p3, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 37
    invoke-direct {p0}, Lcom/veil/rear/LoopVideo;->close()V

    .line 39
    :goto_1
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/veil/rear/LoopVideo;->close()V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 40
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 41
    return-void
.end method

.method public onVisibilityAggregated(Z)V
    .locals 0

    .line 46
    invoke-super {p0, p1}, Landroid/view/TextureView;->onVisibilityAggregated(Z)V

    .line 47
    invoke-direct {p0}, Lcom/veil/rear/LoopVideo;->play()V

    .line 48
    return-void
.end method
