.class final Lcom/veil/rear/CarModel;
.super Ljava/lang/Object;
.source "CarModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/CarModel$Look;,
        Lcom/veil/rear/CarModel$Shot;
    }
.end annotation


# static fields
.field private static final FAR:F = 4.0f

.field private static final FRAGMENT:Ljava/lang/String; = "#version 300 es\nprecision highp float;\nin vec3 world,facing; in vec2 point; in vec4 shade; out vec4 colour;\nuniform vec4 base; uniform vec3 glow,eye; uniform vec4 surface; uniform float cutoff,unlit; uniform ivec3 has;\nuniform sampler2D baseMap,surfaceMap,glowMap;\nvec3 lin(vec3 c){return pow(c,vec3(2.2));}\nfloat studio(vec3 d,float r){\n float s=mix(.10,.62,smoothstep(-.12-r*.6,.22+r*.6,d.y));\n s+=1.9*smoothstep(.62-.5*r,.86+.12*r,d.y)*(1.-.45*r);\n float band=(d.y-.27)/(.055+.35*r);\n s+=1.25*exp(-band*band)*(1.-.75*r)*smoothstep(.15,.7,abs(d.z));\n return s;}\nvoid main(){\n vec4 c=base*vec4(lin(shade.rgb),shade.a);\n if(has.x==1){vec4 t=texture(baseMap,point);c*=vec4(lin(t.rgb),t.a);}\n if(cutoff>=0.){if(c.a<cutoff)discard;c.a=1.;}\n float metal=surface.x,rough=surface.y;\n if(has.y==1){vec4 t=texture(surfaceMap,point);rough*=t.g;metal*=t.b;}\n rough=clamp(rough,.04,1.);\n vec3 light=glow;if(has.z==1)light*=lin(texture(glowMap,point).rgb);\n vec3 result;float alpha=surface.w>.5?c.a:1.;\n if(unlit>.5)result=(c.rgb+light)*alpha;\n else{\n  vec3 v=normalize(eye-world),n=normalize(facing);if(dot(n,v)<0.)n=-n;\n  float facingUs=clamp(dot(n,v),0.,1.),f=pow(1.-facingUs,5.);\n  vec3 f0=mix(vec3(.04),c.rgb,metal);\n  vec3 spec=(f0+(max(vec3(1.-rough),f0)-f0)*f)*studio(reflect(-v,n),rough);\n  spec+=surface.z*(.04+.96*f)*studio(reflect(-v,n),.04);\n  vec3 sun=normalize(vec3(-.35,.8,.6)),h=normalize(sun+v);\n  float power=2./(rough*rough*rough*rough+.002);\n  spec+=f0*pow(max(dot(n,h),0.),power)*min(6.,.12*(power+2.))*max(dot(n,sun),0.);\n  vec3 diff=c.rgb*(1.-metal)*(mix(.26,.78,n.y*.5+.5)+.62*max(dot(n,sun),0.));\n  result=diff*alpha+spec+light;}\n result=clamp(result*(2.51*result+.03)/(result*(2.43*result+.59)+.14),0.,1.);\n result=pow(result,vec3(1./2.2));\n alpha=max(alpha,max(result.r,max(result.g,result.b)));\n colour=vec4(result,alpha);}\n"

.field static final HEIGHT:I = 0x1b8

.field static final LENGTH:I = 0x213

.field static final MOST_BYTES:J = 0x9600000L

.field static final PITCH:F = 8.0f

.field static final PITCH_HIGH:F = 40.0f

.field static final PITCH_LOW:F = -4.0f

.field private static final TAG:Ljava/lang/String; = "VeilModel"

.field private static final VERTEX:Ljava/lang/String; = "#version 300 es\nlayout(location=0) in vec3 at; layout(location=1) in vec3 normal; layout(location=2) in vec2 uv; layout(location=3) in vec4 tint;\nuniform mat4 place,all; uniform mat3 turn; out vec3 world,facing; out vec2 point; out vec4 shade;\nvoid main(){vec4 p=place*vec4(at,1.);world=p.xyz;facing=turn*normal;point=uv;shade=tint;gl_Position=all*p;}"

.field static final WIDTH:I = 0x2f8

.field static final YAW:F = 28.0f


# instance fields
.field private broken:Z

.field private volatile closed:Z

.field private context:Landroid/opengl/EGLContext;

.field private display:Landroid/opengl/EGLDisplay;

.field private drawInto:I

.field private final failed:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final file:Ljava/io/File;

.field private final gl:Landroid/os/Handler;

.field final key:Ljava/lang/String;

.field private final main:Landroid/os/Handler;

.field private model:Lcom/veil/rear/GlbModel;

.field private next:Lcom/veil/rear/CarModel$Look;

.field private pixels:Ljava/nio/ByteBuffer;

.field private program:I

.field private quad:I

.field private queued:Z

.field private readFrom:I

.field private shadowProgram:I

.field private final shown:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/veil/rear/CarModel$Shot;",
            ">;"
        }
    .end annotation
.end field

.field private surface:Landroid/opengl/EGLSurface;

