.class final Lcom/veil/rear/GlbModel;
.super Ljava/lang/Object;
.source "GlbModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/GlbModel$Unsupported;,
        Lcom/veil/rear/GlbModel$Material;,
        Lcom/veil/rear/GlbModel$Values;,
        Lcom/veil/rear/GlbModel$Placed;,
        Lcom/veil/rear/GlbModel$Part;
    }
.end annotation


# static fields
.field private static final MOST_INDICES:I = 0x895440

.field private static final MOST_JSON:I = 0x2000000

.field private static final MOST_VERTICES:I = 0x2dc6c0

.field static final STRIDE:I = 0x1c


# instance fields
.field private bin:Ljava/nio/ByteBuffer;

.field final high:[F

.field images:[Ljava/nio/ByteBuffer;

.field indices:Ljava/nio/IntBuffer;

.field private json:Lorg/json/JSONObject;

.field final low:[F

.field final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/veil/rear/GlbModel$Part;",
            ">;"
        }
    .end annotation
.end field

.field vertices:Ljava/nio/ByteBuffer;


# direct methods
.method static bridge synthetic -$$Nest$fgetbin(Lcom/veil/rear/GlbModel;)Ljava/nio/ByteBuffer;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/GlbModel;->bin:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetjson(Lcom/veil/rear/GlbModel;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mview(Lcom/veil/rear/GlbModel;I)Ljava/nio/ByteBuffer;
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/GlbModel;->view(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/GlbModel;->parts:Ljava/util/List;

    .line 48
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lcom/veil/rear/GlbModel;->images:[Ljava/nio/ByteBuffer;

    .line 51
    const/4 v0, 0x3

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/veil/rear/GlbModel;->low:[F

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/veil/rear/GlbModel;->high:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x7f7fffff    # Float.MAX_VALUE
        0x7f7fffff    # Float.MAX_VALUE
        0x7f7fffff    # Float.MAX_VALUE
    .end array-data

    :array_1
    .array-data 4
        -0x800001
        -0x800001
        -0x800001
    .end array-data
.end method

.method private add(Lcom/veil/rear/GlbModel$Placed;Lcom/veil/rear/GlbModel$Part;)V
    .locals 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 229
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    const-string v3, "attributes"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 230
    new-instance v3, Lcom/veil/rear/GlbModel$Values;

    const-string v4, "POSITION"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v3, v0, v4}, Lcom/veil/rear/GlbModel$Values;-><init>(Lcom/veil/rear/GlbModel;I)V

    .line 231
    const-string v4, "NORMAL"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    new-instance v5, Lcom/veil/rear/GlbModel$Values;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v5, v0, v4}, Lcom/veil/rear/GlbModel$Values;-><init>(Lcom/veil/rear/GlbModel;I)V

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 232
    :goto_0
    iget-object v4, v1, Lcom/veil/rear/GlbModel$Placed;->material:Lcom/veil/rear/GlbModel$Material;

    iget v4, v4, Lcom/veil/rear/GlbModel$Material;->uvSet:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "TEXCOORD_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 233
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    new-instance v7, Lcom/veil/rear/GlbModel$Values;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v7, v0, v4}, Lcom/veil/rear/GlbModel$Values;-><init>(Lcom/veil/rear/GlbModel;I)V

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    .line 234
    :goto_1
    const-string v4, "COLOR_0"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    new-instance v8, Lcom/veil/rear/GlbModel$Values;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v8, v0, v2}, Lcom/veil/rear/GlbModel$Values;-><init>(Lcom/veil/rear/GlbModel;I)V

    goto :goto_2

    :cond_2
    const/4 v8, 0x0

    .line 235
    :goto_2
    iget v2, v3, Lcom/veil/rear/GlbModel$Values;->count:I

    iget-object v4, v0, Lcom/veil/rear/GlbModel;->vertices:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    div-int/lit8 v4, v4, 0x1c

    .line 236
    iget-object v9, v1, Lcom/veil/rear/GlbModel$Placed;->at:[F

    invoke-static {v9}, Lcom/veil/rear/GlbModel;->turned([F)[F

    move-result-object v10

    .line 237
    invoke-static {v9}, Lcom/veil/rear/GlbModel;->determinant([F)F

    move-result v11

    const/4 v12, 0x0

    cmpg-float v11, v11, v12

    if-gez v11, :cond_3

    const/4 v11, 0x1

    goto :goto_3

    :cond_3
    const/4 v11, 0x0

    .line 239
    :goto_3
    iget-object v15, v0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    invoke-virtual {v15}, Ljava/nio/IntBuffer;->position()I

    move-result v15

    .line 240
    iget-object v6, v1, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    const-string v12, "indices"

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    new-instance v6, Lcom/veil/rear/GlbModel$Values;

    iget-object v13, v1, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    invoke-virtual {v13, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    invoke-direct {v6, v0, v12}, Lcom/veil/rear/GlbModel$Values;-><init>(Lcom/veil/rear/GlbModel;I)V

    goto :goto_4

    :cond_4
    const/4 v6, 0x0

    .line 241
    :goto_4
    if-nez v6, :cond_5

    move v12, v2

    goto :goto_5

    :cond_5
    iget v12, v6, Lcom/veil/rear/GlbModel$Values;->count:I

    :goto_5
    iget-object v13, v1, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    const-string v14, "mode"

    move/from16 v17, v15

    const/4 v15, 0x4

    invoke-virtual {v13, v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    .line 242
    const/4 v14, 0x0

    :goto_6
    add-int/lit8 v15, v14, 0x2

    move-object/from16 v18, v8

    if-ge v15, v12, :cond_e

    .line 243
    const/4 v8, 0x6

    if-ne v13, v8, :cond_6

    const/4 v8, 0x0

    goto :goto_7

    :cond_6
    move v8, v14

    :goto_7
    add-int/lit8 v21, v14, 0x1

    .line 244
    move/from16 v22, v12

    const/4 v12, 0x5

    if-ne v13, v12, :cond_7

    and-int/lit8 v12, v14, 0x1

    move/from16 v19, v15

    const/4 v15, 0x1

    if-ne v12, v15, :cond_8

    move/from16 v15, v19

    move/from16 v19, v21

    goto :goto_8

    :cond_7
    move/from16 v19, v15

    .line 245
    :cond_8
    move/from16 v15, v21

    :goto_8
    if-eqz v11, :cond_9

    move v12, v15

    move/from16 v15, v19

    goto :goto_9

    :cond_9
    move/from16 v12, v19

    .line 246
    :goto_9
    filled-new-array {v8, v15, v12}, [I

    move-result-object v8

    const/4 v12, 0x0

    :goto_a
    const/4 v15, 0x3

    if-ge v12, v15, :cond_c

    aget v15, v8, v12

    .line 247
    if-nez v6, :cond_a

    goto :goto_b

    :cond_a
    invoke-virtual {v6, v15}, Lcom/veil/rear/GlbModel$Values;->whole(I)I

    move-result v15

    .line 248
    :goto_b
    if-ltz v15, :cond_b

    if-ge v15, v2, :cond_b

    .line 249
    move-object/from16 v21, v6

    iget-object v6, v0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    add-int/2addr v15, v4

    invoke-virtual {v6, v15}, Ljava/nio/IntBuffer;->put(I)Ljava/nio/IntBuffer;

    .line 246
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v6, v21

    goto :goto_a

    .line 248
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u6a21\u578b\u6587\u4ef6\u4e0d\u5b8c\u6574\u6216\u5df2\u635f\u574f"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 242
    :cond_c
    move-object/from16 v21, v6

    const/4 v6, 0x4

    if-ne v13, v6, :cond_d

    const/16 v20, 0x3

    goto :goto_c

    :cond_d
    const/16 v20, 0x1

    :goto_c
    add-int v14, v14, v20

    move-object/from16 v8, v18

    move-object/from16 v6, v21

    move/from16 v12, v22

    const/4 v15, 0x4

    goto :goto_6

    .line 253
    :cond_e
    mul-int/lit8 v6, v2, 0x3

    new-array v8, v6, [F

    new-array v6, v6, [F

    .line 254
    const/4 v11, 0x3

    new-array v12, v11, [F

    fill-array-data v12, :array_0

    new-array v13, v11, [F

    fill-array-data v13, :array_1

    .line 255
    const/4 v11, 0x0

    :goto_d
    const/4 v14, 0x2

    if-ge v11, v2, :cond_11

    .line 256
    move-object/from16 v21, v7

    const/4 v15, 0x0

    invoke-virtual {v3, v11, v15}, Lcom/veil/rear/GlbModel$Values;->get(II)F

    move-result v7

    move/from16 v22, v2

    const/4 v15, 0x1

    invoke-virtual {v3, v11, v15}, Lcom/veil/rear/GlbModel$Values;->get(II)F

    move-result v2

    invoke-virtual {v3, v11, v14}, Lcom/veil/rear/GlbModel$Values;->get(II)F

    move-result v15

    invoke-static {v9, v7, v2, v15}, Lcom/veil/rear/GlbModel;->move([FFFF)[F

    move-result-object v2

    .line 257
    mul-int/lit8 v7, v11, 0x3

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static {v2, v15, v8, v7, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 258
    invoke-static {v12, v13, v2}, Lcom/veil/rear/GlbModel;->grow([F[F[F)V

    .line 259
    if-nez v5, :cond_f

    move-object/from16 v24, v3

    move-object/from16 v25, v9

    goto :goto_f

    .line 260
    :cond_f
    invoke-virtual {v5, v11, v15}, Lcom/veil/rear/GlbModel$Values;->get(II)F

    move-result v2

    const/4 v14, 0x1

    invoke-virtual {v5, v11, v14}, Lcom/veil/rear/GlbModel$Values;->get(II)F

    move-result v15

    const/4 v14, 0x2

    invoke-virtual {v5, v11, v14}, Lcom/veil/rear/GlbModel$Values;->get(II)F

    move-result v14

    .line 261
    move-object/from16 v24, v3

    const/4 v3, 0x0

    :goto_e
    move-object/from16 v25, v9

    const/4 v9, 0x3

    if-ge v3, v9, :cond_10

    add-int v9, v7, v3

    aget v23, v10, v3

    mul-float v23, v23, v2

    add-int/lit8 v26, v3, 0x3

    aget v26, v10, v26

    mul-float v26, v26, v15

    add-float v23, v23, v26

    add-int/lit8 v26, v3, 0x6

    aget v26, v10, v26

    mul-float v26, v26, v14

    add-float v23, v23, v26

    aput v23, v6, v9

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v9, v25

    goto :goto_e

    .line 255
    :cond_10
    :goto_f
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v7, v21

    move/from16 v2, v22

    move-object/from16 v3, v24

    move-object/from16 v9, v25

    goto :goto_d

    .line 263
    :cond_11
    move/from16 v22, v2

    move-object/from16 v21, v7

    if-nez v5, :cond_13

    move/from16 v15, v17

    :goto_10
    iget-object v2, v0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    invoke-virtual {v2}, Ljava/nio/IntBuffer;->position()I

    move-result v2

    if-ge v15, v2, :cond_13

    .line 264
    iget-object v2, v0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    invoke-virtual {v2, v15}, Ljava/nio/IntBuffer;->get(I)I

    move-result v2

    sub-int/2addr v2, v4

    const/4 v3, 0x3

    mul-int/2addr v2, v3

    iget-object v5, v0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    add-int/lit8 v7, v15, 0x1

    invoke-virtual {v5, v7}, Ljava/nio/IntBuffer;->get(I)I

    move-result v5

    sub-int/2addr v5, v4

    mul-int/2addr v5, v3

    iget-object v7, v0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    add-int/lit8 v9, v15, 0x2

    invoke-virtual {v7, v9}, Ljava/nio/IntBuffer;->get(I)I

    move-result v7

    sub-int/2addr v7, v4

    mul-int/2addr v7, v3

    .line 265
    aget v3, v8, v5

    aget v9, v8, v2

    sub-float/2addr v3, v9

    add-int/lit8 v9, v5, 0x1

    aget v9, v8, v9

    add-int/lit8 v10, v2, 0x1

    aget v11, v8, v10

    sub-float/2addr v9, v11

    add-int/lit8 v11, v5, 0x2

    aget v11, v8, v11

    add-int/lit8 v14, v2, 0x2

    aget v17, v8, v14

    sub-float v11, v11, v17

    .line 266
    aget v17, v8, v7

    aget v24, v8, v2

    sub-float v17, v17, v24

    add-int/lit8 v24, v7, 0x1

    aget v24, v8, v24

    aget v10, v8, v10

    sub-float v24, v24, v10

    add-int/lit8 v10, v7, 0x2

    aget v10, v8, v10

    aget v14, v8, v14

    sub-float/2addr v10, v14

    .line 267
    mul-float v14, v9, v10

    mul-float v25, v11, v24

    sub-float v14, v14, v25

    mul-float v11, v11, v17

    mul-float/2addr v10, v3

    sub-float/2addr v11, v10

    mul-float v3, v3, v24

    mul-float v9, v9, v17

    sub-float/2addr v3, v9

    .line 268
    filled-new-array {v2, v5, v7}, [I

    move-result-object v2

    const/4 v5, 0x0

    :goto_11
    const/4 v7, 0x3

    if-ge v5, v7, :cond_12

    aget v7, v2, v5

    aget v9, v6, v7

    add-float/2addr v9, v14

    aput v9, v6, v7

    add-int/lit8 v9, v7, 0x1

    aget v10, v6, v9

    add-float/2addr v10, v11

    aput v10, v6, v9

    const/4 v9, 0x2

    add-int/2addr v7, v9

    aget v9, v6, v7

    add-float/2addr v9, v3

    aput v9, v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 263
    :cond_12
    add-int/lit8 v15, v15, 0x3

    goto/16 :goto_10

    .line 270
    :cond_13
    iget-object v1, v1, Lcom/veil/rear/GlbModel$Placed;->material:Lcom/veil/rear/GlbModel$Material;

    iget-object v1, v1, Lcom/veil/rear/GlbModel$Material;->uv:[F

    .line 271
    const/4 v15, 0x0

    :goto_12
    move/from16 v2, v22

    if-ge v15, v2, :cond_1a

    .line 272
    mul-int/lit8 v3, v15, 0x3

    aget v4, v6, v3

    add-int/lit8 v5, v3, 0x1

    aget v7, v6, v5

    add-int/lit8 v9, v3, 0x2

    aget v10, v6, v9

    .line 273
    mul-float v11, v4, v4

    mul-float v14, v7, v7

    add-float/2addr v11, v14

    mul-float v14, v10, v10

    add-float/2addr v11, v14

    move-object/from16 v17, v13

    float-to-double v13, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    double-to-float v11, v13

    const/4 v13, 0x0

    cmpl-float v14, v11, v13

    if-lez v14, :cond_14

    const/high16 v13, 0x42fe0000    # 127.0f

    div-float/2addr v13, v11

    goto :goto_13

    :cond_14
    const/4 v13, 0x0

    .line 274
    :goto_13
    iget-object v11, v0, Lcom/veil/rear/GlbModel;->vertices:Ljava/nio/ByteBuffer;

    aget v3, v8, v3

    invoke-virtual {v11, v3}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    move-result-object v3

    aget v5, v8, v5

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    move-result-object v3

    aget v5, v8, v9

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 275
    iget-object v3, v0, Lcom/veil/rear/GlbModel;->vertices:Ljava/nio/ByteBuffer;

    mul-float/2addr v4, v13

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-byte v4, v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    mul-float/2addr v7, v13

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-byte v4, v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    mul-float/2addr v10, v13

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-byte v4, v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 276
    move-object/from16 v7, v21

    if-nez v21, :cond_15

    const/4 v13, 0x0

    goto :goto_14

    :cond_15
    invoke-virtual {v7, v15, v4}, Lcom/veil/rear/GlbModel$Values;->get(II)F

    move-result v13

    :goto_14
    const/4 v3, 0x1

    if-nez v7, :cond_16

    const/4 v5, 0x0

    goto :goto_15

    :cond_16
    invoke-virtual {v7, v15, v3}, Lcom/veil/rear/GlbModel$Values;->get(II)F

    move-result v5

    .line 277
    :goto_15
    iget-object v9, v0, Lcom/veil/rear/GlbModel;->vertices:Ljava/nio/ByteBuffer;

    aget v10, v1, v4

    mul-float/2addr v10, v13

    aget v11, v1, v3

    mul-float/2addr v11, v5

    add-float/2addr v10, v11

    const/4 v11, 0x2

    aget v14, v1, v11

    add-float/2addr v10, v14

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    move-result-object v9

    const/4 v10, 0x3

    aget v14, v1, v10

    mul-float/2addr v14, v13

    const/4 v10, 0x4

    aget v13, v1, v10

    mul-float/2addr v13, v5

    add-float/2addr v14, v13

    const/4 v5, 0x5

    aget v13, v1, v5

    add-float/2addr v14, v13

    invoke-virtual {v9, v14}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 278
    move v9, v4

    :goto_16
    if-ge v9, v10, :cond_19

    .line 279
    iget-object v13, v0, Lcom/veil/rear/GlbModel;->vertices:Ljava/nio/ByteBuffer;

    if-eqz v18, :cond_18

    move-object/from16 v14, v18

    iget v3, v14, Lcom/veil/rear/GlbModel$Values;->width:I

    if-lt v9, v3, :cond_17

    const/4 v4, 0x0

    goto :goto_17

    :cond_17
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v14, v15, v9}, Lcom/veil/rear/GlbModel$Values;->get(II)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v16, 0x437f0000    # 255.0f

    mul-float v3, v3, v16

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    goto :goto_18

    :cond_18
    move-object/from16 v14, v18

    const/4 v4, 0x0

    :goto_17
    const/16 v3, 0xff

    :goto_18
    int-to-byte v3, v3

    invoke-virtual {v13, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 278
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v18, v14

    const/4 v3, 0x1

    const/4 v4, 0x0

    goto :goto_16

    .line 271
    :cond_19
    move-object/from16 v14, v18

    const/4 v4, 0x0

    add-int/lit8 v15, v15, 0x1

    move/from16 v22, v2

    move-object/from16 v21, v7

    move-object/from16 v13, v17

    goto/16 :goto_12

    .line 281
    :cond_1a
    move-object/from16 v17, v13

    if-lez v2, :cond_1b

    iget-object v1, v0, Lcom/veil/rear/GlbModel;->low:[F

    iget-object v2, v0, Lcom/veil/rear/GlbModel;->high:[F

    invoke-static {v1, v2, v12}, Lcom/veil/rear/GlbModel;->grow([F[F[F)V

    iget-object v1, v0, Lcom/veil/rear/GlbModel;->low:[F

    iget-object v0, v0, Lcom/veil/rear/GlbModel;->high:[F

    move-object/from16 v2, v17

    invoke-static {v1, v0, v2}, Lcom/veil/rear/GlbModel;->grow([F[F[F)V

    goto :goto_19

    :cond_1b
    move-object/from16 v2, v17

    .line 282
    :goto_19
    const/4 v13, 0x0

    :goto_1a
    const/4 v0, 0x3

    if-ge v13, v0, :cond_1c

    move-object/from16 v1, p2

    iget-object v3, v1, Lcom/veil/rear/GlbModel$Part;->centre:[F

    aget v4, v12, v13

    aget v5, v2, v13

    add-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    aput v4, v3, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_1a

    .line 283
    :cond_1c
    return-void

    nop

    :array_0
    .array-data 4
        0x7f7fffff    # Float.MAX_VALUE
        0x7f7fffff    # Float.MAX_VALUE
        0x7f7fffff    # Float.MAX_VALUE
    .end array-data

    :array_1
    .array-data 4
        -0x800001
        -0x800001
        -0x800001
    .end array-data
.end method

.method private static coordinates(Lcom/veil/rear/GlbModel$Material;Lorg/json/JSONObject;)V
    .locals 10

    .line 336
    if-nez p1, :cond_0

    return-void

    .line 337
    :cond_0
    const-string v0, "texCoord"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/veil/rear/GlbModel$Material;->uvSet:I

    .line 338
    const-string v2, "extensions"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 339
    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const-string v2, "KHR_texture_transform"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 340
    :goto_0
    if-nez p1, :cond_2

    return-void

    .line 341
    :cond_2
    iget v2, p0, Lcom/veil/rear/GlbModel$Material;->uvSet:I

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/veil/rear/GlbModel$Material;->uvSet:I

    .line 342
    const/4 v0, 0x2

    new-array v2, v0, [F

    fill-array-data v2, :array_0

    new-array v3, v0, [F

    fill-array-data v3, :array_1

    .line 343
    const-string v4, "offset"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static {v4, v2}, Lcom/veil/rear/GlbModel;->numbers(Lorg/json/JSONArray;[F)V

    .line 344
    const-string v4, "scale"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/veil/rear/GlbModel;->numbers(Lorg/json/JSONArray;[F)V

    .line 345
    const-string v4, "rotation"

    const-wide/16 v5, 0x0

    invoke-virtual {p1, v4, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 346
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float p1, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 347
    aget v5, v3, v1

    mul-float/2addr v5, p1

    const/4 v6, 0x1

    aget v7, v3, v6

    mul-float/2addr v7, v4

    aget v8, v2, v1

    neg-float v4, v4

    aget v9, v3, v1

    mul-float/2addr v4, v9

    aget v3, v3, v6

    mul-float/2addr p1, v3

    aget v2, v2, v6

    const/4 v3, 0x6

    new-array v3, v3, [F

    aput v5, v3, v1

    aput v7, v3, v6

    aput v8, v3, v0

    const/4 v0, 0x3

    aput v4, v3, v0

    const/4 v0, 0x4

    aput p1, v3, v0

    const/4 p1, 0x5

    aput v2, v3, p1

    iput-object v3, p0, Lcom/veil/rear/GlbModel$Material;->uv:[F

    .line 348
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static determinant([F)F
    .locals 9

    .line 446
    const/4 v0, 0x0

    aget v0, p0, v0

    const/4 v1, 0x5

    aget v2, p0, v1

    const/16 v3, 0xa

    aget v4, p0, v3

    mul-float/2addr v2, v4

    const/4 v4, 0x6

    aget v5, p0, v4

    const/16 v6, 0x9

    aget v7, p0, v6

    mul-float/2addr v5, v7

    sub-float/2addr v2, v5

    mul-float/2addr v0, v2

    const/4 v2, 0x4

    aget v2, p0, v2

    const/4 v5, 0x1

    aget v7, p0, v5

    aget v3, p0, v3

    mul-float/2addr v7, v3

    const/4 v3, 0x2

    aget v8, p0, v3

    aget v6, p0, v6

    mul-float/2addr v8, v6

    sub-float/2addr v7, v8

    mul-float/2addr v2, v7

    sub-float/2addr v0, v2

    const/16 v2, 0x8

    aget v2, p0, v2

    aget v5, p0, v5

    aget v4, p0, v4

    mul-float/2addr v5, v4

    aget v3, p0, v3

    aget p0, p0, v1

    mul-float/2addr v3, p0

    sub-float/2addr v5, v3

    mul-float/2addr v2, v5

    add-float/2addr v0, v2

    return v0
.end method

.method private static dropFloor(Ljava/util/List;)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/veil/rear/GlbModel$Placed;",
            ">;)V"
        }
    .end annotation

    .line 183
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_7

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_7

    .line 184
    nop

    .line 185
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/veil/rear/GlbModel$Placed;

    .line 186
    iget-object v6, v5, Lcom/veil/rear/GlbModel$Placed;->low:[F

    if-nez v6, :cond_0

    return-void

    .line 187
    :cond_0
    iget-object v6, v5, Lcom/veil/rear/GlbModel$Placed;->high:[F

    aget v6, v6, v0

    iget-object v7, v5, Lcom/veil/rear/GlbModel$Placed;->low:[F

    aget v7, v7, v0

    sub-float/2addr v6, v7

    iget-object v7, v5, Lcom/veil/rear/GlbModel$Placed;->high:[F

    aget v7, v7, v4

    iget-object v8, v5, Lcom/veil/rear/GlbModel$Placed;->low:[F

    aget v8, v8, v4

    sub-float/2addr v7, v8

    iget-object v8, v5, Lcom/veil/rear/GlbModel$Placed;->high:[F

    const/4 v9, 0x2

    aget v8, v8, v9

    iget-object v10, v5, Lcom/veil/rear/GlbModel$Placed;->low:[F

    aget v10, v10, v9

    sub-float/2addr v8, v10

    .line 188
    const v10, 0x3ca3d70a    # 0.02f

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v11

    mul-float/2addr v11, v10

    cmpl-float v7, v7, v11

    if-lez v7, :cond_1

    goto :goto_1

    .line 189
    :cond_1
    new-array v7, v2, [F

    fill-array-data v7, :array_0

    new-array v10, v2, [F

    fill-array-data v10, :array_1

    .line 190
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_2
    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/veil/rear/GlbModel$Placed;

    if-eq v12, v5, :cond_2

    iget-object v13, v12, Lcom/veil/rear/GlbModel$Placed;->low:[F

    if-eqz v13, :cond_2

    iget-object v13, v12, Lcom/veil/rear/GlbModel$Placed;->low:[F

    invoke-static {v7, v10, v13}, Lcom/veil/rear/GlbModel;->grow([F[F[F)V

    iget-object v12, v12, Lcom/veil/rear/GlbModel$Placed;->high:[F

    invoke-static {v7, v10, v12}, Lcom/veil/rear/GlbModel;->grow([F[F[F)V

    goto :goto_2

    .line 191
    :cond_3
    iget-object v11, v5, Lcom/veil/rear/GlbModel$Placed;->high:[F

    aget v11, v11, v4

    aget v12, v7, v4

    aget v13, v10, v4

    aget v14, v7, v4

    sub-float/2addr v13, v14

    const v14, 0x3da3d70a    # 0.08f

    mul-float/2addr v13, v14

    add-float/2addr v12, v13

    cmpg-float v11, v11, v12

    if-gez v11, :cond_4

    mul-float/2addr v6, v8

    aget v8, v10, v0

    aget v11, v7, v0

    sub-float/2addr v8, v11

    const v11, 0x3fa66666    # 1.3f

    mul-float/2addr v8, v11

    aget v10, v10, v9

    aget v7, v7, v9

    sub-float/2addr v10, v7

    mul-float/2addr v8, v10

    cmpl-float v6, v6, v8

    if-lez v6, :cond_4

    goto :goto_3

    .line 192
    :cond_4
    goto/16 :goto_1

    .line 185
    :cond_5
    const/4 v5, 0x0

    .line 193
    :goto_3
    if-nez v5, :cond_6

    return-void

    .line 194
    :cond_6
    invoke-interface {p0, v5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 183
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 196
    :cond_7
    return-void

    nop

    :array_0
    .array-data 4
        0x7f7fffff    # Float.MAX_VALUE
        0x7f7fffff    # Float.MAX_VALUE
        0x7f7fffff    # Float.MAX_VALUE
    .end array-data

    :array_1
    .array-data 4
        -0x800001
        -0x800001
        -0x800001
    .end array-data
.end method

.method private fill(Ljava/util/List;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/veil/rear/GlbModel$Placed;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 200
    new-instance v0, Lcom/veil/rear/GlbModel$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/veil/rear/GlbModel$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 201
    nop

    .line 202
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    move-wide v3, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x4

    if-eqz v5, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/veil/rear/GlbModel$Placed;

    .line 203
    new-instance v7, Lcom/veil/rear/GlbModel$Values;

    iget-object v8, v5, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    const-string v9, "attributes"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "POSITION"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    invoke-direct {v7, p0, v8}, Lcom/veil/rear/GlbModel$Values;-><init>(Lcom/veil/rear/GlbModel;I)V

    iget v7, v7, Lcom/veil/rear/GlbModel$Values;->count:I

    .line 204
    iget-object v8, v5, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    const-string v9, "indices"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    new-instance v8, Lcom/veil/rear/GlbModel$Values;

    iget-object v10, v5, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    invoke-direct {v8, p0, v9}, Lcom/veil/rear/GlbModel$Values;-><init>(Lcom/veil/rear/GlbModel;I)V

    iget v8, v8, Lcom/veil/rear/GlbModel$Values;->count:I

    goto :goto_1

    :cond_0
    move v8, v7

    .line 205
    :goto_1
    int-to-long v9, v7

    add-long/2addr v1, v9

    .line 206
    iget-object v5, v5, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    const-string v7, "mode"

    invoke-virtual {v5, v7, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-wide/16 v9, 0x3

    if-ne v5, v6, :cond_1

    div-int/lit8 v8, v8, 0x3

    int-to-long v5, v8

    goto :goto_2

    :cond_1
    add-int/lit8 v8, v8, -0x2

    const/4 v5, 0x0

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-long v5, v5

    :goto_2
    mul-long/2addr v5, v9

    add-long/2addr v3, v5

    .line 207
    goto :goto_0

    .line 208
    :cond_2
    const-wide/32 v7, 0x2dc6c0

    cmp-long v0, v1, v7

    if-gtz v0, :cond_6

    const-wide/32 v7, 0x895440

    cmp-long v0, v3, v7

    if-gtz v0, :cond_6

    .line 209
    long-to-int v0, v1

    mul-int/lit8 v0, v0, 0x1c

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/veil/rear/GlbModel;->vertices:Ljava/nio/ByteBuffer;

    .line 210
    long-to-int v0, v3

    mul-int/2addr v0, v6

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    .line 211
    nop

    .line 212
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/veil/rear/GlbModel$Placed;

    .line 213
    nop

    .line 214
    if-eqz v0, :cond_3

    iget-object v2, v1, Lcom/veil/rear/GlbModel$Placed;->material:Lcom/veil/rear/GlbModel$Material;

    iget-boolean v2, v2, Lcom/veil/rear/GlbModel$Material;->blend:Z

    if-nez v2, :cond_3

    iget-object v2, v0, Lcom/veil/rear/GlbModel$Part;->material:Lcom/veil/rear/GlbModel$Material;

    iget-object v3, v1, Lcom/veil/rear/GlbModel$Placed;->material:Lcom/veil/rear/GlbModel$Material;

    if-eq v2, v3, :cond_4

    .line 215
    :cond_3
    new-instance v0, Lcom/veil/rear/GlbModel$Part;

    invoke-direct {v0}, Lcom/veil/rear/GlbModel$Part;-><init>()V

    .line 216
    iget-object v2, v1, Lcom/veil/rear/GlbModel$Placed;->material:Lcom/veil/rear/GlbModel$Material;

    iput-object v2, v0, Lcom/veil/rear/GlbModel$Part;->material:Lcom/veil/rear/GlbModel$Material;

    .line 217
    iget-object v2, p0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    invoke-virtual {v2}, Ljava/nio/IntBuffer;->position()I

    move-result v2

    iput v2, v0, Lcom/veil/rear/GlbModel$Part;->first:I

    .line 218
    iget-object v2, p0, Lcom/veil/rear/GlbModel;->parts:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    :cond_4
    invoke-direct {p0, v1, v0}, Lcom/veil/rear/GlbModel;->add(Lcom/veil/rear/GlbModel$Placed;Lcom/veil/rear/GlbModel$Part;)V

    .line 221
    iget-object v1, p0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    invoke-virtual {v1}, Ljava/nio/IntBuffer;->position()I

    move-result v1

    iget v2, v0, Lcom/veil/rear/GlbModel$Part;->first:I

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/veil/rear/GlbModel$Part;->count:I

    .line 222
    nop

    .line 223
    goto :goto_3

    .line 224
    :cond_5
    iget-object p1, p0, Lcom/veil/rear/GlbModel;->vertices:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/ByteBuffer;

    .line 225
    iget-object p1, p0, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    invoke-virtual {p1}, Ljava/nio/IntBuffer;->flip()Ljava/nio/IntBuffer;

    .line 226
    return-void

    .line 208
    :cond_6
    new-instance p1, Lcom/veil/rear/GlbModel$Unsupported;

    const-wide/16 v0, 0x7530

    div-long/2addr v3, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6a21\u578b\u592a\u590d\u6742\uff08"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e07\u4e2a\u4e09\u89d2\u5f62\uff09\uff0c\u8bf7\u5148\u7b80\u5316\u5230 300 \u4e07\u4ee5\u5185"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/veil/rear/GlbModel$Unsupported;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static grow([F[F[F)V
    .locals 3

    .line 429
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    aget v1, p0, v0

    aget v2, p2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    aput v1, p0, v0

    aget v1, p1, v0

    aget v2, p2, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 430
    :cond_0
    return-void
.end method

.method private static identity()[F
    .locals 1

    .line 433
    const/16 v0, 0x10

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private image(Lorg/json/JSONObject;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 351
    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    .line 352
    :cond_0
    iget-object v1, p0, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    const-string v2, "textures"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v2, "index"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    .line 353
    const-string v1, "extensions"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 354
    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const-string v2, "EXT_texture_webp"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 355
    :goto_0
    const-string v2, "source"

    if-eqz v1, :cond_2

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    goto :goto_1

    :cond_2
    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    :goto_1
    return p1
.end method

.method static synthetic lambda$fill$0(Lcom/veil/rear/GlbModel$Placed;Lcom/veil/rear/GlbModel$Placed;)I
    .locals 2

    .line 200
    iget-object v0, p0, Lcom/veil/rear/GlbModel$Placed;->material:Lcom/veil/rear/GlbModel$Material;

    iget-boolean v0, v0, Lcom/veil/rear/GlbModel$Material;->blend:Z

    iget-object v1, p1, Lcom/veil/rear/GlbModel$Placed;->material:Lcom/veil/rear/GlbModel$Material;

    iget-boolean v1, v1, Lcom/veil/rear/GlbModel$Material;->blend:Z

    if-eq v0, v1, :cond_1

    iget-object p0, p0, Lcom/veil/rear/GlbModel$Placed;->material:Lcom/veil/rear/GlbModel$Material;

    iget-boolean p0, p0, Lcom/veil/rear/GlbModel$Material;->blend:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    goto :goto_0

    :cond_1
    iget p0, p0, Lcom/veil/rear/GlbModel$Placed;->materialIndex:I

    iget p1, p1, Lcom/veil/rear/GlbModel$Placed;->materialIndex:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    :goto_0
    return p0
.end method

.method private static local(Lorg/json/JSONObject;)[F
    .locals 23

    .line 459
    move-object/from16 v0, p0

    invoke-static {}, Lcom/veil/rear/GlbModel;->identity()[F

    move-result-object v1

    .line 460
    const-string v2, "matrix"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/veil/rear/GlbModel;->numbers(Lorg/json/JSONArray;[F)V

    return-object v1

    .line 461
    :cond_0
    const/4 v1, 0x3

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const/4 v3, 0x4

    new-array v4, v3, [F

    fill-array-data v4, :array_1

    new-array v5, v1, [F

    fill-array-data v5, :array_2

    .line 462
    const-string v6, "translation"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-static {v6, v2}, Lcom/veil/rear/GlbModel;->numbers(Lorg/json/JSONArray;[F)V

    .line 463
    const-string v6, "rotation"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    invoke-static {v6, v4}, Lcom/veil/rear/GlbModel;->numbers(Lorg/json/JSONArray;[F)V

    .line 464
    const-string v6, "scale"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/veil/rear/GlbModel;->numbers(Lorg/json/JSONArray;[F)V

    .line 465
    const/4 v0, 0x0

    aget v6, v4, v0

    const/4 v7, 0x1

    aget v8, v4, v7

    const/4 v9, 0x2

    aget v10, v4, v9

    aget v4, v4, v1

    .line 466
    mul-float v11, v8, v8

    mul-float v12, v10, v10

    add-float v13, v11, v12

    const/high16 v14, 0x40000000    # 2.0f

    mul-float/2addr v13, v14

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float v13, v15, v13

    aget v16, v5, v0

    mul-float v13, v13, v16

    mul-float v16, v6, v8

    mul-float v17, v10, v4

    add-float v18, v16, v17

    mul-float v18, v18, v14

    aget v19, v5, v0

    mul-float v18, v18, v19

    mul-float v19, v6, v10

    mul-float v20, v8, v4

    sub-float v21, v19, v20

    mul-float v21, v21, v14

    aget v22, v5, v0

    mul-float v21, v21, v22

    sub-float v16, v16, v17

    mul-float v16, v16, v14

    aget v17, v5, v7

    mul-float v16, v16, v17

    mul-float v17, v6, v6

    add-float v12, v17, v12

    mul-float/2addr v12, v14

    sub-float v12, v15, v12

    aget v22, v5, v7

    mul-float v12, v12, v22

    mul-float/2addr v8, v10

    mul-float/2addr v6, v4

    add-float v4, v8, v6

    mul-float/2addr v4, v14

    aget v10, v5, v7

    mul-float/2addr v4, v10

    add-float v19, v19, v20

    mul-float v19, v19, v14

    aget v10, v5, v9

    mul-float v19, v19, v10

    sub-float/2addr v8, v6

    mul-float/2addr v8, v14

    aget v6, v5, v9

    mul-float/2addr v8, v6

    add-float v17, v17, v11

    mul-float v17, v17, v14

    sub-float v6, v15, v17

    aget v5, v5, v9

    mul-float/2addr v6, v5

    aget v5, v2, v0

    aget v10, v2, v7

    aget v2, v2, v9

    const/16 v11, 0x10

    new-array v11, v11, [F

    aput v13, v11, v0

    aput v18, v11, v7

    aput v21, v11, v9

    const/4 v0, 0x0

    aput v0, v11, v1

    aput v16, v11, v3

    const/4 v1, 0x5

    aput v12, v11, v1

    const/4 v1, 0x6

    aput v4, v11, v1

    const/4 v1, 0x7

    aput v0, v11, v1

    const/16 v1, 0x8

    aput v19, v11, v1

    const/16 v1, 0x9

    aput v8, v11, v1

    const/16 v1, 0xa

    aput v6, v11, v1

    const/16 v1, 0xb

    aput v0, v11, v1

    const/16 v0, 0xc

    aput v5, v11, v0

    const/16 v0, 0xd

    aput v10, v11, v0

    const/16 v0, 0xe

    aput v2, v11, v0

    const/16 v0, 0xf

    aput v15, v11, v0

    return-object v11

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private materials()[Lcom/veil/rear/GlbModel$Material;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 286
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    const-string v2, "materials"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 287
    if-nez v1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    .line 288
    :goto_0
    add-int/lit8 v4, v3, 0x1

    new-array v4, v4, [Lcom/veil/rear/GlbModel$Material;

    .line 289
    new-instance v5, Lcom/veil/rear/GlbModel$Material;

    invoke-direct {v5}, Lcom/veil/rear/GlbModel$Material;-><init>()V

    aput-object v5, v4, v3

    .line 290
    aget-object v5, v4, v3

    const/4 v6, 0x0

    iput v6, v5, Lcom/veil/rear/GlbModel$Material;->metal:F

    .line 291
    aget-object v5, v4, v3

    const v7, 0x3f19999a    # 0.6f

    iput v7, v5, Lcom/veil/rear/GlbModel$Material;->rough:F

    .line 292
    const/4 v5, 0x0

    :goto_1
    if-ge v5, v3, :cond_b

    .line 293
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 294
    new-instance v9, Lcom/veil/rear/GlbModel$Material;

    invoke-direct {v9}, Lcom/veil/rear/GlbModel$Material;-><init>()V

    aput-object v9, v4, v5

    .line 295
    const-string v10, "extensions"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 296
    if-nez v10, :cond_1

    move-object v10, v8

    .line 297
    :cond_1
    const-string v11, "pbrMetallicRoughness"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    const-string v12, "KHR_materials_pbrSpecularGlossiness"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 298
    if-nez v11, :cond_2

    goto :goto_2

    :cond_2
    move-object v8, v11

    .line 299
    :goto_2
    const-string v11, "emissiveTexture"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 300
    const/high16 v13, 0x3f800000    # 1.0f

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    if-eqz v12, :cond_3

    .line 301
    const-string v8, "diffuseFactor"

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    iget-object v2, v9, Lcom/veil/rear/GlbModel$Material;->base:[F

    invoke-static {v8, v2}, Lcom/veil/rear/GlbModel;->numbers(Lorg/json/JSONArray;[F)V

    .line 302
    iput v6, v9, Lcom/veil/rear/GlbModel$Material;->metal:F

    .line 303
    const-string v2, "glossinessFactor"

    move-object/from16 v16, v7

    invoke-virtual {v12, v2, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    double-to-float v2, v6

    sub-float v2, v13, v2

    iput v2, v9, Lcom/veil/rear/GlbModel$Material;->rough:F

    .line 304
    const-string v2, "diffuseTexture"

    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const/4 v6, 0x0

    goto :goto_3

    .line 306
    :cond_3
    move-object/from16 v16, v7

    const-string v2, "baseColorFactor"

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    iget-object v6, v9, Lcom/veil/rear/GlbModel$Material;->base:[F

    invoke-static {v2, v6}, Lcom/veil/rear/GlbModel;->numbers(Lorg/json/JSONArray;[F)V

    .line 307
    const-string v2, "metallicFactor"

    invoke-virtual {v8, v2, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    double-to-float v2, v6

    iput v2, v9, Lcom/veil/rear/GlbModel$Material;->metal:F

    .line 308
    const-string v2, "roughnessFactor"

    invoke-virtual {v8, v2, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    double-to-float v2, v6

    iput v2, v9, Lcom/veil/rear/GlbModel$Material;->rough:F

    .line 309
    const-string v2, "baseColorTexture"

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 310
    const-string v6, "metallicRoughnessTexture"

    invoke-virtual {v8, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 312
    :goto_3
    const-string v7, "emissiveFactor"

    move-object/from16 v8, v16

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    iget-object v12, v9, Lcom/veil/rear/GlbModel$Material;->glow:[F

    invoke-static {v7, v12}, Lcom/veil/rear/GlbModel;->numbers(Lorg/json/JSONArray;[F)V

    .line 313
    const-string v7, "KHR_materials_emissive_strength"

    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 314
    const/4 v12, 0x3

    if-eqz v7, :cond_4

    const/4 v13, 0x0

    :goto_4
    if-ge v13, v12, :cond_4

    iget-object v12, v9, Lcom/veil/rear/GlbModel$Material;->glow:[F

    aget v17, v12, v13

    move-object/from16 v18, v1

    const-string v1, "emissiveStrength"

    move/from16 v19, v3

    move-object/from16 v20, v4

    invoke-virtual {v7, v1, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float v1, v3

    mul-float v17, v17, v1

    aput v17, v12, v13

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, v18

    move/from16 v3, v19

    move-object/from16 v4, v20

    const/4 v12, 0x3

    goto :goto_4

    :cond_4
    move-object/from16 v18, v1

    move/from16 v19, v3

    move-object/from16 v20, v4

    .line 315
    const-string v1, "KHR_materials_clearcoat"

    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 316
    const-wide/16 v3, 0x0

    if-eqz v1, :cond_5

    const-string v7, "clearcoatFactor"

    invoke-virtual {v1, v7, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v12

    double-to-float v1, v12

    iput v1, v9, Lcom/veil/rear/GlbModel$Material;->coat:F

    .line 317
    :cond_5
    const-string v1, "KHR_materials_unlit"

    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v9, Lcom/veil/rear/GlbModel$Material;->unlit:Z

    .line 318
    const-string v1, "doubleSided"

    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v9, Lcom/veil/rear/GlbModel$Material;->twoSided:Z

    .line 319
    const-string v1, "alphaMode"

    const-string v7, "OPAQUE"

    invoke-virtual {v8, v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 320
    const-string v7, "BLEND"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    iput-boolean v7, v9, Lcom/veil/rear/GlbModel$Material;->blend:Z

    .line 321
    const-string v7, "MASK"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "alphaCutoff"

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    invoke-virtual {v8, v1, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-float v1, v7

    iput v1, v9, Lcom/veil/rear/GlbModel$Material;->cutoff:F

    .line 323
    :cond_6
    const-string v1, "KHR_materials_transmission"

    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 324
    if-nez v1, :cond_7

    const/4 v1, 0x0

    goto :goto_5

    :cond_7
    const-string v7, "transmissionFactor"

    invoke-virtual {v1, v7, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float v1, v3

    .line 325
    :goto_5
    const/4 v3, 0x0

    cmpl-float v4, v1, v3

    if-lez v4, :cond_8

    const/4 v4, 0x1

    iput-boolean v4, v9, Lcom/veil/rear/GlbModel$Material;->blend:Z

    iget-object v4, v9, Lcom/veil/rear/GlbModel$Material;->base:[F

    const/4 v7, 0x3

    aget v8, v4, v7

    const v10, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v10

    const/high16 v10, 0x3f800000    # 1.0f

    sub-float v13, v10, v1

    mul-float/2addr v8, v13

    aput v8, v4, v7

    .line 326
    :cond_8
    invoke-direct {v0, v2}, Lcom/veil/rear/GlbModel;->image(Lorg/json/JSONObject;)I

    move-result v1

    iput v1, v9, Lcom/veil/rear/GlbModel$Material;->baseImage:I

    .line 327
    invoke-direct {v0, v6}, Lcom/veil/rear/GlbModel;->image(Lorg/json/JSONObject;)I

    move-result v1

    iput v1, v9, Lcom/veil/rear/GlbModel$Material;->surfaceImage:I

    .line 328
    invoke-direct {v0, v11}, Lcom/veil/rear/GlbModel;->image(Lorg/json/JSONObject;)I

    move-result v1

    iput v1, v9, Lcom/veil/rear/GlbModel$Material;->glowImage:I

    .line 330
    if-eqz v2, :cond_9

    move-object v11, v2

    goto :goto_6

    :cond_9
    if-eqz v6, :cond_a

    move-object v11, v6

    :cond_a
    :goto_6
    invoke-static {v9, v11}, Lcom/veil/rear/GlbModel;->coordinates(Lcom/veil/rear/GlbModel$Material;Lorg/json/JSONObject;)V

    .line 292
    add-int/lit8 v5, v5, 0x1

    move v6, v3

    move-object/from16 v1, v18

    move/from16 v3, v19

    move-object/from16 v4, v20

    goto/16 :goto_1

    .line 332
    :cond_b
    move-object/from16 v20, v4

    return-object v20
.end method

.method private static move([FFFF)[F
    .locals 6

    .line 442
    const/4 v0, 0x0

    aget v1, p0, v0

    mul-float/2addr v1, p1

    const/4 v2, 0x4

    aget v2, p0, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    const/16 v2, 0x8

    aget v2, p0, v2

    mul-float/2addr v2, p3

    add-float/2addr v1, v2

    const/16 v2, 0xc

    aget v2, p0, v2

    add-float/2addr v1, v2

    const/4 v2, 0x1

    aget v3, p0, v2

    mul-float/2addr v3, p1

    const/4 v4, 0x5

    aget v4, p0, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    const/16 v4, 0x9

    aget v4, p0, v4

    mul-float/2addr v4, p3

    add-float/2addr v3, v4

    const/16 v4, 0xd

    aget v4, p0, v4

    add-float/2addr v3, v4

    const/4 v4, 0x2

    aget v5, p0, v4

    mul-float/2addr v5, p1

    const/4 p1, 0x6

    aget p1, p0, p1

    mul-float/2addr p1, p2

    add-float/2addr v5, p1

    const/16 p1, 0xa

    aget p1, p0, p1

    mul-float/2addr p1, p3

    add-float/2addr v5, p1

    const/16 p1, 0xe

    aget p0, p0, p1

    add-float/2addr v5, p0

    const/4 p0, 0x3

    new-array p0, p0, [F

    aput v1, p0, v0

    aput v3, p0, v2

    aput v5, p0, v4

    return-object p0
.end method

.method private static numbers(Lorg/json/JSONArray;[F)V
    .locals 3

    .line 425
    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_0

    array-length v1, p1

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v0, v1, :cond_0

    aget v1, p1, v0

    float-to-double v1, v1

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v1

    double-to-float v1, v1

    aput v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 426
    :cond_0
    return-void
.end method

.method private parse(Ljava/nio/ByteBuffer;)V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 90
    move-object v7, p0

    move-object/from16 v0, p1

    const/16 v1, 0xc

    .line 91
    :goto_0
    add-int/lit8 v2, v1, 0x8

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    const-string v4, "\u6a21\u578b\u6587\u4ef6\u4e0d\u5b8c\u6574\uff0c\u8bf7\u91cd\u65b0\u4e0b\u8f7d"

    if-gt v2, v3, :cond_4

    .line 92
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    add-int/lit8 v1, v1, 0x4

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    .line 93
    nop

    .line 94
    if-ltz v3, :cond_3

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v5

    sub-int/2addr v5, v2

    if-gt v3, v5, :cond_3

    .line 95
    const v4, 0x4e4f534a    # 8.6958554E8f

    if-ne v1, v4, :cond_1

    iget-object v4, v7, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    if-nez v4, :cond_1

    .line 96
    const/high16 v1, 0x2000000

    if-gt v3, v1, :cond_0

    .line 97
    new-array v1, v3, [B

    .line 98
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 99
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    .line 100
    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 101
    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v1, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v4, v7, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    goto :goto_1

    .line 96
    :cond_0
    new-instance v0, Lcom/veil/rear/GlbModel$Unsupported;

    const-string v1, "\u6a21\u578b\u592a\u590d\u6742\uff0c\u8bf7\u5148\u7b80\u5316"

    invoke-direct {v0, v1}, Lcom/veil/rear/GlbModel$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0

    .line 102
    :cond_1
    const v4, 0x4e4942

    if-ne v1, v4, :cond_2

    iget-object v1, v7, Lcom/veil/rear/GlbModel;->bin:Ljava/nio/ByteBuffer;

    if-nez v1, :cond_2

    .line 103
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 104
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    add-int v5, v2, v3

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/ByteBuffer;

    .line 105
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, v7, Lcom/veil/rear/GlbModel;->bin:Ljava/nio/ByteBuffer;

    goto :goto_2

    .line 102
    :cond_2
    :goto_1
    nop

    .line 107
    :goto_2
    add-int/lit8 v3, v3, 0x3

    and-int/lit8 v1, v3, -0x4

    add-int/2addr v1, v2

    .line 108
    goto :goto_0

    .line 94
    :cond_3
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 109
    :cond_4
    iget-object v0, v7, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    if-eqz v0, :cond_10

    .line 110
    iget-object v0, v7, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    const-string v1, "extensionsRequired"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 111
    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_9

    .line 112
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 113
    const-string v4, "draco"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "meshopt"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_4

    .line 114
    :cond_5
    const-string v4, "basisu"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 111
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 114
    :cond_6
    new-instance v0, Lcom/veil/rear/GlbModel$Unsupported;

    const-string v1, "\u8fd9\u4e2a\u6a21\u578b\u7684\u8d34\u56fe\u662f KTX2 \u683c\u5f0f\uff0c\u8bf7\u5bfc\u51fa PNG \u6216 JPEG \u8d34\u56fe\u7684 .glb"

    invoke-direct {v0, v1}, Lcom/veil/rear/GlbModel$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0

    .line 113
    :cond_7
    :goto_4
    new-instance v0, Lcom/veil/rear/GlbModel$Unsupported;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "Draco"

    goto :goto_5

    :cond_8
    const-string v1, "Meshopt"

    :goto_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8fd9\u4e2a\u6a21\u578b\u538b\u7f29\u8fc7\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09\uff0c\u8bf7\u5bfc\u51fa\u672a\u538b\u7f29\u7684 .glb"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/veil/rear/GlbModel$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0

    .line 117
    :cond_9
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 118
    invoke-direct {p0}, Lcom/veil/rear/GlbModel;->materials()[Lcom/veil/rear/GlbModel$Material;

    move-result-object v9

    .line 119
    iget-object v0, v7, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    const-string v2, "scenes"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 120
    const-string v2, "nodes"

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_a

    goto :goto_6

    .line 121
    :cond_a
    iget-object v3, v7, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    const-string v4, "scene"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    move-object v10, v0

    goto :goto_7

    .line 120
    :cond_b
    :goto_6
    const/4 v0, 0x0

    move-object v10, v0

    .line 122
    :goto_7
    iget-object v0, v7, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 123
    if-nez v11, :cond_c

    move v0, v1

    goto :goto_8

    :cond_c
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v0

    :goto_8
    new-array v12, v0, [[F

    .line 124
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 125
    if-eqz v10, :cond_d

    move v14, v1

    :goto_9
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v14, v0, :cond_d

    invoke-virtual {v10, v14}, Lorg/json/JSONArray;->getInt(I)I

    move-result v2

    invoke-static {}, Lcom/veil/rear/GlbModel;->identity()[F

    move-result-object v3

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, v11

    move-object v4, v12

    move-object v5, v13

    invoke-direct/range {v0 .. v6}, Lcom/veil/rear/GlbModel;->walk(Lorg/json/JSONArray;I[F[[FLjava/util/List;I)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_9

    .line 126
    :cond_d
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v11, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    aget-object v2, v12, v0

    move-object v0, p0

    move-object v3, v12

    move-object v4, v9

    move-object v5, v8

    invoke-direct/range {v0 .. v5}, Lcom/veil/rear/GlbModel;->place(Lorg/json/JSONObject;[F[[F[Lcom/veil/rear/GlbModel$Material;Ljava/util/List;)V

    goto :goto_a

    .line 127
    :cond_e
    invoke-static {v8}, Lcom/veil/rear/GlbModel;->dropFloor(Ljava/util/List;)V

    .line 128
    invoke-direct {p0, v8}, Lcom/veil/rear/GlbModel;->fill(Ljava/util/List;)V

    .line 129
    iget-object v0, v7, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    if-eqz v0, :cond_f

    iget-object v0, v7, Lcom/veil/rear/GlbModel;->indices:Ljava/nio/IntBuffer;

    invoke-virtual {v0}, Ljava/nio/IntBuffer;->limit()I

    move-result v0

    if-eqz v0, :cond_f

    .line 130
    invoke-direct {p0}, Lcom/veil/rear/GlbModel;->readImages()V

    .line 131
    return-void

    .line 129
    :cond_f
    new-instance v0, Lcom/veil/rear/GlbModel$Unsupported;

    const-string v1, "\u8fd9\u4e2a\u6587\u4ef6\u91cc\u6ca1\u6709\u53ef\u663e\u793a\u7684\u6a21\u578b"

    invoke-direct {v0, v1}, Lcom/veil/rear/GlbModel$Unsupported;-><init>(Ljava/lang/String;)V

    throw v0

    .line 109
    :cond_10
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private place(Lorg/json/JSONObject;[F[[F[Lcom/veil/rear/GlbModel$Material;Ljava/util/List;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "[F[[F[",
            "Lcom/veil/rear/GlbModel$Material;",
            "Ljava/util/List<",
            "Lcom/veil/rear/GlbModel$Placed;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    const-string v3, "mesh"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    return-void

    .line 144
    :cond_0
    const-string v4, "skin"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_3

    .line 146
    iget-object v5, v0, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    const-string v7, "skins"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v5, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 147
    const-string v5, "joints"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    aget-object v5, p3, v5

    .line 148
    if-eqz v5, :cond_3

    .line 149
    nop

    .line 150
    const-string v7, "inverseBindMatrices"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 151
    new-instance v8, Lcom/veil/rear/GlbModel$Values;

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v8, v0, v4}, Lcom/veil/rear/GlbModel$Values;-><init>(Lcom/veil/rear/GlbModel;I)V

    .line 152
    const/16 v4, 0x10

    new-array v7, v4, [F

    .line 153
    move v9, v6

    :goto_0
    if-ge v9, v4, :cond_1

    invoke-virtual {v8, v6, v9}, Lcom/veil/rear/GlbModel$Values;->get(II)F

    move-result v10

    aput v10, v7, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 154
    :cond_1
    invoke-static {v5, v7}, Lcom/veil/rear/GlbModel;->times([F[F)[F

    move-result-object v4

    goto :goto_1

    .line 150
    :cond_2
    move-object v4, v5

    goto :goto_1

    .line 158
    :cond_3
    move-object/from16 v4, p2

    :goto_1
    iget-object v5, v0, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    const-string v7, "meshes"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "primitives"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 159
    move v3, v6

    :goto_2
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_a

    .line 160
    new-instance v5, Lcom/veil/rear/GlbModel$Placed;

    const/4 v7, 0x0

    invoke-direct {v5, v7}, Lcom/veil/rear/GlbModel$Placed;-><init>(Lcom/veil/rear/GlbModel$Placed-IA;)V

    .line 161
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    iput-object v7, v5, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    .line 162
    iget-object v7, v5, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    const-string v8, "mode"

    const/4 v9, 0x4

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 163
    iget-object v8, v5, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    const-string v10, "attributes"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 164
    if-lt v7, v9, :cond_9

    const-string v7, "POSITION"

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_4

    move-object/from16 v6, p5

    goto/16 :goto_7

    .line 165
    :cond_4
    iput-object v4, v5, Lcom/veil/rear/GlbModel$Placed;->at:[F

    .line 166
    iget-object v9, v5, Lcom/veil/rear/GlbModel$Placed;->primitive:Lorg/json/JSONObject;

    array-length v10, v2

    const/4 v11, 0x1

    sub-int/2addr v10, v11

    const-string v12, "material"

    invoke-virtual {v9, v12, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v5, Lcom/veil/rear/GlbModel$Placed;->materialIndex:I

    .line 167
    iget v9, v5, Lcom/veil/rear/GlbModel$Placed;->materialIndex:I

    aget-object v9, v2, v9

    iput-object v9, v5, Lcom/veil/rear/GlbModel$Placed;->material:Lcom/veil/rear/GlbModel$Material;

    .line 168
    iget-object v9, v0, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    const-string v10, "accessors"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v9, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 169
    const-string v8, "min"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    const-string v9, "max"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 170
    if-eqz v8, :cond_8

    if-eqz v9, :cond_8

    const-string v10, "componentType"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const/16 v10, 0x1406

    if-ne v7, v10, :cond_8

    .line 171
    const/4 v7, 0x3

    new-array v10, v7, [F

    fill-array-data v10, :array_0

    iput-object v10, v5, Lcom/veil/rear/GlbModel$Placed;->low:[F

    .line 172
    new-array v7, v7, [F

    fill-array-data v7, :array_1

    iput-object v7, v5, Lcom/veil/rear/GlbModel$Placed;->high:[F

    .line 173
    move v7, v6

    :goto_3
    const/16 v10, 0x8

    if-ge v7, v10, :cond_8

    iget-object v10, v5, Lcom/veil/rear/GlbModel$Placed;->low:[F

    iget-object v12, v5, Lcom/veil/rear/GlbModel$Placed;->high:[F

    .line 174
    and-int/lit8 v13, v7, 0x1

    if-nez v13, :cond_5

    move-object v13, v8

    goto :goto_4

    :cond_5
    move-object v13, v9

    :goto_4
    invoke-virtual {v13, v6}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v13

    double-to-float v13, v13

    and-int/lit8 v14, v7, 0x2

    if-nez v14, :cond_6

    move-object v14, v8

    goto :goto_5

    :cond_6
    move-object v14, v9

    :goto_5
    invoke-virtual {v14, v11}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v14

    double-to-float v14, v14

    .line 175
    and-int/lit8 v15, v7, 0x4

    if-nez v15, :cond_7

    move-object v15, v8

    goto :goto_6

    :cond_7
    move-object v15, v9

    :goto_6
    const/4 v6, 0x2

    move-object/from16 p2, v12

    invoke-virtual {v15, v6}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v11

    double-to-float v6, v11

    .line 173
    invoke-static {v4, v13, v14, v6}, Lcom/veil/rear/GlbModel;->move([FFFF)[F

    move-result-object v6

    move-object/from16 v11, p2

    invoke-static {v10, v11, v6}, Lcom/veil/rear/GlbModel;->grow([F[F[F)V

    add-int/lit8 v7, v7, 0x1

    const/4 v6, 0x0

    const/4 v11, 0x1

    goto :goto_3

    .line 177
    :cond_8
    move-object/from16 v6, p5

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 164
    :cond_9
    move-object/from16 v6, p5

    .line 159
    :goto_7
    add-int/lit8 v3, v3, 0x1

    const/4 v6, 0x0

    goto/16 :goto_2

    .line 179
    :cond_a
    return-void

    nop

    :array_0
    .array-data 4
        0x7f7fffff    # Float.MAX_VALUE
        0x7f7fffff    # Float.MAX_VALUE
        0x7f7fffff    # Float.MAX_VALUE
    .end array-data

    :array_1
    .array-data 4
        -0x800001
        -0x800001
        -0x800001
    .end array-data
.end method

.method static read(Ljava/io/File;)Lcom/veil/rear/GlbModel;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 67
    :try_start_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    sget-object v3, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v6

    const-wide/16 v4, 0x0

    invoke-virtual/range {v2 .. v7}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p0

    .line 68
    invoke-static {p0}, Lcom/veil/rear/GlbModel;->read(Ljava/nio/ByteBuffer;)Lcom/veil/rear/GlbModel;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 68
    return-object p0

    .line 66
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method static read(Ljava/nio/ByteBuffer;)Lcom/veil/rear/GlbModel;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 74
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    const/16 v1, 0x14

    if-lt v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    const v1, 0x46546c67

    if-ne v0, v1, :cond_1

    .line 75
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 76
    new-instance v0, Lcom/veil/rear/GlbModel;

    invoke-direct {v0}, Lcom/veil/rear/GlbModel;-><init>()V

    .line 78
    :try_start_0
    invoke-direct {v0, p0}, Lcom/veil/rear/GlbModel;->parse(Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 83
    nop

    .line 84
    const/4 p0, 0x0

    iput-object p0, v0, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    .line 85
    iput-object p0, v0, Lcom/veil/rear/GlbModel;->bin:Ljava/nio/ByteBuffer;

    .line 86
    return-object v0

    .line 81
    :catch_0
    move-exception p0

    .line 82
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u6a21\u578b\u6587\u4ef6\u4e0d\u5b8c\u6574\u6216\u5df2\u635f\u574f"

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 79
    :catch_1
    move-exception p0

    .line 80
    throw p0

    .line 75
    :cond_0
    new-instance p0, Lcom/veil/rear/GlbModel$Unsupported;

    const-string v0, "\u53ea\u652f\u6301 glTF 2.0 \u7684 .glb"

    invoke-direct {p0, v0}, Lcom/veil/rear/GlbModel$Unsupported;-><init>(Ljava/lang/String;)V

    throw p0

    .line 74
    :cond_1
    new-instance p0, Lcom/veil/rear/GlbModel$Unsupported;

    const-string v0, "\u4e0d\u662f .glb \u6a21\u578b\u6587\u4ef6"

    invoke-direct {p0, v0}, Lcom/veil/rear/GlbModel$Unsupported;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private readImages()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 359
    iget-object v0, p0, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    const-string v1, "images"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 360
    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    :goto_0
    new-array v2, v2, [Ljava/nio/ByteBuffer;

    iput-object v2, p0, Lcom/veil/rear/GlbModel;->images:[Ljava/nio/ByteBuffer;

    .line 361
    iget-object v2, p0, Lcom/veil/rear/GlbModel;->images:[Ljava/nio/ByteBuffer;

    array-length v2, v2

    new-array v3, v2, [Z

    .line 362
    iget-object v4, p0, Lcom/veil/rear/GlbModel;->parts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/veil/rear/GlbModel$Part;

    iget-object v7, v5, Lcom/veil/rear/GlbModel$Part;->material:Lcom/veil/rear/GlbModel$Material;

    iget v7, v7, Lcom/veil/rear/GlbModel$Material;->baseImage:I

    iget-object v8, v5, Lcom/veil/rear/GlbModel$Part;->material:Lcom/veil/rear/GlbModel$Material;

    iget v8, v8, Lcom/veil/rear/GlbModel$Material;->surfaceImage:I

    iget-object v5, v5, Lcom/veil/rear/GlbModel$Part;->material:Lcom/veil/rear/GlbModel$Material;

    iget v5, v5, Lcom/veil/rear/GlbModel$Material;->glowImage:I

    filled-new-array {v7, v8, v5}, [I

    move-result-object v5

    move v7, v1

    :goto_1
    const/4 v8, 0x3

    if-ge v7, v8, :cond_1

    aget v8, v5, v7

    .line 363
    if-ltz v8, :cond_2

    if-ge v8, v2, :cond_2

    aput-boolean v6, v3, v8

    .line 362
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 364
    :cond_3
    nop

    :goto_2
    iget-object v2, p0, Lcom/veil/rear/GlbModel;->images:[Ljava/nio/ByteBuffer;

    array-length v2, v2

    if-ge v1, v2, :cond_7

    .line 365
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 366
    const-string v4, "uri"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 367
    aget-boolean v5, v3, v1

    if-nez v5, :cond_4

    goto :goto_3

    .line 368
    :cond_4
    const-string v5, "bufferView"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    iget-object v4, p0, Lcom/veil/rear/GlbModel;->images:[Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/veil/rear/GlbModel;->view(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    aput-object v2, v4, v1

    goto :goto_3

    .line 369
    :cond_5
    const-string v2, "data:"

    invoke-virtual {v4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, ";base64,"

    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 370
    iget-object v2, p0, Lcom/veil/rear/GlbModel;->images:[Ljava/nio/ByteBuffer;

    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v5

    const/16 v7, 0x2c

    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    add-int/2addr v7, v6

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v4

    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    aput-object v4, v2, v1

    .line 364
    :cond_6
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 372
    :cond_7
    return-void
.end method

.method static times([F[F)[F
    .locals 10

    .line 436
    const/16 v0, 0x10

    new-array v0, v0, [F

    .line 437
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_2

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_1

    move v5, v1

    :goto_2
    if-ge v5, v3, :cond_0

    mul-int/lit8 v6, v2, 0x4

    add-int v7, v6, v4

    aget v8, v0, v7

    mul-int/lit8 v9, v5, 0x4

    add-int/2addr v9, v4

    aget v9, p0, v9

    add-int/2addr v6, v5

    aget v6, p1, v6

    mul-float/2addr v9, v6

    add-float/2addr v8, v9

    aput v8, v0, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 438
    :cond_2
    return-object v0
.end method

.method private static turned([F)[F
    .locals 20

    .line 451
    invoke-static/range {p0 .. p0}, Lcom/veil/rear/GlbModel;->determinant([F)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 452
    :goto_0
    const/4 v1, 0x5

    aget v2, p0, v1

    const/16 v3, 0xa

    aget v4, p0, v3

    mul-float/2addr v2, v4

    const/4 v4, 0x6

    aget v5, p0, v4

    const/16 v6, 0x9

    aget v7, p0, v6

    mul-float/2addr v5, v7

    sub-float/2addr v2, v5

    mul-float/2addr v2, v0

    aget v5, p0, v4

    const/16 v7, 0x8

    aget v8, p0, v7

    mul-float/2addr v5, v8

    const/4 v8, 0x4

    aget v9, p0, v8

    aget v10, p0, v3

    mul-float/2addr v9, v10

    sub-float/2addr v5, v9

    mul-float/2addr v5, v0

    aget v9, p0, v8

    aget v10, p0, v6

    mul-float/2addr v9, v10

    aget v10, p0, v1

    aget v11, p0, v7

    mul-float/2addr v10, v11

    sub-float/2addr v9, v10

    mul-float/2addr v9, v0

    const/4 v10, 0x2

    aget v11, p0, v10

    aget v12, p0, v6

    mul-float/2addr v11, v12

    const/4 v12, 0x1

    aget v13, p0, v12

    aget v14, p0, v3

    mul-float/2addr v13, v14

    sub-float/2addr v11, v13

    mul-float/2addr v11, v0

    const/4 v13, 0x0

    aget v14, p0, v13

    aget v3, p0, v3

    mul-float/2addr v14, v3

    aget v3, p0, v10

    aget v15, p0, v7

    mul-float/2addr v3, v15

    sub-float/2addr v14, v3

    mul-float/2addr v14, v0

    aget v3, p0, v12

    aget v15, p0, v7

    mul-float/2addr v3, v15

    aget v15, p0, v13

    aget v16, p0, v6

    mul-float v15, v15, v16

    sub-float/2addr v3, v15

    mul-float/2addr v3, v0

    aget v15, p0, v12

    aget v16, p0, v4

    mul-float v15, v15, v16

    aget v16, p0, v10

    aget v17, p0, v1

    mul-float v16, v16, v17

    sub-float v15, v15, v16

    mul-float/2addr v15, v0

    aget v16, p0, v10

    aget v17, p0, v8

    mul-float v16, v16, v17

    aget v17, p0, v13

    aget v18, p0, v4

    mul-float v17, v17, v18

    sub-float v16, v16, v17

    mul-float v16, v16, v0

    aget v17, p0, v13

    aget v18, p0, v1

    mul-float v17, v17, v18

    aget v18, p0, v12

    aget v19, p0, v8

    mul-float v18, v18, v19

    sub-float v17, v17, v18

    mul-float v0, v0, v17

    new-array v6, v6, [F

    aput v2, v6, v13

    aput v5, v6, v12

    aput v9, v6, v10

    const/4 v2, 0x3

    aput v11, v6, v2

    aput v14, v6, v8

    aput v3, v6, v1

    aput v15, v6, v4

    const/4 v1, 0x7

    aput v16, v6, v1

    aput v0, v6, v7

    return-object v6
.end method

.method private view(I)Ljava/nio/ByteBuffer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 375
    iget-object v0, p0, Lcom/veil/rear/GlbModel;->json:Lorg/json/JSONObject;

    const-string v1, "bufferViews"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    .line 376
    const-string v0, "byteOffset"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 377
    iget-object v1, p0, Lcom/veil/rear/GlbModel;->bin:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 378
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    const-string v3, "byteLength"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    add-int/2addr v0, p1

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/ByteBuffer;

    .line 379
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method private walk(Lorg/json/JSONArray;I[F[[FLjava/util/List;I)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "I[F[[F",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    const/16 v0, 0xc8

    if-gt p6, v0, :cond_1

    aget-object v0, p4, p2

    if-nez v0, :cond_1

    .line 135
    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 136
    invoke-static {v0}, Lcom/veil/rear/GlbModel;->local(Lorg/json/JSONObject;)[F

    move-result-object v1

    invoke-static {p3, v1}, Lcom/veil/rear/GlbModel;->times([F[F)[F

    move-result-object p3

    aput-object p3, p4, p2

    .line 137
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p5, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 138
    const-string p3, "children"

    invoke-virtual {v0, p3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3

    .line 139
    const/4 v0, 0x0

    :goto_0
    if-eqz p3, :cond_0

    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p3, v0}, Lorg/json/JSONArray;->getInt(I)I

    move-result v4

    aget-object v5, p4, p2

    add-int/lit8 v8, p6, 0x1

    move-object v2, p0

    move-object v3, p1

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v8}, Lcom/veil/rear/GlbModel;->walk(Lorg/json/JSONArray;I[F[[FLjava/util/List;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 140
    :cond_0
    return-void

    .line 134
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u6a21\u578b\u6587\u4ef6\u4e0d\u5b8c\u6574\u6216\u5df2\u635f\u574f"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method size(I)[F
    .locals 8

    .line 496
    invoke-virtual {p0, p1}, Lcom/veil/rear/GlbModel;->upright(I)[F

    move-result-object p1

    const/4 v0, 0x3

    new-array v1, v0, [F

    .line 497
    iget-object v2, p0, Lcom/veil/rear/GlbModel;->low:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    iget-object v4, p0, Lcom/veil/rear/GlbModel;->low:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    iget-object v6, p0, Lcom/veil/rear/GlbModel;->low:[F

    const/4 v7, 0x2

    aget v6, v6, v7

    invoke-static {p1, v2, v4, v6}, Lcom/veil/rear/GlbModel;->move([FFFF)[F

    move-result-object v2

    iget-object v4, p0, Lcom/veil/rear/GlbModel;->high:[F

    aget v4, v4, v3

    iget-object v6, p0, Lcom/veil/rear/GlbModel;->high:[F

    aget v5, v6, v5

    iget-object v6, p0, Lcom/veil/rear/GlbModel;->high:[F

    aget v6, v6, v7

    invoke-static {p1, v4, v5, v6}, Lcom/veil/rear/GlbModel;->move([FFFF)[F

    move-result-object p1

    .line 498
    nop

    :goto_0
    if-ge v3, v0, :cond_0

    aget v4, v2, v3

    aget v5, p1, v3

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 499
    :cond_0
    return-object v1
.end method

.method upright(I)[F
    .locals 9

    .line 478
    iget-object v0, p0, Lcom/veil/rear/GlbModel;->high:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v2, p0, Lcom/veil/rear/GlbModel;->low:[F

    aget v2, v2, v1

    sub-float/2addr v0, v2

    iget-object v2, p0, Lcom/veil/rear/GlbModel;->high:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    iget-object v4, p0, Lcom/veil/rear/GlbModel;->low:[F

    aget v4, v4, v3

    sub-float/2addr v2, v4

    iget-object v4, p0, Lcom/veil/rear/GlbModel;->high:[F

    const/4 v5, 0x2

    aget v4, v4, v5

    iget-object v6, p0, Lcom/veil/rear/GlbModel;->low:[F

    aget v5, v6, v5

    sub-float/2addr v4, v5

    .line 480
    cmpl-float v5, v2, v0

    const/4 v6, 0x3

    if-lez v5, :cond_0

    cmpl-float v5, v2, v4

    if-lez v5, :cond_0

    move v5, v6

    goto :goto_0

    :cond_0
    move v5, v1

    :goto_0
    add-int/2addr v5, p1

    and-int/lit8 p1, v5, 0x3

    .line 481
    invoke-static {}, Lcom/veil/rear/GlbModel;->identity()[F

    move-result-object v5

    .line 482
    move v7, v1

    :goto_1
    const/16 v8, 0x10

    if-ge v7, p1, :cond_1

    new-array v8, v8, [F

    fill-array-data v8, :array_0

    invoke-static {v8, v5}, Lcom/veil/rear/GlbModel;->times([F[F)[F

    move-result-object v5

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 483
    :cond_1
    and-int/2addr p1, v3

    if-ne p1, v3, :cond_2

    goto :goto_2

    :cond_2
    move v3, v1

    .line 484
    :goto_2
    if-eqz v3, :cond_3

    move p1, v4

    goto :goto_3

    :cond_3
    move p1, v2

    :goto_3
    if-eqz v3, :cond_4

    goto :goto_4

    :cond_4
    move v2, v4

    .line 485
    :goto_4
    cmpl-float v3, v2, v0

    if-lez v3, :cond_5

    new-array v3, v8, [F

    fill-array-data v3, :array_1

    invoke-static {v3, v5}, Lcom/veil/rear/GlbModel;->times([F[F)[F

    move-result-object v5

    .line 486
    :cond_5
    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v2, 0x3ff33333    # 1.9f

    mul-float/2addr p1, v2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const v0, 0x3089705f    # 1.0E-9f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr v0, p1

    .line 487
    invoke-static {}, Lcom/veil/rear/GlbModel;->identity()[F

    move-result-object p1

    .line 488
    move v2, v1

    :goto_5
    if-ge v2, v6, :cond_6

    add-int/lit8 v3, v2, 0xc

    iget-object v4, p0, Lcom/veil/rear/GlbModel;->low:[F

    aget v4, v4, v2

    iget-object v7, p0, Lcom/veil/rear/GlbModel;->high:[F

    aget v7, v7, v2

    add-float/2addr v4, v7

    neg-float v4, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v4, v7

    aput v4, p1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 489
    :cond_6
    invoke-static {}, Lcom/veil/rear/GlbModel;->identity()[F

    move-result-object v2

    .line 490
    const/16 v3, 0xa

    aput v0, v2, v3

    const/4 v3, 0x5

    aput v0, v2, v3

    aput v0, v2, v1

    .line 491
    invoke-static {v5, p1}, Lcom/veil/rear/GlbModel;->times([F[F)[F

    move-result-object p1

    invoke-static {v2, p1}, Lcom/veil/rear/GlbModel;->times([F[F)[F

    move-result-object p1

    return-object p1

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
