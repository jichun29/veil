.class final Lcom/veil/rear/StockCard;
.super Ljava/lang/Object;
.source "StockCard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/StockCard$Page;,
        Lcom/veil/rear/StockCard$Spot;
    }
.end annotation


# static fields
.field static final ACROSS:I = 0x6

.field private static final ADD:I = 0x310001

.field static final ANGLES:I = 0x24

.field private static final BASE:I = 0x30

.field private static final BOTTOM:I = 0x40

.field private static final BOX:I = 0xca

.field private static final CANVAS:I = 0xcd

.field private static final CHANNEL:Ljava/lang/String; = "stock-card"

.field private static final CONTENT:I = 0xc9

.field private static final DIV:I = 0x310004

.field private static final END:I = 0xd6

.field private static final FLOOR:I = 0x31000e

.field static final GONE:Ljava/lang/String; = "gone"

.field private static final ID:I = 0x47

.field private static final LEFT:I = 0x3d

.field private static final MOD:I = 0x310005

.field private static final MOST_PIXELS:I = 0x3cb8e0

.field private static final MUL:I = 0x310003

.field private static final OPERATOR:I = 0x310000

.field private static final RIGHT:I = 0x3f

.field private static final SHEET:I = 0x32

.field private static final TAG:Ljava/lang/String; = "VeilStockCard"

.field private static final TOP:I = 0x3e

.field private static final TOUCH_X:I = 0xd

.field private static final TURN:I = 0x3c

.field private static final UPPER:I = 0x31