.field private textures:[I

.field private final thread:Landroid/os/HandlerThread;

.field private triangles:I

.field private vertexBuffer:I


# direct methods
.method public static synthetic $r8$lambda$0kYAA3XdNYfOqgOVEdrAf3gXkxo(Lcom/veil/rear/CarModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/CarModel;->drawNext()V

    return-void
.end method

.method public static synthetic $r8$lambda$5V8JUY4-VREU1SiT_wMyw25PHDI(Lcom/veil/rear/CarModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/CarModel;->release()V

    return-void
.end method

.method private constructor <init>(Ljava/io/File;)V
    .locals 2

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/veil/rear/CarModel;->main:Landroid/os/Handler;

    .line 154
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    .line 155
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/veil/rear/CarModel;->context:Landroid/opengl/EGLContext;

    .line 156
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/veil/rear/CarModel;->surface:Landroid/opengl/EGLSurface;

    .line 145
    iput-object p1, p0, Lcom/veil/rear/CarModel;->file:Ljava/io/File;

    .line 146
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/veil/rear/CarModel;->shown:Ljava/util/function/Consumer;

    .line 147
    iput-object p1, p0, Lcom/veil/rear/CarModel;->failed:Ljava/util/function/Consumer;

    .line 148
    iput-object p1, p0, Lcom/veil/rear/CarModel;->thread:Landroid/os/HandlerThread;

    .line 149
    iput-object p1, p0, Lcom/veil/rear/CarModel;->gl:Landroid/os/Handler;

    .line 150
    const-string p1, ""

    iput-object p1, p0, Lcom/veil/rear/CarModel;->key:Ljava/lang/String;

    .line 151
    return-void
.end method

.method constructor <init>(Ljava/io/File;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/function/Consumer<",
            "Lcom/veil/rear/CarModel$Shot;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/veil/rear/CarModel;->main:Landroid/os/Handler;

    .line 154
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    .line 155
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/veil/rear/CarModel;->context:Landroid/opengl/EGLContext;

    .line 156
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/veil/rear/CarModel;->surface:Landroid/opengl/EGLSurface;

    .line 69
    iput-object p1, p0, Lcom/veil/rear/CarModel;->file:Ljava/io/File;

    .line 70
    iput-object p2, p0, Lcom/veil/rear/CarModel;->shown:Ljava/util/function/Consumer;

    .line 71
    iput-object p3, p0, Lcom/veil/rear/CarModel;->failed:Ljava/util/function/Consumer;

    .line 72
    invoke-static {p1}, Lcom/veil/rear/CarModel;->keyOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/CarModel;->key:Ljava/lang/String;

    .line 73
    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "veil-model"

    const/4 p3, -0x4

    invoke-direct {p1, p2, p3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Lcom/veil/rear/CarModel;->thread:Landroid/os/HandlerThread;

    .line 74
    iget-object p1, p0, Lcom/veil/rear/CarModel;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 75
    new-instance p1, Landroid/os/Handler;

    iget-object p2, p0, Lcom/veil/rear/CarModel;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/veil/rear/CarModel;->gl:Landroid/os/Handler;

    .line 76
    return-void
.end method

.method static around(Ljava/io/File;Lcom/veil/rear/CarModel$Look;I)[Landroid/graphics/Bitmap;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    new-instance v0, Lcom/veil/rear/CarModel;

    invoke-direct {v0, p0}, Lcom/veil/rear/CarModel;-><init>(Ljava/io/File;)V

    .line 136
    :try_start_0
    new-array p0, p2, [Landroid/graphics/Bitmap;

    .line 137
    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_1

    .line 138
    new-instance v8, Lcom/veil/rear/CarModel$Look;

    iget v2, p1, Lcom/veil/rear/CarModel$Look;->yaw:F

    const/high16 v3, 0x43b40000    # 360.0f

    int-to-float v4, v1

    mul-float/2addr v4, v3

    int-to-float v3, p2

    div-float/2addr v4, v3

    add-float v3, v2, v4

    iget v4, p1, Lcom/veil/rear/CarModel$Look;->pitch:F

    iget v5, p1, Lcom/veil/rear/CarModel$Look;->tip:I

    iget-boolean v6, p1, Lcom/veil/rear/CarModel$Look;->dark:Z

    iget-boolean v7, p1, Lcom/veil/rear/CarModel$Look;->green:Z

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/veil/rear/CarModel$Look;-><init>(FFIZZ)V

    invoke-direct {v0, v8}, Lcom/veil/rear/CarModel;->draw(Lcom/veil/rear/CarModel$Look;)Lcom/veil/rear/CarModel$Shot;

    move-result-object v2

    .line 139
    iget-boolean v3, p1, Lcom/veil/rear/CarModel$Look;->dark:Z

    if-eqz v3, :cond_0

    iget-object v2, v2, Lcom/veil/rear/CarModel$Shot;->dark:Landroid/graphics/Bitmap;

    goto :goto_1

    :cond_0
    iget-object v2, v2, Lcom/veil/rear/CarModel$Shot;->lit:Landroid/graphics/Bitmap;

    :goto_1
    aput-object v2, p0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 141
    :cond_1
    nop

    .line 142
    invoke-direct {v0}, Lcom/veil/rear/CarModel;->release()V

    .line 141
    return-object p0

    .line 142
    :catchall_0
    move-exception p0

    invoke-direct {v0}, Lcom/veil/rear/CarModel;->release()V

    throw p0
.end method

.method private at(Ljava/lang/String;)I
    .locals 1

    .line 416
    iget v0, p0, Lcom/veil/rear/CarModel;->program:I

    invoke-static {v0, p1}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    return p1
.end method

.method private bind(II)I
    .locals 2

    .line 431
    const/4 v0, 0x0

    if-ltz p2, :cond_0

    iget-object v1, p0, Lcom/veil/rear/CarModel;->textures:[I

    array-length v1, v1

    if-ge p2, v1, :cond_0

    iget-object v1, p0, Lcom/veil/rear/CarModel;->textures:[I

    aget p2, v1, p2

    goto :goto_0

    :cond_0
    move p2, v0

    .line 432
    :goto_0
    const v1, 0x84c0

    add-int/2addr p1, v1

    invoke-static {p1}, Landroid/opengl/GLES30;->glActiveTexture(I)V

    .line 433
    const/16 p1, 0xde1

    invoke-static {p1, p2}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 434
    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static check(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 438
    invoke-static {}, Landroid/opengl/GLES30;->glGetError()I

    move-result v0

    .line 439
    const/16 v1, 0x505

    if-eq v0, v1, :cond_1

    .line 440
    if-nez v0, :cond_0

    .line 441
    return-void

    .line 440
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ": GL "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 439
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u6a21\u578b\u592a\u5927\uff0c\u624b\u673a\u5185\u5b58\u4e0d\u591f"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static depth([F[F)F
    .locals 4

    .line 414
    const/4 v0, 0x2

    aget v1, p0, v0

    const/4 v2, 0x0

    aget v2, p1, v2

    mul-float/2addr v1, v2

    const/4 v2, 0x6

    aget v2, p0, v2

    const/4 v3, 0x1

    aget v3, p1, v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    const/16 v2, 0xa

    aget v2, p0, v2

    aget p1, p1, v0

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    const/16 p1, 0xe

    aget p0, p0, p1

    add-float/2addr v1, p0

    return v1
.end method

.method private draw(Lcom/veil/rear/CarModel$Look;)Lcom/veil/rear/CarModel$Shot;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 164
    iget-object v1, v0, Lcom/veil/rear/CarModel;->model:Lcom/veil/rear/GlbModel;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v1, :cond_0

    move v9, v3

    goto :goto_0

    :cond_0
    move v9, v4

    .line 165
    :goto_0
    if-eqz v9, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/veil/rear/CarModel;->load()V

    .line 166
    :cond_1
    iget-object v1, v0, Lcom/veil/rear/CarModel;->model:Lcom/veil/rear/GlbModel;

    iget v5, v2, Lcom/veil/rear/CarModel$Look;->tip:I

    invoke-virtual {v1, v5}, Lcom/veil/rear/GlbModel;->size(I)[F

    move-result-object v1

    .line 167
    nop

    .line 168
    iget-boolean v5, v2, Lcom/veil/rear/CarModel$Look;->dark:Z

    const/4 v6, 0x2

    if-eqz v5, :cond_3

    .line 170
    invoke-direct {v0, v2, v1, v4}, Lcom/veil/rear/CarModel;->picture(Lcom/veil/rear/CarModel$Look;[FZ)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 171
    invoke-static {v5}, Lcom/veil/rear/StaticView;->solid(Landroid/graphics/Bitmap;)[I

    move-result-object v11

    .line 172
    const/16 v12, 0x1b8

    sget-object v13, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v14, 0x2f8

    invoke-static {v14, v12, v13}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 173
    invoke-virtual {v12, v4}, Landroid/graphics/Bitmap;->setDensity(I)V

    .line 174
    if-eqz v11, :cond_2

    new-instance v13, Landroid/graphics/Canvas;

    invoke-direct {v13, v12}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    aget v14, v11, v4

    aget v15, v11, v3

    aget v16, v11, v6

    aget v17, v11, v4

    sub-int v6, v16, v17

    const/16 v16, 0x3

    aget v16, v11, v16

    aget v17, v11, v3

    sub-int v10, v16, v17

    .line 175
    invoke-static {v5, v14, v15, v6, v10}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v5

    iget-boolean v6, v2, Lcom/veil/rear/CarModel$Look;->green:Z

    invoke-static {v5, v6}, Lcom/veil/rear/Backlight;->shade(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v5

    aget v6, v11, v4

    int-to-float v6, v6

    aget v10, v11, v3

    int-to-float v10, v10

    .line 174
    const/4 v11, 0x0

    invoke-virtual {v13, v5, v6, v10, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 177
    :cond_2
    move-object v11, v12

    goto :goto_1

    .line 168
    :cond_3
    const/4 v11, 0x0

    .line 177
    :goto_1
    iget v5, v2, Lcom/veil/rear/CarModel$Look;->pitch:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v5

    iget v10, v2, Lcom/veil/rear/CarModel$Look;->yaw:F

    float-to-double v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v12

    .line 178
    const/4 v10, 0x2

    aget v10, v1, v10

    float-to-double v14, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->abs(D)D

    move-result-wide v16

    mul-double v14, v14, v16

    aget v4, v1, v4

    float-to-double v3, v4

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    mul-double/2addr v3, v12

    add-double/2addr v14, v3

    .line 179
    new-instance v12, Lcom/veil/rear/CarModel$Shot;

    const/4 v3, 0x1

    invoke-direct {v0, v2, v1, v3}, Lcom/veil/rear/CarModel;->picture(Lcom/veil/rear/CarModel$Look;[FZ)Landroid/graphics/Bitmap;

    move-result-object v4

    aget v10, v1, v3

    const v13, 0x4404c000    # 531.0f

    mul-float/2addr v10, v13

    aget v1, v1, v3

    float-to-double v1, v1

    .line 180
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    mul-double v1, v1, v16

    move-wide/from16 v16, v7

    const-wide/16 v7, 0x0

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    mul-double/2addr v14, v5

    add-double/2addr v1, v14

    const-wide v5, 0x4070980000000000L    # 265.5

    mul-double/2addr v1, v5

    double-to-float v6, v1

    move-object v1, v12

    move-object/from16 v2, p1

    move-object v3, v4

    move-object v4, v11

    move v5, v10

    invoke-direct/range {v1 .. v6}, Lcom/veil/rear/CarModel$Shot;-><init>(Lcom/veil/rear/CarModel$Look;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;FF)V

    .line 181
    const-string v1, " ms"

    const-string v2, "VeilModel"

    if-eqz v9, :cond_4

    iget-object v3, v0, Lcom/veil/rear/CarModel;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x400

    div-long/2addr v3, v5

    iget v5, v0, Lcom/veil/rear/CarModel;->triangles:I

    iget-object v0, v0, Lcom/veil/rear/CarModel;->model:Lcom/veil/rear/GlbModel;

    iget-object v0, v0, Lcom/veil/rear/GlbModel;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 182
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long v6, v6, v16

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "loaded "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " KB, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " triangles, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " draws, "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 181
    invoke-static {v2, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 183
    :cond_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long v3, v3, v16

    const-wide/16 v5, 0x3c

    cmp-long v0, v3, v5

    if-lez v0, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long v3, v3, v16

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "drew in "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    :cond_5
    :goto_2
    return-object v12
.end method

.method private draw(Lcom/veil/rear/GlbModel$Part;)V
    .locals 10

    .line 419
    iget-object v0, p1, Lcom/veil/rear/GlbModel$Part;->material:Lcom/veil/rear/GlbModel$Material;

    .line 420
    iget-boolean v1, v0, Lcom/veil/rear/GlbModel$Material;->twoSided:Z

    const/16 v2, 0xb44

    if-eqz v1, :cond_0

    invoke-static {v2}, Landroid/opengl/GLES30;->glDisable(I)V

    goto :goto_0

    :cond_0
    invoke-static {v2}, Landroid/opengl/GLES30;->glEnable(I)V

    .line 421
    :goto_0
    const-string v1, "base"

    invoke-direct {p0, v1}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v1

    iget-object v2, v0, Lcom/veil/rear/GlbModel$Material;->base:[F

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v1, v3, v2, v4}, Landroid/opengl/GLES30;->glUniform4fv(II[FI)V

    .line 422
    const-string v1, "glow"

    invoke-direct {p0, v1}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v1

    iget-object v2, v0, Lcom/veil/rear/GlbModel$Material;->glow:[F

    invoke-static {v1, v3, v2, v4}, Landroid/opengl/GLES30;->glUniform3fv(II[FI)V

    .line 423
    const-string v1, "surface"

    invoke-direct {p0, v1}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v1

    iget v2, v0, Lcom/veil/rear/GlbModel$Material;->metal:F

    iget v5, v0, Lcom/veil/rear/GlbModel$Material;->rough:F

    iget v6, v0, Lcom/veil/rear/GlbModel$Material;->coat:F

    iget-boolean v7, v0, Lcom/veil/rear/GlbModel$Material;->blend:Z

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    if-eqz v7, :cond_1

    move v7, v8

    goto :goto_1

    :cond_1
    move v7, v9

    :goto_1
    invoke-static {v1, v2, v5, v6, v7}, Landroid/opengl/GLES30;->glUniform4f(IFFFF)V

    .line 424
    const-string v1, "cutoff"

    invoke-direct {p0, v1}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v1

    iget v2, v0, Lcom/veil/rear/GlbModel$Material;->cutoff:F

    invoke-static {v1, v2}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 425
    const-string v1, "unlit"

    invoke-direct {p0, v1}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v1

    iget-boolean v2, v0, Lcom/veil/rear/GlbModel$Material;->unlit:Z

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    move v8, v9

    :goto_2
    invoke-static {v1, v8}, Landroid/opengl/GLES30;->glUniform1f(IF)V

    .line 426
    const-string v1, "has"

    invoke-direct {p0, v1}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v1

    iget v2, v0, Lcom/veil/rear/GlbModel$Material;->baseImage:I

    invoke-direct {p0, v4, v2}, Lcom/veil/rear/CarModel;->bind(II)I

    move-result v2

    iget v4, v0, Lcom/veil/rear/GlbModel$Material;->surfaceImage:I

    invoke-direct {p0, v3, v4}, Lcom/veil/rear/CarModel;->bind(II)I

    move-result v3

    const/4 v4, 0x2

    iget v0, v0, Lcom/veil/rear/GlbModel$Material;->glowImage:I

    invoke-direct {p0, v4, v0}, Lcom/veil/rear/CarModel;->bind(II)I

    move-result v0

    invoke-static {v1, v2, v3, v0}, Landroid/opengl/GLES30;->glUniform3i(IIII)V

    .line 427
    iget v0, p1, Lcom/veil/rear/GlbModel$Part;->count:I

    iget p1, p1, Lcom/veil/rear/GlbModel$Part;->first:I

    const/4 v1, 0x4

    mul-int/2addr p1, v1

    const/16 v2, 0x1405

    invoke-static {v1, v0, v2, p1}, Landroid/opengl/GLES30;->glDrawElements(IIII)V

    .line 428
    return-void
.end method

.method private drawNext()V
    .locals 3

    .line 108
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/CarModel;->next:Lcom/veil/rear/CarModel$Look;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/veil/rear/CarModel;->queued:Z

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 109
    iget-boolean v1, p0, Lcom/veil/rear/CarModel;->closed:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/veil/rear/CarModel;->broken:Z

    if-eqz v1, :cond_0

    goto :goto_1

    .line 111
    :cond_0
    :try_start_1
    invoke-direct {p0, v0}, Lcom/veil/rear/CarModel;->draw(Lcom/veil/rear/CarModel$Look;)Lcom/veil/rear/CarModel$Shot;

    move-result-object v0

    .line 112
    iget-object v1, p0, Lcom/veil/rear/CarModel;->main:Landroid/os/Handler;

    new-instance v2, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda4;-><init>(Lcom/veil/rear/CarModel;Lcom/veil/rear/CarModel$Shot;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 118
    goto :goto_0

    .line 113
    :catchall_0
    move-exception v0

    .line 114
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/veil/rear/CarModel;->broken:Z

    .line 115
    const-string v1, "VeilModel"

    const-string v2, "draw"

    invoke-static {v1, v2, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 116
    invoke-direct {p0}, Lcom/veil/rear/CarModel;->release()V

    .line 117
    iget-object v1, p0, Lcom/veil/rear/CarModel;->main:Landroid/os/Handler;

    new-instance v2, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda5;-><init>(Lcom/veil/rear/CarModel;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 119
    :goto_0
    return-void

    .line 109
    :cond_1
    :goto_1
    return-void

    .line 108
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method static keyOf(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    .line 78
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$picture$4([FLcom/veil/rear/GlbModel$Part;Lcom/veil/rear/GlbModel$Part;)I
    .locals 0

    .line 396
    iget-object p1, p1, Lcom/veil/rear/GlbModel$Part;->centre:[F

    invoke-static {p0, p1}, Lcom/veil/rear/CarModel;->depth([F[F)F

    move-result p1

    iget-object p2, p2, Lcom/veil/rear/GlbModel$Part;->centre:[F

    invoke-static {p0, p2}, Lcom/veil/rear/CarModel;->depth([F[F)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$shoot$0(Ljava/util/function/Consumer;Lcom/veil/rear/CarModel$Shot;)V
    .locals 0

    .line 95
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private load()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    iget-object v0, p0, Lcom/veil/rear/CarModel;->file:Ljava/io/File;

    invoke-static {v0}, Lcom/veil/rear/GlbModel;->read(Ljava/io/File;)Lcom/veil/rear/GlbModel;

    move-result-object v0

    .line 190
    invoke-direct {p0}, Lcom/veil/rear/CarModel;->start()V

    .line 191
    const/4 v1, 0x3

    new-array v2, v1, [I

    .line 192
    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/opengl/GLES30;->glGenBuffers(I[II)V

    .line 193
    const/4 v4, 0x2

    aget v5, v2, v4

    const v6, 0x8892

    invoke-static {v6, v5}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 194
    const/16 v5, 0x20

    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 195
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v8

    const/16 v9, 0x8

    new-array v9, v9, [F

    fill-array-data v9, :array_0

    invoke-virtual {v8, v9}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 196
    const v8, 0x88e4

    invoke-static {v6, v5, v7, v8}, Landroid/opengl/GLES30;->glBufferData(IILjava/nio/Buffer;I)V

    .line 197
    aget v4, v2, v4

    iput v4, p0, Lcom/veil/rear/CarModel;->quad:I

    .line 198
    aget v4, v2, v3

    invoke-static {v6, v4}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 199
    iget-object v4, v0, Lcom/veil/rear/GlbModel;->vertices:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->limit()I

    move-result v4

    iget-object v5, v0, Lcom/veil/rear/GlbModel;->vertices:Ljava/nio/ByteBuffer;

    invoke-static {v6, v4, v5, v8}, Landroid/opengl/GLES30;->glBufferData(IILjava/nio/Buffer;I)V

    .line 200
    aget v4, v2, v3

    iput v4, p0, Lcom/veil/rear/CarModel;->vertexBuffer:I

    .line 201
    const/4 v4, 0x1

    aget v2, v2, v4

    const v4, 0x8893

    invoke-static {v4, v2}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 202
    iget-object v2, v0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    invoke-virtual {v2}, Ljava/nio/IntBuffer;->limit()I

    move-result v2

    mul-int/lit8 v2, v2, 0x4

    iget-object v5, v0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    invoke-static {v4, v2, v5, v8}, Landroid/opengl/GLES30;->glBufferData(IILjava/nio/Buffer;I)V

    .line 203
    iget-object v2, v0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    invoke-virtual {v2}, Ljava/nio/IntBuffer;->limit()I

    move-result v2

    div-int/2addr v2, v1

    iput v2, p0, Lcom/veil/rear/CarModel;->triangles:I

    .line 205
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/veil/rear/GlbModel;->vertices:Ljava/nio/ByteBuffer;

    .line 206
    iput-object v1, v0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    .line 207
    nop

    .line 208
    iget-object v2, v0, Lcom/veil/rear/GlbModel;->images:[Ljava/nio/ByteBuffer;

    array-length v4, v2

    move v5, v3

    move v6, v5

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v7, v2, v5

    if-eqz v7, :cond_0

    add-int/lit8 v6, v6, 0x1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 209
    :cond_1
    iget-object v2, v0, Lcom/veil/rear/GlbModel;->images:[Ljava/nio/ByteBuffer;

    array-length v2, v2

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/veil/rear/CarModel;->textures:[I

    .line 210
    nop

    :goto_1
    iget-object v2, p0, Lcom/veil/rear/CarModel;->textures:[I

    array-length v2, v2

    if-ge v3, v2, :cond_4

    .line 211
    iget-object v2, v0, Lcom/veil/rear/GlbModel;->images:[Ljava/nio/ByteBuffer;

    aget-object v2, v2, v3

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/veil/rear/CarModel;->textures:[I

    iget-object v4, v0, Lcom/veil/rear/GlbModel;->images:[Ljava/nio/ByteBuffer;

    aget-object v4, v4, v3

    const/16 v5, 0xa

    if-le v6, v5, :cond_2

    const/16 v5, 0x200

    goto :goto_2

    :cond_2
    const/16 v5, 0x400

    :goto_2
    invoke-static {v4, v5}, Lcom/veil/rear/CarModel;->texture(Ljava/nio/ByteBuffer;I)I

    move-result v4

    aput v4, v2, v3

    .line 212
    :cond_3
    iget-object v2, v0, Lcom/veil/rear/GlbModel;->images:[Ljava/nio/ByteBuffer;

    aput-object v1, v2, v3

    .line 210
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 214
    :cond_4
    const-string v1, "load"

    invoke-static {v1}, Lcom/veil/rear/CarModel;->check(Ljava/lang/String;)V

    .line 215
    iput-object v0, p0, Lcom/veil/rear/CarModel;->model:Lcom/veil/rear/GlbModel;

    .line 216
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
.end method

.method static once(Ljava/io/File;Lcom/veil/rear/CarModel$Look;)Lcom/veil/rear/CarModel$Shot;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    new-instance v0, Lcom/veil/rear/CarModel;

    invoke-direct {v0, p0}, Lcom/veil/rear/CarModel;-><init>(Ljava/io/File;)V

    .line 129
    :try_start_0
    invoke-direct {v0, p1}, Lcom/veil/rear/CarModel;->draw(Lcom/veil/rear/CarModel$Look;)Lcom/veil/rear/CarModel$Shot;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    invoke-direct {v0}, Lcom/veil/rear/CarModel;->release()V

    .line 129
    return-object p0

    .line 130
    :catchall_0
    move-exception p0

    invoke-direct {v0}, Lcom/veil/rear/CarModel;->release()V

    throw p0
.end method

.method private picture(Lcom/veil/rear/CarModel$Look;[FZ)Landroid/graphics/Bitmap;
    .locals 35
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 343
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0x10

    new-array v9, v2, [F

    new-array v15, v2, [F

    new-array v14, v2, [F

    new-array v13, v2, [F

    new-array v12, v2, [F

    new-array v2, v2, [F

    .line 344
    iget v5, v1, Lcom/veil/rear/CarModel$Look;->yaw:F

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v3, v9

    invoke-static/range {v3 .. v8}, Landroid/opengl/Matrix;->setRotateM([FIFFFF)V

    .line 345
    iget-object v3, v0, Lcom/veil/rear/CarModel;->model:Lcom/veil/rear/GlbModel;

    iget v4, v1, Lcom/veil/rear/CarModel$Look;->tip:I

    invoke-virtual {v3, v4}, Lcom/veil/rear/GlbModel;->upright(I)[F

    move-result-object v7

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v3, v13

    move-object v5, v9

    invoke-static/range {v3 .. v8}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 346
    iget v3, v1, Lcom/veil/rear/CarModel$Look;->pitch:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v3

    .line 347
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    const-wide/high16 v7, 0x4010000000000000L    # 4.0

    mul-double/2addr v5, v7

    double-to-float v5, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    mul-double/2addr v3, v7

    double-to-float v3, v3

    const/4 v8, 0x3

    new-array v7, v8, [F

    const/4 v6, 0x0

    const/4 v4, 0x0

    aput v4, v7, v6

    const/4 v11, 0x1

    aput v5, v7, v11

    const/4 v5, 0x2

    aput v3, v7, v5

    .line 348
    aget v3, v7, v6

    aget v16, v7, v11

    aget v17, v7, v5

    const/high16 v19, 0x3f800000    # 1.0f

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object v10, v15

    move/from16 v25, v11

    move/from16 v11, v18

    move-object/from16 v26, v12

    move v12, v3

    move-object v3, v13

    move/from16 v13, v16

    move-object/from16 v27, v14

    move/from16 v14, v17

    move-object/from16 v28, v15

    move/from16 v15, v21

    move/from16 v16, v22

    move/from16 v17, v23

    move/from16 v18, v24

    invoke-static/range {v10 .. v20}, Landroid/opengl/Matrix;->setLookAtM([FIFFFFFFFFF)V

    .line 349
    nop

    .line 351
    const v21, -0x416b82a7

    const v23, 0x40a66666    # 5.2f

    const/16 v17, 0x0

    const v18, -0x40ffc24a

    const v19, 0x3f003db6

    const v20, 0x3e947d59

    const v22, 0x40333333    # 2.8f

    move-object/from16 v16, v27

    invoke-static/range {v16 .. v23}, Landroid/opengl/Matrix;->frustumM([FIFFFFFF)V

    .line 352
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v13, v3

    move-object/from16 v3, v26

    move v14, v4

    move v4, v12

    move v12, v5

    move-object/from16 v5, v27

    move v15, v6

    move v6, v10

    move-object v10, v7

    move-object/from16 v7, v28

    move/from16 v16, v8

    move v8, v11

    invoke-static/range {v3 .. v8}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 354
    const v3, 0x8d40

    iget v4, v0, Lcom/veil/rear/CarModel;->drawInto:I

    invoke-static {v3, v4}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 355
    const/16 v11, 0x2f8

    const/16 v8, 0x1b8

    invoke-static {v15, v15, v11, v8}, Landroid/opengl/GLES30;->glViewport(IIII)V

    .line 356
    invoke-static/range {v25 .. v25}, Landroid/opengl/GLES30;->glDepthMask(Z)V

    .line 357
    invoke-static {v14, v14, v14, v14}, Landroid/opengl/GLES30;->glClearColor(FFFF)V

    .line 358
    const/16 v3, 0x4100

    invoke-static {v3}, Landroid/opengl/GLES30;->glClear(I)V

    .line 359
    const/16 v3, 0xbe2

    invoke-static {v3}, Landroid/opengl/GLES30;->glEnable(I)V

    .line 360
    const/16 v3, 0x303

    move/from16 v7, v25

    invoke-static {v7, v3}, Landroid/opengl/GLES30;->glBlendFunc(II)V

    .line 361
    const/16 v3, 0x900

    invoke-static {v3}, Landroid/opengl/GLES30;->glFrontFace(I)V

    .line 362
    const v6, 0x8892

    const-string v5, "all"

    const/16 v17, 0xb71

    const/4 v4, 0x5

    const/4 v3, 0x4

    if-eqz p3, :cond_1

    iget v1, v1, Lcom/veil/rear/CarModel$Look;->pitch:F

    cmpl-float v1, v1, v14

    if-lez v1, :cond_1

    .line 363
    invoke-static/range {v17 .. v17}, Landroid/opengl/GLES30;->glDisable(I)V

    .line 364
    const/16 v1, 0xb44

    invoke-static {v1}, Landroid/opengl/GLES30;->glDisable(I)V

    .line 365
    iget v1, v0, Lcom/veil/rear/CarModel;->shadowProgram:I

    invoke-static {v1}, Landroid/opengl/GLES30;->glUseProgram(I)V

    .line 366
    const/4 v1, 0x0

    const/4 v14, 0x0

    const/16 v18, 0x0

    move v11, v3

    move-object v3, v2

    move/from16 v4, v18

    move-object v11, v5

    move-object/from16 v5, v26

    move v6, v1

    move v1, v7

    move-object v7, v9

    move v9, v8

    move v8, v14

    invoke-static/range {v3 .. v8}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 367
    iget v3, v0, Lcom/veil/rear/CarModel;->shadowProgram:I

    invoke-static {v3, v11}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v3

    invoke-static {v3, v1, v15, v2, v15}, Landroid/opengl/GLES30;->glUniformMatrix4fv(IIZ[FI)V

    .line 368
    iget v3, v0, Lcom/veil/rear/CarModel;->shadowProgram:I

    const-string v4, "ground"

    invoke-static {v3, v4}, Landroid/opengl/GLES30;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v3

    aget v4, p2, v15

    const v5, 0x3f0f5c29    # 0.56f

    mul-float/2addr v4, v5

    aget v5, p2, v1

    neg-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    aget v6, p2, v12

    const v7, 0x3f1eb852    # 0.62f

    mul-float/2addr v6, v7

    invoke-static {v3, v4, v5, v6}, Landroid/opengl/GLES30;->glUniform3f(IFFF)V

    .line 369
    iget v3, v0, Lcom/veil/rear/CarModel;->quad:I

    const v4, 0x8892

    invoke-static {v4, v3}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 370
    move v3, v1

    :goto_0
    const/4 v5, 0x4

    if-ge v3, v5, :cond_0

    invoke-static {v3}, Landroid/opengl/GLES30;->glDisableVertexAttribArray(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 371
    :cond_0
    invoke-static {v15}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    .line 372
    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x2

    const/16 v22, 0x1406

    const/16 v23, 0x0

    invoke-static/range {v20 .. v25}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 373
    const/4 v3, 0x5

    const/4 v5, 0x4

    invoke-static {v3, v15, v5}, Landroid/opengl/GLES30;->glDrawArrays(III)V

    goto :goto_1

    .line 362
    :cond_1
    move v3, v4

    move-object v11, v5

    move v4, v6

    move v1, v7

    move v9, v8

    .line 376
    :goto_1
    invoke-static/range {v17 .. v17}, Landroid/opengl/GLES30;->glEnable(I)V

    .line 377
    iget v5, v0, Lcom/veil/rear/CarModel;->program:I

    invoke-static {v5}, Landroid/opengl/GLES30;->glUseProgram(I)V

    .line 378
    const-string v5, "place"

    invoke-direct {v0, v5}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5, v1, v15, v13, v15}, Landroid/opengl/GLES30;->glUniformMatrix4fv(IIZ[FI)V

    .line 379
    invoke-direct {v0, v11}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v5

    move-object/from16 v6, v26

    invoke-static {v5, v1, v15, v6, v15}, Landroid/opengl/GLES30;->glUniformMatrix4fv(IIZ[FI)V

    .line 380
    const-string v5, "turn"

    invoke-direct {v0, v5}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v5

    aget v6, v13, v15

    aget v7, v13, v1

    aget v8, v13, v12

    const/4 v11, 0x4

    aget v14, v13, v11

    aget v11, v13, v3

    const/16 v17, 0x6

    aget v20, v13, v17

    const/16 v21, 0x8

    aget v22, v13, v21

    const/16 v9, 0x9

    aget v24, v13, v9

    const/16 v25, 0xa

    aget v25, v13, v25

    new-array v9, v9, [F

    aput v6, v9, v15

    aput v7, v9, v1

    aput v8, v9, v12

    aput v14, v9, v16

    const/4 v6, 0x4

    aput v11, v9, v6

    aput v20, v9, v3

    aput v22, v9, v17

    const/4 v3, 0x7

    aput v24, v9, v3

    aput v25, v9, v21

    invoke-static {v5, v1, v15, v9, v15}, Landroid/opengl/GLES30;->glUniformMatrix3fv(IIZ[FI)V

    .line 381
    const-string v3, "eye"

    invoke-direct {v0, v3}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3, v1, v10, v15}, Landroid/opengl/GLES30;->glUniform3fv(II[FI)V

    .line 382
    const-string v3, "baseMap"

    invoke-direct {v0, v3}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3, v15}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 383
    const-string v3, "surfaceMap"

    invoke-direct {v0, v3}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3, v1}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 384
    const-string v1, "glowMap"

    invoke-direct {v0, v1}, Lcom/veil/rear/CarModel;->at(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1, v12}, Landroid/opengl/GLES30;->glUniform1i(II)V

    .line 385
    iget v1, v0, Lcom/veil/rear/CarModel;->vertexBuffer:I

    invoke-static {v4, v1}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    .line 386
    move v6, v15

    :goto_2
    const/4 v1, 0x4

    if-ge v6, v1, :cond_2

    invoke-static {v6}, Landroid/opengl/GLES30;->glEnableVertexAttribArray(I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 387
    :cond_2
    const/16 v11, 0x1c

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x3

    const/16 v9, 0x1406

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 388
    const/16 v33, 0x1c

    const/16 v34, 0xc

    const/16 v29, 0x1

    const/16 v30, 0x3

    const/16 v31, 0x1400

    const/16 v32, 0x1

    invoke-static/range {v29 .. v34}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 389
    const/16 v7, 0x1c

    const/16 v8, 0x10

    const/4 v3, 0x2

    const/4 v4, 0x2

    const/16 v5, 0x1406

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 390
    const/16 v34, 0x18

    const/16 v29, 0x3

    const/16 v30, 0x4

    const/16 v31, 0x1401

    invoke-static/range {v29 .. v34}, Landroid/opengl/GLES30;->glVertexAttribPointer(IIIZII)V

    .line 392
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 393
    iget-object v3, v0, Lcom/veil/rear/CarModel;->model:Lcom/veil/rear/GlbModel;

    iget-object v3, v3, Lcom/veil/rear/GlbModel;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/veil/rear/GlbModel$Part;

    iget-object v5, v4, Lcom/veil/rear/GlbModel$Part;->material:Lcom/veil/rear/GlbModel$Material;

    iget-boolean v5, v5, Lcom/veil/rear/GlbModel$Material;->blend:Z

    if-eqz v5, :cond_3

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_3
    invoke-direct {v0, v4}, Lcom/veil/rear/CarModel;->draw(Lcom/veil/rear/GlbModel$Part;)V

    goto :goto_3

    .line 394
    :cond_4
    invoke-static {v15}, Landroid/opengl/GLES30;->glDepthMask(Z)V

    .line 395
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    move-object v3, v2

    move-object/from16 v5, v28

    move-object v7, v13

    invoke-static/range {v3 .. v8}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    .line 396
    new-instance v3, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda2;

    invoke-direct {v3, v2}, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda2;-><init>([F)V

    invoke-interface {v1, v3}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 397
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/veil/rear/GlbModel$Part;

    invoke-direct {v0, v2}, Lcom/veil/rear/CarModel;->draw(Lcom/veil/rear/GlbModel$Part;)V

    goto :goto_4

    .line 399
    :cond_5
    iget v1, v0, Lcom/veil/rear/CarModel;->drawInto:I

    const v2, 0x8ca8

    invoke-static {v2, v1}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 400
    const v1, 0x8ca9

    iget v3, v0, Lcom/veil/rear/CarModel;->readFrom:I

    invoke-static {v1, v3}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 401
    const/16 v12, 0x4000

    const/16 v13, 0x2600

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x2f8

    const/16 v7, 0x1b8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x2f8

    const/16 v11, 0x1b8

    invoke-static/range {v4 .. v13}, Landroid/opengl/GLES30;->glBlitFramebuffer(IIIIIIIIII)V

    .line 402
    iget v1, v0, Lcom/veil/rear/CarModel;->readFrom:I

    invoke-static {v2, v1}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 403
    iget-object v1, v0, Lcom/veil/rear/CarModel;->pixels:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v15}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 404
    const/16 v7, 0x1401

    iget-object v8, v0, Lcom/veil/rear/CarModel;->pixels:Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/16 v4, 0x2f8

    const/16 v5, 0x1b8

    const/16 v6, 0x1908

    invoke-static/range {v2 .. v8}, Landroid/opengl/GLES30;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 405
    const-string v1, "draw"

    invoke-static {v1}, Lcom/veil/rear/CarModel;->check(Ljava/lang/String;)V

    .line 406
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x2f8

    const/16 v3, 0x1b8

    invoke-static {v2, v3, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 407
    iget-object v2, v0, Lcom/veil/rear/CarModel;->pixels:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v15}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 408
    iget-object v0, v0, Lcom/veil/rear/CarModel;->pixels:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 409
    invoke-virtual {v1, v15}, Landroid/graphics/Bitmap;->setDensity(I)V

    .line 410
    return-object v1
.end method

.method private static program(Ljava/lang/String;Ljava/lang/String;)I
    .locals 8

    .line 283
    invoke-static {}, Landroid/opengl/GLES30;->glCreateProgram()I

    move-result v0

    .line 284
    const/4 v1, 0x1

    new-array v1, v1, [I

    .line 285
    const v2, 0x8b30

    const v3, 0x8b31

    filled-new-array {v3, v2}, [I

    move-result-object v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x2

    if-ge v5, v6, :cond_2

    aget v6, v2, v5

    .line 286
    invoke-static {v6}, Landroid/opengl/GLES30;->glCreateShader(I)I

    move-result v7

    .line 287
    if-ne v6, v3, :cond_0

    move-object v6, p0

    goto :goto_1

    :cond_0
    move-object v6, p1

    :goto_1
    invoke-static {v7, v6}, Landroid/opengl/GLES30;->glShaderSource(ILjava/lang/String;)V

    .line 288
    invoke-static {v7}, Landroid/opengl/GLES30;->glCompileShader(I)V

    .line 289
    const v6, 0x8b81

    invoke-static {v7, v6, v1, v4}, Landroid/opengl/GLES30;->glGetShaderiv(II[II)V

    .line 290
    aget v6, v1, v4

    if-eqz v6, :cond_1

    .line 291
    invoke-static {v0, v7}, Landroid/opengl/GLES30;->glAttachShader(II)V

    .line 285
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 290
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-static {v7}, Landroid/opengl/GLES30;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 293
    :cond_2
    invoke-static {v0}, Landroid/opengl/GLES30;->glLinkProgram(I)V

    .line 294
    const p0, 0x8b82

    invoke-static {v0, p0, v1, v4}, Landroid/opengl/GLES30;->glGetProgramiv(II[II)V

    .line 295
    aget p0, v1, v4

    if-eqz p0, :cond_3

    .line 296
    return v0

    .line 295
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-static {v0}, Landroid/opengl/GLES30;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private release()V
    .locals 4

    .line 444
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/CarModel;->model:Lcom/veil/rear/GlbModel;

    .line 445
    iget-object v0, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-ne v0, v1, :cond_0

    return-void

    .line 446
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 448
    iget-object v0, p0, Lcom/veil/rear/CarModel;->surface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/veil/rear/CarModel;->surface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 449
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/CarModel;->context:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/veil/rear/CarModel;->context:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 450
    :cond_2
    invoke-static {}, Landroid/opengl/EGL14;->eglReleaseThread()Z

    .line 451
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    .line 452
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/veil/rear/CarModel;->surface:Landroid/opengl/EGLSurface;

    .line 453
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/veil/rear/CarModel;->context:Landroid/opengl/EGLContext;

    .line 454
    return-void
.end method

.method static say(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 1

    .line 122
    instance-of v0, p0, Ljava/lang/OutOfMemoryError;

    if-eqz v0, :cond_0

    const-string p0, "\u6a21\u578b\u592a\u5927\uff0c\u624b\u673a\u5185\u5b58\u4e0d\u591f"

    goto :goto_0

    :cond_0
    instance-of v0, p0, Ljava/io/FileNotFoundException;

    if-eqz v0, :cond_1

    const-string p0, "\u65e0\u6cd5\u8bfb\u53d6\u6587\u4ef6\uff0c\u8bf7\u91cd\u65b0\u9009\u62e9"

    goto :goto_0

    .line 123
    :cond_1
    instance-of v0, p0, Ljava/io/IOException;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    const-string p0, "\u8fd9\u4e2a\u6a21\u578b\u753b\u4e0d\u51fa\u6765"

    .line 122
    :goto_0
    return-object p0
.end method

.method private start()V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 245
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    .line 246
    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    new-array v12, v3, [I

    .line 247
    iget-object v4, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    invoke-static {v4, v2, v0, v2, v3}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    .line 248
    new-array v2, v3, [Landroid/opengl/EGLConfig;

    .line 249
    iget-object v4, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    const/16 v5, 0xb

    new-array v5, v5, [I

    fill-array-data v5, :array_0

    const/4 v9, 0x1

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v7, v2

    move-object v10, v12

    invoke-static/range {v4 .. v11}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    .line 251
    aget v4, v12, v0

    const-string v5, "\u624b\u673a\u7684\u56fe\u5f62\u63a5\u53e3\u6ca1\u6709\u54cd\u5e94"

    if-eqz v4, :cond_2

    .line 252
    iget-object v4, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    aget-object v6, v2, v0

    sget-object v7, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/16 v8, 0x3098

    const/4 v9, 0x3

    const/16 v10, 0x3038

    filled-new-array {v8, v9, v10}, [I

    move-result-object v8

    invoke-static {v4, v6, v7, v8, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v4

    iput-object v4, p0, Lcom/veil/rear/CarModel;->context:Landroid/opengl/EGLContext;

    .line 253
    iget-object v4, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    aget-object v2, v2, v0

    const/16 v6, 0x3057

    const/16 v7, 0x3056

    filled-new-array {v6, v3, v7, v3, v10}, [I

    move-result-object v6

    invoke-static {v4, v2, v6, v0}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    move-result-object v2

    iput-object v2, p0, Lcom/veil/rear/CarModel;->surface:Landroid/opengl/EGLSurface;

    .line 254
    iget-object v2, p0, Lcom/veil/rear/CarModel;->display:Landroid/opengl/EGLDisplay;

    iget-object v4, p0, Lcom/veil/rear/CarModel;->surface:Landroid/opengl/EGLSurface;

    iget-object v6, p0, Lcom/veil/rear/CarModel;->surface:Landroid/opengl/EGLSurface;

    iget-object v7, p0, Lcom/veil/rear/CarModel;->context:Landroid/opengl/EGLContext;

    invoke-static {v2, v4, v6, v7}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 256
    new-array v2, v1, [I

    new-array v4, v9, [I

    .line 257
    invoke-static {v1, v2, v0}, Landroid/opengl/GLES30;->glGenFramebuffers(I[II)V

    .line 258
    invoke-static {v9, v4, v0}, Landroid/opengl/GLES30;->glGenRenderbuffers(I[II)V

    .line 259
    aget v6, v2, v0

    iput v6, p0, Lcom/veil/rear/CarModel;->drawInto:I

    .line 260
    aget v2, v2, v3

    iput v2, p0, Lcom/veil/rear/CarModel;->readFrom:I

    .line 261
    aget v2, v4, v0

    const v6, 0x8d41

    invoke-static {v6, v2}, Landroid/opengl/GLES30;->glBindRenderbuffer(II)V

    .line 262
    const/4 v2, 0x4

    const v7, 0x8058

    const/16 v8, 0x2f8

    const/16 v9, 0x1b8

    invoke-static {v6, v2, v7, v8, v9}, Landroid/opengl/GLES30;->glRenderbufferStorageMultisample(IIIII)V

    .line 263
    aget v10, v4, v3

    invoke-static {v6, v10}, Landroid/opengl/GLES30;->glBindRenderbuffer(II)V

    .line 264
    const v10, 0x81a6

    invoke-static {v6, v2, v10, v8, v9}, Landroid/opengl/GLES30;->glRenderbufferStorageMultisample(IIIII)V

    .line 265
    iget v2, p0, Lcom/veil/rear/CarModel;->drawInto:I

    const v10, 0x8d40

    invoke-static {v10, v2}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 266
    aget v0, v4, v0

    const v2, 0x8ce0

    invoke-static {v10, v2, v6, v0}, Landroid/opengl/GLES30;->glFramebufferRenderbuffer(IIII)V

    .line 267
    const v0, 0x8d00

    aget v3, v4, v3

    invoke-static {v10, v0, v6, v3}, Landroid/opengl/GLES30;->glFramebufferRenderbuffer(IIII)V

    .line 268
    invoke-static {v10}, Landroid/opengl/GLES30;->glCheckFramebufferStatus(I)I

    move-result v0

    const v3, 0x8cd5

    if-ne v0, v3, :cond_0

    .line 269
    aget v0, v4, v1

    invoke-static {v6, v0}, Landroid/opengl/GLES30;->glBindRenderbuffer(II)V

    .line 270
    invoke-static {v6, v7, v8, v9}, Landroid/opengl/GLES30;->glRenderbufferStorage(IIII)V

    .line 271
    iget v0, p0, Lcom/veil/rear/CarModel;->readFrom:I

    invoke-static {v10, v0}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 272
    aget v0, v4, v1

    invoke-static {v10, v2, v6, v0}, Landroid/opengl/GLES30;->glFramebufferRenderbuffer(IIII)V

    .line 273
    const v0, 0x146900

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/veil/rear/CarModel;->pixels:Ljava/nio/ByteBuffer;

    .line 274
    const-string v0, "#version 300 es\nlayout(location=0) in vec3 at; layout(location=1) in vec3 normal; layout(location=2) in vec2 uv; layout(location=3) in vec4 tint;\nuniform mat4 place,all; uniform mat3 turn; out vec3 world,facing; out vec2 point; out vec4 shade;\nvoid main(){vec4 p=place*vec4(at,1.);world=p.xyz;facing=turn*normal;point=uv;shade=tint;gl_Position=all*p;}"

    const-string v1, "#version 300 es\nprecision highp float;\nin vec3 world,facing; in vec2 point; in vec4 shade; out vec4 colour;\nuniform vec4 base; uniform vec3 glow,eye; uniform vec4 surface; uniform float cutoff,unlit; uniform ivec3 has;\nuniform sampler2D baseMap,surfaceMap,glowMap;\nvec3 lin(vec3 c){return pow(c,vec3(2.2));}\nfloat studio(vec3 d,float r){\n float s=mix(.10,.62,smoothstep(-.12-r*.6,.22+r*.6,d.y));\n s+=1.9*smoothstep(.62-.5*r,.86+.12*r,d.y)*(1.-.45*r);\n float band=(d.y-.27)/(.055+.35*r);\n s+=1.25*exp(-band*band)*(1.-.75*r)*smoothstep(.15,.7,abs(d.z));\n return s;}\nvoid main(){\n vec4 c=base*vec4(lin(shade.rgb),shade.a);\n if(has.x==1){vec4 t=texture(baseMap,point);c*=vec4(lin(t.rgb),t.a);}\n if(cutoff>=0.){if(c.a<cutoff)discard;c.a=1.;}\n float metal=surface.x,rough=surface.y;\n if(has.y==1){vec4 t=texture(surfaceMap,point);rough*=t.g;metal*=t.b;}\n rough=clamp(rough,.04,1.);\n vec3 light=glow;if(has.z==1)light*=lin(texture(glowMap,point).rgb);\n vec3 result;float alpha=surface.w>.5?c.a:1.;\n if(unlit>.5)result=(c.rgb+light)*alpha;\n else{\n  vec3 v=normalize(eye-world),n=normalize(facing);if(dot(n,v)<0.)n=-n;\n  float facingUs=clamp(dot(n,v),0.,1.),f=pow(1.-facingUs,5.);\n  vec3 f0=mix(vec3(.04),c.rgb,metal);\n  vec3 spec=(f0+(max(vec3(1.-rough),f0)-f0)*f)*studio(reflect(-v,n),rough);\n  spec+=surface.z*(.04+.96*f)*studio(reflect(-v,n),.04);\n  vec3 sun=normalize(vec3(-.35,.8,.6)),h=normalize(sun+v);\n  float power=2./(rough*rough*rough*rough+.002);\n  spec+=f0*pow(max(dot(n,h),0.),power)*min(6.,.12*(power+2.))*max(dot(n,sun),0.);\n  vec3 diff=c.rgb*(1.-metal)*(mix(.26,.78,n.y*.5+.5)+.62*max(dot(n,sun),0.));\n  result=diff*alpha+spec+light;}\n result=clamp(result*(2.51*result+.03)/(result*(2.43*result+.59)+.14),0.,1.);\n result=pow(result,vec3(1./2.2));\n alpha=max(alpha,max(result.r,max(result.g,result.b)));\n colour=vec4(result,alpha);}\n"

    invoke-static {v0, v1}, Lcom/veil/rear/CarModel;->program(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/veil/rear/CarModel;->program:I

    .line 275
    const-string v0, "#version 300 es\nlayout(location=0) in vec2 at; uniform mat4 all; uniform vec3 ground; out vec2 point;\nvoid main(){point=at;gl_Position=all*vec4(at.x*ground.x,ground.y,at.y*ground.z,1.);}"

    const-string v1, "#version 300 es\nprecision highp float; in vec2 point; out vec4 colour;\nvoid main(){vec2 d=max(abs(point)-vec2(.62,.5),0.)/vec2(.38,.5);float a=1.-smoothstep(0.,1.,length(d));colour=vec4(0.,0.,0.,.55*a*a);}"

    invoke-static {v0, v1}, Lcom/veil/rear/CarModel;->program(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/veil/rear/CarModel;->shadowProgram:I

    .line 280
    return-void

    .line 268
    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 254
    :cond_1
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 251
    :cond_2
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 4
        0x3040
        0x40
        0x3033
        0x1
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3038
    .end array-data
.end method

.method private static texture(Ljava/nio/ByteBuffer;I)I
    .locals 6

    .line 221
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v1, v0, [B

    .line 222
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 223
    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 224
    const/4 v2, 0x1

    iput-boolean v2, p0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 225
    const/4 v3, 0x0

    invoke-static {v1, v3, v0, p0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 226
    iget v4, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-gtz v4, :cond_0

    return v3

    .line 227
    :cond_0
    iput-boolean v3, p0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 228
    iput-boolean v3, p0, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    .line 229
    :goto_0
    iget v4, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v5, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    div-int/2addr v4, v5

    if-le v4, p1, :cond_1

    iget v4, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    iput v4, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_0

    .line 230
    :cond_1
    invoke-static {v1, v3, v0, p0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 231
    if-nez p0, :cond_2

    return v3

    .line 232
    :cond_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p1

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-eq p1, v0, :cond_3

    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p0, p1, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 233
    :cond_3
    new-array p1, v2, [I

    .line 234
    invoke-static {v2, p1, v3}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    .line 235
    aget v0, p1, v3

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 236
    invoke-static {v1, v3, p0, v3}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 237
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 238
    invoke-static {v1}, Landroid/opengl/GLES30;->glGenerateMipmap(I)V

    .line 239
    const/16 p0, 0x2801

    const/16 v0, 0x2703

    invoke-static {v1, p0, v0}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 240
    const/16 p0, 0x2800

    const/16 v0, 0x2601

    invoke-static {v1, p0, v0}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 241
    aget p0, p1, v3

    return p0
.end method


# virtual methods
.method close()V
    .locals 2

    .line 101
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/CarModel;->closed:Z

    .line 102
    iget-object v0, p0, Lcom/veil/rear/CarModel;->gl:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/CarModel;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 103
    iget-object v0, p0, Lcom/veil/rear/CarModel;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 104
    return-void
.end method

.method synthetic lambda$drawNext$2$com-veil-rear-CarModel(Lcom/veil/rear/CarModel$Shot;)V
    .locals 1

    .line 112
    iget-boolean v0, p0, Lcom/veil/rear/CarModel;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/CarModel;->shown:Ljava/util/function/Consumer;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$drawNext$3$com-veil-rear-CarModel(Ljava/lang/Throwable;)V
    .locals 1

    .line 117
    iget-boolean v0, p0, Lcom/veil/rear/CarModel;->closed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/CarModel;->failed:Ljava/util/function/Consumer;

    invoke-static {p1}, Lcom/veil/rear/CarModel;->say(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$shoot$1$com-veil-rear-CarModel(Lcom/veil/rear/CarModel$Look;Ljava/util/function/Consumer;)V
    .locals 2

    .line 92
    iget-boolean v0, p0, Lcom/veil/rear/CarModel;->broken:Z

    if-eqz v0, :cond_0

    return-void

    .line 94
    :cond_0
    :try_start_0
    invoke-direct {p0, p1}, Lcom/veil/rear/CarModel;->draw(Lcom/veil/rear/CarModel$Look;)Lcom/veil/rear/CarModel$Shot;

    move-result-object p1

    .line 95
    iget-object v0, p0, Lcom/veil/rear/CarModel;->main:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda6;

    invoke-direct {v1, p2, p1}, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda6;-><init>(Ljava/util/function/Consumer;Lcom/veil/rear/CarModel$Shot;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p2, "VeilModel"

    const-string v0, "shoot"

    invoke-static {p2, v0, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 97
    :goto_0
    return-void
.end method

.method shoot(Lcom/veil/rear/CarModel$Look;Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/veil/rear/CarModel$Look;",
            "Ljava/util/function/Consumer<",
            "Lcom/veil/rear/CarModel$Shot;",
            ">;)V"
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lcom/veil/rear/CarModel;->gl:Landroid/os/Handler;

    new-instance v1, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/CarModel;Lcom/veil/rear/CarModel$Look;Ljava/util/function/Consumer;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 98
    return-void
.end method

.method show(Lcom/veil/rear/CarModel$Look;)V
    .locals 1

    .line 81
    monitor-enter p0

    .line 82
    :try_start_0
    iput-object p1, p0, Lcom/veil/rear/CarModel;->next:Lcom/veil/rear/CarModel$Look;

    .line 83
    iget-boolean p1, p0, Lcom/veil/rear/CarModel;->queued:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/veil/rear/CarModel;->closed:Z

    if-eqz p1, :cond_0

    goto :goto_0

    .line 84
    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/veil/rear/CarModel;->queued:Z

    .line 85
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
    iget-object p1, p0, Lcom/veil/rear/CarModel;->gl:Landroid/os/Handler;

    new-instance v0, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/veil/rear/CarModel$$ExternalSyntheticLambda3;-><init>(Lcom/veil/rear/CarModel;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 87
    return-void

    .line 83
    :cond_1
    :goto_0
    :try_start_1
    monitor-exit p0

    return-void

    .line 85
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
