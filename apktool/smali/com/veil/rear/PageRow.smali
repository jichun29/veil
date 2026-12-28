.class final Lcom/veil/rear/PageRow;
.super Ljava/lang/Object;
.source "PageRow.java"


# static fields
.field private static final LEAST:F = 8.0f

.field private static final MOST:F = 260.0f

.field private static final ROWS:[[Ljava/lang/Object;


# instance fields
.field final from:F

.field final id:Ljava/lang/String;

.field final top:F

.field private final whole:Z


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 11
    nop

    .line 12
    const v0, 0x44188000    # 610.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const v1, 0x441d8000    # 630.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "com.byd.aeri.caranywhere"

    const-string v4, "img_control_bg"

    filled-new-array {v3, v4, v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    .line 13
    const/high16 v1, 0x443a0000    # 744.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/high16 v2, 0x44380000    # 736.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "cn.com.weilaihui3"

    const-string v5, "cmd_btn"

    filled-new-array {v4, v5, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    filled-new-array {v0, v1}, [[Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/PageRow;->ROWS:[[Ljava/lang/Object;

    .line 11
    return-void
.end method

.method private constructor <init>([Ljava/lang/Object;)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    aget-object v0, p1, v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/veil/rear/PageRow;->id:Ljava/lang/String;

    const/4 v0, 0x2

    aget-object v0, p1, v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lcom/veil/rear/PageRow;->top:F

    const/4 v0, 0x3

    aget-object v0, p1, v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lcom/veil/rear/PageRow;->from:F

    const/4 v0, 0x4

    aget-object p1, p1, v0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/veil/rear/PageRow;->whole:Z

    return-void
.end method

.method static of(Ljava/lang/String;II)Lcom/veil/rear/PageRow;
    .locals 5

    .line 24
    const/16 v0, 0x260

    const/4 v1, 0x0

    if-ne p1, v0, :cond_3

    const/16 p1, 0x52c

    if-eq p2, p1, :cond_0

    goto :goto_1

    .line 25
    :cond_0
    sget-object p1, Lcom/veil/rear/PageRow;->ROWS:[[Ljava/lang/Object;

    array-length p2, p1

    const/4 v0, 0x0

    move v2, v0

    :goto_0
    if-ge v2, p2, :cond_2

    aget-object v3, p1, v2

    aget-object v4, v3, v0

    invoke-virtual {v4, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance p0, Lcom/veil/rear/PageRow;

    invoke-direct {p0, v3}, Lcom/veil/rear/PageRow;-><init>([Ljava/lang/Object;)V

    return-object p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 26
    :cond_2
    return-object v1

    .line 24
    :cond_3
    :goto_1
    return-object v1
.end method

.method static view(FFFFFFFF)[F
    .locals 0

    .line 36
    mul-float/2addr p7, p5

    div-float/2addr p7, p6

    mul-float/2addr p7, p0

    add-float/2addr p7, p4

    div-float/2addr p4, p7

    const/high16 p6, 0x40000000    # 2.0f

    div-float p6, p3, p6

    sub-float p7, p6, p1

    mul-float/2addr p7, p4

    sub-float/2addr p6, p7

    .line 38
    mul-float/2addr p5, p0

    add-float/2addr p1, p5

    cmpl-float p1, p1, p3

    if-ltz p1, :cond_0

    mul-float/2addr p5, p4

    sub-float/2addr p3, p5

    invoke-static {p6, p3}, Ljava/lang/Math;->max(FF)F

    move-result p6

    .line 39
    :cond_0
    mul-float/2addr p0, p4

    mul-float/2addr p2, p4

    const/4 p1, 0x3

    new-array p1, p1, [F

    const/4 p3, 0x0

    aput p0, p1, p3

    const/4 p0, 0x1

    aput p6, p1, p0

    const/4 p0, 0x2

    aput p2, p1, p0

    return-object p1
.end method


# virtual methods
.method moved(FF)[F
    .locals 3

    .line 30
    iget v0, p0, Lcom/veil/rear/PageRow;->top:F

    sub-float v0, p1, v0

    .line 31
    const/4 v1, 0x0

    cmpg-float p1, p1, v1

    const/4 v2, 0x2

    if-lez p1, :cond_2

    const/high16 p1, 0x41000000    # 8.0f

    cmpg-float p1, v0, p1

    if-ltz p1, :cond_2

    const/high16 p1, 0x43820000    # 260.0f

    cmpl-float p1, v0, p1

    if-lez p1, :cond_0

    goto :goto_1

    .line 32
    :cond_0
    iget-boolean p1, p0, Lcom/veil/rear/PageRow;->whole:Z

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/veil/rear/PageRow;->from:F

    sub-float/2addr p2, p1

    const/high16 p1, 0x40800000    # 4.0f

    sub-float/2addr p2, p1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    :goto_0
    new-array p2, v2, [F

    const/4 v1, 0x0

    aput v0, p2, v1

    const/4 v0, 0x1

    aput p1, p2, v0

    return-object p2

    .line 31
    :cond_2
    :goto_1
    new-array p1, v2, [F

    fill-array-data p1, :array_0

    return-object p1

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method
