.class final Lcom/veil/rear/CastGpuView;
.super Landroid/opengl/GLSurfaceView;
.source "CastGpuView.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/CastGpuView$Listener;
    }
.end annotation


# static fields
.field private static final MARK_H:I = 0xa0

.field private static final MARK_W:I = 0x30


# instance fields
.field private away:Z

.field volatile frames:J

.field private volatile geometry:[F

.field private hasFrame:Z

.field private haveProbe:Z

.field private volatile held:Z

.field private lastLook:J

.field private lastProbe:J

.field private lastStamp:J

.field private final listener:Lcom/veil/rear/CastGpuView$Listener;

.field private looksSame:I

.field private markFramebuffer:I

.field private markFrom:F

.field private final markPixels:Ljava/nio/ByteBuffer;

.field private markProgram:I

.field private observedTap:J

.field private onScroll:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private outputHeight:I

.field private outputWidth:I

.field private volatile pageTapAt:J

.field private paletteFramebuffer:I

.field private paletteIndex:I

.field private paletteProgram:I

.field private paletteReady:Z

.field private final paletteTextures:[I

.field private final previousProbe:[B

.field private final probe:Ljava/nio/ByteBuffer;

.field private producer:Landroid/view/Surface;

.field private program:I

.field private final quad:Ljava/nio/FloatBuffer;

.field private final redraw:Ljava/lang/Runnable;

.field private settleUntil:J

.field private final sourceHeight:I

.field private final sourceWidth:I

.field private stableProbes:I

.field private volatile surfaceActive:Z

.field private volatile texture:Landroid/graphics/SurfaceTexture;

.field private textureId:I

.field private top:[B

.field private final transform:[F

.field private waitingForPage:Z


# direct methods
.method public static synthetic $r8$lambda$3nbo3dN5KsXJQUtysIuTidDA9e8(Lcom/veil/rear/CastGpuView;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/CastGpuView;->releaseInput()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;IILcom/veil/rear/CastGpuView$Listener;)V
    .locals 1

    .line 148
    invoke-direct {p0, p1}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    .line 19
    const/16 p1, 0x20

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 20
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p1

    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->quad:Ljava/nio/FloatBuffer;

    .line 22
    const/16 p1, 0xa

    new-array p1, p1, [F

    fill-array-data p1, :array_1

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->geometry:[F

    .line 31
    const/4 p1, 0x3

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->paletteTextures:[I

    .line 36
    const/16 p1, 0x100

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/veil/rear/CastGpuView;->probe:Ljava/nio/ByteBuffer;

    .line 37
    new-array p1, p1, [B

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->previousProbe:[B

    .line 52
    const/16 p1, 0x7800

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->markPixels:Ljava/nio/ByteBuffer;

    .line 145
    const/16 p1, 0x10

    new-array p1, p1, [F

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->transform:[F

    .line 357
    new-instance p1, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda11;

    invoke-direct {p1, p0}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda11;-><init>(Lcom/veil/rear/CastGpuView;)V

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->redraw:Ljava/lang/Runnable;

    .line 149
    iput p2, p0, Lcom/veil/rear/CastGpuView;->sourceWidth:I

    .line 150
    iput p3, p0, Lcom/veil/rear/CastGpuView;->sourceHeight:I

    .line 151
    iput-object p4, p0, Lcom/veil/rear/CastGpuView;->listener:Lcom/veil/rear/CastGpuView$Listener;

    .line 152
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/veil/rear/CastGpuView;->setEGLContextClientVersion(I)V

    .line 153
    invoke-virtual {p0, p0}, Lcom/veil/rear/CastGpuView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 154
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/veil/rear/CastGpuView;->setRenderMode(I)V

    .line 155
    return-void

    nop

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
    .end array-data
.end method

.method private drawQuad(I)V
    .locals 7

    .line 350
    const-string v0, "pos"

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    .line 351
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->quad:Ljava/nio/FloatBuffer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/FloatBuffer;

    .line 352
    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 353
    const/4 v5, 0x0

    iget-object v6, p0, Lcom/veil/rear/CastGpuView;->quad:Ljava/nio/FloatBuffer;

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 354
    const/4 p1, 0x5

    const/4 v1, 0x4

    invoke-static {p1, v0, v1}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 355
    return-void
.end method

.method private initMark()V
    .locals 14

    .line 120
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/CastGpuView;->top:[B

    .line 121
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v0

    iput v0, p0, Lcom/veil/rear/CastGpuView;->markProgram:I

    .line 122
    iget v0, p0, Lcom/veil/rear/CastGpuView;->markProgram:I

    const v1, 0x8b31

    const-string v2, "attribute vec2 pos; varying vec2 point; void main(){gl_Position=vec4(pos,0.,1.);point=(pos+1.)*.5;}"

    invoke-static {v1, v2}, Lcom/veil/rear/CastGpuView;->shader(ILjava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 124
    iget v0, p0, Lcom/veil/rear/CastGpuView;->markProgram:I

    const v1, 0x8b30

    const-string v2, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES image; uniform mat4 transform; uniform float part; varying vec2 point;void main(){gl_FragColor=vec4(texture2D(image,(transform*vec4(point.x,point.y*part,0.,1.)).xy).rgb,1.);}"

    invoke-static {v1, v2}, Lcom/veil/rear/CastGpuView;->shader(ILjava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 128
    iget v0, p0, Lcom/veil/rear/CastGpuView;->markProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 129
    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 130
    iget v2, p0, Lcom/veil/rear/CastGpuView;->markProgram:I

    const v3, 0x8b82

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 131
    aget v2, v1, v4

    if-eqz v2, :cond_0

    .line 132
    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 133
    const v2, 0x84c1

    invoke-static {v2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 134
    aget v2, v1, v4

    const/16 v3, 0xde1

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 135
    const/16 v12, 0x1401

    const/4 v13, 0x0

    const/16 v5, 0xde1

    const/4 v6, 0x0

    const/16 v7, 0x1908

    const/16 v8, 0x30

    const/16 v9, 0xa0

    const/4 v10, 0x0

    const/16 v11, 0x1908

    invoke-static/range {v5 .. v13}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 136
    const/16 v2, 0x2801

    const/16 v5, 0x2600

    invoke-static {v3, v2, v5}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 137
    aget v2, v1, v4

    .line 138
    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 139
    aget v0, v1, v4

    iput v0, p0, Lcom/veil/rear/CastGpuView;->markFramebuffer:I

    .line 140
    iget v0, p0, Lcom/veil/rear/CastGpuView;->markFramebuffer:I

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 141
    const v0, 0x8ce0

    invoke-static {v1, v0, v3, v2, v4}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 142
    invoke-static {v1, v4}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 143
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 144
    return-void

    .line 131
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Lcom/veil/rear/CastGpuView;->markProgram:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private initPalette()V
    .locals 18

    .line 225
    move-object/from16 v0, p0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/veil/rear/CastGpuView;->paletteReady:Z

    .line 226
    iput v1, v0, Lcom/veil/rear/CastGpuView;->paletteIndex:I

    .line 227
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    iput v2, v0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    .line 228
    iget v2, v0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    const v3, 0x8b31

    const-string v4, "attribute vec2 pos; varying float row; void main(){gl_Position=vec4(pos,0.,1.);row=(1.-pos.y)*.5;}"

    invoke-static {v3, v4}, Lcom/veil/rear/CastGpuView;->shader(ILjava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 230
    iget v2, v0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    const v3, 0x8b30

    const-string v4, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nvarying float row; uniform samplerExternalOES image; uniform sampler2D previous;uniform mat4 transform; uniform vec4 source; uniform float blend; uniform vec2 cut;vec3 at(float y){y=clamp(y,0.,1.-cut.y);y+=step(cut.x,y)*cut.y;return texture2D(image,(transform*vec4(source.x,1.-clamp(y,0.,1.),0.,1.)).xy).rgb;}void main(){vec3 base=vec3(0.),ambient=vec3(0.);for(int i=0;i<12;i++)base+=at((float(i)+.5)/12.);float y=(row*source.y-source.z)/source.w;for(int j=-4;j<=4;j++)ambient+=at(y+float(j)*.033);vec3 next=mix(base/12.,ambient/9.,.28);vec3 old=texture2D(previous,vec2(.5,1.-row)).rgb;gl_FragColor=vec4(mix(old,next,blend),1.);}"

    invoke-static {v3, v4}, Lcom/veil/rear/CastGpuView;->shader(ILjava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 242
    iget v2, v0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 243
    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 244
    iget v4, v0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    const v5, 0x8b82

    invoke-static {v4, v5, v3, v1}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 245
    aget v4, v3, v1

    if-eqz v4, :cond_1

    .line 246
    iget-object v4, v0, Lcom/veil/rear/CastGpuView;->paletteTextures:[I

    array-length v4, v4

    iget-object v5, v0, Lcom/veil/rear/CastGpuView;->paletteTextures:[I

    invoke-static {v4, v5, v1}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 247
    iget-object v4, v0, Lcom/veil/rear/CastGpuView;->paletteTextures:[I

    array-length v5, v4

    move v6, v1

    :goto_0
    if-ge v6, v5, :cond_0

    aget v7, v4, v6

    .line 248
    const/16 v8, 0xde1

    invoke-static {v8, v7}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 249
    const/16 v16, 0x1401

    const/16 v17, 0x0

    const/16 v9, 0xde1

    const/4 v10, 0x0

    const/16 v11, 0x1908

    const/4 v12, 0x1

    const/16 v13, 0x40

    const/4 v14, 0x0

    const/16 v15, 0x1908

    invoke-static/range {v9 .. v17}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 250
    const/16 v7, 0x2801

    const/16 v9, 0x2601

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 251
    const/16 v7, 0x2800

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 252
    const/16 v7, 0x2802

    const v9, 0x812f

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 253
    const/16 v7, 0x2803

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 247
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 255
    :cond_0
    invoke-static {v2, v3, v1}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 256
    aget v1, v3, v1

    iput v1, v0, Lcom/veil/rear/CastGpuView;->paletteFramebuffer:I

    .line 257
    return-void

    .line 245
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    iget v0, v0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private keepLooking()V
    .locals 1

    .line 79
    new-instance v0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda5;-><init>(Lcom/veil/rear/CastGpuView;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGpuView;->queueEvent(Ljava/lang/Runnable;)V

    .line 80
    invoke-virtual {p0}, Lcom/veil/rear/CastGpuView;->requestRender()V

    .line 81
    return-void
.end method

.method static synthetic lambda$lookAtScroll$4(Ljava/util/function/Consumer;)V
    .locals 1

    .line 98
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$lookAtScroll$5(Ljava/util/function/Consumer;)V
    .locals 1

    .line 99
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private lookAtScroll()V
    .locals 11

    .line 83
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 84
    iget-object v2, p0, Lcom/veil/rear/CastGpuView;->onScroll:Ljava/util/function/Consumer;

    .line 85
    if-eqz v2, :cond_8

    iget-object v3, p0, Lcom/veil/rear/CastGpuView;->top:[B

    if-eqz v3, :cond_8

    iget-wide v3, p0, Lcom/veil/rear/CastGpuView;->lastLook:J

    sub-long v3, v0, v3

    iget-boolean v5, p0, Lcom/veil/rear/CastGpuView;->away:Z

    if-eqz v5, :cond_0

    const/16 v5, 0x78

    goto :goto_0

    :cond_0
    const/16 v5, 0x28

    :goto_0
    int-to-long v5, v5

    cmp-long v3, v3, v5

    if-gez v3, :cond_1

    goto/16 :goto_5

    .line 86
    :cond_1
    iput-wide v0, p0, Lcom/veil/rear/CastGpuView;->lastLook:J

    .line 87
    invoke-direct {p0}, Lcom/veil/rear/CastGpuView;->mark()[B

    move-result-object v0

    .line 88
    nop

    .line 89
    const/4 v1, 0x0

    move v3, v1

    move v4, v3

    :goto_1
    array-length v5, v0

    const/4 v6, 0x3

    if-ge v3, v5, :cond_4

    .line 90
    nop

    .line 91
    move v5, v1

    move v7, v5

    :goto_2
    if-ge v5, v6, :cond_2

    add-int v8, v3, v5

    aget-byte v9, v0, v8

    and-int/lit16 v9, v9, 0xff

    iget-object v10, p0, Lcom/veil/rear/CastGpuView;->top:[B

    aget-byte v8, v10, v8

    and-int/lit16 v8, v8, 0xff

    sub-int/2addr v9, v8

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 92
    :cond_2
    const/16 v5, 0x1c

    if-le v7, v5, :cond_3

    add-int/lit8 v4, v4, 0x1

    .line 89
    :cond_3
    add-int/lit8 v3, v3, 0x4

    goto :goto_1

    .line 94
    :cond_4
    int-to-float v0, v4

    const/high16 v3, 0x45f00000    # 7680.0f

    div-float/2addr v0, v3

    .line 97
    const v3, 0x3c75c28f    # 0.015f

    cmpg-float v3, v0, v3

    const/4 v4, 0x1

    if-gez v3, :cond_5

    iget v3, p0, Lcom/veil/rear/CastGpuView;->looksSame:I

    add-int/2addr v3, v4

    goto :goto_3

    :cond_5
    move v3, v1

    :goto_3
    iput v3, p0, Lcom/veil/rear/CastGpuView;->looksSame:I

    .line 98
    iget-boolean v3, p0, Lcom/veil/rear/CastGpuView;->away:Z

    if-nez v3, :cond_6

    const v3, 0x3cf5c28f    # 0.03f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_6

    iput-boolean v4, p0, Lcom/veil/rear/CastGpuView;->away:Z

    new-instance v0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda1;

    invoke-direct {v0, v2}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Consumer;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGpuView;->post(Ljava/lang/Runnable;)Z

    goto :goto_4

    .line 99
    :cond_6
    iget-boolean v0, p0, Lcom/veil/rear/CastGpuView;->held:Z

    if-nez v0, :cond_7

    iget v0, p0, Lcom/veil/rear/CastGpuView;->looksSame:I

    if-lt v0, v6, :cond_7

    iput-boolean v1, p0, Lcom/veil/rear/CastGpuView;->away:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/CastGpuView;->onScroll:Ljava/util/function/Consumer;

    new-instance v0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda2;

    invoke-direct {v0, v2}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/Consumer;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGpuView;->post(Ljava/lang/Runnable;)Z

    .line 100
    :cond_7
    :goto_4
    return-void

    .line 85
    :cond_8
    :goto_5
    return-void
.end method

.method private mark()[B
    .locals 11

    .line 102
    iget v0, p0, Lcom/veil/rear/CastGpuView;->markFramebuffer:I

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 103
    const/16 v0, 0x30

    const/16 v2, 0xa0

    const/4 v3, 0x0

    invoke-static {v3, v3, v0, v2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 104
    iget v0, p0, Lcom/veil/rear/CastGpuView;->markProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 105
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 106
    const v0, 0x8d65

    iget v2, p0, Lcom/veil/rear/CastGpuView;->textureId:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 107
    iget v0, p0, Lcom/veil/rear/CastGpuView;->markProgram:I

    const-string v2, "transform"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    iget-object v4, p0, Lcom/veil/rear/CastGpuView;->transform:[F

    invoke-static {v0, v2, v3, v4, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 108
    iget v0, p0, Lcom/veil/rear/CastGpuView;->markProgram:I

    const-string v2, "part"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    iget v4, p0, Lcom/veil/rear/CastGpuView;->markFrom:F

    sub-float/2addr v2, v4

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 109
    iget v0, p0, Lcom/veil/rear/CastGpuView;->markProgram:I

    invoke-direct {p0, v0}, Lcom/veil/rear/CastGpuView;->drawQuad(I)V

    .line 110
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->markPixels:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 111
    const/16 v9, 0x1401

    iget-object v10, p0, Lcom/veil/rear/CastGpuView;->markPixels:Ljava/nio/ByteBuffer;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x30

    const/16 v7, 0xa0

    const/16 v8, 0x1908

    invoke-static/range {v4 .. v10}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 112
    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 113
    iget v0, p0, Lcom/veil/rear/CastGpuView;->outputWidth:I

    iget v1, p0, Lcom/veil/rear/CastGpuView;->outputHeight:I

    invoke-static {v3, v3, v0, v1}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 114
    const/16 v0, 0x7800

    new-array v0, v0, [B

    .line 115
    iget-object v1, p0, Lcom/veil/rear/CastGpuView;->markPixels:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 116
    iget-object v1, p0, Lcom/veil/rear/CastGpuView;->markPixels:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 117
    return-object v0
.end method

.method private releaseInput()V
    .locals 3

    .line 389
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/CastGpuView;->hasFrame:Z

    .line 390
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->producer:Landroid/view/Surface;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 391
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->producer:Landroid/view/Surface;

    .line 392
    iput-object v1, p0, Lcom/veil/rear/CastGpuView;->producer:Landroid/view/Surface;

    .line 393
    new-instance v2, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda7;-><init>(Lcom/veil/rear/CastGpuView;Landroid/view/Surface;)V

    invoke-virtual {p0, v2}, Lcom/veil/rear/CastGpuView;->post(Ljava/lang/Runnable;)Z

    .line 395
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    .line 396
    if-eqz v0, :cond_1

    .line 397
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 398
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 399
    :goto_1
    iput-object v1, p0, Lcom/veil/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    .line 401
    :cond_1
    return-void
.end method

.method private renderPalette([FIF)V
    .locals 8

    .line 260
    iget v0, p0, Lcom/veil/rear/CastGpuView;->paletteFramebuffer:I

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 261
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->paletteTextures:[I

    aget p2, v0, p2

    const v0, 0x8ce0

    const/16 v2, 0xde1

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, p2, v3}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 263
    const/16 p2, 0x40

    const/4 v0, 0x1

    invoke-static {v3, v3, v0, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 264
    iget p2, p0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 265
    const p2, 0x84c0

    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 266
    const p2, 0x8d65

    iget v4, p0, Lcom/veil/rear/CastGpuView;->textureId:I

    invoke-static {p2, v4}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 267
    const p2, 0x84c1

    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 268
    iget-object p2, p0, Lcom/veil/rear/CastGpuView;->paletteTextures:[I

    iget v4, p0, Lcom/veil/rear/CastGpuView;->paletteIndex:I

    aget p2, p2, v4

    invoke-static {v2, p2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 269
    iget p2, p0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    const-string v2, "previous"

    invoke-static {p2, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p2

    invoke-static {p2, v0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 270
    aget p2, p1, v3

    const/4 v2, 0x4

    aget v2, p1, v2

    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    aget v2, p1, v3

    sub-float/2addr p2, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr p2, v2

    const/4 v2, 0x2

    aget v2, p1, v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr p2, v2

    .line 271
    iget v2, p0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    const-string v5, "source"

    invoke-static {v2, v5}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    iget v5, p0, Lcom/veil/rear/CastGpuView;->outputHeight:I

    int-to-float v5, v5

    aget v6, p1, v0

    const/4 v7, 0x3

    aget v7, p1, v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v2, p2, v5, v6, v4}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    .line 272
    iget p2, p0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    const-string v2, "blend"

    invoke-static {p2, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p2

    invoke-static {p2, p3}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 273
    iget p2, p0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    const-string p3, "cut"

    invoke-static {p2, p3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p2

    const/16 p3, 0x8

    aget p3, p1, p3

    const/16 v2, 0x9

    aget p1, p1, v2

    invoke-static {p2, p3, p1}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 274
    iget p1, p0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    const-string p2, "transform"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iget-object p2, p0, Lcom/veil/rear/CastGpuView;->transform:[F

    invoke-static {p1, v0, v3, p2, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 275
    iget p1, p0, Lcom/veil/rear/CastGpuView;->paletteProgram:I

    invoke-direct {p0, p1}, Lcom/veil/rear/CastGpuView;->drawQuad(I)V

    .line 277
    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 278
    iget p1, p0, Lcom/veil/rear/CastGpuView;->outputWidth:I

    iget p2, p0, Lcom/veil/rear/CastGpuView;->outputHeight:I

    invoke-static {v3, v3, p1, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 279
    return-void
.end method

.method private static shader(ILjava/lang/String;)I
    .locals 2

    .line 163
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 164
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 165
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 166
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 167
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 168
    aget p1, p1, v1

    if-eqz p1, :cond_0

    .line 169
    return p0

    .line 168
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {p0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private take(Landroid/graphics/SurfaceTexture;Z)V
    .locals 5

    .line 362
    const-string v0, "LynkCast"

    iget-boolean v1, p0, Lcom/veil/rear/CastGpuView;->surfaceActive:Z

    if-eqz v1, :cond_3

    if-eqz p1, :cond_3

    iget-object v1, p0, Lcom/veil/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    if-eq v1, p1, :cond_0

    goto :goto_0

    .line 364
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->updateTexImage()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 368
    nop

    .line 369
    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v1

    .line 370
    if-eqz p2, :cond_1

    iget-wide v3, p0, Lcom/veil/rear/CastGpuView;->lastStamp:J

    cmp-long v3, v1, v3

    if-nez v3, :cond_1

    return-void

    .line 371
    :cond_1
    if-eqz p2, :cond_2

    const-string p2, "took a picture nobody announced"

    invoke-static {v0, p2}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    :cond_2
    iput-wide v1, p0, Lcom/veil/rear/CastGpuView;->lastStamp:J

    .line 373
    iget-object p2, p0, Lcom/veil/rear/CastGpuView;->transform:[F

    invoke-virtual {p1, p2}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 374
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/veil/rear/CastGpuView;->hasFrame:Z

    .line 375
    iget-wide p1, p0, Lcom/veil/rear/CastGpuView;->frames:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/veil/rear/CastGpuView;->frames:J

    .line 376
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    const-wide/16 v0, 0x1c2

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/veil/rear/CastGpuView;->settleUntil:J

    .line 377
    return-void

    .line 365
    :catch_0
    move-exception p1

    .line 366
    const-string p2, "frame update skipped"

    invoke-static {v0, p2, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 367
    return-void

    .line 362
    :cond_3
    :goto_0
    return-void
.end method

.method private updatePalette([F)V
    .locals 19

    .line 282
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 283
    iget-wide v4, v0, Lcom/veil/rear/CastGpuView;->pageTapAt:J

    .line 284
    iget-wide v6, v0, Lcom/veil/rear/CastGpuView;->observedTap:J

    cmp-long v6, v4, v6

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    .line 285
    iput-wide v4, v0, Lcom/veil/rear/CastGpuView;->observedTap:J

    .line 286
    iget-boolean v6, v0, Lcom/veil/rear/CastGpuView;->paletteReady:Z

    iput-boolean v6, v0, Lcom/veil/rear/CastGpuView;->waitingForPage:Z

    .line 287
    iput v7, v0, Lcom/veil/rear/CastGpuView;->stableProbes:I

    .line 288
    iput-boolean v7, v0, Lcom/veil/rear/CastGpuView;->haveProbe:Z

    .line 289
    const-wide/16 v8, 0x0

    iput-wide v8, v0, Lcom/veil/rear/CastGpuView;->lastProbe:J

    .line 291
    :cond_0
    iget-boolean v6, v0, Lcom/veil/rear/CastGpuView;->waitingForPage:Z

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x1

    if-eqz v6, :cond_8

    .line 292
    iget-wide v10, v0, Lcom/veil/rear/CastGpuView;->lastProbe:J

    sub-long v10, v2, v10

    const-wide/16 v12, 0x55

    cmp-long v6, v10, v12

    const/4 v10, 0x3

    if-ltz v6, :cond_4

    .line 293
    iput-wide v2, v0, Lcom/veil/rear/CastGpuView;->lastProbe:J

    .line 294
    const/4 v6, 0x2

    invoke-direct {v0, v1, v6, v8}, Lcom/veil/rear/CastGpuView;->renderPalette([FIF)V

    .line 295
    iget v6, v0, Lcom/veil/rear/CastGpuView;->paletteFramebuffer:I

    const v11, 0x8d40

    invoke-static {v11, v6}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 296
    iget-object v6, v0, Lcom/veil/rear/CastGpuView;->probe:Ljava/nio/ByteBuffer;

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 297
    const/16 v17, 0x1401

    iget-object v6, v0, Lcom/veil/rear/CastGpuView;->probe:Ljava/nio/ByteBuffer;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/16 v15, 0x40

    const/16 v16, 0x1908

    move-object/from16 v18, v6

    invoke-static/range {v12 .. v18}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 298
    invoke-static {v11, v7}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 299
    nop

    .line 300
    move v6, v7

    move v11, v6

    :goto_0
    iget-object v12, v0, Lcom/veil/rear/CastGpuView;->previousProbe:[B

    array-length v12, v12

    if-ge v6, v12, :cond_2

    .line 301
    iget-object v12, v0, Lcom/veil/rear/CastGpuView;->probe:Ljava/nio/ByteBuffer;

    invoke-virtual {v12, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v12

    .line 302
    rem-int/lit8 v13, v6, 0x4

    if-eq v13, v10, :cond_1

    and-int/lit16 v13, v12, 0xff

    iget-object v14, v0, Lcom/veil/rear/CastGpuView;->previousProbe:[B

    aget-byte v14, v14, v6

    and-int/lit16 v14, v14, 0xff

    sub-int/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    add-int/2addr v11, v13

    .line 303
    :cond_1
    iget-object v13, v0, Lcom/veil/rear/CastGpuView;->previousProbe:[B

    aput-byte v12, v13, v6

    .line 300
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 305
    :cond_2
    iget-boolean v6, v0, Lcom/veil/rear/CastGpuView;->haveProbe:Z

    if-eqz v6, :cond_3

    const/16 v6, 0x180

    if-ge v11, v6, :cond_3

    iget v6, v0, Lcom/veil/rear/CastGpuView;->stableProbes:I

    add-int/2addr v6, v9

    goto :goto_1

    :cond_3
    move v6, v7

    :goto_1
    iput v6, v0, Lcom/veil/rear/CastGpuView;->stableProbes:I

    .line 306
    iput-boolean v9, v0, Lcom/veil/rear/CastGpuView;->haveProbe:Z

    .line 308
    :cond_4
    sub-long v4, v2, v4

    const-wide/16 v11, 0x1c2

    cmp-long v6, v4, v11

    if-ltz v6, :cond_5

    iget v6, v0, Lcom/veil/rear/CastGpuView;->stableProbes:I

    if-ge v6, v10, :cond_6

    :cond_5
    const-wide/16 v10, 0x640

    cmp-long v4, v4, v10

    if-ltz v4, :cond_7

    .line 309
    :cond_6
    iput-boolean v7, v0, Lcom/veil/rear/CastGpuView;->waitingForPage:Z

    .line 310
    const-wide/16 v4, 0x28a

    add-long/2addr v2, v4

    iput-wide v2, v0, Lcom/veil/rear/CastGpuView;->settleUntil:J

    goto :goto_2

    .line 311
    :cond_7
    return-void

    .line 313
    :cond_8
    :goto_2
    iget v2, v0, Lcom/veil/rear/CastGpuView;->paletteIndex:I

    rsub-int/lit8 v2, v2, 0x1

    .line 314
    iget-boolean v3, v0, Lcom/veil/rear/CastGpuView;->paletteReady:Z

    if-eqz v3, :cond_9

    const v8, 0x3de147ae    # 0.11f

    :cond_9
    invoke-direct {v0, v1, v2, v8}, Lcom/veil/rear/CastGpuView;->renderPalette([FIF)V

    .line 315
    iput v2, v0, Lcom/veil/rear/CastGpuView;->paletteIndex:I

    .line 316
    iput-boolean v9, v0, Lcom/veil/rear/CastGpuView;->paletteReady:Z

    .line 317
    return-void
.end method


# virtual methods
.method geometry([F)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->geometry:[F

    .line 159
    invoke-virtual {p0}, Lcom/veil/rear/CastGpuView;->requestRender()V

    .line 160
    return-void
.end method

.method held(Z)V
    .locals 0

    .line 62
    iput-boolean p1, p0, Lcom/veil/rear/CastGpuView;->held:Z

    .line 63
    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/veil/rear/CastGpuView;->keepLooking()V

    .line 64
    :cond_0
    return-void
.end method

.method holdForPageChange()V
    .locals 2

    .line 40
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/veil/rear/CastGpuView;->pageTapAt:J

    .line 41
    invoke-virtual {p0}, Lcom/veil/rear/CastGpuView;->requestRender()V

    .line 42
    return-void
.end method

.method synthetic lambda$keepLooking$3$com-veil-rear-CastGpuView()V
    .locals 6

    .line 79
    iget-wide v0, p0, Lcom/veil/rear/CastGpuView;->settleUntil:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x2bc

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/veil/rear/CastGpuView;->settleUntil:J

    return-void
.end method

.method synthetic lambda$lookForFrame$9$com-veil-rear-CastGpuView()V
    .locals 2

    .line 384
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/CastGpuView;->take(Landroid/graphics/SurfaceTexture;Z)V

    return-void
.end method

.method synthetic lambda$onSurfaceCreated$6$com-veil-rear-CastGpuView(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 216
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/veil/rear/CastGpuView;->take(Landroid/graphics/SurfaceTexture;Z)V

    return-void
.end method

.method synthetic lambda$onSurfaceCreated$7$com-veil-rear-CastGpuView(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 215
    iget-boolean v0, p0, Lcom/veil/rear/CastGpuView;->surfaceActive:Z

    if-nez v0, :cond_0

    return-void

    .line 216
    :cond_0
    new-instance v0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda10;-><init>(Lcom/veil/rear/CastGpuView;Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGpuView;->queueEvent(Ljava/lang/Runnable;)V

    .line 217
    iget-boolean p1, p0, Lcom/veil/rear/CastGpuView;->surfaceActive:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/veil/rear/CastGpuView;->requestRender()V

    .line 218
    :cond_1
    return-void
.end method

.method synthetic lambda$onSurfaceCreated$8$com-veil-rear-CastGpuView(Landroid/view/Surface;)V
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->listener:Lcom/veil/rear/CastGpuView$Listener;

    invoke-interface {v0, p1}, Lcom/veil/rear/CastGpuView$Listener;->ready(Landroid/view/Surface;)V

    return-void
.end method

.method synthetic lambda$releaseInput$10$com-veil-rear-CastGpuView(Landroid/view/Surface;)V
    .locals 1

    .line 393
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->listener:Lcom/veil/rear/CastGpuView$Listener;

    invoke-interface {v0, p1}, Lcom/veil/rear/CastGpuView$Listener;->gone(Landroid/view/Surface;)V

    invoke-virtual {p1}, Landroid/view/Surface;->release()V

    return-void
.end method

.method synthetic lambda$rememberTop$0$com-veil-rear-CastGpuView(F)V
    .locals 1

    .line 66
    iget-boolean v0, p0, Lcom/veil/rear/CastGpuView;->hasFrame:Z

    if-eqz v0, :cond_0

    iput p1, p0, Lcom/veil/rear/CastGpuView;->markFrom:F

    invoke-direct {p0}, Lcom/veil/rear/CastGpuView;->mark()[B

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->top:[B

    :cond_0
    return-void
.end method

.method synthetic lambda$topFrom$1$com-veil-rear-CastGpuView([BF)V
    .locals 0

    .line 71
    if-eqz p1, :cond_0

    iput p2, p0, Lcom/veil/rear/CastGpuView;->markFrom:F

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->top:[B

    :cond_0
    return-void
.end method

.method synthetic lambda$watchScroll$2$com-veil-rear-CastGpuView(Ljava/util/function/Consumer;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->onScroll:Ljava/util/function/Consumer;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/veil/rear/CastGpuView;->away:Z

    iput p1, p0, Lcom/veil/rear/CastGpuView;->looksSame:I

    return-void
.end method

.method lookForFrame()V
    .locals 1

    .line 383
    iget-boolean v0, p0, Lcom/veil/rear/CastGpuView;->surfaceActive:Z

    if-nez v0, :cond_0

    return-void

    .line 384
    :cond_0
    new-instance v0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda6;-><init>(Lcom/veil/rear/CastGpuView;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGpuView;->queueEvent(Ljava/lang/Runnable;)V

    .line 385
    invoke-virtual {p0}, Lcom/veil/rear/CastGpuView;->requestRender()V

    .line 386
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 404
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/CastGpuView;->surfaceActive:Z

    .line 405
    new-instance v0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/CastGpuView;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGpuView;->queueEvent(Ljava/lang/Runnable;)V

    .line 406
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onDetachedFromWindow()V

    .line 407
    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 5

    .line 326
    const/16 p1, 0x4000

    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    .line 327
    iget-boolean p1, p0, Lcom/veil/rear/CastGpuView;->hasFrame:Z

    if-nez p1, :cond_0

    return-void

    .line 328
    :cond_0
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->geometry:[F

    .line 329
    invoke-direct {p0}, Lcom/veil/rear/CastGpuView;->lookAtScroll()V

    .line 330
    invoke-direct {p0, p1}, Lcom/veil/rear/CastGpuView;->updatePalette([F)V

    .line 331
    iget v0, p0, Lcom/veil/rear/CastGpuView;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 332
    const v0, 0x84c1

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 333
    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->paletteTextures:[I

    iget v1, p0, Lcom/veil/rear/CastGpuView;->paletteIndex:I

    aget v0, v0, v1

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 334
    iget v0, p0, Lcom/veil/rear/CastGpuView;->program:I

    const-string v1, "palette"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 335
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 336
    const v0, 0x8d65

    iget v2, p0, Lcom/veil/rear/CastGpuView;->textureId:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 337
    iget v0, p0, Lcom/veil/rear/CastGpuView;->program:I

    const-string v2, "size"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iget v2, p0, Lcom/veil/rear/CastGpuView;->outputWidth:I

    int-to-float v2, v2

    iget v3, p0, Lcom/veil/rear/CastGpuView;->outputHeight:I

    int-to-float v3, v3

    invoke-static {v0, v2, v3}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 338
    iget v0, p0, Lcom/veil/rear/CastGpuView;->program:I

    const-string v2, "frame"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, v2}, Landroid/opengl/GLES20;->glUniform4fv(II[FI)V

    .line 339
    iget v0, p0, Lcom/veil/rear/CastGpuView;->program:I

    const-string v3, "clip"

    invoke-static {v0, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/4 v3, 0x4

    invoke-static {v0, v1, p1, v3}, Landroid/opengl/GLES20;->glUniform4fv(II[FI)V

    .line 340
    iget v0, p0, Lcom/veil/rear/CastGpuView;->program:I

    const-string v3, "cut"

    invoke-static {v0, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/16 v3, 0x8

    aget v3, p1, v3

    const/16 v4, 0x9

    aget p1, p1, v4

    invoke-static {v0, v3, p1}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 341
    iget p1, p0, Lcom/veil/rear/CastGpuView;->program:I

    const-string v0, "transform"

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/veil/rear/CastGpuView;->transform:[F

    invoke-static {p1, v1, v2, v0, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 342
    iget p1, p0, Lcom/veil/rear/CastGpuView;->program:I

    invoke-direct {p0, p1}, Lcom/veil/rear/CastGpuView;->drawQuad(I)V

    .line 343
    iget-boolean p1, p0, Lcom/veil/rear/CastGpuView;->waitingForPage:Z

    if-nez p1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/veil/rear/CastGpuView;->settleUntil:J

    cmp-long p1, v0, v2

    if-gez p1, :cond_3

    .line 344
    :cond_1
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->redraw:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/veil/rear/CastGpuView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 345
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->redraw:Ljava/lang/Runnable;

    iget-boolean v0, p0, Lcom/veil/rear/CastGpuView;->waitingForPage:Z

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x20

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0x10

    :goto_0
    invoke-virtual {p0, p1, v0, v1}, Lcom/veil/rear/CastGpuView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 347
    :cond_3
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 0

    .line 320
    iput p2, p0, Lcom/veil/rear/CastGpuView;->outputWidth:I

    .line 321
    iput p3, p0, Lcom/veil/rear/CastGpuView;->outputHeight:I

    .line 322
    const/4 p1, 0x0

    invoke-static {p1, p1, p2, p3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 323
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 3

    .line 173
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/veil/rear/CastGpuView;->surfaceActive:Z

    .line 174
    new-array p2, p1, [I

    .line 175
    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 176
    aget p2, p2, v0

    iput p2, p0, Lcom/veil/rear/CastGpuView;->textureId:I

    .line 177
    nop

    .line 178
    iget p2, p0, Lcom/veil/rear/CastGpuView;->textureId:I

    const v1, 0x8d65

    invoke-static {v1, p2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 179
    const/16 p2, 0x2801

    const/16 v2, 0x2601

    invoke-static {v1, p2, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 180
    const/16 p2, 0x2800

    invoke-static {v1, p2, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 181
    const/16 p2, 0x2802

    const v2, 0x812f

    invoke-static {v1, p2, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 182
    const/16 p2, 0x2803

    invoke-static {v1, p2, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 183
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result p2

    iput p2, p0, Lcom/veil/rear/CastGpuView;->program:I

    .line 184
    iget p2, p0, Lcom/veil/rear/CastGpuView;->program:I

    const v1, 0x8b31

    const-string v2, "attribute vec2 pos; varying vec2 point; void main(){gl_Position=vec4(pos,0.,1.);point=vec2((pos.x+1.)*.5,(1.-pos.y)*.5);}"

    invoke-static {v1, v2}, Lcom/veil/rear/CastGpuView;->shader(ILjava/lang/String;)I

    move-result v1

    invoke-static {p2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 186
    iget p2, p0, Lcom/veil/rear/CastGpuView;->program:I

    const v1, 0x8b30

    const-string v2, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES image; uniform sampler2D palette; uniform mat4 transform; uniform vec2 size;uniform vec4 frame,clip; varying vec2 point;uniform vec2 cut;vec3 raw(vec2 uv){return texture2D(image,(transform*vec4(uv.x,1.-uv.y,0.,1.)).xy).rgb;}vec3 readAt(vec2 uv){if(cut.y<=0.)return raw(uv);return mix(raw(uv),raw(vec2(uv.x,uv.y+cut.y)),smoothstep(cut.x-.004,cut.x+.004,uv.y));}void main(){vec2 p=point*size; vec2 uv=(p-frame.xy)/frame.zw;float edge=max(frame.x,clip.x);if(p.y<max(frame.y,clip.y)||p.y>=min(frame.y+frame.w*(1.-cut.y),clip.w)||p.x>=min(frame.x+frame.z,clip.z)){gl_FragColor=vec4(vec3(0.),1.);return;}if(p.x>=edge){gl_FragColor=vec4(readAt(uv),1.);return;}float u=(edge-frame.x+.5)/frame.z;float distance=edge-p.x;float blend=smoothstep(0.,min(85.,max(edge,1.)),distance);vec3 edgeColor=readAt(vec2(u,uv.y));vec3 ambient=texture2D(palette,vec2(.5,1.-point.y)).rgb;gl_FragColor=vec4(mix(edgeColor,ambient,blend),1.);}"

    invoke-static {v1, v2}, Lcom/veil/rear/CastGpuView;->shader(ILjava/lang/String;)I

    move-result v1

    invoke-static {p2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 205
    iget p2, p0, Lcom/veil/rear/CastGpuView;->program:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 206
    new-array p1, p1, [I

    .line 207
    iget p2, p0, Lcom/veil/rear/CastGpuView;->program:I

    const v1, 0x8b82

    invoke-static {p2, v1, p1, v0}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 208
    aget p1, p1, v0

    if-eqz p1, :cond_0

    .line 209
    invoke-direct {p0}, Lcom/veil/rear/CastGpuView;->initPalette()V

    .line 210
    invoke-direct {p0}, Lcom/veil/rear/CastGpuView;->initMark()V

    .line 211
    invoke-direct {p0}, Lcom/veil/rear/CastGpuView;->releaseInput()V

    .line 212
    new-instance p1, Landroid/graphics/SurfaceTexture;

    iget p2, p0, Lcom/veil/rear/CastGpuView;->textureId:I

    invoke-direct {p1, p2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    .line 213
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    iget p2, p0, Lcom/veil/rear/CastGpuView;->sourceWidth:I

    iget v0, p0, Lcom/veil/rear/CastGpuView;->sourceHeight:I

    invoke-virtual {p1, p2, v0}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 214
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    new-instance p2, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda8;-><init>(Lcom/veil/rear/CastGpuView;)V

    invoke-virtual {p1, p2}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 219
    new-instance p1, Landroid/view/Surface;

    iget-object p2, p0, Lcom/veil/rear/CastGpuView;->texture:Landroid/graphics/SurfaceTexture;

    invoke-direct {p1, p2}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p1, p0, Lcom/veil/rear/CastGpuView;->producer:Landroid/view/Surface;

    .line 220
    iget-object p1, p0, Lcom/veil/rear/CastGpuView;->producer:Landroid/view/Surface;

    .line 221
    new-instance p2, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda9;

    invoke-direct {p2, p0, p1}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda9;-><init>(Lcom/veil/rear/CastGpuView;Landroid/view/Surface;)V

    invoke-virtual {p0, p2}, Lcom/veil/rear/CastGpuView;->post(Ljava/lang/Runnable;)Z

    .line 222
    return-void

    .line 208
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    iget p2, p0, Lcom/veil/rear/CastGpuView;->program:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method rememberTop(F)V
    .locals 1

    .line 66
    new-instance v0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda12;-><init>(Lcom/veil/rear/CastGpuView;F)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGpuView;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method topFrom(Lcom/veil/rear/CastGpuView;)V
    .locals 2

    .line 69
    iget-object v0, p1, Lcom/veil/rear/CastGpuView;->top:[B

    .line 70
    iget p1, p1, Lcom/veil/rear/CastGpuView;->markFrom:F

    .line 71
    new-instance v1, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0, p1}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda4;-><init>(Lcom/veil/rear/CastGpuView;[BF)V

    invoke-virtual {p0, v1}, Lcom/veil/rear/CastGpuView;->queueEvent(Ljava/lang/Runnable;)V

    .line 72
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

    .line 75
    new-instance v0, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/veil/rear/CastGpuView$$ExternalSyntheticLambda3;-><init>(Lcom/veil/rear/CastGpuView;Ljava/util/function/Consumer;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGpuView;->queueEvent(Ljava/lang/Runnable;)V

    .line 76
    invoke-direct {p0}, Lcom/veil/rear/CastGpuView;->keepLooking()V

    .line 77
    return-void
.end method
