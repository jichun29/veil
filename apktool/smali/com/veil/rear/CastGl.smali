.class abstract Lcom/veil/rear/CastGl;
.super Ljava/lang/Object;
.source "CastGl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/CastGl$Listener;
    }
.end annotation


# static fields
.field private static final MARK_H:I = 0xa0

.field private static final MARK_W:I = 0x30


# instance fields
.field private away:Z

.field volatile cover:[F

.field volatile frames:J

.field private volatile geometry:[F

.field private hasFrame:Z

.field private haveProbe:Z

.field private volatile held:Z

.field private lastLook:J

.field private lastProbe:J

.field private lastStamp:J

.field private final listener:Lcom/veil/rear/CastGl$Listener;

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
.method public static synthetic $r8$lambda$KTxbPs04eHt58q_PWHwTS2WaW1Y(Lcom/veil/rear/CastGl;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/CastGl;->releaseInput()V

    return-void
.end method

.method constructor <init>(IILcom/veil/rear/CastGl$Listener;)V
    .locals 2

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const/16 v0, 0x20

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 24
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    const/16 v1, 0x8

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/veil/rear/CastGl;->quad:Ljava/nio/FloatBuffer;

    .line 26
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/veil/rear/CastGl;->geometry:[F

    .line 35
    const/4 v0, 0x3

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/veil/rear/CastGl;->paletteTextures:[I

    .line 40
    const/16 v0, 0x100

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/CastGl;->probe:Ljava/nio/ByteBuffer;

    .line 41
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/veil/rear/CastGl;->previousProbe:[B

    .line 56
    const/16 v0, 0x7800

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/veil/rear/CastGl;->markPixels:Ljava/nio/ByteBuffer;

    .line 149
    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/veil/rear/CastGl;->transform:[F

    .line 384
    new-instance v0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda10;-><init>(Lcom/veil/rear/CastGl;)V

    iput-object v0, p0, Lcom/veil/rear/CastGl;->redraw:Ljava/lang/Runnable;

    .line 152
    iput p1, p0, Lcom/veil/rear/CastGl;->sourceWidth:I

    .line 153
    iput p2, p0, Lcom/veil/rear/CastGl;->sourceHeight:I

    .line 154
    iput-object p3, p0, Lcom/veil/rear/CastGl;->listener:Lcom/veil/rear/CastGl$Listener;

    .line 155
    return-void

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

    .line 377
    const-string v0, "pos"

    invoke-static {p1, v0}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    .line 378
    iget-object p1, p0, Lcom/veil/rear/CastGl;->quad:Ljava/nio/FloatBuffer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/FloatBuffer;

    .line 379
    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 380
    const/4 v5, 0x0

    iget-object v6, p0, Lcom/veil/rear/CastGl;->quad:Ljava/nio/FloatBuffer;

    const/4 v2, 0x2

    const/16 v3, 0x1406

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 381
    const/4 p1, 0x5

    const/4 v1, 0x4

    invoke-static {p1, v0, v1}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 382
    return-void
.end method

.method private initMark()V
    .locals 14

    .line 124
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/CastGl;->top:[B

    .line 125
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v0

    iput v0, p0, Lcom/veil/rear/CastGl;->markProgram:I

    .line 126
    iget v0, p0, Lcom/veil/rear/CastGl;->markProgram:I

    const v1, 0x8b31

    const-string v2, "attribute vec2 pos; varying vec2 point; void main(){gl_Position=vec4(pos,0.,1.);point=(pos+1.)*.5;}"

    invoke-static {v1, v2}, Lcom/veil/rear/CastGl;->shader(ILjava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 128
    iget v0, p0, Lcom/veil/rear/CastGl;->markProgram:I

    const v1, 0x8b30

    const-string v2, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES image; uniform mat4 transform; uniform float part; varying vec2 point;void main(){gl_FragColor=vec4(texture2D(image,(transform*vec4(point.x,point.y*part,0.,1.)).xy).rgb,1.);}"

    invoke-static {v1, v2}, Lcom/veil/rear/CastGl;->shader(ILjava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 132
    iget v0, p0, Lcom/veil/rear/CastGl;->markProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 133
    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 134
    iget v2, p0, Lcom/veil/rear/CastGl;->markProgram:I

    const v3, 0x8b82

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 135
    aget v2, v1, v4

    if-eqz v2, :cond_0

    .line 136
    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 137
    const v2, 0x84c1

    invoke-static {v2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 138
    aget v2, v1, v4

    const/16 v3, 0xde1

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 139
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

    .line 140
    const/16 v2, 0x2801

    const/16 v5, 0x2600

    invoke-static {v3, v2, v5}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 141
    aget v2, v1, v4

    .line 142
    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 143
    aget v0, v1, v4

    iput v0, p0, Lcom/veil/rear/CastGl;->markFramebuffer:I

    .line 144
    iget v0, p0, Lcom/veil/rear/CastGl;->markFramebuffer:I

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 145
    const v0, 0x8ce0

    invoke-static {v1, v0, v3, v2, v4}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 146
    invoke-static {v1, v4}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 147
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 148
    return-void

    .line 135
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Lcom/veil/rear/CastGl;->markProgram:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private initPalette()V
    .locals 18

    .line 249
    move-object/from16 v0, p0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/veil/rear/CastGl;->paletteReady:Z

    .line 250
    iput v1, v0, Lcom/veil/rear/CastGl;->paletteIndex:I

    .line 251
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    iput v2, v0, Lcom/veil/rear/CastGl;->paletteProgram:I

    .line 252
    iget v2, v0, Lcom/veil/rear/CastGl;->paletteProgram:I

    const v3, 0x8b31

    const-string v4, "attribute vec2 pos; varying float row; void main(){gl_Position=vec4(pos,0.,1.);row=(1.-pos.y)*.5;}"

    invoke-static {v3, v4}, Lcom/veil/rear/CastGl;->shader(ILjava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 254
    iget v2, v0, Lcom/veil/rear/CastGl;->paletteProgram:I

    const v3, 0x8b30

    const-string v4, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nvarying float row; uniform samplerExternalOES image; uniform sampler2D previous;uniform mat4 transform; uniform vec4 source; uniform float blend; uniform vec2 cut;vec3 at(float y){y=clamp(y,0.,1.-cut.y);y+=step(cut.x,y)*cut.y;return texture2D(image,(transform*vec4(source.x,1.-clamp(y,0.,1.),0.,1.)).xy).rgb;}void main(){vec3 base=vec3(0.),ambient=vec3(0.);for(int i=0;i<12;i++)base+=at((float(i)+.5)/12.);float y=(row*source.y-source.z)/source.w;for(int j=-4;j<=4;j++)ambient+=at(y+float(j)*.033);vec3 next=mix(base/12.,ambient/9.,.28);vec3 old=texture2D(previous,vec2(.5,1.-row)).rgb;gl_FragColor=vec4(mix(old,next,blend),1.);}"

    invoke-static {v3, v4}, Lcom/veil/rear/CastGl;->shader(ILjava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 266
    iget v2, v0, Lcom/veil/rear/CastGl;->paletteProgram:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 267
    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 268
    iget v4, v0, Lcom/veil/rear/CastGl;->paletteProgram:I

    const v5, 0x8b82

    invoke-static {v4, v5, v3, v1}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 269
    aget v4, v3, v1

    if-eqz v4, :cond_1

    .line 270
    iget-object v4, v0, Lcom/veil/rear/CastGl;->paletteTextures:[I

    array-length v4, v4

    iget-object v5, v0, Lcom/veil/rear/CastGl;->paletteTextures:[I

    invoke-static {v4, v5, v1}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 271
    iget-object v4, v0, Lcom/veil/rear/CastGl;->paletteTextures:[I

    array-length v5, v4

    move v6, v1

    :goto_0
    if-ge v6, v5, :cond_0

    aget v7, v4, v6

    .line 272
    const/16 v8, 0xde1

    invoke-static {v8, v7}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 273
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

    .line 274
    const/16 v7, 0x2801

    const/16 v9, 0x2601

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 275
    const/16 v7, 0x2800

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 276
    const/16 v7, 0x2802

    const v9, 0x812f

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 277
    const/16 v7, 0x2803

    invoke-static {v8, v7, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 271
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 279
    :cond_0
    invoke-static {v2, v3, v1}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 280
    aget v1, v3, v1

    iput v1, v0, Lcom/veil/rear/CastGl;->paletteFramebuffer:I

    .line 281
    return-void

    .line 269
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    iget v0, v0, Lcom/veil/rear/CastGl;->paletteProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private keepLooking()V
    .locals 1

    .line 83
    new-instance v0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda7;-><init>(Lcom/veil/rear/CastGl;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGl;->queueEvent(Ljava/lang/Runnable;)V

    .line 84
    invoke-virtual {p0}, Lcom/veil/rear/CastGl;->requestRender()V

    .line 85
    return-void
.end method

.method static synthetic lambda$lookAtScroll$4(Ljava/util/function/Consumer;)V
    .locals 1

    .line 102
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$lookAtScroll$5(Ljava/util/function/Consumer;)V
    .locals 1

    .line 103
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private lookAtScroll()V
    .locals 11

    .line 87
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 88
    iget-object v2, p0, Lcom/veil/rear/CastGl;->onScroll:Ljava/util/function/Consumer;

    .line 89
    if-eqz v2, :cond_8

    iget-object v3, p0, Lcom/veil/rear/CastGl;->top:[B

    if-eqz v3, :cond_8

    iget-wide v3, p0, Lcom/veil/rear/CastGl;->lastLook:J

    sub-long v3, v0, v3

    iget-boolean v5, p0, Lcom/veil/rear/CastGl;->away:Z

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

    .line 90
    :cond_1
    iput-wide v0, p0, Lcom/veil/rear/CastGl;->lastLook:J

    .line 91
    invoke-direct {p0}, Lcom/veil/rear/CastGl;->mark()[B

    move-result-object v0

    .line 92
    nop

    .line 93
    const/4 v1, 0x0

    move v3, v1

    move v4, v3

    :goto_1
    array-length v5, v0

    const/4 v6, 0x3

    if-ge v3, v5, :cond_4

    .line 94
    nop

    .line 95
    move v5, v1

    move v7, v5

    :goto_2
    if-ge v5, v6, :cond_2

    add-int v8, v3, v5

    aget-byte v9, v0, v8

    and-int/lit16 v9, v9, 0xff

    iget-object v10, p0, Lcom/veil/rear/CastGl;->top:[B

    aget-byte v8, v10, v8

    and-int/lit16 v8, v8, 0xff

    sub-int/2addr v9, v8

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 96
    :cond_2
    const/16 v5, 0x1c

    if-le v7, v5, :cond_3

    add-int/lit8 v4, v4, 0x1

    .line 93
    :cond_3
    add-int/lit8 v3, v3, 0x4

    goto :goto_1

    .line 98
    :cond_4
    int-to-float v0, v4

    const/high16 v3, 0x45f00000    # 7680.0f

    div-float/2addr v0, v3

    .line 101
    const v3, 0x3c75c28f    # 0.015f

    cmpg-float v3, v0, v3

    const/4 v4, 0x1

    if-gez v3, :cond_5

    iget v3, p0, Lcom/veil/rear/CastGl;->looksSame:I

    add-int/2addr v3, v4

    goto :goto_3

    :cond_5
    move v3, v1

    :goto_3
    iput v3, p0, Lcom/veil/rear/CastGl;->looksSame:I

    .line 102
    iget-boolean v3, p0, Lcom/veil/rear/CastGl;->away:Z

    if-nez v3, :cond_6

    const v3, 0x3cf5c28f    # 0.03f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_6

    iput-boolean v4, p0, Lcom/veil/rear/CastGl;->away:Z

    new-instance v0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda3;

    invoke-direct {v0, v2}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/Consumer;)V

    invoke-direct {p0, v0}, Lcom/veil/rear/CastGl;->post(Ljava/lang/Runnable;)V

    goto :goto_4

    .line 103
    :cond_6
    iget-boolean v0, p0, Lcom/veil/rear/CastGl;->held:Z

    if-nez v0, :cond_7

    iget v0, p0, Lcom/veil/rear/CastGl;->looksSame:I

    if-lt v0, v6, :cond_7

    iput-boolean v1, p0, Lcom/veil/rear/CastGl;->away:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/CastGl;->onScroll:Ljava/util/function/Consumer;

    new-instance v0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda4;

    invoke-direct {v0, v2}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda4;-><init>(Ljava/util/function/Consumer;)V

    invoke-direct {p0, v0}, Lcom/veil/rear/CastGl;->post(Ljava/lang/Runnable;)V

    .line 104
    :cond_7
    :goto_4
    return-void

    .line 89
    :cond_8
    :goto_5
    return-void
.end method

.method private mark()[B
    .locals 11

    .line 106
    iget v0, p0, Lcom/veil/rear/CastGl;->markFramebuffer:I

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 107
    const/16 v0, 0x30

    const/16 v2, 0xa0

    const/4 v3, 0x0

    invoke-static {v3, v3, v0, v2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 108
    iget v0, p0, Lcom/veil/rear/CastGl;->markProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 109
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 110
    const v0, 0x8d65

    iget v2, p0, Lcom/veil/rear/CastGl;->textureId:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 111
    iget v0, p0, Lcom/veil/rear/CastGl;->markProgram:I

    const-string v2, "transform"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    iget-object v4, p0, Lcom/veil/rear/CastGl;->transform:[F

    invoke-static {v0, v2, v3, v4, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 112
    iget v0, p0, Lcom/veil/rear/CastGl;->markProgram:I

    const-string v2, "part"

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    iget v4, p0, Lcom/veil/rear/CastGl;->markFrom:F

    sub-float/2addr v2, v4

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 113
    iget v0, p0, Lcom/veil/rear/CastGl;->markProgram:I

    invoke-direct {p0, v0}, Lcom/veil/rear/CastGl;->drawQuad(I)V

    .line 114
    iget-object v0, p0, Lcom/veil/rear/CastGl;->markPixels:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 115
    const/16 v9, 0x1401

    iget-object v10, p0, Lcom/veil/rear/CastGl;->markPixels:Ljava/nio/ByteBuffer;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x30

    const/16 v7, 0xa0

    const/16 v8, 0x1908

    invoke-static/range {v4 .. v10}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 116
    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 117
    iget v0, p0, Lcom/veil/rear/CastGl;->outputWidth:I

    iget v1, p0, Lcom/veil/rear/CastGl;->outputHeight:I

    invoke-static {v3, v3, v0, v1}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 118
    const/16 v0, 0x7800

    new-array v0, v0, [B

    .line 119
    iget-object v1, p0, Lcom/veil/rear/CastGl;->markPixels:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 120
    iget-object v1, p0, Lcom/veil/rear/CastGl;->markPixels:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 121
    return-object v0
.end method

.method private post(Ljava/lang/Runnable;)V
    .locals 2

    .line 20
    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/veil/rear/CastGl;->postDelayed(Ljava/lang/Runnable;J)V

    return-void
.end method

.method private releaseInput()V
    .locals 3

    .line 416
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/CastGl;->hasFrame:Z

    .line 417
    iget-object v0, p0, Lcom/veil/rear/CastGl;->producer:Landroid/view/Surface;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 418
    iget-object v0, p0, Lcom/veil/rear/CastGl;->producer:Landroid/view/Surface;

    .line 419
    iput-object v1, p0, Lcom/veil/rear/CastGl;->producer:Landroid/view/Surface;

    .line 420
    new-instance v2, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v0}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda9;-><init>(Lcom/veil/rear/CastGl;Landroid/view/Surface;)V

    invoke-direct {p0, v2}, Lcom/veil/rear/CastGl;->post(Ljava/lang/Runnable;)V

    .line 422
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/CastGl;->texture:Landroid/graphics/SurfaceTexture;

    .line 423
    if-eqz v0, :cond_1

    .line 424
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 425
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 426
    :goto_1
    iput-object v1, p0, Lcom/veil/rear/CastGl;->texture:Landroid/graphics/SurfaceTexture;

    .line 428
    :cond_1
    return-void
.end method

.method private renderPalette([FIF)V
    .locals 8

    .line 284
    iget v0, p0, Lcom/veil/rear/CastGl;->paletteFramebuffer:I

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 285
    iget-object v0, p0, Lcom/veil/rear/CastGl;->paletteTextures:[I

    aget p2, v0, p2

    const v0, 0x8ce0

    const/16 v2, 0xde1

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, p2, v3}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 287
    const/16 p2, 0x40

    const/4 v0, 0x1

    invoke-static {v3, v3, v0, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 288
    iget p2, p0, Lcom/veil/rear/CastGl;->paletteProgram:I

    invoke-static {p2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 289
    const p2, 0x84c0

    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 290
    const p2, 0x8d65

    iget v4, p0, Lcom/veil/rear/CastGl;->textureId:I

    invoke-static {p2, v4}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 291
    const p2, 0x84c1

    invoke-static {p2}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 292
    iget-object p2, p0, Lcom/veil/rear/CastGl;->paletteTextures:[I

    iget v4, p0, Lcom/veil/rear/CastGl;->paletteIndex:I

    aget p2, p2, v4

    invoke-static {v2, p2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 293
    iget p2, p0, Lcom/veil/rear/CastGl;->paletteProgram:I

    const-string v2, "previous"

    invoke-static {p2, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p2

    invoke-static {p2, v0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 294
    aget p2, p1, v3

    const/high16 v2, 0x40000000    # 2.0f

    add-float/2addr p2, v2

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

    .line 295
    iget v2, p0, Lcom/veil/rear/CastGl;->paletteProgram:I

    const-string v5, "source"

    invoke-static {v2, v5}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    iget v5, p0, Lcom/veil/rear/CastGl;->outputHeight:I

    int-to-float v5, v5

    aget v6, p1, v0

    const/4 v7, 0x3

    aget v7, p1, v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v2, p2, v5, v6, v4}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    .line 296
    iget p2, p0, Lcom/veil/rear/CastGl;->paletteProgram:I

    const-string v2, "blend"

    invoke-static {p2, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p2

    invoke-static {p2, p3}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 297
    iget p2, p0, Lcom/veil/rear/CastGl;->paletteProgram:I

    const-string p3, "cut"

    invoke-static {p2, p3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p2

    const/16 p3, 0x8

    aget p3, p1, p3

    const/16 v2, 0x9

    aget p1, p1, v2

    invoke-static {p2, p3, p1}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 298
    iget p1, p0, Lcom/veil/rear/CastGl;->paletteProgram:I

    const-string p2, "transform"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iget-object p2, p0, Lcom/veil/rear/CastGl;->transform:[F

    invoke-static {p1, v0, v3, p2, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 299
    iget p1, p0, Lcom/veil/rear/CastGl;->paletteProgram:I

    invoke-direct {p0, p1}, Lcom/veil/rear/CastGl;->drawQuad(I)V

    .line 301
    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 302
    iget p1, p0, Lcom/veil/rear/CastGl;->outputWidth:I

    iget p2, p0, Lcom/veil/rear/CastGl;->outputHeight:I

    invoke-static {v3, v3, p1, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 303
    return-void
.end method

.method private static shader(ILjava/lang/String;)I
    .locals 2

    .line 165
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 166
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 167
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 168
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 169
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 170
    aget p1, p1, v1

    if-eqz p1, :cond_0

    .line 171
    return p0

    .line 170
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {p0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private take(Landroid/graphics/SurfaceTexture;Z)V
    .locals 5

    .line 389
    const-string v0, "LynkCast"

    iget-boolean v1, p0, Lcom/veil/rear/CastGl;->surfaceActive:Z

    if-eqz v1, :cond_3

    if-eqz p1, :cond_3

    iget-object v1, p0, Lcom/veil/rear/CastGl;->texture:Landroid/graphics/SurfaceTexture;

    if-eq v1, p1, :cond_0

    goto :goto_0

    .line 391
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->updateTexImage()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 395
    nop

    .line 396
    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v1

    .line 397
    if-eqz p2, :cond_1

    iget-wide v3, p0, Lcom/veil/rear/CastGl;->lastStamp:J

    cmp-long v3, v1, v3

    if-nez v3, :cond_1

    return-void

    .line 398
    :cond_1
    if-eqz p2, :cond_2

    const-string p2, "took a picture nobody announced"

    invoke-static {v0, p2}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    :cond_2
    iput-wide v1, p0, Lcom/veil/rear/CastGl;->lastStamp:J

    .line 400
    iget-object p2, p0, Lcom/veil/rear/CastGl;->transform:[F

    invoke-virtual {p1, p2}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 401
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/veil/rear/CastGl;->hasFrame:Z

    .line 402
    iget-wide p1, p0, Lcom/veil/rear/CastGl;->frames:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/veil/rear/CastGl;->frames:J

    .line 403
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    const-wide/16 v0, 0x1c2

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/veil/rear/CastGl;->settleUntil:J

    .line 404
    return-void

    .line 392
    :catch_0
    move-exception p1

    .line 393
    const-string p2, "frame update skipped"

    invoke-static {v0, p2, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 394
    return-void

    .line 389
    :cond_3
    :goto_0
    return-void
.end method

.method private updatePalette([F)V
    .locals 19

    .line 306
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 307
    iget-wide v4, v0, Lcom/veil/rear/CastGl;->pageTapAt:J

    .line 308
    iget-wide v6, v0, Lcom/veil/rear/CastGl;->observedTap:J

    cmp-long v6, v4, v6

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    .line 309
    iput-wide v4, v0, Lcom/veil/rear/CastGl;->observedTap:J

    .line 310
    iget-boolean v6, v0, Lcom/veil/rear/CastGl;->paletteReady:Z

    iput-boolean v6, v0, Lcom/veil/rear/CastGl;->waitingForPage:Z

    .line 311
    iput v7, v0, Lcom/veil/rear/CastGl;->stableProbes:I

    .line 312
    iput-boolean v7, v0, Lcom/veil/rear/CastGl;->haveProbe:Z

    .line 313
    const-wide/16 v8, 0x0

    iput-wide v8, v0, Lcom/veil/rear/CastGl;->lastProbe:J

    .line 315
    :cond_0
    iget-boolean v6, v0, Lcom/veil/rear/CastGl;->waitingForPage:Z

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x1

    if-eqz v6, :cond_8

    .line 316
    iget-wide v10, v0, Lcom/veil/rear/CastGl;->lastProbe:J

    sub-long v10, v2, v10

    const-wide/16 v12, 0x55

    cmp-long v6, v10, v12

    const/4 v10, 0x3

    if-ltz v6, :cond_4

    .line 317
    iput-wide v2, v0, Lcom/veil/rear/CastGl;->lastProbe:J

    .line 318
    const/4 v6, 0x2

    invoke-direct {v0, v1, v6, v8}, Lcom/veil/rear/CastGl;->renderPalette([FIF)V

    .line 319
    iget v6, v0, Lcom/veil/rear/CastGl;->paletteFramebuffer:I

    const v11, 0x8d40

    invoke-static {v11, v6}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 320
    iget-object v6, v0, Lcom/veil/rear/CastGl;->probe:Ljava/nio/ByteBuffer;

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 321
    const/16 v17, 0x1401

    iget-object v6, v0, Lcom/veil/rear/CastGl;->probe:Ljava/nio/ByteBuffer;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/16 v15, 0x40

    const/16 v16, 0x1908

    move-object/from16 v18, v6

    invoke-static/range {v12 .. v18}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 322
    invoke-static {v11, v7}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 323
    nop

    .line 324
    move v6, v7

    move v11, v6

    :goto_0
    iget-object v12, v0, Lcom/veil/rear/CastGl;->previousProbe:[B

    array-length v12, v12

    if-ge v6, v12, :cond_2

    .line 325
    iget-object v12, v0, Lcom/veil/rear/CastGl;->probe:Ljava/nio/ByteBuffer;

    invoke-virtual {v12, v6}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v12

    .line 326
    rem-int/lit8 v13, v6, 0x4

    if-eq v13, v10, :cond_1

    and-int/lit16 v13, v12, 0xff

    iget-object v14, v0, Lcom/veil/rear/CastGl;->previousProbe:[B

    aget-byte v14, v14, v6

    and-int/lit16 v14, v14, 0xff

    sub-int/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    add-int/2addr v11, v13

    .line 327
    :cond_1
    iget-object v13, v0, Lcom/veil/rear/CastGl;->previousProbe:[B

    aput-byte v12, v13, v6

    .line 324
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 329
    :cond_2
    iget-boolean v6, v0, Lcom/veil/rear/CastGl;->haveProbe:Z

    if-eqz v6, :cond_3

    const/16 v6, 0x180

    if-ge v11, v6, :cond_3

    iget v6, v0, Lcom/veil/rear/CastGl;->stableProbes:I

    add-int/2addr v6, v9

    goto :goto_1

    :cond_3
    move v6, v7

    :goto_1
    iput v6, v0, Lcom/veil/rear/CastGl;->stableProbes:I

    .line 330
    iput-boolean v9, v0, Lcom/veil/rear/CastGl;->haveProbe:Z

    .line 332
    :cond_4
    sub-long v4, v2, v4

    const-wide/16 v11, 0x1c2

    cmp-long v6, v4, v11

    if-ltz v6, :cond_5

    iget v6, v0, Lcom/veil/rear/CastGl;->stableProbes:I

    if-ge v6, v10, :cond_6

    :cond_5
    const-wide/16 v10, 0x640

    cmp-long v4, v4, v10

    if-ltz v4, :cond_7

    .line 333
    :cond_6
    iput-boolean v7, v0, Lcom/veil/rear/CastGl;->waitingForPage:Z

    .line 334
    const-wide/16 v4, 0x28a

    add-long/2addr v2, v4

    iput-wide v2, v0, Lcom/veil/rear/CastGl;->settleUntil:J

    goto :goto_2

    .line 335
    :cond_7
    return-void

    .line 337
    :cond_8
    :goto_2
    iget v2, v0, Lcom/veil/rear/CastGl;->paletteIndex:I

    rsub-int/lit8 v2, v2, 0x1

    .line 338
    iget-boolean v3, v0, Lcom/veil/rear/CastGl;->paletteReady:Z

    if-eqz v3, :cond_9

    const v8, 0x3de147ae    # 0.11f

    :cond_9
    invoke-direct {v0, v1, v2, v8}, Lcom/veil/rear/CastGl;->renderPalette([FIF)V

    .line 339
    iput v2, v0, Lcom/veil/rear/CastGl;->paletteIndex:I

    .line 340
    iput-boolean v9, v0, Lcom/veil/rear/CastGl;->paletteReady:Z

    .line 341
    return-void
.end method


# virtual methods
.method created()V
    .locals 5

    .line 175
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/CastGl;->surfaceActive:Z

    .line 176
    new-array v1, v0, [I

    .line 177
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 178
    aget v1, v1, v2

    iput v1, p0, Lcom/veil/rear/CastGl;->textureId:I

    .line 179
    nop

    .line 180
    iget v1, p0, Lcom/veil/rear/CastGl;->textureId:I

    const v3, 0x8d65

    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 181
    const/16 v1, 0x2801

    const/16 v4, 0x2601

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 182
    const/16 v1, 0x2800

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 183
    const/16 v1, 0x2802

    const v4, 0x812f

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 184
    const/16 v1, 0x2803

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 185
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v1

    iput v1, p0, Lcom/veil/rear/CastGl;->program:I

    .line 186
    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    const v3, 0x8b31

    const-string v4, "attribute vec2 pos; varying vec2 point; void main(){gl_Position=vec4(pos,0.,1.);point=vec2((pos.x+1.)*.5,(1.-pos.y)*.5);}"

    invoke-static {v3, v4}, Lcom/veil/rear/CastGl;->shader(ILjava/lang/String;)I

    move-result v3

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 188
    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    const v3, 0x8b30

    const-string v4, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES image; uniform sampler2D palette; uniform mat4 transform; uniform vec2 size;uniform vec4 frame,clip; varying vec2 point;uniform vec2 cut;vec3 seen(vec2 uv){return texture2D(image,(transform*vec4(uv.x,1.-uv.y,0.,1.)).xy).rgb;}uniform vec4 cover,cell;vec3 raw(vec2 uv){vec2 px=cell.zw;if(cell.y<=0.||uv.x<cover.x-2.*px.x||uv.x>cover.z+2.*px.x||uv.y<cover.y-2.*px.y||uv.y>cover.w+px.y)return seen(uv);float y=cover.y+6.*px.y;vec3 a=seen(vec2(cover.x+6.*px.x,y)),b=seen(vec2(cover.z-6.*px.x,y));if(distance(a,b)>.06||distance(a,seen(vec2(cover.x-8.*px.x,y)))<.04||distance(b,seen(vec2(cover.z+8.*px.x,y)))<.04)return seen(uv);float l=cover.x-10.*px.x,r=cover.z+10.*px.x,row=uv.y;vec3 plain=mix(seen(vec2(l,uv.y)),seen(vec2(r,uv.y)),(uv.x-l)/(r-l));float to=cell.y*floor((uv.x-cell.x)/cell.y),x=uv.x-to;if(abs(x-cell.x-cell.y*.5)<.2*cell.y)row=min(row,cover.w-3.*px.y);vec2 ink=vec2(cell.x+.25*cell.y,cover.w+3.*px.y);vec3 side=seen(vec2(cell.x+8.*px.x,row)),span=seen(ink)-side;float far=dot(span,span);if(far<.004)return plain;float over=dot(seen(vec2(x,row))-side,span)/far;return mix(plain,seen(vec2(ink.x+to,ink.y)),clamp((over-.1)/.85,0.,1.));}vec3 readAt(vec2 uv){if(cut.y<=0.)return raw(uv);return mix(raw(uv),raw(vec2(uv.x,uv.y+cut.y)),smoothstep(cut.x-.004,cut.x+.004,uv.y));}void main(){vec2 p=point*size; vec2 uv=(p-frame.xy)/frame.zw;float edge=max(frame.x+2.,clip.x);if(p.y<max(frame.y,clip.y)||p.y>=min(frame.y+frame.w*(1.-cut.y),clip.w)||p.x>=min(frame.x+frame.z*1.05,clip.z)){gl_FragColor=vec4(vec3(0.),1.);return;}if(uv.x>1.)uv.x=2.-uv.x;if(p.x>=edge){gl_FragColor=vec4(readAt(uv),1.);return;}float u=(edge-frame.x+.5)/frame.z;float distance=edge-p.x;float blend=smoothstep(0.,min(85.,max(edge,1.)),distance);vec3 edgeColor=readAt(vec2(u,uv.y));vec3 ambient=texture2D(palette,vec2(.5,1.-point.y)).rgb;gl_FragColor=vec4(mix(edgeColor,ambient,blend),1.);}"

    invoke-static {v3, v4}, Lcom/veil/rear/CastGl;->shader(ILjava/lang/String;)I

    move-result v3

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 229
    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 230
    new-array v0, v0, [I

    .line 231
    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    const v3, 0x8b82

    invoke-static {v1, v3, v0, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 232
    aget v0, v0, v2

    if-eqz v0, :cond_0

    .line 233
    invoke-direct {p0}, Lcom/veil/rear/CastGl;->initPalette()V

    .line 234
    invoke-direct {p0}, Lcom/veil/rear/CastGl;->initMark()V

    .line 235
    invoke-direct {p0}, Lcom/veil/rear/CastGl;->releaseInput()V

    .line 236
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/veil/rear/CastGl;->textureId:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/veil/rear/CastGl;->texture:Landroid/graphics/SurfaceTexture;

    .line 237
    iget-object v0, p0, Lcom/veil/rear/CastGl;->texture:Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lcom/veil/rear/CastGl;->sourceWidth:I

    iget v2, p0, Lcom/veil/rear/CastGl;->sourceHeight:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 238
    iget-object v0, p0, Lcom/veil/rear/CastGl;->texture:Landroid/graphics/SurfaceTexture;

    new-instance v1, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/CastGl;)V

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 243
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/veil/rear/CastGl;->texture:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/veil/rear/CastGl;->producer:Landroid/view/Surface;

    .line 244
    iget-object v0, p0, Lcom/veil/rear/CastGl;->producer:Landroid/view/Surface;

    .line 245
    new-instance v1, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda2;-><init>(Lcom/veil/rear/CastGl;Landroid/view/Surface;)V

    invoke-direct {p0, v1}, Lcom/veil/rear/CastGl;->post(Ljava/lang/Runnable;)V

    .line 246
    return-void

    .line 232
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method draw()V
    .locals 8

    .line 350
    const/16 v0, 0x4000

    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    .line 351
    iget-boolean v0, p0, Lcom/veil/rear/CastGl;->hasFrame:Z

    if-nez v0, :cond_0

    return-void

    .line 352
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/CastGl;->geometry:[F

    .line 353
    invoke-direct {p0}, Lcom/veil/rear/CastGl;->lookAtScroll()V

    .line 354
    invoke-direct {p0, v0}, Lcom/veil/rear/CastGl;->updatePalette([F)V

    .line 355
    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 356
    const v1, 0x84c1

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 357
    iget-object v1, p0, Lcom/veil/rear/CastGl;->paletteTextures:[I

    iget v2, p0, Lcom/veil/rear/CastGl;->paletteIndex:I

    aget v1, v1, v2

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 358
    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    const-string v2, "palette"

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 359
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 360
    const v1, 0x8d65

    iget v3, p0, Lcom/veil/rear/CastGl;->textureId:I

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 361
    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    const-string v3, "size"

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    iget v3, p0, Lcom/veil/rear/CastGl;->outputWidth:I

    int-to-float v3, v3

    iget v4, p0, Lcom/veil/rear/CastGl;->outputHeight:I

    int-to-float v4, v4

    invoke-static {v1, v3, v4}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 362
    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    const-string v3, "frame"

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3}, Landroid/opengl/GLES20;->glUniform4fv(II[FI)V

    .line 363
    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    const-string v4, "clip"

    invoke-static {v1, v4}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    const/4 v4, 0x4

    invoke-static {v1, v2, v0, v4}, Landroid/opengl/GLES20;->glUniform4fv(II[FI)V

    .line 364
    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    const-string v5, "cut"

    invoke-static {v1, v5}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    const/16 v5, 0x8

    aget v5, v0, v5

    const/16 v6, 0x9

    aget v0, v0, v6

    invoke-static {v1, v5, v0}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 365
    iget-object v0, p0, Lcom/veil/rear/CastGl;->cover:[F

    .line 366
    if-eqz v0, :cond_1

    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    const-string v5, "cover"

    invoke-static {v1, v5}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    invoke-static {v1, v2, v0, v3}, Landroid/opengl/GLES20;->glUniform4fv(II[FI)V

    .line 367
    :cond_1
    iget v1, p0, Lcom/veil/rear/CastGl;->program:I

    const-string v5, "cell"

    invoke-static {v1, v5}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    const/4 v5, 0x0

    if-nez v0, :cond_2

    move v4, v5

    goto :goto_0

    :cond_2
    aget v4, v0, v4

    :goto_0
    if-nez v0, :cond_3

    move v6, v5

    goto :goto_1

    :cond_3
    const/4 v6, 0x5

    aget v6, v0, v6

    :goto_1
    if-nez v0, :cond_4

    move v7, v5

    goto :goto_2

    :cond_4
    const/4 v7, 0x6

    aget v7, v0, v7

    :goto_2
    if-nez v0, :cond_5

    goto :goto_3

    :cond_5
    const/4 v5, 0x7

    aget v5, v0, v5

    :goto_3
    invoke-static {v1, v4, v6, v7, v5}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    .line 368
    iget v0, p0, Lcom/veil/rear/CastGl;->program:I

    const-string v1, "transform"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/veil/rear/CastGl;->transform:[F

    invoke-static {v0, v2, v3, v1, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 369
    iget v0, p0, Lcom/veil/rear/CastGl;->program:I

    invoke-direct {p0, v0}, Lcom/veil/rear/CastGl;->drawQuad(I)V

    .line 370
    iget-boolean v0, p0, Lcom/veil/rear/CastGl;->waitingForPage:Z

    if-nez v0, :cond_6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/veil/rear/CastGl;->settleUntil:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_8

    .line 371
    :cond_6
    iget-object v0, p0, Lcom/veil/rear/CastGl;->redraw:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGl;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 372
    iget-object v0, p0, Lcom/veil/rear/CastGl;->redraw:Ljava/lang/Runnable;

    iget-boolean v1, p0, Lcom/veil/rear/CastGl;->waitingForPage:Z

    if-eqz v1, :cond_7

    const-wide/16 v1, 0x20

    goto :goto_4

    :cond_7
    const-wide/16 v1, 0x10

    :goto_4
    invoke-virtual {p0, v0, v1, v2}, Lcom/veil/rear/CastGl;->postDelayed(Ljava/lang/Runnable;J)V

    .line 374
    :cond_8
    return-void
.end method

.method end()V
    .locals 1

    .line 431
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/CastGl;->surfaceActive:Z

    .line 432
    new-instance v0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda8;-><init>(Lcom/veil/rear/CastGl;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGl;->queueEvent(Ljava/lang/Runnable;)V

    .line 433
    return-void
.end method

.method geometry([F)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/veil/rear/CastGl;->geometry:[F

    .line 161
    invoke-virtual {p0}, Lcom/veil/rear/CastGl;->requestRender()V

    .line 162
    return-void
.end method

.method held(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/veil/rear/CastGl;->held:Z

    .line 67
    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/veil/rear/CastGl;->keepLooking()V

    .line 68
    :cond_0
    return-void
.end method

.method holdForPageChange()V
    .locals 2

    .line 44
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/veil/rear/CastGl;->pageTapAt:J

    .line 45
    invoke-virtual {p0}, Lcom/veil/rear/CastGl;->requestRender()V

    .line 46
    return-void
.end method

.method synthetic lambda$created$6$com-veil-rear-CastGl(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 240
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/veil/rear/CastGl;->take(Landroid/graphics/SurfaceTexture;Z)V

    return-void
.end method

.method synthetic lambda$created$7$com-veil-rear-CastGl(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 239
    iget-boolean v0, p0, Lcom/veil/rear/CastGl;->surfaceActive:Z

    if-nez v0, :cond_0

    return-void

    .line 240
    :cond_0
    new-instance v0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda6;-><init>(Lcom/veil/rear/CastGl;Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGl;->queueEvent(Ljava/lang/Runnable;)V

    .line 241
    iget-boolean p1, p0, Lcom/veil/rear/CastGl;->surfaceActive:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/veil/rear/CastGl;->requestRender()V

    .line 242
    :cond_1
    return-void
.end method

.method synthetic lambda$created$8$com-veil-rear-CastGl(Landroid/view/Surface;)V
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/veil/rear/CastGl;->listener:Lcom/veil/rear/CastGl$Listener;

    invoke-interface {v0, p1}, Lcom/veil/rear/CastGl$Listener;->ready(Landroid/view/Surface;)V

    return-void
.end method

.method synthetic lambda$keepLooking$3$com-veil-rear-CastGl()V
    .locals 6

    .line 83
    iget-wide v0, p0, Lcom/veil/rear/CastGl;->settleUntil:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x2bc

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/veil/rear/CastGl;->settleUntil:J

    return-void
.end method

.method synthetic lambda$lookForFrame$9$com-veil-rear-CastGl()V
    .locals 2

    .line 411
    iget-object v0, p0, Lcom/veil/rear/CastGl;->texture:Landroid/graphics/SurfaceTexture;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/CastGl;->take(Landroid/graphics/SurfaceTexture;Z)V

    return-void
.end method

.method synthetic lambda$releaseInput$10$com-veil-rear-CastGl(Landroid/view/Surface;)V
    .locals 1

    .line 420
    iget-object v0, p0, Lcom/veil/rear/CastGl;->listener:Lcom/veil/rear/CastGl$Listener;

    invoke-interface {v0, p1}, Lcom/veil/rear/CastGl$Listener;->gone(Landroid/view/Surface;)V

    invoke-virtual {p1}, Landroid/view/Surface;->release()V

    return-void
.end method

.method synthetic lambda$rememberTop$0$com-veil-rear-CastGl(F)V
    .locals 1

    .line 70
    iget-boolean v0, p0, Lcom/veil/rear/CastGl;->hasFrame:Z

    if-eqz v0, :cond_0

    iput p1, p0, Lcom/veil/rear/CastGl;->markFrom:F

    invoke-direct {p0}, Lcom/veil/rear/CastGl;->mark()[B

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/CastGl;->top:[B

    :cond_0
    return-void
.end method

.method synthetic lambda$topFrom$1$com-veil-rear-CastGl([BF)V
    .locals 0

    .line 75
    if-eqz p1, :cond_0

    iput p2, p0, Lcom/veil/rear/CastGl;->markFrom:F

    iput-object p1, p0, Lcom/veil/rear/CastGl;->top:[B

    :cond_0
    return-void
.end method

.method synthetic lambda$watchScroll$2$com-veil-rear-CastGl(Ljava/util/function/Consumer;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/veil/rear/CastGl;->onScroll:Ljava/util/function/Consumer;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/veil/rear/CastGl;->away:Z

    iput p1, p0, Lcom/veil/rear/CastGl;->looksSame:I

    return-void
.end method

.method lookForFrame()V
    .locals 1

    .line 410
    iget-boolean v0, p0, Lcom/veil/rear/CastGl;->surfaceActive:Z

    if-nez v0, :cond_0

    return-void

    .line 411
    :cond_0
    new-instance v0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda12;-><init>(Lcom/veil/rear/CastGl;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGl;->queueEvent(Ljava/lang/Runnable;)V

    .line 412
    invoke-virtual {p0}, Lcom/veil/rear/CastGl;->requestRender()V

    .line 413
    return-void
.end method

.method abstract postDelayed(Ljava/lang/Runnable;J)V
.end method

.method abstract queueEvent(Ljava/lang/Runnable;)V
.end method

.method rememberTop(F)V
    .locals 1

    .line 70
    new-instance v0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/CastGl;F)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGl;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method abstract removeCallbacks(Ljava/lang/Runnable;)V
.end method

.method abstract requestRender()V
.end method

.method sized(II)V
    .locals 1

    .line 344
    iput p1, p0, Lcom/veil/rear/CastGl;->outputWidth:I

    .line 345
    iput p2, p0, Lcom/veil/rear/CastGl;->outputHeight:I

    .line 346
    const/4 v0, 0x0

    invoke-static {v0, v0, p1, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 347
    return-void
.end method

.method topFrom(Lcom/veil/rear/CastGl;)V
    .locals 2

    .line 73
    iget-object v0, p1, Lcom/veil/rear/CastGl;->top:[B

    .line 74
    iget p1, p1, Lcom/veil/rear/CastGl;->markFrom:F

    .line 75
    new-instance v1, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, v0, p1}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda5;-><init>(Lcom/veil/rear/CastGl;[BF)V

    invoke-virtual {p0, v1}, Lcom/veil/rear/CastGl;->queueEvent(Ljava/lang/Runnable;)V

    .line 76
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

    .line 79
    new-instance v0, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1}, Lcom/veil/rear/CastGl$$ExternalSyntheticLambda11;-><init>(Lcom/veil/rear/CastGl;Ljava/util/function/Consumer;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/CastGl;->queueEvent(Ljava/lang/Runnable;)V

    .line 80
    invoke-direct {p0}, Lcom/veil/rear/CastGl;->keepLooking()V

    .line 81
    return-void
.end method
