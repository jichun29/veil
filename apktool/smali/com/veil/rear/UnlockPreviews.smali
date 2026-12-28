.class final Lcom/veil/rear/UnlockPreviews;
.super Ljava/lang/Object;
.source "UnlockPreviews.java"


# static fields
.field private static final CAR_WIDTH:F = 0.66f

.field private static final CAST:Ljava/lang/String; = "3D \u6295\u5c4f"

.field private static final FLOOR:F = 0.76f

.field static final H:I = 0x11e

.field private static final MODEL:Ljava/lang/String; = "3D \u6a21\u578b"

.field static final MOVING:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final ORDER:[Ljava/lang/String;

.field static final W:I = 0x1c4


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 29
    const-string v0, "3D \u6a21\u578b"

    const-string v1, "unlock-ufo.mp4"

    const-string v2, "3D \u6295\u5c4f"

    const-string v3, "unlock-3d.mp4"

    invoke-static {v2, v3, v0, v1}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/UnlockPreviews;->MOVING:Ljava/util/Map;

    .line 30
    const-string v7, "\u8c03\u6574\u8f66\u56fe\u5927\u5c0f"

    const-string v8, "\u8f66\u5934\u7ffb\u8f6c"

    const-string v1, "3D \u6295\u5c4f"

    const-string v2, "3D \u6a21\u578b"

    const-string v3, "\u5145\u7535\u65f6\u5207\u6362\u80cc\u666f"

    const-string v4, "\u66f4\u6362\u80cc\u666f"

    const-string v5, "\u8f66\u4f01\u5c0f\u7ec4\u4ef6\u914d\u7f6e"

    const-string v6, "\u66f4\u6362\u8f66\u56fe"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/UnlockPreviews;->ORDER:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blank()Landroid/graphics/Bitmap;
    .locals 3

    .line 128
    const/16 v0, 0x11e

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x1c4

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private static car(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FZLandroid/graphics/Paint;)V
    .locals 3

    .line 142
    if-nez p1, :cond_0

    return-void

    .line 143
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 144
    if-eqz p3, :cond_1

    const/high16 p3, 0x43620000    # 226.0f

    const/4 v0, 0x0

    const/high16 v1, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1, v2, p3, v0}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 145
    :cond_1
    invoke-static {p1, p2}, Lcom/veil/rear/UnlockPreviews;->place(Landroid/graphics/Bitmap;F)Landroid/graphics/RectF;

    move-result-object p2

    if-nez p4, :cond_2

    new-instance p4, Landroid/graphics/Paint;

    const/4 p3, 0x2

    invoke-direct {p4, p3}, Landroid/graphics/Paint;-><init>(I)V

    :cond_2
    const/4 p3, 0x0

    invoke-virtual {p0, p1, p3, p2, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 146
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 147
    return-void
.end method

.method private static card(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/util/List;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/Bitmap;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 95
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 96
    new-instance v3, Landroid/graphics/RectF;

    const/high16 v4, 0x43d60000    # 428.0f

    const/high16 v5, 0x43760000    # 246.0f

    const/high16 v6, 0x41c00000    # 24.0f

    const/high16 v7, 0x42200000    # 40.0f

    invoke-direct {v3, v6, v7, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 97
    const v4, -0xd5d2cd

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 98
    const/high16 v4, 0x41d00000    # 26.0f

    invoke-virtual {v0, v3, v4, v4, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 99
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 100
    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 101
    iget v5, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v6

    iget v6, v3, Landroid/graphics/RectF;->top:F

    const/high16 v8, 0x42780000    # 62.0f

    add-float/2addr v6, v8

    invoke-virtual {v0, v1, v5, v6, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 102
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x43250000    # 165.0f

    mul-float/2addr v5, v6

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v5, v9

    .line 103
    new-instance v9, Landroid/graphics/RectF;

    iget v10, v3, Landroid/graphics/RectF;->right:F

    const/high16 v11, 0x41a00000    # 20.0f

    sub-float/2addr v10, v11

    sub-float/2addr v10, v6

    iget v6, v3, Landroid/graphics/RectF;->top:F

    const/high16 v12, 0x42d00000    # 104.0f

    add-float/2addr v6, v12

    sub-float/2addr v6, v5

    iget v5, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v11

    iget v13, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v13, v12

    invoke-direct {v9, v10, v6, v5, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v5, 0x0

    move-object/from16 v6, p1

    invoke-virtual {v0, v6, v5, v9, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 104
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    .line 105
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 106
    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 107
    iget v6, v3, Landroid/graphics/RectF;->left:F

    const/high16 v9, 0x42000000    # 32.0f

    add-float/2addr v6, v9

    add-float/2addr v6, v1

    iget v1, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v8

    const-string v8, "km"

    invoke-virtual {v0, v8, v6, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 109
    :cond_0
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 110
    new-instance v6, Landroid/graphics/PorterDuffColorFilter;

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v6, v4, v8}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 111
    const/4 v4, 0x4

    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 112
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v6

    int-to-float v8, v4

    div-float/2addr v6, v8

    iget v8, v3, Landroid/graphics/RectF;->bottom:F

    const/high16 v9, 0x42400000    # 48.0f

    sub-float/2addr v8, v9

    .line 113
    const/4 v9, 0x0

    :goto_0
    if-ge v9, v4, :cond_2

    .line 114
    move-object/from16 v10, p3

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/graphics/Bitmap;

    .line 115
    iget v12, v3, Landroid/graphics/RectF;->left:F

    int-to-float v13, v9

    const/high16 v14, 0x3f000000    # 0.5f

    add-float/2addr v13, v14

    mul-float/2addr v13, v6

    add-float/2addr v12, v13

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v13

    int-to-float v13, v13

    div-float v13, v7, v13

    .line 116
    new-instance v14, Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    int-to-float v15, v15

    mul-float/2addr v15, v13

    const/high16 v16, 0x40000000    # 2.0f

    div-float v15, v15, v16

    sub-float v15, v12, v15

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v13

    div-float v7, v7, v16

    sub-float v7, v8, v7

    .line 117
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v13

    div-float v2, v2, v16

    add-float/2addr v2, v12

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v13

    div-float v5, v5, v16

    add-float/2addr v5, v8

    invoke-direct {v14, v15, v7, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 116
    const/4 v2, 0x0

    invoke-virtual {v0, v11, v2, v14, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 118
    add-int/lit8 v5, v4, -0x1

    if-eq v9, v5, :cond_1

    const/4 v11, 0x2

    goto :goto_1

    .line 119
    :cond_1
    new-instance v5, Landroid/graphics/Paint;

    const/4 v7, 0x1

    invoke-direct {v5, v7}, Landroid/graphics/Paint;-><init>(I)V

    .line 120
    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 121
    const/high16 v7, 0x40200000    # 2.5f

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 122
    const v7, -0x33000001    # -1.3421772E8f

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 123
    new-instance v7, Landroid/graphics/DashPathEffect;

    const/4 v11, 0x2

    new-array v13, v11, [F

    fill-array-data v13, :array_0

    const/4 v14, 0x0

    invoke-direct {v7, v13, v14}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 124
    new-instance v7, Landroid/graphics/RectF;

    const/high16 v13, 0x42080000    # 34.0f

    sub-float v14, v12, v13

    sub-float v15, v8, v13

    add-float/2addr v12, v13

    add-float/2addr v13, v8

    invoke-direct {v7, v14, v15, v12, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v0, v7, v12, v12, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 113
    :goto_1
    add-int/lit8 v9, v9, 0x1

    move-object v5, v2

    move v2, v11

    const/high16 v7, 0x42200000    # 40.0f

    goto/16 :goto_0

    .line 126
    :cond_2
    return-void

    nop

    :array_0
    .array-data 4
        0x41100000    # 9.0f
        0x40e00000    # 7.0f
    .end array-data
.end method

.method static draw(Landroid/content/Context;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/util/List;)Ljava/util/Map;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/graphics/Bitmap;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 35
    move-object/from16 v0, p1

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 36
    sget-object v2, Lcom/veil/rear/UnlockPreviews;->MOVING:Ljava/util/Map;

    new-instance v3, Lcom/veil/rear/UnlockPreviews$$ExternalSyntheticLambda0;

    move-object v4, p0

    invoke-direct {v3, p0, v1}, Lcom/veil/rear/UnlockPreviews$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/util/Map;)V

    invoke-interface {v2, v3}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 42
    invoke-static {}, Lcom/veil/rear/UnlockPreviews;->blank()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 43
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-static {v3}, Lcom/veil/rear/UnlockPreviews;->sunset(Landroid/graphics/Canvas;)V

    .line 44
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v3, v0, v5, v6, v7}, Lcom/veil/rear/UnlockPreviews;->car(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FZLandroid/graphics/Paint;)V

    .line 45
    const-string v3, "\u66f4\u6362\u80cc\u666f"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v8, 0x0

    if-eqz v0, :cond_0

    .line 48
    invoke-static {p0}, Lcom/veil/rear/UnlockPreviews;->plain(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 49
    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 50
    new-instance v11, Landroid/graphics/ColorMatrix;

    const/16 v12, 0x14

    new-array v12, v12, [F

    fill-array-data v12, :array_0

    invoke-direct {v11, v12}, Landroid/graphics/ColorMatrix;-><init>([F)V

    .line 52
    new-instance v12, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v12, v11}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 53
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v9}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-static {v11, v0, v5, v6, v10}, Lcom/veil/rear/UnlockPreviews;->car(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FZLandroid/graphics/Paint;)V

    .line 54
    const-string v10, "\u66f4\u6362\u8f66\u56fe"

    invoke-interface {v1, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    invoke-static {p0}, Lcom/veil/rear/UnlockPreviews;->plain(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 57
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v9}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 58
    const/high16 v11, 0x3fa00000    # 1.25f

    invoke-static {v10, v0, v11, v6, v7}, Lcom/veil/rear/UnlockPreviews;->car(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FZLandroid/graphics/Paint;)V

    .line 59
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 60
    sget-object v13, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 61
    const/high16 v13, 0x40200000    # 2.5f

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 62
    const v13, -0x33000001    # -1.3421772E8f

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 63
    new-instance v13, Landroid/graphics/DashPathEffect;

    new-array v14, v2, [F

    fill-array-data v14, :array_1

    invoke-direct {v13, v14, v8}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 64
    const v13, 0x3f4ccccd    # 0.8f

    invoke-static {v0, v13}, Lcom/veil/rear/UnlockPreviews;->place(Landroid/graphics/Bitmap;F)Landroid/graphics/RectF;

    move-result-object v13

    const/high16 v14, 0x41000000    # 8.0f

    invoke-virtual {v10, v13, v14, v14, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 65
    invoke-static {v0, v11}, Lcom/veil/rear/UnlockPreviews;->place(Landroid/graphics/Bitmap;F)Landroid/graphics/RectF;

    move-result-object v11

    invoke-virtual {v10, v11, v14, v14, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 66
    const-string v10, "\u8c03\u6574\u8f66\u56fe\u5927\u5c0f"

    invoke-interface {v1, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    invoke-static {p0}, Lcom/veil/rear/UnlockPreviews;->plain(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 69
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v9}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-static {v10, v0, v5, v3, v7}, Lcom/veil/rear/UnlockPreviews;->car(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FZLandroid/graphics/Paint;)V

    .line 70
    const-string v10, "\u8f66\u5934\u7ffb\u8f6c"

    invoke-interface {v1, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    :cond_0
    invoke-static {}, Lcom/veil/rear/UnlockPreviews;->blank()Landroid/graphics/Bitmap;

    move-result-object v9

    .line 74
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v9}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 75
    invoke-static {v3, v3}, Lcom/veil/rear/Backlight;->scene(ZZ)Landroid/graphics/Bitmap;

    move-result-object v11

    new-instance v12, Landroid/graphics/RectF;

    const/high16 v13, 0x43e20000    # 452.0f

    const/high16 v14, 0x438f0000    # 286.0f

    invoke-direct {v12, v8, v8, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v10, v11, v7, v12, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 76
    if-nez v0, :cond_1

    move-object v2, v7

    goto :goto_0

    :cond_1
    invoke-static {v0, v3}, Lcom/veil/rear/Backlight;->shade(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    :goto_0
    invoke-static {v10, v2, v5, v6, v7}, Lcom/veil/rear/UnlockPreviews;->car(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FZLandroid/graphics/Paint;)V

    .line 77
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 78
    const v3, -0xd000001

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 79
    const/high16 v3, 0x41c80000    # 25.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 80
    const/high16 v3, 0x41e00000    # 28.0f

    const/high16 v5, 0x42400000    # 48.0f

    const-string v7, "\u5145\u7535\u4e2d"

    invoke-virtual {v10, v7, v3, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 81
    const-string v2, "\u5145\u7535\u65f6\u5207\u6362\u80cc\u666f"

    invoke-interface {v1, v2, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    if-eqz v0, :cond_2

    invoke-interface/range {p3 .. p3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 84
    invoke-static {p0}, Lcom/veil/rear/UnlockPreviews;->plain(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 85
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-static {v3, v0, v4, v5}, Lcom/veil/rear/UnlockPreviews;->card(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/util/List;)V

    .line 86
    const-string v0, "\u8f66\u4f01\u5c0f\u7ec4\u4ef6\u914d\u7f6e"

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    :cond_2
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 89
    sget-object v2, Lcom/veil/rear/UnlockPreviews;->ORDER:[Ljava/lang/String;

    array-length v3, v2

    :goto_1
    if-ge v6, v3, :cond_4

    aget-object v4, v2, v6

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 90
    :cond_4
    return-object v0

    :array_0
    .array-data 4
        0x3e8f5c29    # 0.28f
        0x3ed70a3d    # 0.42f
        0x3dcccccd    # 0.1f
        0x0
        0x40c00000    # 6.0f
        0x3d23d70a    # 0.04f
        0x3d8f5c29    # 0.07f
        0x3ca3d70a    # 0.02f
        0x0
        0x0
        0x3d4ccccd    # 0.05f
        0x3db851ec    # 0.09f
        0x3cf5c28f    # 0.03f
        0x0
        0x40000000    # 2.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x41100000    # 9.0f
        0x40e00000    # 7.0f
    .end array-data
.end method

.method static synthetic lambda$draw$0(Landroid/content/Context;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 37
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, ".mp4"

    const-string v1, ".webp"

    invoke-virtual {p3, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    if-eqz p0, :cond_1

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 37
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_0

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 39
    :catch_0
    move-exception p0

    const-string p1, "UnlockPreviews"

    invoke-static {p1, p3, p0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 40
    :cond_1
    :goto_1
    return-void
.end method

.method private static place(Landroid/graphics/Bitmap;F)Landroid/graphics/RectF;
    .locals 5

    .line 137
    const v0, 0x439528f6    # 298.32f

    mul-float/2addr p1, v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v0, p0

    .line 138
    new-instance p0, Landroid/graphics/RectF;

    const/high16 v1, 0x43e20000    # 452.0f

    sub-float v2, v1, p1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const v4, 0x43595c29    # 217.36f

    sub-float v0, v4, v0

    add-float/2addr p1, v1

    div-float/2addr p1, v3

    invoke-direct {p0, v2, v0, p1, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p0
.end method

.method private static plain(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 4

    .line 131
    sget-object v0, Lcom/veil/rear/SideBackground;->DEFAULT:Lcom/veil/rear/SideBackground;

    const/16 v1, 0x11e

    const/4 v2, 0x1

    const/16 v3, 0x1c4

    invoke-virtual {v0, p0, v3, v1, v2}, Lcom/veil/rear/SideBackground;->cover(Landroid/content/Context;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 132
    if-nez p0, :cond_0

    invoke-static {}, Lcom/veil/rear/UnlockPreviews;->blank()Landroid/graphics/Bitmap;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static sunset(Landroid/graphics/Canvas;)V
    .locals 24

    .line 151
    new-instance v6, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v6, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 152
    nop

    .line 153
    new-instance v0, Landroid/graphics/LinearGradient;

    const v1, -0x75c092

    const v2, -0xf76a6

    const v3, -0xd4dcb0

    filled-new-array {v3, v1, v2}, [I

    move-result-object v12

    const/4 v13, 0x0

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const v23, 0x432b999a    # 171.6f

    move-object v7, v0

    move/from16 v11, v23

    invoke-direct/range {v7 .. v14}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 154
    const/4 v2, 0x0

    const/high16 v3, 0x43e20000    # 452.0f

    const/4 v1, 0x0

    move-object/from16 v0, p0

    move/from16 v4, v23

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 155
    new-instance v0, Landroid/graphics/RadialGradient;

    const v1, 0x66ffb070

    const v2, 0xffb070

    const/16 v3, -0x1d58

    filled-new-array {v3, v1, v2}, [I

    move-result-object v19

    const/4 v1, 0x3

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v16, 0x43a2b852    # 325.44f

    const/high16 v18, 0x430f0000    # 143.0f

    move-object v15, v0

    move/from16 v17, v23

    move-object/from16 v20, v1

    invoke-direct/range {v15 .. v21}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 156
    const/4 v2, 0x0

    const/high16 v3, 0x43e20000    # 452.0f

    const/4 v1, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 157
    new-instance v0, Landroid/graphics/LinearGradient;

    const v21, -0xe8ece1

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/high16 v19, 0x438f0000    # 286.0f

    const v20, -0x94c5aa

    move-object v15, v0

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 158
    const/high16 v4, 0x438f0000    # 286.0f

    move-object/from16 v0, p0

    move/from16 v2, v23

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 159
    return-void

    :array_0
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method
