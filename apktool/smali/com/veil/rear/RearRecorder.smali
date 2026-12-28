.class final Lcom/veil/rear/RearRecorder;
.super Ljava/lang/Object;
.source "RearRecorder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/RearRecorder$Work;
    }
.end annotation


# static fields
.field private static final LONGEST_MS:J = 0x927c0L

.field private static final RATE:I = 0x3c


# instance fields
.field private final codec:Landroid/media/MediaCodec;

.field private context:Landroid/opengl/EGLContext;

.field private egl:Landroid/opengl/EGLDisplay;

.field private ended:Z

.field private final film:Landroid/view/Surface;

.field private filmed:Z

.field private firstNs:J

.field private framed:Z

.field private final fullHeight:I

.field private final fullWidth:I

.field private final handler:Landroid/os/Handler;

.field private final height:I

.field private final info:Landroid/media/MediaCodec$BufferInfo;

.field private lastNs:J

.field private final matrix:[F

.field private mirror:Landroid/hardware/display/VirtualDisplay;

.field private final muxer:Landroid/media/MediaMuxer;

.field private final quad:Ljava/nio/FloatBuffer;

.field private final screen:Landroid/graphics/Rect;

.field private screenProgram:I

.field private screenTexture:I

.field private shellProgram:I

.field private shellTexture:I

.field private source:Landroid/graphics/SurfaceTexture;

.field private sourceSurface:Landroid/view/Surface;

.field private final still:Ljava/lang/Runnable;

.field private final thread:Landroid/os/HandlerThread;

.field private track:I

.field private final width:I

.field private window:Landroid/opengl/EGLSurface;


# direct methods
.method public static synthetic $r8$lambda$A3wQyTC73YfLWq-uYq3FHYWQSzY(Lcom/veil/rear/RearRecorder;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/RearRecorder;->frame()V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;ILcom/veil/rear/ShellFrame;Ljava/io/File;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "rear-film"

    const/4 v2, -0x4

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/veil/rear/RearRecorder;->thread:Landroid/os/HandlerThread;

    .line 100
    const/4 v0, -0x1

    iput v0, p0, Lcom/veil/rear/RearRecorder;->track:I

    .line 102
    const/16 v0, 0x10

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/veil/rear/RearRecorder;->matrix:[F

    .line 103
    const/16 v1, 0x20

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/RearRecorder;->quad:Ljava/nio/FloatBuffer;

    .line 104
    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v1, p0, Lcom/veil/rear/RearRecorder;->info:Landroid/media/MediaCodec$BufferInfo;

    .line 211
    new-instance v1, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda2;-><init>(Lcom/veil/rear/RearRecorder;)V

    iput-object v1, p0, Lcom/veil/rear/RearRecorder;->still:Ljava/lang/Runnable;

    .line 107
    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v1, p2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v1

    invoke-static {v1}, Lcom/veil/rear/Panel;->sizeOf(Landroid/view/Display;)Landroid/graphics/Point;

    move-result-object v1

    .line 108
    if-nez p3, :cond_0

    iget v2, v1, Landroid/graphics/Point;->x:I

    goto :goto_0

    :cond_0
    iget-object v2, p3, Lcom/veil/rear/ShellFrame;->picture:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    :goto_0
    iput v2, p0, Lcom/veil/rear/RearRecorder;->fullWidth:I

    .line 109
    if-nez p3, :cond_1

    iget v2, v1, Landroid/graphics/Point;->y:I

    goto :goto_1

    :cond_1
    iget-object v2, p3, Lcom/veil/rear/ShellFrame;->picture:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    :goto_1
    iput v2, p0, Lcom/veil/rear/RearRecorder;->fullHeight:I

    .line 110
    iget v2, p0, Lcom/veil/rear/RearRecorder;->fullWidth:I

    and-int/lit8 v2, v2, -0x2

    iput v2, p0, Lcom/veil/rear/RearRecorder;->width:I

    .line 111
    iget v2, p0, Lcom/veil/rear/RearRecorder;->fullHeight:I

    and-int/lit8 v2, v2, -0x2

    iput v2, p0, Lcom/veil/rear/RearRecorder;->height:I

    .line 112
    const/4 v2, 0x0

    if-nez p3, :cond_2

    new-instance v3, Landroid/graphics/Rect;

    iget v4, v1, Landroid/graphics/Point;->x:I

    iget v5, v1, Landroid/graphics/Point;->y:I

    invoke-direct {v3, v2, v2, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_2

    :cond_2
    iget-object v3, p3, Lcom/veil/rear/ShellFrame;->screen:Landroid/graphics/Rect;

    :goto_2
    iput-object v3, p0, Lcom/veil/rear/RearRecorder;->screen:Landroid/graphics/Rect;

    .line 113
    iget v3, p0, Lcom/veil/rear/RearRecorder;->width:I

    iget v4, p0, Lcom/veil/rear/RearRecorder;->height:I

    const-string v5, "video/avc"

    invoke-static {v5, v3, v4}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v3

    .line 114
    const-string v4, "color-format"

    const v6, 0x7f000789

    invoke-virtual {v3, v4, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 115
    const-string v4, "bitrate"

    const v6, 0xd59f80

    invoke-virtual {v3, v4, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 116
    const-string v4, "frame-rate"

    const/16 v6, 0x3c

    invoke-virtual {v3, v4, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 117
    const-string v4, "i-frame-interval"

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 118
    const-string v4, "color-standard"

    invoke-virtual {v3, v4, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 119
    const-string v4, "color-range"

    const/4 v7, 0x2

    invoke-virtual {v3, v4, v7}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 120
    const-string v4, "color-transfer"

    const/4 v7, 0x3

    invoke-virtual {v3, v4, v7}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 121
    invoke-static {v5}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v4

    iput-object v4, p0, Lcom/veil/rear/RearRecorder;->codec:Landroid/media/MediaCodec;

    .line 122
    iget-object v4, p0, Lcom/veil/rear/RearRecorder;->codec:Landroid/media/MediaCodec;

    const/4 v5, 0x0

    invoke-virtual {v4, v3, v5, v5, v6}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 123
    iget-object v3, p0, Lcom/veil/rear/RearRecorder;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object v3

    iput-object v3, p0, Lcom/veil/rear/RearRecorder;->film:Landroid/view/Surface;

    .line 124
    iget-object v3, p0, Lcom/veil/rear/RearRecorder;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Landroid/media/MediaCodec;->start()V

    .line 125
    new-instance v3, Landroid/media/MediaMuxer;

    invoke-virtual {p4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p4

    invoke-direct {v3, p4, v2}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V

    iput-object v3, p0, Lcom/veil/rear/RearRecorder;->muxer:Landroid/media/MediaMuxer;

    .line 126
    iget-object p4, p0, Lcom/veil/rear/RearRecorder;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p4}, Landroid/os/HandlerThread;->start()V

    .line 127
    new-instance p4, Landroid/os/Handler;

    iget-object v3, p0, Lcom/veil/rear/RearRecorder;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {p4, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p4, p0, Lcom/veil/rear/RearRecorder;->handler:Landroid/os/Handler;

    .line 128
    new-instance p4, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda3;

    invoke-direct {p4, p0, p3, v1}, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda3;-><init>(Lcom/veil/rear/RearRecorder;Lcom/veil/rear/ShellFrame;Landroid/graphics/Point;)V

    invoke-direct {p0, p4}, Lcom/veil/rear/RearRecorder;->on(Lcom/veil/rear/RearRecorder$Work;)V

    .line 129
    const-string p3, "android.hardware.display.VirtualDisplayConfig$Builder"

    invoke-static {p3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p3

    .line 130
    const-class p4, Ljava/lang/String;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {p4, v3, v4, v6}, [Ljava/lang/Class;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p4

    iget v3, v1, Landroid/graphics/Point;->x:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v6, "Veil rear recording"

    filled-new-array {v6, v3, v1, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p4, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    .line 131
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v3, "setFlags"

    invoke-virtual {p3, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, p4, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    const-class v0, Landroid/view/Surface;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setSurface"

    invoke-virtual {p3, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->sourceSurface:Landroid/view/Surface;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setDisplayIdToMirror"

    invoke-virtual {p3, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p4, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    const-string p2, "build"

    new-array v0, v2, [Ljava/lang/Class;

    invoke-virtual {p3, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array p3, v2, [Ljava/lang/Object;

    invoke-virtual {p2, p4, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 135
    const-class p3, Landroid/hardware/display/DisplayManager;

    const-class p4, Landroid/content/Context;

    filled-new-array {p4}, [Ljava/lang/Class;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p3

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/display/DisplayManager;

    .line 136
    const-class p3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p4

    const-class v0, Landroid/os/Handler;

    const-class v1, Landroid/hardware/display/VirtualDisplay$Callback;

    filled-new-array {p4, v0, v1}, [Ljava/lang/Class;

    move-result-object p4

    const-string v0, "createVirtualDisplay"

    invoke-virtual {p3, v0, p4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    filled-new-array {p2, v5, v5}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p3, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/display/VirtualDisplay;

    iput-object p1, p0, Lcom/veil/rear/RearRecorder;->mirror:Landroid/hardware/display/VirtualDisplay;

    .line 137
    iget-object p1, p0, Lcom/veil/rear/RearRecorder;->mirror:Landroid/hardware/display/VirtualDisplay;

    if-eqz p1, :cond_3

    .line 138
    return-void

    .line 137
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "no mirror of the rear display"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static check(ZLjava/lang/String;)V
    .locals 3

    .line 169
    if-eqz p0, :cond_0

    .line 170
    return-void

    .line 169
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

.method private drain(Z)V
    .locals 7

    .line 251
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->signalEndOfInputStream()V

    .line 252
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0xbb8

    add-long/2addr v0, v2

    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_8

    .line 253
    iget-object v2, p0, Lcom/veil/rear/RearRecorder;->codec:Landroid/media/MediaCodec;

    iget-object v3, p0, Lcom/veil/rear/RearRecorder;->info:Landroid/media/MediaCodec$BufferInfo;

    if-eqz p1, :cond_1

    const-wide/16 v4, 0x4e20

    goto :goto_1

    :cond_1
    const-wide/16 v4, 0x0

    :goto_1
    invoke-virtual {v2, v3, v4, v5}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v2

    .line 254
    const/4 v3, -0x1

    if-ne v2, v3, :cond_3

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    return-void

    .line 255
    :cond_3
    const/4 v3, -0x2

    if-ne v2, v3, :cond_4

    iget-object v2, p0, Lcom/veil/rear/RearRecorder;->muxer:Landroid/media/MediaMuxer;

    iget-object v3, p0, Lcom/veil/rear/RearRecorder;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v2

    iput v2, p0, Lcom/veil/rear/RearRecorder;->track:I

    iget-object v2, p0, Lcom/veil/rear/RearRecorder;->muxer:Landroid/media/MediaMuxer;

    invoke-virtual {v2}, Landroid/media/MediaMuxer;->start()V

    goto :goto_0

    .line 256
    :cond_4
    if-gez v2, :cond_5

    goto :goto_0

    .line 257
    :cond_5
    iget-object v3, p0, Lcom/veil/rear/RearRecorder;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v3, v2}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 258
    iget-object v4, p0, Lcom/veil/rear/RearRecorder;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v4, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v4, :cond_6

    iget v4, p0, Lcom/veil/rear/RearRecorder;->track:I

    if-ltz v4, :cond_6

    iget-object v4, p0, Lcom/veil/rear/RearRecorder;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v4, v4, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v4, v4, 0x2

    if-nez v4, :cond_6

    iget-object v4, p0, Lcom/veil/rear/RearRecorder;->muxer:Landroid/media/MediaMuxer;

    iget v5, p0, Lcom/veil/rear/RearRecorder;->track:I

    iget-object v6, p0, Lcom/veil/rear/RearRecorder;->info:Landroid/media/MediaCodec$BufferInfo;

    invoke-virtual {v4, v5, v3, v6}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 259
    :cond_6
    iget-object v3, p0, Lcom/veil/rear/RearRecorder;->codec:Landroid/media/MediaCodec;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 260
    iget-object v2, p0, Lcom/veil/rear/RearRecorder;->info:Landroid/media/MediaCodec$BufferInfo;

    iget v2, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_7

    return-void

    .line 261
    :cond_7
    goto :goto_0

    .line 262
    :cond_8
    return-void
.end method

.method private draw(IIIIIII[F)V
    .locals 6

    .line 240
    invoke-static {p1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 241
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 242
    invoke-static {p2, p3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 243
    const-string p2, "at"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p2

    int-to-float p3, p4

    const/high16 p4, 0x40000000    # 2.0f

    mul-float/2addr p3, p4

    iget v0, p0, Lcom/veil/rear/RearRecorder;->width:I

    int-to-float v0, v0

    div-float/2addr p3, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p3, v0

    int-to-float p5, p5

    mul-float/2addr p5, p4

    iget v1, p0, Lcom/veil/rear/RearRecorder;->height:I

    int-to-float v1, v1

    div-float/2addr p5, v1

    sub-float/2addr v0, p5

    int-to-float p5, p6

    mul-float/2addr p5, p4

    iget p6, p0, Lcom/veil/rear/RearRecorder;->width:I

    int-to-float p6, p6

    div-float/2addr p5, p6

    int-to-float p6, p7

    mul-float/2addr p6, p4

    iget p4, p0, Lcom/veil/rear/RearRecorder;->height:I

    int-to-float p4, p4

    div-float/2addr p6, p4

    invoke-static {p2, p3, v0, p5, p6}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    .line 244
    const-string p2, "m"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    const/4 p2, 0x1

    const/4 p3, 0x0

    invoke-static {p1, p2, p3, p8, p3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 245
    invoke-static {p3}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 246
    const/4 v4, 0x0

    iget-object v5, p0, Lcom/veil/rear/RearRecorder;->quad:Ljava/nio/FloatBuffer;

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/16 v2, 0x1406

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 247
    const/4 p1, 0x5

    const/4 p2, 0x4

    invoke-static {p1, p3, p2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 248
    return-void
.end method

.method private end()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 266
    new-instance v0, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda5;-><init>(Lcom/veil/rear/RearRecorder;)V

    invoke-direct {p0, v0}, Lcom/veil/rear/RearRecorder;->on(Lcom/veil/rear/RearRecorder$Work;)V

    .line 267
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->mirror:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 268
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->muxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->stop()V

    .line 269
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->muxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0}, Landroid/media/MediaMuxer;->release()V

    .line 270
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 271
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->codec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    .line 272
    iget-wide v0, p0, Lcom/veil/rear/RearRecorder;->lastNs:J

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    return-wide v0
.end method

.method private frame()V
    .locals 12

    .line 213
    iget-boolean v0, p0, Lcom/veil/rear/RearRecorder;->ended:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/veil/rear/RearRecorder;->filmed:Z

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 214
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->still:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 215
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->source:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 216
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->source:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->matrix:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 217
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 218
    iget-wide v2, p0, Lcom/veil/rear/RearRecorder;->firstNs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_1

    iput-wide v0, p0, Lcom/veil/rear/RearRecorder;->firstNs:J

    goto :goto_0

    .line 220
    :cond_1
    iget-boolean v2, p0, Lcom/veil/rear/RearRecorder;->ended:Z

    if-nez v2, :cond_2

    iget-wide v2, p0, Lcom/veil/rear/RearRecorder;->firstNs:J

    sub-long v2, v0, v2

    iget-wide v4, p0, Lcom/veil/rear/RearRecorder;->lastNs:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xd59f80

    cmp-long v2, v2, v4

    if-gez v2, :cond_2

    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->still:Ljava/lang/Runnable;

    const-wide/16 v2, 0x8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 221
    :cond_2
    :goto_0
    iget-wide v2, p0, Lcom/veil/rear/RearRecorder;->lastNs:J

    const-wide/32 v4, 0xf4240

    add-long/2addr v2, v4

    iget-wide v4, p0, Lcom/veil/rear/RearRecorder;->firstNs:J

    sub-long/2addr v0, v4

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/veil/rear/RearRecorder;->lastNs:J

    .line 222
    iget v0, p0, Lcom/veil/rear/RearRecorder;->width:I

    iget v1, p0, Lcom/veil/rear/RearRecorder;->height:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 223
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-static {v1, v1, v1, v0}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 224
    const/16 v0, 0x4000

    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    .line 225
    const/16 v0, 0xbe2

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 226
    iget v4, p0, Lcom/veil/rear/RearRecorder;->screenProgram:I

    iget v6, p0, Lcom/veil/rear/RearRecorder;->screenTexture:I

    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->screen:Landroid/graphics/Rect;

    iget v7, v1, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->screen:Landroid/graphics/Rect;

    iget v8, v1, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->screen:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v9

    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->screen:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v10

    iget-object v11, p0, Lcom/veil/rear/RearRecorder;->matrix:[F

    const v5, 0x8d65

    move-object v3, p0

    invoke-direct/range {v3 .. v11}, Lcom/veil/rear/RearRecorder;->draw(IIIIIII[F)V

    .line 227
    iget-boolean v1, p0, Lcom/veil/rear/RearRecorder;->framed:Z

    if-eqz v1, :cond_3

    .line 228
    invoke-static {v0}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 229
    const/4 v0, 0x1

    const/16 v1, 0x303

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBlendFunc(II)V

    .line 230
    const/16 v0, 0x10

    new-array v11, v0, [F

    .line 231
    invoke-static {v11, v2}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 232
    iget v4, p0, Lcom/veil/rear/RearRecorder;->shellProgram:I

    iget v6, p0, Lcom/veil/rear/RearRecorder;->shellTexture:I

    iget v9, p0, Lcom/veil/rear/RearRecorder;->fullWidth:I

    iget v10, p0, Lcom/veil/rear/RearRecorder;->fullHeight:I

    const/16 v5, 0xde1

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v11}, Lcom/veil/rear/RearRecorder;->draw(IIIIIII[F)V

    .line 234
    :cond_3
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->egl:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->window:Landroid/opengl/EGLSurface;

    iget-wide v3, p0, Lcom/veil/rear/RearRecorder;->lastNs:J

    invoke-static {v0, v1, v3, v4}, Landroid/opengl/EGLExt;->eglPresentationTimeANDROID(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;J)Z

    .line 235
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->egl:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->window:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 236
    invoke-direct {p0, v2}, Lcom/veil/rear/RearRecorder;->drain(Z)V

    .line 237
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->still:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 238
    return-void

    .line 213
    :cond_4
    :goto_1
    return-void
.end method

.method static synthetic lambda$main$0(Ljava/util/concurrent/CountDownLatch;)V
    .locals 1

    .line 63
    :try_start_0
    sget-object v0, Ljava/lang/System;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method static synthetic lambda$on$2(Lcom/veil/rear/RearRecorder$Work;[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V
    .locals 1

    .line 144
    :try_start_0
    invoke-interface {p0}, Lcom/veil/rear/RearRecorder$Work;->run()Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const/4 v0, 0x0

    aput-object p0, p1, v0

    :goto_0
    invoke-virtual {p2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method static main([Ljava/lang/String;)V
    .locals 11

    .line 45
    const/4 v0, 0x1

    :try_start_0
    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 46
    aget-object v1, p0, v0

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 47
    new-instance v2, Ljava/io/File;

    const/4 v3, 0x2

    aget-object v3, p0, v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 48
    const-string v3, "android.app.ActivityThread"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 49
    const-string v4, "getSystemContext"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const-string v6, "systemMain"

    new-array v7, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v6, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    .line 50
    new-instance v4, Lcom/veil/rear/RearRecorder$1;

    invoke-direct {v4, v3}, Lcom/veil/rear/RearRecorder$1;-><init>(Landroid/content/Context;)V

    .line 55
    const-string v3, "prepare"

    const/4 v6, 0x3

    aget-object v6, p0, v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v6, 0x4

    if-eqz v3, :cond_3

    .line 56
    aget-object v3, p0, v6

    invoke-static {v4, v1, v2, v3}, Lcom/veil/rear/ShellFrame;->make(Landroid/content/Context;ILjava/io/File;Ljava/lang/String;)Lcom/veil/rear/ShellFrame;

    move-result-object v3

    if-eqz v3, :cond_0

    move v3, v0

    goto :goto_0

    :cond_0
    move v3, v5

    .line 57
    :goto_0
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    if-eqz v3, :cond_1

    const-string v8, "OK:prepared"

    goto :goto_1

    :cond_1
    const-string v8, "FAIL:no shell"

    :goto_1
    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 58
    if-eqz v3, :cond_2

    move v3, v5

    goto :goto_2

    :cond_2
    move v3, v0

    :goto_2
    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    .line 60
    :cond_3
    invoke-static {v1}, Lcom/veil/rear/VeilGuard;->hold(I)Ljava/lang/Runnable;

    move-result-object v3

    .line 61
    invoke-static {v1}, Lcom/veil/rear/VeilGuard;->wake(I)V

    .line 62
    new-instance v7, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v7, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 63
    new-instance v8, Ljava/lang/Thread;

    new-instance v9, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda0;

    invoke-direct {v9, v7}, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    const-string v10, "stop"

    invoke-direct {v8, v9, v10}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 64
    invoke-virtual {v8, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 65
    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    .line 66
    aget-object p0, p0, v6

    invoke-static {v4, v1, v2, p0}, Lcom/veil/rear/ShellFrame;->kept(Landroid/content/Context;ILjava/io/File;Ljava/lang/String;)Lcom/veil/rear/ShellFrame;

    move-result-object p0

    .line 67
    new-instance v6, Ljava/io/File;

    const-string v8, "rear.mp4"

    invoke-direct {v6, v2, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 68
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 69
    new-instance v2, Lcom/veil/rear/RearRecorder;

    invoke-direct {v2, v4, v1, p0, v6}, Lcom/veil/rear/RearRecorder;-><init>(Landroid/content/Context;ILcom/veil/rear/ShellFrame;Ljava/io/File;)V

    .line 70
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    if-nez p0, :cond_4

    const-string p0, "bare"

    goto :goto_3

    :cond_4
    const-string p0, "framed"

    :goto_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "OK:recording "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 71
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/32 v8, 0x927c0

    invoke-virtual {v7, v8, v9, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 72
    invoke-direct {v2}, Lcom/veil/rear/RearRecorder;->end()J

    move-result-wide v1

    .line 73
    if-eqz v3, :cond_5

    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    .line 75
    :cond_5
    invoke-virtual {v6, v0, v5}, Ljava/io/File;->setReadable(ZZ)Z

    .line 76
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DONE:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 77
    invoke-static {v5}, Ljava/lang/System;->exit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    goto :goto_4

    .line 78
    :catchall_0
    move-exception p0

    .line 79
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    :cond_6
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FAIL:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 80
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 82
    :goto_4
    return-void
.end method

.method private on(Lcom/veil/rear/RearRecorder$Work;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 142
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Throwable;

    .line 143
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v2, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 144
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda1;

    invoke-direct {v3, p1, v1, v2}, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/RearRecorder$Work;[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 145
    const-wide/16 v3, 0x8

    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v3, v4, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 146
    const/4 p1, 0x0

    aget-object v0, v1, p1

    if-nez v0, :cond_0

    .line 147
    return-void

    .line 146
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    aget-object p1, v1, p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 145
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "film thread"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private open()V
    .locals 13

    .line 150
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/RearRecorder;->egl:Landroid/opengl/EGLDisplay;

    .line 151
    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 152
    iget-object v3, p0, Lcom/veil/rear/RearRecorder;->egl:Landroid/opengl/EGLDisplay;

    const/4 v4, 0x1

    invoke-static {v3, v2, v0, v2, v4}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v2

    const-string v3, "init"

    invoke-static {v2, v3}, Lcom/veil/rear/RearRecorder;->check(ZLjava/lang/String;)V

    .line 153
    const/16 v2, 0xd

    new-array v6, v2, [I

    fill-array-data v6, :array_0

    .line 155
    new-array v2, v4, [Landroid/opengl/EGLConfig;

    .line 156
    new-array v3, v4, [I

    .line 157
    iget-object v5, p0, Lcom/veil/rear/RearRecorder;->egl:Landroid/opengl/EGLDisplay;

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

    goto :goto_0

    :cond_0
    move v4, v0

    :goto_0
    const-string v3, "config"

    invoke-static {v4, v3}, Lcom/veil/rear/RearRecorder;->check(ZLjava/lang/String;)V

    .line 158
    iget-object v3, p0, Lcom/veil/rear/RearRecorder;->egl:Landroid/opengl/EGLDisplay;

    aget-object v4, v2, v0

    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/16 v6, 0x3098

    const/16 v7, 0x3038

    filled-new-array {v6, v1, v7}, [I

    move-result-object v1

    invoke-static {v3, v4, v5, v1, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/RearRecorder;->context:Landroid/opengl/EGLContext;

    .line 159
    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->egl:Landroid/opengl/EGLDisplay;

    aget-object v2, v2, v0

    iget-object v3, p0, Lcom/veil/rear/RearRecorder;->film:Landroid/view/Surface;

    filled-new-array {v7}, [I

    move-result-object v4

    invoke-static {v1, v2, v3, v4, v0}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/RearRecorder;->window:Landroid/opengl/EGLSurface;

    .line 160
    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->egl:Landroid/opengl/EGLDisplay;

    iget-object v2, p0, Lcom/veil/rear/RearRecorder;->window:Landroid/opengl/EGLSurface;

    iget-object v3, p0, Lcom/veil/rear/RearRecorder;->window:Landroid/opengl/EGLSurface;

    iget-object v4, p0, Lcom/veil/rear/RearRecorder;->context:Landroid/opengl/EGLContext;

    invoke-static {v1, v2, v3, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v1

    const-string v2, "current"

    invoke-static {v1, v2}, Lcom/veil/rear/RearRecorder;->check(ZLjava/lang/String;)V

    .line 161
    iget-object v1, p0, Lcom/veil/rear/RearRecorder;->quad:Ljava/nio/FloatBuffer;

    const/16 v2, 0x8

    new-array v2, v2, [F

    fill-array-data v2, :array_1

    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/FloatBuffer;

    .line 163
    nop

    .line 165
    const-string v0, "#extension GL_OES_EGL_image_external : require\nprecision highp float; varying vec2 v; uniform samplerExternalOES t; void main(){ gl_FragColor=vec4(texture2D(t,v).rgb,1.); }"

    const-string v1, "attribute vec2 p; uniform vec4 at; uniform mat4 m; varying vec2 v;void main(){ gl_Position=vec4(at.x+p.x*at.z, at.y-p.y*at.w, 0., 1.); v=(m*vec4(p.x,1.-p.y,0.,1.)).xy; }"

    invoke-static {v1, v0}, Lcom/veil/rear/RearRecorder;->program(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/veil/rear/RearRecorder;->screenProgram:I

    .line 166
    const-string v0, "precision highp float; varying vec2 v; uniform sampler2D t; void main(){ gl_FragColor=texture2D(t,vec2(v.x,1.-v.y)); }"

    invoke-static {v1, v0}, Lcom/veil/rear/RearRecorder;->program(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/veil/rear/RearRecorder;->shellProgram:I

    .line 167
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
        0x3142
        0x1
        0x3038
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static program(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    .line 172
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v0

    .line 173
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_2

    .line 174
    if-nez v2, :cond_0

    const v3, 0x8b31

    goto :goto_1

    :cond_0
    const v3, 0x8b30

    :goto_1
    invoke-static {v3}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result v3

    .line 175
    if-nez v2, :cond_1

    move-object v4, p0

    goto :goto_2

    :cond_1
    move-object v4, p1

    :goto_2
    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 176
    invoke-static {v3}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 177
    invoke-static {v0, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 173
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 179
    :cond_2
    const-string p0, "p"

    invoke-static {v0, v1, p0}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    .line 180
    invoke-static {v0}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 181
    const/4 p0, 0x1

    new-array p0, p0, [I

    .line 182
    const p1, 0x8b82

    invoke-static {v0, p1, p0, v1}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 183
    aget p0, p0, v1

    if-eqz p0, :cond_3

    .line 184
    return v0

    .line 183
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shader "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static texture(I)I
    .locals 4

    .line 187
    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 188
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 189
    aget v0, v1, v2

    invoke-static {p0, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 190
    const/16 v0, 0x2801

    const/16 v3, 0x2601

    invoke-static {p0, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 191
    const/16 v0, 0x2800

    invoke-static {p0, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 192
    const/16 v0, 0x2802

    const v3, 0x812f

    invoke-static {p0, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 193
    const/16 v0, 0x2803

    invoke-static {p0, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 194
    aget p0, v1, v2

    return p0
.end method

.method private textures(Lcom/veil/rear/ShellFrame;Landroid/graphics/Point;)V
    .locals 2

    .line 197
    const v0, 0x8d65

    invoke-static {v0}, Lcom/veil/rear/RearRecorder;->texture(I)I

    move-result v0

    iput v0, p0, Lcom/veil/rear/RearRecorder;->screenTexture:I

    .line 198
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/veil/rear/RearRecorder;->screenTexture:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/veil/rear/RearRecorder;->source:Landroid/graphics/SurfaceTexture;

    .line 199
    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->source:Landroid/graphics/SurfaceTexture;

    iget v1, p2, Landroid/graphics/Point;->x:I

    iget p2, p2, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v1, p2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 200
    new-instance p2, Landroid/view/Surface;

    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->source:Landroid/graphics/SurfaceTexture;

    invoke-direct {p2, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p2, p0, Lcom/veil/rear/RearRecorder;->sourceSurface:Landroid/view/Surface;

    .line 201
    const/4 p2, 0x0

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, p2

    :goto_0
    iput-boolean v0, p0, Lcom/veil/rear/RearRecorder;->framed:Z

    .line 202
    iget-boolean v0, p0, Lcom/veil/rear/RearRecorder;->framed:Z

    if-eqz v0, :cond_1

    .line 203
    const/16 v0, 0xde1

    invoke-static {v0}, Lcom/veil/rear/RearRecorder;->texture(I)I

    move-result v1

    iput v1, p0, Lcom/veil/rear/RearRecorder;->shellTexture:I

    .line 204
    iget-object p1, p1, Lcom/veil/rear/ShellFrame;->picture:Landroid/graphics/Bitmap;

    .line 205
    invoke-static {v0, p2, p1, p2}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 207
    :cond_1
    iget-object p1, p0, Lcom/veil/rear/RearRecorder;->source:Landroid/graphics/SurfaceTexture;

    new-instance p2, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lcom/veil/rear/RearRecorder$$ExternalSyntheticLambda4;-><init>(Lcom/veil/rear/RearRecorder;)V

    iget-object v0, p0, Lcom/veil/rear/RearRecorder;->handler:Landroid/os/Handler;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V

    .line 208
    return-void
.end method


# virtual methods
.method synthetic lambda$end$4$com-veil-rear-RearRecorder()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 266
    invoke-direct {p0}, Lcom/veil/rear/RearRecorder;->frame()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/RearRecorder;->ended:Z

    iget-boolean v1, p0, Lcom/veil/rear/RearRecorder;->filmed:Z

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lcom/veil/rear/RearRecorder;->drain(Z)V

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "the rear display gave no picture"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method synthetic lambda$new$1$com-veil-rear-RearRecorder(Lcom/veil/rear/ShellFrame;Landroid/graphics/Point;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    invoke-direct {p0}, Lcom/veil/rear/RearRecorder;->open()V

    invoke-direct {p0, p1, p2}, Lcom/veil/rear/RearRecorder;->textures(Lcom/veil/rear/ShellFrame;Landroid/graphics/Point;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method synthetic lambda$textures$3$com-veil-rear-RearRecorder(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 207
    iget-boolean p1, p0, Lcom/veil/rear/RearRecorder;->ended:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/veil/rear/RearRecorder;->filmed:Z

    invoke-direct {p0}, Lcom/veil/rear/RearRecorder;->frame()V

    :cond_0
    return-void
.end method
