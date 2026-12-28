.class final Lcom/veil/rear/PageRow$Newer;
.super Ljava/lang/Object;
.source "PageRow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/PageRow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Newer"
.end annotation


# instance fields
.field final buttons:Ljava/lang/String;

.field final others:Ljava/lang/String;

.field final row:Lcom/veil/rear/PageRow;

.field final view:[F


# direct methods
.method private constructor <init>(F[FLjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v6, Lcom/veil/rear/PageRow;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, ""

    const/high16 v3, 0x44fa0000    # 2000.0f

    move-object v0, v6

    move v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/veil/rear/PageRow;-><init>(Ljava/lang/String;FFZLcom/veil/rear/PageRow-IA;)V

    iput-object v6, p0, Lcom/veil/rear/PageRow$Newer;->row:Lcom/veil/rear/PageRow;

    iput-object p2, p0, Lcom/veil/rear/PageRow$Newer;->view:[F

    iput-object p3, p0, Lcom/veil/rear/PageRow$Newer;->buttons:Ljava/lang/String;

    iput-object p4, p0, Lcom/veil/rear/PageRow$Newer;->others:Ljava/lang/String;

    .line 37
    return-void
.end method

.method synthetic constructor <init>(F[FLjava/lang/String;Ljava/lang/String;Lcom/veil/rear/PageRow$Newer-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/veil/rear/PageRow$Newer;-><init>(F[FLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static up([FFFF)[F
    .locals 6

    .line 41
    const/4 v0, 0x0

    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    mul-float/2addr p3, p1

    div-float/2addr p3, p2

    aget p0, p0, v0

    mul-float/2addr p3, p0

    sub-float/2addr v5, p3

    const/4 p0, 0x3

    new-array p0, p0, [F

    aput v1, p0, v0

    aput v3, p0, v2

    aput v5, p0, v4

    return-object p0
.end method


# virtual methods
.method words()Ljava/lang/String;
    .locals 3

    .line 38
    iget-object v0, p0, Lcom/veil/rear/PageRow$Newer;->buttons:Ljava/lang/String;

    iget-object v1, p0, Lcom/veil/rear/PageRow$Newer;->others:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
