.class final Lcom/veil/rear/PageCover;
.super Ljava/lang/Object;
.source "PageCover.java"


# static fields
.field private static final ROWS:[[Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 11
    nop

    .line 12
    const/high16 v0, 0x43440000    # 196.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const v0, 0x442e8000    # 698.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/high16 v0, 0x43ce0000    # 412.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const v0, 0x44384000    # 737.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    const/high16 v0, 0x41d00000    # 26.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    const/high16 v0, 0x430b0000    # 139.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const-string v1, "com.byd.aeri.caranywhere"

    const-string v2, "sentinel_tips_tv"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v0}, [[Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PageCover;->ROWS:[[Ljava/lang/Object;

    .line 11
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static id(Ljava/lang/String;II)Ljava/lang/String;
    .locals 0

    .line 18
    invoke-static {p0, p1, p2}, Lcom/veil/rear/PageCover;->row(Ljava/lang/String;II)[Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    aget-object p0, p0, p1

    check-cast p0, Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method static parts([FII)[F
    .locals 12

    .line 34
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 35
    :cond_0
    const/4 v0, 0x0

    aget v1, p0, v0

    int-to-float p1, p1

    div-float/2addr v1, p1

    const/4 v2, 0x1

    aget v3, p0, v2

    int-to-float p2, p2

    div-float/2addr v3, p2

    const/4 v4, 0x2

    aget v5, p0, v4

    div-float/2addr v5, p1

    const/4 v6, 0x3

    aget v7, p0, v6

    div-float/2addr v7, p2

    const/4 v8, 0x4

    aget v9, p0, v8

    div-float/2addr v9, p1

    const/4 v10, 0x5

    aget p0, p0, v10

    div-float/2addr p0, p1

    const/high16 v11, 0x3f800000    # 1.0f

    div-float p1, v11, p1

    div-float/2addr v11, p2

    const/16 p2, 0x8

    new-array p2, p2, [F

    aput v1, p2, v0

    aput v3, p2, v2

    aput v5, p2, v4

    aput v7, p2, v6

    aput v9, p2, v8

    aput p0, p2, v10

    const/4 p0, 0x6

    aput p1, p2, p0

    const/4 p0, 0x7

    aput v11, p2, p0

    return-object p2
.end method

.method static read([FII)[F
    .locals 5

    .line 28
    array-length v0, p0

    const/4 v1, 0x6

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    aget v0, p0, v2

    const/high16 v1, 0x41400000    # 12.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x2

    aget v1, p0, v0

    add-int/lit8 v3, p1, -0xc

    int-to-float v3, v3

    cmpg-float v1, v1, v3

    if-gez v1, :cond_0

    aget v0, p0, v0

    aget v1, p0, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x42200000    # 40.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    aget v1, p0, v0

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_0

    const/4 v1, 0x3

    aget v4, p0, v1

    int-to-float p2, p2

    cmpg-float p2, v4, p2

    if-gez p2, :cond_0

    aget p2, p0, v1

    aget v4, p0, v0

    sub-float/2addr p2, v4

    const/high16 v4, 0x41800000    # 16.0f

    cmpl-float p2, p2, v4

    if-ltz p2, :cond_0

    aget p2, p0, v1

    aget v1, p0, v0

    sub-float/2addr p2, v1

    const/high16 v1, 0x42b40000    # 90.0f

    cmpg-float p2, p2, v1

    if-gez p2, :cond_0

    const/4 p2, 0x4

    aget p2, p0, p2

    cmpl-float p2, p2, v3

    if-ltz p2, :cond_0

    const/4 p2, 0x5

    aget v1, p0, p2

    const/high16 v3, 0x42700000    # 60.0f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_0

    aget p2, p0, p2

    int-to-float p1, p1

    cmpg-float p1, p2, p1

    if-gez p1, :cond_0

    move v2, v0

    .line 30
    :cond_0
    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static row(Ljava/lang/String;II)[Ljava/lang/Object;
    .locals 4

    .line 15
    const/16 v0, 0x260

    if-ne p1, v0, :cond_1

    const/16 p1, 0x52c

    if-ne p2, p1, :cond_1

    sget-object p1, Lcom/veil/rear/PageCover;->ROWS:[[Ljava/lang/Object;

    array-length p2, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_1

    aget-object v2, p1, v1

    aget-object v3, v2, v0

    invoke-virtual {v3, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 16
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static usual(Ljava/lang/String;II)[F
    .locals 2

    .line 20
    invoke-static {p0, p1, p2}, Lcom/veil/rear/PageCover;->row(Ljava/lang/String;II)[Ljava/lang/Object;

    move-result-object p0

    .line 21
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 22
    :cond_0
    const/4 p1, 0x6

    new-array p2, p1, [F

    .line 23
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    add-int/lit8 v1, v0, 0x2

    aget-object v1, p0, v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    aput v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 24
    :cond_1
    return-object p2
.end method