# instance fields
.field private base:[B

.field private car:[B

.field private carHeight:I

.field private carOf:Ljava/lang/String;

.field private carWidth:I

.field private final context:Landroid/content/Context;

.field private dim:[B

.field private last:Lcom/veil/rear/StockCard$Page;

.field private part:Landroid/graphics/Rect;

.field private posted:Z

.field private final posts:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final refusals:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private returning:Z

.field private top:[B

.field private final work:Ljava/util/concurrent/ExecutorService;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/veil/rear/StockCard;->work:Ljava/util/concurrent/ExecutorService;

    .line 75
    const-string v0, ""

    iput-object v0, p0, Lcom/veil/rear/StockCard;->carOf:Ljava/lang/String;

    .line 85
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    .line 86
    iput-object p2, p0, Lcom/veil/rear/StockCard;->posts:Ljava/util/function/Consumer;

    .line 87
    iput-object p3, p0, Lcom/veil/rear/StockCard;->refusals:Ljava/util/function/Consumer;

    .line 88
    return-void
.end method

.method static allowed(Landroid/content/Context;)Z
    .locals 1

    .line 134
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 135
    const-string v0, "stock-card"

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v0

    .line 136
    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/NotificationChannel;->getImportance()I

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private ask(Ljava/lang/String;)V
    .locals 2

    .line 119
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/StockCard;Ljava/lang/String;)V

    const-string p1, "stock-card-ask"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 127
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 128
    return-void
.end method

.method static clear(Landroid/content/Context;)V
    .locals 1

    .line 138
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    const/16 v0, 0x47

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->cancel(I)V

    return-void
.end method

.method private static content(Ljava/io/DataOutputStream;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 364
    const/16 v0, 0xc9

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 365
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 366
    return-void
.end method

.method private document(Lcom/veil/rear/StockCard$Page;[B[B[BLjava/util/List;)[B
    .locals 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/veil/rear/StockCard$Page;",
            "[B[B[B",
            "Ljava/util/List<",
            "Lcom/veil/rear/StockCard$Spot;",
            ">;)[B"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 249
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    iget v5, v1, Lcom/veil/rear/StockCard$Page;->width:I

    iget v6, v1, Lcom/veil/rear/StockCard$Page;->height:I

    iget v7, v0, Lcom/veil/rear/StockCard;->carWidth:I

    iget v8, v0, Lcom/veil/rear/StockCard;->carHeight:I

    .line 250
    new-instance v9, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v9}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 251
    new-instance v10, Ljava/io/DataOutputStream;

    invoke-direct {v10, v9}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 252
    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 253
    const v12, 0x48c0001

    invoke-virtual {v10, v12}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 254
    const/4 v12, 0x2

    invoke-virtual {v10, v12}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 255
    invoke-virtual {v10, v11}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 256
    invoke-virtual {v10, v12}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 257
    const/4 v13, 0x5

    invoke-static {v10, v13, v5}, Lcom/veil/rear/StockCard;->size(Ljava/io/DataOutputStream;II)V

    .line 258
    const/4 v14, 0x6

    invoke-static {v10, v14, v6}, Lcom/veil/rear/StockCard;->size(Ljava/io/DataOutputStream;II)V

    .line 260
    const/16 v15, 0x30

    move-object/from16 v13, p2

    invoke-static {v10, v15, v13, v5, v6}, Lcom/veil/rear/StockCard;->picture(Ljava/io/DataOutputStream;I[BII)V

    .line 261
    const/16 v13, 0x32

    if-eqz v2, :cond_0

    mul-int/lit8 v15, v7, 0x6

    mul-int/lit8 v12, v8, 0x6

    invoke-static {v10, v13, v2, v15, v12}, Lcom/veil/rear/StockCard;->picture(Ljava/io/DataOutputStream;I[BII)V

    .line 262
    :cond_0
    const/16 v12, 0x31

    if-eqz v3, :cond_1

    invoke-static {v10, v12, v3, v5, v6}, Lcom/veil/rear/StockCard;->picture(Ljava/io/DataOutputStream;I[BII)V

    .line 265
    :cond_1
    const/16 v15, 0xc8

    invoke-virtual {v10, v15}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 266
    const/4 v15, -0x2

    invoke-virtual {v10, v15}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 267
    nop

    .line 268
    const/16 v15, 0xca

    const/4 v12, -0x3

    invoke-static {v10, v15, v12}, Lcom/veil/rear/StockCard;->open(Ljava/io/DataOutputStream;II)V

    .line 269
    const/4 v12, -0x4

    invoke-static {v10, v12}, Lcom/veil/rear/StockCard;->content(Ljava/io/DataOutputStream;I)V

    .line 270
    const/16 v12, 0xcd

    const/4 v15, -0x5

    invoke-static {v10, v12, v15}, Lcom/veil/rear/StockCard;->open(Ljava/io/DataOutputStream;II)V

    .line 271
    const/4 v12, -0x6

    invoke-static {v10, v12}, Lcom/veil/rear/StockCard;->content(Ljava/io/DataOutputStream;I)V

    .line 272
    const/4 v12, 0x3

    if-eqz v2, :cond_2

    .line 274
    const/16 v15, 0x9d

    invoke-virtual {v10, v15}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 275
    const/16 v15, 0x3c

    invoke-virtual {v10, v15}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 276
    const/4 v13, 0x0

    invoke-virtual {v10, v13}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 277
    const/high16 v14, 0x7fc00000    # Float.NaN

    invoke-virtual {v10, v14}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 278
    const/high16 v14, 0x42100000    # 36.0f

    invoke-virtual {v10, v14}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 279
    invoke-virtual {v10, v13}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 280
    invoke-virtual {v10, v11}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 281
    invoke-virtual {v10, v12}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 282
    const/16 v13, 0xd

    invoke-static {v10, v13}, Lcom/veil/rear/StockCard;->value(Ljava/io/DataOutputStream;I)V

    .line 283
    int-to-float v13, v5

    div-float/2addr v14, v13

    invoke-virtual {v10, v14}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 284
    const v13, 0x310003    # 4.499944E-39f

    invoke-static {v10, v13}, Lcom/veil/rear/StockCard;->value(Ljava/io/DataOutputStream;I)V

    .line 285
    invoke-virtual {v10, v11}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 286
    invoke-virtual {v10, v11}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 287
    invoke-static {v15}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v20

    const v14, 0x31000e    # 4.499959E-39f

    invoke-static {v14}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v22

    const v24, 0x310005    # 4.499946E-39f

    invoke-static/range {v24 .. v24}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v25

    int-to-double v14, v7

    invoke-static {v13}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v29

    const/4 v7, 0x6

    new-array v13, v7, [D

    aput-wide v20, v13, v11

    const/4 v7, 0x1

    aput-wide v22, v13, v7

    const-wide/high16 v20, 0x4018000000000000L    # 6.0

    const/16 v17, 0x2

    aput-wide v20, v13, v17

    aput-wide v25, v13, v12

    const/16 v18, 0x4

    aput-wide v14, v13, v18

    const/16 v16, 0x5

    aput-wide v29, v13, v16

    const/16 v12, 0x3d

    invoke-static {v10, v12, v13}, Lcom/veil/rear/StockCard;->expression(Ljava/io/DataOutputStream;I[D)V

    .line 288
    const/16 v12, 0x3c

    invoke-static {v12}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v12

    const v23, 0x31000e    # 4.499959E-39f

    invoke-static/range {v23 .. v23}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v25

    const v27, 0x310004    # 4.499945E-39f

    invoke-static/range {v27 .. v27}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v27

    invoke-static/range {v23 .. v23}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v29

    invoke-static/range {v24 .. v24}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v23

    int-to-double v7, v8

    const v31, 0x310003    # 4.499944E-39f

    invoke-static/range {v31 .. v31}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v32

    move-object/from16 v31, v9

    const/16 v9, 0x9

    new-array v9, v9, [D

    aput-wide v12, v9, v11

    const/4 v12, 0x1

    aput-wide v25, v9, v12

    const/4 v12, 0x2

    aput-wide v20, v9, v12

    const/4 v12, 0x3

    aput-wide v27, v9, v12

    const/4 v12, 0x4

    aput-wide v29, v9, v12

    const/4 v12, 0x5

    aput-wide v20, v9, v12

    const/4 v12, 0x6

    aput-wide v23, v9, v12

    const/4 v12, 0x7

    aput-wide v7, v9, v12

    const/16 v12, 0x8

    aput-wide v32, v9, v12

    const/16 v12, 0x3e

    invoke-static {v10, v12, v9}, Lcom/veil/rear/StockCard;->expression(Ljava/io/DataOutputStream;I[D)V

    .line 289
    const/16 v9, 0x3d

    invoke-static {v9}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v12

    const v9, 0x310001    # 4.499941E-39f

    invoke-static {v9}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v19

    const/4 v9, 0x3

    new-array v4, v9, [D

    aput-wide v12, v4, v11

    const/4 v12, 0x1

    aput-wide v14, v4, v12

    const/4 v13, 0x2

    aput-wide v19, v4, v13

    const/16 v14, 0x3f

    invoke-static {v10, v14, v4}, Lcom/veil/rear/StockCard;->expression(Ljava/io/DataOutputStream;I[D)V

    .line 290
    const/16 v4, 0x3e

    invoke-static {v4}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v14

    const v4, 0x310001    # 4.499941E-39f

    invoke-static {v4}, Lcom/veil/rear/StockCard;->id(I)D

    move-result-wide v19

    new-array v4, v9, [D

    aput-wide v14, v4, v11

    aput-wide v7, v4, v12

    aput-wide v19, v4, v13

    const/16 v7, 0x40

    invoke-static {v10, v7, v4}, Lcom/veil/rear/StockCard;->expression(Ljava/io/DataOutputStream;I[D)V

    goto :goto_0

    .line 272
    :cond_2
    move-object/from16 v31, v9

    .line 292
    :goto_0
    const/16 v4, 0x30

    invoke-static {v10, v4, v5, v6}, Lcom/veil/rear/StockCard;->draw(Ljava/io/DataOutputStream;III)V

    .line 293
    if-eqz v2, :cond_4

    .line 294
    const/16 v2, 0x95

    invoke-virtual {v10, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 295
    const/16 v2, 0x32

    invoke-virtual {v10, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 296
    const/16 v2, 0x3f

    const/16 v4, 0x40

    const/16 v7, 0x3e

    const/16 v8, 0x3d

    filled-new-array {v8, v7, v2, v4}, [I

    move-result-object v2

    move v4, v11

    :goto_1
    const/4 v7, 0x4

    if-ge v4, v7, :cond_3

    aget v7, v2, v4

    invoke-static {v10, v7}, Lcom/veil/rear/StockCard;->value(Ljava/io/DataOutputStream;I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 297
    :cond_3
    iget v2, v1, Lcom/veil/rear/StockCard$Page;->x:F

    iget v4, v1, Lcom/veil/rear/StockCard$Page;->scale:F

    iget-object v7, v0, Lcom/veil/rear/StockCard;->part:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->left:I

    int-to-float v7, v7

    mul-float/2addr v4, v7

    add-float/2addr v2, v4

    invoke-virtual {v10, v2}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 298
    iget v2, v1, Lcom/veil/rear/StockCard$Page;->y:F

    iget v4, v1, Lcom/veil/rear/StockCard$Page;->scale:F

    iget-object v7, v0, Lcom/veil/rear/StockCard;->part:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    mul-float/2addr v4, v7

    add-float/2addr v2, v4

    invoke-virtual {v10, v2}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 299
    iget v2, v1, Lcom/veil/rear/StockCard$Page;->x:F

    iget v4, v1, Lcom/veil/rear/StockCard$Page;->scale:F

    iget-object v7, v0, Lcom/veil/rear/StockCard;->part:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    mul-float/2addr v4, v7

    add-float/2addr v2, v4

    invoke-virtual {v10, v2}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 300
    iget v2, v1, Lcom/veil/rear/StockCard$Page;->y:F

    iget v1, v1, Lcom/veil/rear/StockCard$Page;->scale:F

    iget-object v0, v0, Lcom/veil/rear/StockCard;->part:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    mul-float/2addr v1, v0

    add-float/2addr v2, v1

    invoke-virtual {v10, v2}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 301
    invoke-static {v10}, Lcom/veil/rear/StockCard;->fill(Ljava/io/DataOutputStream;)V

    .line 303
    :cond_4
    if-eqz v3, :cond_5

    const/16 v0, 0x31

    invoke-static {v10, v0, v5, v6}, Lcom/veil/rear/StockCard;->draw(Ljava/io/DataOutputStream;III)V

    .line 304
    :cond_5
    const/16 v0, 0xd6

    invoke-virtual {v10, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 305
    invoke-virtual {v10, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 306
    const/4 v1, -0x7

    move v2, v11

    :goto_2
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_a

    .line 307
    move-object/from16 v3, p5

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/veil/rear/StockCard$Spot;

    iget-object v4, v4, Lcom/veil/rear/StockCard$Spot;->at:Landroid/graphics/Rect;

    .line 308
    add-int/lit8 v7, v1, -0x1

    const/16 v8, 0xca

    invoke-static {v10, v8, v1}, Lcom/veil/rear/StockCard;->open(Ljava/io/DataOutputStream;II)V

    .line 309
    const/16 v1, 0x3a

    invoke-virtual {v10, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 310
    iget v1, v4, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 311
    iget v1, v4, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 312
    iget v1, v4, Landroid/graphics/Rect;->right:I

    sub-int v1, v5, v1

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 313
    iget v1, v4, Landroid/graphics/Rect;->bottom:I

    sub-int v1, v6, v1

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 314
    add-int/lit8 v1, v7, -0x1

    invoke-static {v10, v7}, Lcom/veil/rear/StockCard;->content(Ljava/io/DataOutputStream;I)V

    .line 315
    add-int/lit8 v7, v1, -0x1

    const/16 v8, 0xca

    invoke-static {v10, v8, v1}, Lcom/veil/rear/StockCard;->open(Ljava/io/DataOutputStream;II)V

    .line 318
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v4}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 319
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/veil/rear/StockCard$Spot;

    iget-object v9, v9, Lcom/veil/rear/StockCard$Spot;->lit:Landroid/graphics/Rect;

    if-eqz v9, :cond_6

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/veil/rear/StockCard$Spot;

    iget-object v9, v9, Lcom/veil/rear/StockCard$Spot;->lit:Landroid/graphics/Rect;

    invoke-virtual {v1, v9}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    move-result v9

    if-nez v9, :cond_6

    invoke-virtual {v1, v4}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 320
    :cond_6
    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v9

    if-lt v9, v5, :cond_7

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v9

    if-ge v9, v6, :cond_8

    .line 321
    :cond_7
    const/16 v9, 0x3a

    invoke-virtual {v10, v9}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 322
    iget v9, v1, Landroid/graphics/Rect;->left:I

    iget v12, v4, Landroid/graphics/Rect;->left:I

    sub-int/2addr v9, v12

    int-to-float v9, v9

    invoke-virtual {v10, v9}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 323
    iget v9, v1, Landroid/graphics/Rect;->top:I

    iget v12, v4, Landroid/graphics/Rect;->top:I

    sub-int/2addr v9, v12

    int-to-float v9, v9

    invoke-virtual {v10, v9}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 324
    iget v9, v4, Landroid/graphics/Rect;->right:I

    iget v12, v1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v9, v12

    int-to-float v9, v9

    invoke-virtual {v10, v9}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 325
    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    iget v9, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, v9

    int-to-float v4, v4

    invoke-virtual {v10, v4}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 326
    const/16 v4, 0x36

    invoke-virtual {v10, v4}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 327
    move v4, v11

    :goto_3
    const/4 v9, 0x4

    if-ge v4, v9, :cond_8

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v9

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v12

    invoke-static {v9, v12}, Ljava/lang/Math;->min(II)I

    move-result v9

    int-to-float v9, v9

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v9, v12

    invoke-virtual {v10, v9}, Ljava/io/DataOutputStream;->writeFloat(F)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 329
    :cond_8
    const/16 v1, 0x3b

    invoke-virtual {v10, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 330
    const/16 v1, 0xd1

    invoke-virtual {v10, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 331
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v10, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 332
    invoke-virtual {v10, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 333
    add-int/lit8 v1, v7, -0x1

    invoke-static {v10, v7}, Lcom/veil/rear/StockCard;->content(Ljava/io/DataOutputStream;I)V

    .line 334
    move v4, v11

    :goto_4
    const/4 v7, 0x4

    if-ge v4, v7, :cond_9

    invoke-virtual {v10, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 306
    :cond_9
    goto/16 :goto_2

    .line 336
    :cond_a
    nop

    :goto_5
    const/4 v1, 0x3

    if-ge v11, v1, :cond_b

    invoke-virtual {v10, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    .line 337
    :cond_b
    invoke-virtual/range {v31 .. v31}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method private static draw(Ljava/io/DataOutputStream;III)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 369
    const/16 v0, 0x95

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 370
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 371
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x2

    if-ge p1, v0, :cond_0

    .line 372
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 373
    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 374
    int-to-float v0, p2

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 375
    int-to-float v0, p3

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 371
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 377
    :cond_0
    invoke-static {p0}, Lcom/veil/rear/StockCard;->fill(Ljava/io/DataOutputStream;)V

    .line 378
    return-void
.end method

.method private static varargs expression(Ljava/io/DataOutputStream;I[D)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 394
    const/16 v0, 0x51

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 395
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 396
    array-length p1, p2

    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 397
    array-length p1, p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    aget-wide v1, p2, v0

    .line 398
    const-wide v3, -0x3e32329b00000000L    # -1.0E9

    cmpg-double v5, v1, v3

    if-gtz v5, :cond_0

    sub-double/2addr v3, v1

    double-to-int v1, v3

    invoke-static {p0, v1}, Lcom/veil/rear/StockCard;->value(Ljava/io/DataOutputStream;I)V

    goto :goto_1

    .line 399
    :cond_0
    double-to-float v1, v1

    invoke-virtual {p0, v1}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 397
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 401
    :cond_1
    return-void
.end method

.method private static fill(Ljava/io/DataOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 380
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 381
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 382
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 383
    return-void
.end method

.method private static id(I)D
    .locals 4

    .line 391
    const-wide v0, -0x3e32329b00000000L    # -1.0E9

    int-to-double v2, p0

    sub-double/2addr v0, v2

    return-wide v0
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 71
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "stock-card"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method private static open(Ljava/io/DataOutputStream;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 351
    invoke-virtual {p0, p2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 352
    const/4 p2, -0x1

    invoke-virtual {p0, p2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 353
    const/16 p2, 0xca

    const/4 v0, 0x1

    if-ne p1, p2, :cond_0

    .line 354
    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 355
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 357
    :cond_0
    const/16 p1, 0x10

    const/16 p2, 0x43

    filled-new-array {p1, p2}, [I

    move-result-object p1

    const/4 p2, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ge p2, v1, :cond_1

    aget v1, p1, p2

    .line 358
    invoke-virtual {p0, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 359
    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 360
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Ljava/io/DataOutputStream;->writeFloat(F)V

    .line 357
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 362
    :cond_1
    return-void
.end method

.method private static pack(Landroid/graphics/Bitmap;I)[B
    .locals 2

    .line 184
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 185
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->WEBP_LOSSY:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p0, v1, p1, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 186
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static picture(Ljava/io/DataOutputStream;I[BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 341
    const/16 v0, 0x65

    invoke-virtual {p0, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 342
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 343
    invoke-virtual {p0, p3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 344
    invoke-virtual {p0, p4}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 345
    array-length p1, p2

    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 346
    invoke-virtual {p0, p2}, Ljava/io/DataOutputStream;->write([B)V

    .line 347
    return-void
.end method

.method private post(Lcom/veil/rear/StockCard$Page;[B[BZ)V
    .locals 7

    .line 190
    iget-object v0, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 192
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "stock-card"

    const-string v3, "Veil\u80cc\u5c4f\u5361\u7247"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 193
    invoke-static {p2}, Lcom/veil/rear/StockCard;->views([B)Landroid/widget/RemoteViews;

    move-result-object p2

    .line 194
    const/4 v1, 0x0

    :goto_0
    iget-object v5, p1, Lcom/veil/rear/StockCard$Page;->spots:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v1, v5, :cond_0

    add-int/lit8 v5, v1, 0x1

    iget-object v6, p1, Lcom/veil/rear/StockCard$Page;->spots:Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/veil/rear/StockCard$Spot;

    iget-object v1, v1, Lcom/veil/rear/StockCard$Spot;->does:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/veil/rear/StockCard;->sends(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {p2, v5, v1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    move v1, v5

    goto :goto_0

    .line 195
    :cond_0
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 196
    xor-int/2addr p4, v4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "{\"rear_param_v1\":{\"business\":\"live_update_progress\",\"index\":0,\"priority\":500,\"disable_popup\":"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, ",\"enableFloat\":false}}"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v1, "miui.rear.param"

    invoke-virtual {p1, v1, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    const-string p4, "miui.rear.rv"

    invoke-virtual {p1, p4, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 199
    const-string p2, "miui.rear.rvAOD"

    invoke-static {p3}, Lcom/veil/rear/StockCard;->views([B)Landroid/widget/RemoteViews;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 200
    new-instance p2, Landroid/app/Notification$Builder;

    iget-object p3, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    invoke-direct {p2, p3, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    .line 201
    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    iget-object p4, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    invoke-virtual {p4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p4

    const-string v1, "ic_trunk"

    const-string v2, "drawable"

    invoke-virtual {p3, v1, v2, p4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 202
    invoke-virtual {p2, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 203
    const-string p3, "gone"

    invoke-direct {p0, p3}, Lcom/veil/rear/StockCard;->sends(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p2

    invoke-virtual {p2, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p2

    invoke-virtual {p2, v4}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->addExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 200
    const/16 p2, 0x47

    invoke-virtual {v0, p2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 204
    return-void
.end method

.method private put(Lcom/veil/rear/StockCard$Page;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 142
    iget-object v2, p1, Lcom/veil/rear/StockCard$Page;->model:Ljava/io/File;

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    .line 143
    :cond_0
    iget-object v2, p1, Lcom/veil/rear/StockCard$Page;->model:Ljava/io/File;

    .line 142
    invoke-static {v2}, Lcom/veil/rear/CarModel;->keyOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/veil/rear/StockCard$Page;->look:Lcom/veil/rear/CarModel$Look;

    iget v3, v3, Lcom/veil/rear/CarModel$Look;->yaw:F

    iget-object v4, p1, Lcom/veil/rear/StockCard$Page;->look:Lcom/veil/rear/CarModel$Look;

    iget v4, v4, Lcom/veil/rear/CarModel$Look;->pitch:F

    iget-object v5, p1, Lcom/veil/rear/StockCard$Page;->look:Lcom/veil/rear/CarModel$Look;

    iget v5, v5, Lcom/veil/rear/CarModel$Look;->tip:I

    iget-object v6, p1, Lcom/veil/rear/StockCard$Page;->look:Lcom/veil/rear/CarModel$Look;

    iget-boolean v6, v6, Lcom/veil/rear/CarModel$Look;->dark:Z

    iget-object v7, p1, Lcom/veil/rear/StockCard$Page;->look:Lcom/veil/rear/CarModel$Look;

    iget-boolean v7, v7, Lcom/veil/rear/CarModel$Look;->green:Z

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, " "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 144
    :goto_0
    iget-object v3, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    iget-object v3, v3, Lcom/veil/rear/StockCard$Page;->base:Landroid/graphics/Bitmap;

    iget-object v6, p1, Lcom/veil/rear/StockCard$Page;->base:Landroid/graphics/Bitmap;

    invoke-virtual {v3, v6}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    move v3, v5

    :goto_1
    iget-object v6, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    if-eqz v6, :cond_3

    iget-object v6, p1, Lcom/veil/rear/StockCard$Page;->top:Landroid/graphics/Bitmap;

    if-nez v6, :cond_2

    iget-object v6, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    iget-object v6, v6, Lcom/veil/rear/StockCard$Page;->top:Landroid/graphics/Bitmap;

    if-nez v6, :cond_3

    goto :goto_2

    :cond_2
    iget-object v6, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    iget-object v6, v6, Lcom/veil/rear/StockCard$Page;->top:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_3

    iget-object v6, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    iget-object v6, v6, Lcom/veil/rear/StockCard$Page;->top:Landroid/graphics/Bitmap;

    iget-object v7, p1, Lcom/veil/rear/StockCard$Page;->top:Landroid/graphics/Bitmap;

    invoke-virtual {v6, v7}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v6

    if-eqz v6, :cond_3

    :goto_2
    move v6, v4

    goto :goto_3

    :cond_3
    move v6, v5

    .line 145
    :goto_3
    iget-boolean v7, p0, Lcom/veil/rear/StockCard;->posted:Z

    if-eqz v7, :cond_4

    if-eqz v3, :cond_4

    if-eqz v6, :cond_4

    iget-object v7, p0, Lcom/veil/rear/StockCard;->carOf:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    iget-object v7, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    invoke-virtual {v7}, Lcom/veil/rear/StockCard$Page;->places()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/veil/rear/StockCard$Page;->places()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    return-void

    .line 146
    :cond_4
    const/16 v7, 0x56

    if-nez v3, :cond_5

    iget-object v8, p1, Lcom/veil/rear/StockCard$Page;->base:Landroid/graphics/Bitmap;

    invoke-static {v8, v7}, Lcom/veil/rear/StockCard;->pack(Landroid/graphics/Bitmap;I)[B

    move-result-object v8

    iput-object v8, p0, Lcom/veil/rear/StockCard;->base:[B

    .line 147
    :cond_5
    const/4 v8, 0x0

    if-nez v6, :cond_7

    iget-object v9, p1, Lcom/veil/rear/StockCard$Page;->top:Landroid/graphics/Bitmap;

    if-nez v9, :cond_6

    move-object v9, v8

    goto :goto_4

    :cond_6
    iget-object v9, p1, Lcom/veil/rear/StockCard$Page;->top:Landroid/graphics/Bitmap;

    const/16 v10, 0x5c

    invoke-static {v9, v10}, Lcom/veil/rear/StockCard;->pack(Landroid/graphics/Bitmap;I)[B

    move-result-object v9

    :goto_4
    iput-object v9, p0, Lcom/veil/rear/StockCard;->top:[B

    .line 148
    :cond_7
    if-eqz v3, :cond_8

    if-eqz v6, :cond_8

    iget-object v3, p0, Lcom/veil/rear/StockCard;->carOf:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    :cond_8
    iget-object v3, p1, Lcom/veil/rear/StockCard$Page;->dim:Landroid/graphics/Bitmap;

    invoke-static {v3, v7}, Lcom/veil/rear/StockCard;->pack(Landroid/graphics/Bitmap;I)[B

    move-result-object v3

    iput-object v3, p0, Lcom/veil/rear/StockCard;->dim:[B

    .line 149
    :cond_9
    iget-object v3, p0, Lcom/veil/rear/StockCard;->carOf:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    .line 150
    iput-object v8, p0, Lcom/veil/rear/StockCard;->car:[B

    .line 151
    iget-object v3, p1, Lcom/veil/rear/StockCard$Page;->model:Ljava/io/File;

    if-eqz v3, :cond_a

    .line 152
    iget-object v3, p1, Lcom/veil/rear/StockCard$Page;->model:Ljava/io/File;

    iget-object v6, p1, Lcom/veil/rear/StockCard$Page;->look:Lcom/veil/rear/CarModel$Look;

    invoke-direct {p0, v3, v6}, Lcom/veil/rear/StockCard;->sheet(Ljava/io/File;Lcom/veil/rear/CarModel$Look;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 153
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x6

    iput v6, p0, Lcom/veil/rear/StockCard;->carWidth:I

    .line 154
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x6

    iput v6, p0, Lcom/veil/rear/StockCard;->carHeight:I

    .line 155
    invoke-static {v3, v7}, Lcom/veil/rear/StockCard;->pack(Landroid/graphics/Bitmap;I)[B

    move-result-object v6

    iput-object v6, p0, Lcom/veil/rear/StockCard;->car:[B

    .line 156
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 158
    :cond_a
    iput-object v2, p0, Lcom/veil/rear/StockCard;->carOf:Ljava/lang/String;

    .line 160
    :cond_b
    iget-boolean v2, p0, Lcom/veil/rear/StockCard;->returning:Z

    if-nez v2, :cond_d

    iget-boolean v2, p1, Lcom/veil/rear/StockCard$Page;->quiet:Z

    if-nez v2, :cond_d

    iget-boolean v2, p0, Lcom/veil/rear/StockCard;->posted:Z

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    if-eqz v2, :cond_d

    iget-object v2, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    iget-boolean v2, v2, Lcom/veil/rear/StockCard$Page;->quiet:Z

    if-eqz v2, :cond_d

    :cond_c
    move v2, v4

    goto :goto_5

    :cond_d
    move v2, v5

    .line 162
    :goto_5
    if-eqz v2, :cond_e

    iget-boolean v3, p0, Lcom/veil/rear/StockCard;->posted:Z

    if-eqz v3, :cond_e

    iget-object v3, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    invoke-static {v3}, Lcom/veil/rear/StockCard;->clear(Landroid/content/Context;)V

    const-wide/16 v6, 0x190

    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V

    .line 163
    :cond_e
    iput-object p1, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    .line 164
    iget-boolean v3, p0, Lcom/veil/rear/StockCard;->posted:Z

    .line 165
    xor-int/2addr v3, v4

    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v6, "MM-dd HH:mm:ss.SSS"

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v4, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    .line 166
    iget-object v8, p0, Lcom/veil/rear/StockCard;->base:[B

    iget-object v9, p0, Lcom/veil/rear/StockCard;->car:[B

    iget-object v10, p0, Lcom/veil/rear/StockCard;->top:[B

    iget-object v11, p1, Lcom/veil/rear/StockCard$Page;->spots:Ljava/util/List;

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v6 .. v11}, Lcom/veil/rear/StockCard;->document(Lcom/veil/rear/StockCard$Page;[B[B[BLjava/util/List;)[B

    move-result-object v6

    .line 167
    iget-object v9, p0, Lcom/veil/rear/StockCard;->dim:[B

    const/4 v11, 0x0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v12

    const/4 v10, 0x0

    move-object v7, p0

    move-object v8, p1

    invoke-direct/range {v7 .. v12}, Lcom/veil/rear/StockCard;->document(Lcom/veil/rear/StockCard$Page;[B[B[BLjava/util/List;)[B

    move-result-object v7

    invoke-direct {p0, p1, v6, v7, v2}, Lcom/veil/rear/StockCard;->post(Lcom/veil/rear/StockCard$Page;[B[BZ)V

    .line 168
    invoke-direct {p0}, Lcom/veil/rear/StockCard;->there()Z

    move-result v2

    iput-boolean v2, p0, Lcom/veil/rear/StockCard;->posted:Z

    .line 169
    iget-object v2, p0, Lcom/veil/rear/StockCard;->posts:Ljava/util/function/Consumer;

    iget-boolean v7, p0, Lcom/veil/rear/StockCard;->posted:Z

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 170
    if-eqz v3, :cond_f

    iget-boolean v2, p0, Lcom/veil/rear/StockCard;->posted:Z

    if-eqz v2, :cond_f

    invoke-direct {p0, v4}, Lcom/veil/rear/StockCard;->ask(Ljava/lang/String;)V

    .line 171
    :cond_f
    array-length v2, v6

    div-int/lit16 v2, v2, 0x400

    iget-object v3, p0, Lcom/veil/rear/StockCard;->car:[B

    if-nez v3, :cond_10

    goto :goto_6

    :cond_10
    iget-object v3, p0, Lcom/veil/rear/StockCard;->car:[B

    array-length v3, v3

    div-int/lit16 v5, v3, 0x400

    :goto_6
    iget-object p1, p1, Lcom/veil/rear/StockCard$Page;->spots:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 172
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "card "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " KB (car "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " places, "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ms"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 171
    const-string v0, "VeilStockCard"

    invoke-static {v0, p1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    return-void
.end method

.method private sends(Ljava/lang/String;)Landroid/app/PendingIntent;
    .locals 4

    .line 207
    iget-object v0, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    const-class v3, Lcom/veil/rear/StockCardTap;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, p1}, Landroid/content/Intent;->setIdentifier(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 208
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "does"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 207
    const/4 v1, 0x0

    const/high16 v2, 0x4000000

    invoke-static {v0, v1, p1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    return-object p1
.end method

.method private sheet(Ljava/io/File;Lcom/veil/rear/CarModel$Look;)Landroid/graphics/Bitmap;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 216
    const/16 v0, 0x24

    invoke-static {p1, p2, v0}, Lcom/veil/rear/CarModel;->around(Ljava/io/File;Lcom/veil/rear/CarModel$Look;I)[Landroid/graphics/Bitmap;

    move-result-object p1

    .line 217
    nop

    .line 218
    array-length p2, p1

    const/16 v1, 0x2f8

    const/16 v2, 0x1b8

    const/4 v3, 0x0

    move v6, v1

    move v8, v2

    move v4, v3

    move v5, v4

    move v7, v5

    :goto_0
    const/4 v9, 0x2

    if-ge v4, p2, :cond_1

    aget-object v10, p1, v4

    .line 219
    invoke-static {v10}, Lcom/veil/rear/StaticView;->solid(Landroid/graphics/Bitmap;)[I

    move-result-object v10

    .line 220
    if-nez v10, :cond_0

    goto :goto_1

    .line 221
    :cond_0
    aget v11, v10, v3

    invoke-static {v6, v11}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 222
    const/4 v11, 0x1

    aget v11, v10, v11

    invoke-static {v8, v11}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 223
    aget v9, v10, v9

    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 224
    const/4 v9, 0x3

    aget v9, v10, v9

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 218
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 226
    :cond_1
    if-le v5, v6, :cond_3

    if-le v7, v8, :cond_3

    .line 228
    new-instance p2, Landroid/graphics/Rect;

    add-int/lit8 v6, v6, -0xc

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v8, v8, -0x6

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/lit8 v5, v5, 0xc

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/lit8 v7, v7, 0x12

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-direct {p2, v4, v6, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p2, p0, Lcom/veil/rear/StockCard;->part:Landroid/graphics/Rect;

    .line 229
    iget-object p2, p0, Lcom/veil/rear/StockCard;->part:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p2

    int-to-double v1, p2

    const-wide v4, 0x40fafcd555555555L    # 110541.33333333333

    div-double/2addr v4, v1

    iget-object p2, p0, Lcom/veil/rear/StockCard;->part:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    int-to-double v1, p2

    div-double/2addr v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float p2, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 230
    iget-object v1, p0, Lcom/veil/rear/StockCard;->part:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    float-to-int v1, v1

    iget-object v2, p0, Lcom/veil/rear/StockCard;->part:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    float-to-int p2, v2

    .line 231
    mul-int/lit8 v2, v1, 0x6

    mul-int/lit8 v4, p2, 0x6

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 232
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 233
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v9}, Landroid/graphics/Paint;-><init>(I)V

    .line 234
    nop

    :goto_2
    if-ge v3, v0, :cond_2

    .line 235
    rem-int/lit8 v6, v3, 0x6

    mul-int/2addr v6, v1

    int-to-float v6, v6

    div-int/lit8 v7, v3, 0x6

    mul-int/2addr v7, p2

    int-to-float v7, v7

    .line 236
    aget-object v8, p1, v3

    iget-object v9, p0, Lcom/veil/rear/StockCard;->part:Landroid/graphics/Rect;

    new-instance v10, Landroid/graphics/RectF;

    int-to-float v11, v1

    add-float/2addr v11, v6

    int-to-float v12, p2

    add-float/2addr v12, v7

    invoke-direct {v10, v6, v7, v11, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v4, v8, v9, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 237
    aget-object v6, p1, v3

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 234
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 239
    :cond_2
    return-object v2

    .line 226
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u8fd9\u4e2a\u6a21\u578b\u753b\u4e0d\u51fa\u6765"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static size(Ljava/io/DataOutputStream;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 386
    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 387
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 388
    invoke-virtual {p0, p2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 389
    return-void
.end method

.method private there()Z
    .locals 8

    .line 175
    iget-object v0, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 176
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x5

    if-ge v2, v3, :cond_2

    .line 177
    const-wide/16 v3, 0x50

    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    .line 178
    invoke-virtual {v0}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    invoke-virtual {v6}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v6

    const/16 v7, 0x47

    if-ne v6, v7, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 176
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 180
    :cond_2
    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "not posted, allowed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "VeilStockCard"

    invoke-static {v2, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    return v1
.end method

.method private static value(Ljava/io/DataOutputStream;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 392
    const/high16 v0, -0x800000    # Float.NEGATIVE_INFINITY

    or-int/2addr p1, v0

    invoke-virtual {p0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    return-void
.end method

.method private static views([B)Landroid/widget/RemoteViews;
    .locals 2

    .line 211
    new-instance v0, Landroid/widget/RemoteViews;

    new-instance v1, Landroid/widget/RemoteViews$DrawInstructions$Builder;

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v1, p0}, Landroid/widget/RemoteViews$DrawInstructions$Builder;-><init>(Ljava/util/List;)V

    invoke-virtual {v1}, Landroid/widget/RemoteViews$DrawInstructions$Builder;->build()Landroid/widget/RemoteViews$DrawInstructions;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/widget/RemoteViews;-><init>(Landroid/widget/RemoteViews$DrawInstructions;)V

    return-object v0
.end method


# virtual methods
.method again()V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/veil/rear/StockCard;->work:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/StockCard;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 106
    return-void
.end method

.method hide()V
    .locals 2

    .line 130
    iget-object v0, p0, Lcom/veil/rear/StockCard;->work:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda3;-><init>(Lcom/veil/rear/StockCard;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 131
    return-void
.end method

.method synthetic lambda$again$2$com-veil-rear-StockCard()V
    .locals 4

    .line 99
    iget-object v0, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/veil/rear/StockCard;->posted:Z

    if-nez v0, :cond_0

    goto :goto_3

    .line 100
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/StockCard;->posted:Z

    .line 101
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/veil/rear/StockCard;->returning:Z

    .line 102
    :try_start_0
    iget-object v1, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    invoke-direct {p0, v1}, Lcom/veil/rear/StockCard;->put(Lcom/veil/rear/StockCard$Page;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    :goto_0
    iput-boolean v0, p0, Lcom/veil/rear/StockCard;->returning:Z

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    .line 103
    :catch_0
    move-exception v1

    :try_start_1
    const-string v2, "VeilStockCard"

    const-string v3, "again"

    invoke-static {v2, v3, v1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, p0, Lcom/veil/rear/StockCard;->posts:Ljava/util/function/Consumer;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 105
    :goto_1
    return-void

    .line 104
    :goto_2
    iput-boolean v0, p0, Lcom/veil/rear/StockCard;->returning:Z

    throw v1

    .line 99
    :cond_1
    :goto_3
    return-void
.end method

.method synthetic lambda$ask$4$com-veil-rear-StockCard(Ljava/lang/String;)V
    .locals 8

    .line 120
    const-wide/16 v0, 0x4b0

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 121
    new-instance v0, Ljava/util/ArrayList;

    const-string v5, "-T"

    const-string v7, "-s"

    const-string v1, "logcat"

    const-string v2, "-d"

    const-string v3, "-v"

    const-string v4, "time"

    move-object v6, p1

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 122
    sget-object p1, Lcom/veil/rear/CardLog;->TAGS:[Ljava/lang/String;

    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 123
    iget-object p1, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/veil/rear/Shizuku;->helper(Landroid/content/Context;[Ljava/lang/String;)Lcom/veil/rear/Shizuku$Result;

    move-result-object p1

    .line 124
    iget v0, p1, Lcom/veil/rear/Shizuku$Result;->code:I

    if-nez v0, :cond_0

    iget-object p1, p1, Lcom/veil/rear/Shizuku$Result;->out:Ljava/lang/String;

    iget-object v0, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/veil/rear/CardLog;->refused(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    .line 125
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "turned down "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "VeilStockCard"

    invoke-static {v0, p1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    iget-object p1, p0, Lcom/veil/rear/StockCard;->refusals:Ljava/util/function/Consumer;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 127
    return-void
.end method

.method synthetic lambda$hide$5$com-veil-rear-StockCard()V
    .locals 1

    .line 130
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/StockCard;->posted:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    iget-object v0, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/veil/rear/StockCard;->clear(Landroid/content/Context;)V

    return-void
.end method

.method synthetic lambda$retry$3$com-veil-rear-StockCard()V
    .locals 4

    .line 110
    iget-object v0, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/veil/rear/StockCard;->posted:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/StockCard;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/veil/rear/StockCard;->clear(Landroid/content/Context;)V

    .line 112
    const-wide/16 v0, 0x190

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 113
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/StockCard;->posted:Z

    .line 114
    :try_start_0
    iget-object v1, p0, Lcom/veil/rear/StockCard;->last:Lcom/veil/rear/StockCard$Page;

    invoke-direct {p0, v1}, Lcom/veil/rear/StockCard;->put(Lcom/veil/rear/StockCard$Page;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 115
    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "VeilStockCard"

    const-string v3, "retry"

    invoke-static {v2, v3, v1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, p0, Lcom/veil/rear/StockCard;->posts:Ljava/util/function/Consumer;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 116
    :goto_0
    return-void

    .line 110
    :cond_1
    :goto_1
    return-void
.end method

.method synthetic lambda$show$1$com-veil-rear-StockCard(Lcom/veil/rear/StockCard$Page;)V
    .locals 2

    .line 92
    :try_start_0
    invoke-direct {p0, p1}, Lcom/veil/rear/StockCard;->put(Lcom/veil/rear/StockCard$Page;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    :cond_0
    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "VeilStockCard"

    const-string v1, "show"

    invoke-static {v0, v1, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-boolean p1, p0, Lcom/veil/rear/StockCard;->posted:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/veil/rear/StockCard;->posts:Ljava/util/function/Consumer;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 94
    :goto_0
    return-void
.end method

.method retry()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/veil/rear/StockCard;->work:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda4;-><init>(Lcom/veil/rear/StockCard;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 117
    return-void
.end method

.method show(Lcom/veil/rear/StockCard$Page;)V
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/veil/rear/StockCard;->work:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/veil/rear/StockCard$$ExternalSyntheticLambda2;-><init>(Lcom/veil/rear/StockCard;Lcom/veil/rear/StockCard$Page;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 95
    return-void
.end method
