.class final Lcom/veil/rear/PageRow;
.super Ljava/lang/Object;
.source "PageRow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/PageRow$Newer;
    }
.end annotation


# static fields
.field private static final BYD:Lcom/veil/rear/PageRow$Newer;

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
    .locals 7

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

    .line 45
    new-instance v0, Lcom/veil/rear/PageRow$Newer;

    const/4 v1, 0x3

    new-array v3, v1, [F

    fill-array-data v3, :array_0

    const-string v5, "\u667a\u6167\u5145\u7535|\u5145\u7535\u670d\u52a1|\u8f66\u8f86\u72b6\u6001|NFC\u94a5\u5319|\u4e00\u952e\u5907\u8f66|\u641c\u7d22\u5e76\u53d1\u9001\u76ee\u7684\u5730"

    const/4 v6, 0x0

    const/high16 v2, 0x43ee0000    # 476.0f

    const-string v4, "\u8f66\u95e8\u89e3\u9501|\u8f66\u95e8\u4e0a\u9501|\u4e00\u952e\u7184\u706b|\u4e00\u952e\u542f\u52a8|\u5f00\u540e\u5907\u7bb1|\u5173\u540e\u5907\u7bb1"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/veil/rear/PageRow$Newer;-><init>(F[FLjava/lang/String;Ljava/lang/String;Lcom/veil/rear/PageRow$Newer-IA;)V

    sput-object v0, Lcom/veil/rear/PageRow;->BYD:Lcom/veil/rear/PageRow$Newer;

    return-void

    nop

    :array_0
    .array-data 4
        0x3f0376b4
        -0x3e6c0000    # -18.5f
        -0x3d760000    # -69.0f
    .end array-data
.end method

.method private constructor <init>(Ljava/lang/String;FFZ)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/PageRow;->id:Ljava/lang/String;

    iput p2, p0, Lcom/veil/rear/PageRow;->top:F

    iput p3, p0, Lcom/veil/rear/PageRow;->from:F

    iput-boolean p4, p0, Lcom/veil/rear/PageRow;->whole:Z

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;FFZLcom/veil/rear/PageRow-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/veil/rear/PageRow;-><init>(Ljava/lang/String;FFZ)V

    return-void
.end method

.method private constructor <init>([Ljava/lang/Object;)V
    .locals 4

    .line 21
    const/4 v0, 0x1

    aget-object v0, p1, v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x2

    aget-object v1, p1, v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/4 v2, 0x3

    aget-object v2, p1, v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/4 v3, 0x4

    aget-object p1, p1, v3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/veil/rear/PageRow;-><init>(Ljava/lang/String;FFZ)V

    return-void
.end method

.method static newer(Ljava/lang/String;II)Lcom/veil/rear/PageRow$Newer;
    .locals 1

    .line 48
    const/16 v0, 0x260

    if-ne p1, v0, :cond_0

    const/16 p1, 0x52c

    if-ne p2, p1, :cond_0

    const-string p1, "com.byd.aeri.caranywhere"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/veil/rear/PageRow;->BYD:Lcom/veil/rear/PageRow$Newer;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method static of(Ljava/lang/String;II)Lcom/veil/rear/PageRow;
    .locals 5

    .line 52
    const/16 v0, 0x260

    const/4 v1, 0x0

    if-ne p1, v0, :cond_3

    const/16 p1, 0x52c

    if-eq p2, p1, :cond_0

    goto :goto_1

    .line 53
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

    .line 54
    :cond_2
    return-object v1

    .line 52
    :cond_3
    :goto_1
    return-object v1
.end method

.method static view(FFFFFFFF)[F
    .locals 0

    .line 64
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

    .line 66
    mul-float/2addr p5, p0

    add-float/2addr p1, p5

    cmpl-float p1, p1, p3

    if-ltz p1, :cond_0

    mul-float/2addr p5, p4

    sub-float/2addr p3, p5

    invoke-static {p6, p3}, Ljava/lang/Math;->max(FF)F

    move-result p6

    .line 67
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

    .line 58
    iget v0, p0, Lcom/veil/rear/PageRow;->top:F

    sub-float v0, p1, v0

    .line 59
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

    .line 60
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

    .line 59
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
