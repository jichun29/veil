.class final Lcom/veil/rear/CornerTag;
.super Landroid/graphics/drawable/Drawable;
.source "CornerTag.java"


# instance fields
.field private final dp:F

.field private final paint:Landroid/graphics/Paint;

.field private final radius:F

.field private final word:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;FF)V
    .locals 2

    .line 18
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 16
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/veil/rear/CornerTag;->paint:Landroid/graphics/Paint;

    .line 19
    iput-object p1, p0, Lcom/veil/rear/CornerTag;->word:Ljava/lang/String;

    .line 20
    iput p2, p0, Lcom/veil/rear/CornerTag;->dp:F

    .line 21
    iput p3, p0, Lcom/veil/rear/CornerTag;->radius:F

    .line 22
    iget-object p1, p0, Lcom/veil/rear/CornerTag;->paint:Landroid/graphics/Paint;

    const/high16 p3, 0x41180000    # 9.5f

    mul-float/2addr p2, p3

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 23
    iget-object p1, p0, Lcom/veil/rear/CornerTag;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 24
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 26
    invoke-virtual {p0}, Lcom/veil/rear/CornerTag;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 27
    iget-object v1, p0, Lcom/veil/rear/CornerTag;->paint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/veil/rear/CornerTag;->word:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    iget v3, p0, Lcom/veil/rear/CornerTag;->dp:F

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    const/high16 v2, 0x41700000    # 15.0f

    iget v3, p0, Lcom/veil/rear/CornerTag;->dp:F

    mul-float/2addr v3, v2

    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    sub-float/2addr v2, v1

    const/high16 v1, 0x40e00000    # 7.0f

    iget v4, p0, Lcom/veil/rear/CornerTag;->dp:F

    mul-float/2addr v4, v1

    .line 28
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 29
    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v5

    iget v5, v0, Landroid/graphics/Rect;->right:I

    int-to-float v7, v5

    iget v5, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    add-float v8, v5, v3

    iget v5, p0, Lcom/veil/rear/CornerTag;->radius:F

    iget v9, p0, Lcom/veil/rear/CornerTag;->radius:F

    const/16 v10, 0x8

    new-array v10, v10, [F

    const/4 v11, 0x0

    const/4 v12, 0x0

    aput v12, v10, v11

    const/4 v11, 0x1

    aput v12, v10, v11

    const/4 v11, 0x2

    aput v5, v10, v11

    const/4 v5, 0x3

    aput v9, v10, v5

    const/4 v5, 0x4

    aput v12, v10, v5

    const/4 v5, 0x5

    aput v12, v10, v5

    const/4 v5, 0x6

    aput v4, v10, v5

    const/4 v5, 0x7

    aput v4, v10, v5

    sget-object v11, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object v4, v1

    move v5, v2

    move-object v9, v10

    move-object v10, v11

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->addRoundRect(FFFF[FLandroid/graphics/Path$Direction;)V

    .line 30
    iget-object v4, p0, Lcom/veil/rear/CornerTag;->paint:Landroid/graphics/Paint;

    const v5, -0x1fcfd5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 31
    iget-object v4, p0, Lcom/veil/rear/CornerTag;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 32
    iget-object v1, p0, Lcom/veil/rear/CornerTag;->paint:Landroid/graphics/Paint;

    const/4 v4, -0x1

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 33
    iget-object v1, p0, Lcom/veil/rear/CornerTag;->word:Ljava/lang/String;

    const/high16 v4, 0x40c00000    # 6.0f

    iget v5, p0, Lcom/veil/rear/CornerTag;->dp:F

    mul-float/2addr v5, v4

    add-float/2addr v2, v5

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v0, v3

    iget-object v3, p0, Lcom/veil/rear/CornerTag;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->ascent()F

    move-result v3

    iget-object v5, p0, Lcom/veil/rear/CornerTag;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->descent()F

    move-result v5

    add-float/2addr v3, v5

    div-float/2addr v3, v4

    sub-float/2addr v0, v3

    iget-object v3, p0, Lcom/veil/rear/CornerTag;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 34
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 37
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 35
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/veil/rear/CornerTag;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
