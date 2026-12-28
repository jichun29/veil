.class final Lcom/veil/rear/BatteryIcon;
.super Landroid/graphics/drawable/Drawable;
.source "BatteryIcon.java"


# static fields
.field private static final BOTTOM:F = 17.0f

.field private static final GAP:F = 1.9f

.field private static final LEFT:F = 2.5f

.field private static final RIGHT:F = 19.5f

.field private static final TOP:F = 7.0f


# instance fields
.field private alpha:I

.field private color:I

.field private final level:F

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(F)V
    .locals 2

    .line 18
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 15
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    .line 16
    const/4 v0, -0x1

    iput v0, p0, Lcom/veil/rear/BatteryIcon;->color:I

    const/16 v0, 0xff

    iput v0, p0, Lcom/veil/rear/BatteryIcon;->alpha:I

    .line 18
    iput p1, p0, Lcom/veil/rear/BatteryIcon;->level:F

    return-void
.end method

.method static filled(F)F
    .locals 2

    .line 27
    nop

    .line 28
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const v0, 0x41533333    # 13.2f

    mul-float/2addr p0, v0

    const v0, 0x3fb33333    # 1.4f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :goto_0
    return v0
.end method

.method static level(Ljava/lang/String;)F
    .locals 1

    .line 22
    const-string v0, "([0-9]+(?:[.][0-9]+)?)\\s*[%\uff05]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 23
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    goto :goto_1

    :cond_1
    const/high16 p0, -0x40800000    # -1.0f

    :goto_1
    return p0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 32
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v9

    .line 33
    invoke-virtual {p0}, Lcom/veil/rear/BatteryIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/veil/rear/BatteryIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 34
    invoke-virtual {p0}, Lcom/veil/rear/BatteryIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41c00000    # 24.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/veil/rear/BatteryIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 35
    iget-object v1, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/veil/rear/BatteryIcon;->color:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 36
    iget-object v1, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/veil/rear/BatteryIcon;->color:I

    ushr-int/lit8 v2, v2, 0x18

    iget v3, p0, Lcom/veil/rear/BatteryIcon;->alpha:I

    mul-int/2addr v2, v3

    div-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 37
    iget-object v1, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 38
    iget-object v1, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 39
    iget-object v1, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 40
    const v7, 0x4019999a    # 2.4f

    iget-object v8, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x40200000    # 2.5f

    const/high16 v3, 0x40e00000    # 7.0f

    const/high16 v4, 0x419c0000    # 19.5f

    const/high16 v5, 0x41880000    # 17.0f

    const v6, 0x4019999a    # 2.4f

    move-object v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 41
    const v5, 0x4154cccd    # 13.3f

    iget-object v6, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41b00000    # 22.0f

    const v3, 0x412b3333    # 10.7f

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 42
    iget-object v1, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 43
    iget v1, p0, Lcom/veil/rear/BatteryIcon;->level:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    .line 44
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 45
    const/high16 v2, 0x41400000    # 12.0f

    const v3, 0x4109999a    # 8.6f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 46
    const v2, 0x40f9999a    # 7.8f

    const v3, 0x414b3333    # 12.7f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 47
    const v2, 0x4129999a    # 10.6f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 48
    const/high16 v2, 0x41200000    # 10.0f

    const v3, 0x41766666    # 15.4f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 49
    const v2, 0x41633333    # 14.2f

    const v3, 0x4134cccd    # 11.3f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 50
    const v2, 0x41366666    # 11.4f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 51
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 52
    iget-object v0, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 53
    :cond_0
    iget v1, p0, Lcom/veil/rear/BatteryIcon;->level:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    .line 54
    iget v1, p0, Lcom/veil/rear/BatteryIcon;->level:F

    invoke-static {v1}, Lcom/veil/rear/BatteryIcon;->filled(F)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v1, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 55
    const v2, 0x408ccccd    # 4.4f

    add-float v3, v1, v2

    const v4, 0x4171999a    # 15.1f

    iget-object v7, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    const v5, 0x410e6666    # 8.9f

    move-object v0, p1

    move v1, v2

    move v2, v5

    move v5, v6

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 53
    :cond_1
    :goto_0
    nop

    .line 57
    :goto_1
    invoke-virtual {p1, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 58
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 65
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 63
    iput p1, p0, Lcom/veil/rear/BatteryIcon;->alpha:I

    invoke-virtual {p0}, Lcom/veil/rear/BatteryIcon;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/veil/rear/BatteryIcon;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Lcom/veil/rear/BatteryIcon;->invalidateSelf()V

    return-void
.end method

.method public setTintList(Landroid/content/res/ColorStateList;)V
    .locals 0

    .line 60
    if-nez p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    :goto_0
    iput p1, p0, Lcom/veil/rear/BatteryIcon;->color:I

    .line 61
    invoke-virtual {p0}, Lcom/veil/rear/BatteryIcon;->invalidateSelf()V

    .line 62
    return-void
.end method
