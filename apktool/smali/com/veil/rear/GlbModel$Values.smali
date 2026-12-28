.class final Lcom/veil/rear/GlbModel$Values;
.super Ljava/lang/Object;
.source "GlbModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/GlbModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Values"
.end annotation


# instance fields
.field final count:I

.field private final data:Ljava/nio/ByteBuffer;

.field private final share:Z

.field private final size:I

.field private final start:I

.field private final stride:I

.field final synthetic this$0:Lcom/veil/rear/GlbModel;

.field private final type:I

.field final width:I


# direct methods
.method constructor <init>(Lcom/veil/rear/GlbModel;I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 389
    iput-object p1, p0, Lcom/veil/rear/GlbModel$Values;->this$0:Lcom/veil/rear/GlbModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 390
    invoke-static {p1}, Lcom/veil/rear/GlbModel;->-$$Nest$fgetjson(Lcom/veil/rear/GlbModel;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "accessors"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    .line 391
    const-string v0, "sparse"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "bufferView"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 392
    invoke-static {p1}, Lcom/veil/rear/GlbModel;->-$$Nest$fgetjson(Lcom/veil/rear/GlbModel;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "bufferViews"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 393
    const-string v2, "buffer"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_8

    invoke-static {p1}, Lcom/veil/rear/GlbModel;->-$$Nest$fgetbin(Lcom/veil/rear/GlbModel;)Ljava/nio/ByteBuffer;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 394
    const-string v2, "count"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/veil/rear/GlbModel$Values;->count:I

    .line 395
    const-string v2, "componentType"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/veil/rear/GlbModel$Values;->type:I

    .line 396
    const-string v2, "normalized"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/veil/rear/GlbModel$Values;->share:Z

    .line 397
    iget v2, p0, Lcom/veil/rear/GlbModel$Values;->type:I

    const/16 v4, 0x1400

    const/4 v5, 0x1

    if-eq v2, v4, :cond_3

    iget v2, p0, Lcom/veil/rear/GlbModel$Values;->type:I

    const/16 v4, 0x1401

    if-ne v2, v4, :cond_0

    goto :goto_1

    :cond_0
    iget v2, p0, Lcom/veil/rear/GlbModel$Values;->type:I

    const/16 v4, 0x1402

    if-eq v2, v4, :cond_2

    iget v2, p0, Lcom/veil/rear/GlbModel$Values;->type:I

    const/16 v4, 0x1403

    if-ne v2, v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    goto :goto_2

    :cond_2
    :goto_0
    const/4 v2, 0x2

    goto :goto_2

    :cond_3
    :goto_1
    move v2, v5

    :goto_2
    iput v2, p0, Lcom/veil/rear/GlbModel$Values;->size:I

    .line 398
    const-string v2, "type"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 399
    const-string v4, "SCALAR"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_3

    :cond_4
    const-string v4, "VEC"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    const/4 v4, 0x3

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int/lit8 v5, v2, -0x30

    goto :goto_3

    :cond_5
    const/16 v5, 0x10

    :goto_3
    iput v5, p0, Lcom/veil/rear/GlbModel$Values;->width:I

    .line 400
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/veil/rear/GlbModel;->-$$Nest$mview(Lcom/veil/rear/GlbModel;I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    .line 401
    const-string p1, "byteOffset"

    invoke-virtual {p2, p1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/veil/rear/GlbModel$Values;->start:I

    .line 402
    iget p1, p0, Lcom/veil/rear/GlbModel$Values;->size:I

    iget p2, p0, Lcom/veil/rear/GlbModel$Values;->width:I

    mul-int/2addr p1, p2

    const-string p2, "byteStride"

    invoke-virtual {v1, p2, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/veil/rear/GlbModel$Values;->stride:I

    .line 403
    iget p1, p0, Lcom/veil/rear/GlbModel$Values;->count:I

    if-ltz p1, :cond_7

    iget p1, p0, Lcom/veil/rear/GlbModel$Values;->count:I

    if-lez p1, :cond_6

    iget p1, p0, Lcom/veil/rear/GlbModel$Values;->start:I

    int-to-long p1, p1

    iget v0, p0, Lcom/veil/rear/GlbModel$Values;->count:I

    int-to-long v0, v0

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    iget v2, p0, Lcom/veil/rear/GlbModel$Values;->stride:I

    int-to-long v2, v2

    mul-long/2addr v0, v2

    add-long/2addr p1, v0

    iget v0, p0, Lcom/veil/rear/GlbModel$Values;->size:I

    iget v1, p0, Lcom/veil/rear/GlbModel$Values;->width:I

    mul-int/2addr v0, v1

    int-to-long v0, v0

    add-long/2addr p1, v0

    iget-object v0, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    int-to-long v0, v0

    cmp-long p1, p1, v0

    if-gtz p1, :cond_7

    .line 404
    :cond_6
    return-void

    .line 403
    :cond_7
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u6a21\u578b\u6587\u4ef6\u4e0d\u5b8c\u6574\uff0c\u8bf7\u91cd\u65b0\u4e0b\u8f7d"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 393
    :cond_8
    new-instance p1, Lcom/veil/rear/GlbModel$Unsupported;

    const-string p2, "\u6a21\u578b\u7684\u6570\u636e\u4e0d\u5728\u8fd9\u4e2a\u6587\u4ef6\u91cc\uff0c\u8bf7\u5bfc\u51fa\u5355\u4e2a .glb"

    invoke-direct {p1, p2}, Lcom/veil/rear/GlbModel$Unsupported;-><init>(Ljava/lang/String;)V

    throw p1

    .line 391
    :cond_9
    new-instance p1, Lcom/veil/rear/GlbModel$Unsupported;

    const-string p2, "\u8fd9\u4e2a\u6a21\u578b\u7684\u6570\u636e\u683c\u5f0f\u6682\u4e0d\u652f\u6301\uff0c\u8bf7\u7528 Blender \u91cd\u65b0\u5bfc\u51fa .glb"

    invoke-direct {p1, p2}, Lcom/veil/rear/GlbModel$Unsupported;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method get(II)F
    .locals 2

    .line 412
    iget v0, p0, Lcom/veil/rear/GlbModel$Values;->start:I

    iget v1, p0, Lcom/veil/rear/GlbModel$Values;->stride:I

    mul-int/2addr p1, v1

    add-int/2addr v0, p1

    iget p1, p0, Lcom/veil/rear/GlbModel$Values;->size:I

    mul-int/2addr p2, p1

    add-int/2addr v0, p2

    .line 413
    iget p1, p0, Lcom/veil/rear/GlbModel$Values;->type:I

    const/high16 p2, -0x40800000    # -1.0f

    packed-switch p1, :pswitch_data_0

    .line 419
    :pswitch_0
    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    int-to-long p1, p1

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    long-to-float p1, p1

    return p1

    .line 414
    :pswitch_1
    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getFloat(I)F

    move-result p1

    return p1

    .line 418
    :pswitch_2
    iget-boolean p1, p0, Lcom/veil/rear/GlbModel$Values;->share:Z

    const p2, 0xffff

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p1

    and-int/2addr p1, p2

    int-to-float p1, p1

    const p2, 0x477fff00    # 65535.0f

    div-float/2addr p1, p2

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p1

    and-int/2addr p1, p2

    int-to-float p1, p1

    :goto_0
    return p1

    .line 417
    :pswitch_3
    iget-boolean p1, p0, Lcom/veil/rear/GlbModel$Values;->share:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p1

    int-to-float p1, p1

    const v0, 0x46fffe00    # 32767.0f

    div-float/2addr p1, v0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p1

    int-to-float p1, p1

    :goto_1
    return p1

    .line 416
    :pswitch_4
    iget-boolean p1, p0, Lcom/veil/rear/GlbModel$Values;->share:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    const/high16 p2, 0x437f0000    # 255.0f

    div-float/2addr p1, p2

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    :goto_2
    return p1

    .line 415
    :pswitch_5
    iget-boolean p1, p0, Lcom/veil/rear/GlbModel$Values;->share:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x42fe0000    # 127.0f

    div-float/2addr p1, v0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    goto :goto_3

    :cond_3
    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    int-to-float p1, p1

    :goto_3
    return p1

    :pswitch_data_0
    .packed-switch 0x1400
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method whole(I)I
    .locals 2

    .line 407
    iget v0, p0, Lcom/veil/rear/GlbModel$Values;->start:I

    iget v1, p0, Lcom/veil/rear/GlbModel$Values;->stride:I

    mul-int/2addr p1, v1

    add-int/2addr v0, p1

    .line 408
    iget p1, p0, Lcom/veil/rear/GlbModel$Values;->type:I

    const/16 v1, 0x1401

    if-ne p1, v1, :cond_0

    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/veil/rear/GlbModel$Values;->type:I

    const/16 v1, 0x1403

    if-ne p1, v1, :cond_1

    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p1

    const v0, 0xffff

    and-int/2addr p1, v0

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/veil/rear/GlbModel$Values;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    :goto_0
    return p1
.end method
