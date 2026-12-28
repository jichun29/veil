.class final Lcom/veil/rear/EdgeBack;
.super Ljava/lang/Object;
.source "EdgeBack.java"


# static fields
.field static final BACK:I = 0x3

.field static final CANCEL:I = 0x2

.field static final NOTHING:I = 0x1

.field static final PASS:I


# instance fields
.field private downX:F

.field private downY:F

.field private final edge:F

.field private final far:F

.field private final slop:F

.field private state:I


# direct methods
.method constructor <init>(F)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/high16 v0, 0x41b00000    # 22.0f

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/veil/rear/EdgeBack;->edge:F

    .line 18
    const/high16 v0, 0x41000000    # 8.0f

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/veil/rear/EdgeBack;->slop:F

    .line 19
    const/high16 v0, 0x41c00000    # 24.0f

    mul-float/2addr p1, v0

    iput p1, p0, Lcom/veil/rear/EdgeBack;->far:F

    .line 20
    return-void
.end method


# virtual methods
.method cancel()I
    .locals 3

    .line 43
    iget v0, p0, Lcom/veil/rear/EdgeBack;->state:I

    .line 44
    const/4 v1, 0x0

    iput v1, p0, Lcom/veil/rear/EdgeBack;->state:I

    .line 45
    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method down(FFF)I
    .locals 0

    .line 23
    iput p1, p0, Lcom/veil/rear/EdgeBack;->downX:F

    .line 24
    iput p2, p0, Lcom/veil/rear/EdgeBack;->downY:F

    .line 25
    iget p2, p0, Lcom/veil/rear/EdgeBack;->edge:F

    sub-float/2addr p3, p2

    cmpl-float p1, p1, p3

    const/4 p2, 0x0

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, p2

    :goto_0
    iput p1, p0, Lcom/veil/rear/EdgeBack;->state:I

    .line 26
    return p2
.end method

.method move(FF)I
    .locals 5

    .line 29
    iget v0, p0, Lcom/veil/rear/EdgeBack;->state:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 30
    :cond_0
    iget v0, p0, Lcom/veil/rear/EdgeBack;->state:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    return v2

    .line 31
    :cond_1
    iget v0, p0, Lcom/veil/rear/EdgeBack;->downX:F

    sub-float/2addr v0, p1

    iget p1, p0, Lcom/veil/rear/EdgeBack;->downY:F

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 32
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iget v4, p0, Lcom/veil/rear/EdgeBack;->slop:F

    cmpg-float p2, p2, v4

    if-gez p2, :cond_2

    return v2

    .line 33
    :cond_2
    cmpl-float p1, v0, p1

    if-lez p1, :cond_3

    move p1, v3

    goto :goto_0

    :cond_3
    move p1, v1

    :goto_0
    iput p1, p0, Lcom/veil/rear/EdgeBack;->state:I

    .line 34
    iget p1, p0, Lcom/veil/rear/EdgeBack;->state:I

    if-ne p1, v3, :cond_4

    move v1, v3

    :cond_4
    return v1
.end method

.method up(F)I
    .locals 3

    .line 38
    iget v0, p0, Lcom/veil/rear/EdgeBack;->state:I

    .line 39
    const/4 v1, 0x0

    iput v1, p0, Lcom/veil/rear/EdgeBack;->state:I

    .line 40
    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/veil/rear/EdgeBack;->downX:F

    sub-float/2addr v0, p1

    iget p1, p0, Lcom/veil/rear/EdgeBack;->far:F

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_1

    const/4 v1, 0x3

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :goto_0
    return v1
.end method
