.class final Lcom/veil/rear/RearFit;
.super Ljava/lang/Object;
.source "RearFit.java"


# static fields
.field static final CAMERA:I = 0x128

.field static final DPI:I = 0x1c2

.field static final H:I = 0x23c

.field private static final REM:F = 28.125f

.field static final VISIBLE:I = 0x260

.field static final W:I = 0x388


# instance fields
.field final camera:I

.field final factor:F

.field final height:I

.field final width:I


# direct methods
.method constructor <init>(III)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput p1, p0, Lcom/veil/rear/RearFit;->width:I

    iput p2, p0, Lcom/veil/rear/RearFit;->height:I

    iput p3, p0, Lcom/veil/rear/RearFit;->camera:I

    .line 16
    sub-int/2addr p1, p3

    int-to-float p1, p1

    const/high16 p3, 0x44180000    # 608.0f

    div-float/2addr p1, p3

    int-to-float p2, p2

    const/high16 p3, 0x440f0000    # 572.0f

    div-float/2addr p2, p3

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/veil/rear/RearFit;->factor:F

    .line 17
    return-void
.end method

.method static centred(FFFF)F
    .locals 2

    .line 60
    sub-float v0, p2, p3

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p2, v1

    add-float/2addr p0, p1

    div-float/2addr p0, v1

    mul-float/2addr p0, p3

    sub-float/2addr p2, p0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method


# virtual methods
.method baseX(F)F
    .locals 1

    .line 63
    iget v0, p0, Lcom/veil/rear/RearFit;->width:I

    int-to-float v0, v0

    sub-float/2addr v0, p1

    iget p1, p0, Lcom/veil/rear/RearFit;->factor:F

    div-float/2addr v0, p1

    const/high16 p1, 0x44620000    # 904.0f

    sub-float/2addr p1, v0

    return p1
.end method

.method baseY(F)F
    .locals 3

    .line 64
    iget v0, p0, Lcom/veil/rear/RearFit;->height:I

    int-to-float v0, v0

    const/high16 v1, 0x440f0000    # 572.0f

    iget v2, p0, Lcom/veil/rear/RearFit;->factor:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/veil/rear/RearFit;->factor:F

    div-float/2addr p1, v0

    return p1
.end method

.method bounds(IIFFFFFFF)[F
    .locals 6

    .line 43
    iget v0, p0, Lcom/veil/rear/RearFit;->width:I

    int-to-float v0, v0

    int-to-float v1, p1

    iget v2, p0, Lcom/veil/rear/RearFit;->factor:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/veil/rear/RearFit;->height:I

    int-to-float v2, v2

    int-to-float v3, p2

    iget v4, p0, Lcom/veil/rear/RearFit;->factor:F

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    .line 44
    iget v5, p0, Lcom/veil/rear/RearFit;->factor:F

    mul-float/2addr v3, v5

    add-float/2addr v3, v2

    .line 47
    const/16 v5, 0x260

    if-lt p1, v5, :cond_0

    const/16 p1, 0x23c

    if-lt p2, p1, :cond_0

    .line 48
    iget p1, p0, Lcom/veil/rear/RearFit;->width:I

    iget p2, p0, Lcom/veil/rear/RearFit;->camera:I

    sub-int/2addr p1, p2

    int-to-float p1, p1

    const/high16 p2, 0x44180000    # 608.0f

    iget v3, p0, Lcom/veil/rear/RearFit;->factor:F

    mul-float/2addr v3, p2

    sub-float/2addr p1, v3

    mul-float p2, p6, p3

    add-float/2addr p2, p4

    sub-float/2addr p2, v1

    iget v1, p0, Lcom/veil/rear/RearFit;->factor:F

    mul-float/2addr p2, v1

    const/4 v1, 0x0

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 49
    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    div-float/2addr p1, v4

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    sub-float/2addr v0, p1

    .line 50
    iget p1, p0, Lcom/veil/rear/RearFit;->camera:I

    int-to-float p1, p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 51
    nop

    .line 52
    iget p2, p0, Lcom/veil/rear/RearFit;->height:I

    int-to-float v3, p2

    goto :goto_0

    .line 54
    :cond_0
    move p1, v0

    move v1, v2

    :goto_0
    iget p2, p0, Lcom/veil/rear/RearFit;->factor:F

    mul-float/2addr p4, p2

    add-float/2addr v0, p4

    iget p2, p0, Lcom/veil/rear/RearFit;->factor:F

    mul-float/2addr p5, p2

    add-float/2addr v2, p5

    mul-float/2addr p6, p3

    iget p2, p0, Lcom/veil/rear/RearFit;->factor:F

    mul-float/2addr p6, p2

    mul-float/2addr p7, p3

    iget p2, p0, Lcom/veil/rear/RearFit;->factor:F

    mul-float/2addr p7, p2

    iget p2, p0, Lcom/veil/rear/RearFit;->width:I

    int-to-float p2, p2

    const/16 p3, 0xa

    new-array p3, p3, [F

    const/4 p4, 0x0

    aput v0, p3, p4

    const/4 p4, 0x1

    aput v2, p3, p4

    const/4 p4, 0x2

    aput p6, p3, p4

    const/4 p4, 0x3

    aput p7, p3, p4

    const/4 p4, 0x4

    aput p1, p3, p4

    const/4 p1, 0x5

    aput v1, p3, p1

    const/4 p1, 0x6

    aput p2, p3, p1

    const/4 p1, 0x7

    aput v3, p3, p1

    const/16 p1, 0x8

    aput p8, p3, p1

    const/16 p1, 0x9

    aput p9, p3, p1

    return-object p3
.end method

.method dockSide()F
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/veil/rear/RearFit;->max()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x3f666666    # 0.9f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method dockUp()F
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/veil/rear/RearFit;->max()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x3e800000    # 0.25f

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method dpi()I
    .locals 2

    .line 35
    const/high16 v0, 0x3f800000    # 1.0f

    iget v1, p0, Lcom/veil/rear/RearFit;->factor:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x43e10000    # 450.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method icon()F
    .locals 1

    .line 32
    invoke-virtual {p0}, Lcom/veil/rear/RearFit;->max()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x3f5c28f6    # 0.86f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    return v0
.end method

.method max()Z
    .locals 2

    .line 27
    iget v0, p0, Lcom/veil/rear/RearFit;->width:I

    const/16 v1, 0x3c0

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/veil/rear/RearFit;->height:I

    const/16 v1, 0x24e

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method rem()F
    .locals 2

    .line 25
    const/high16 v0, 0x3f800000    # 1.0f

    iget v1, p0, Lcom/veil/rear/RearFit;->factor:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x41e10000    # 28.125f

    mul-float/2addr v0, v1

    return v0
.end method
