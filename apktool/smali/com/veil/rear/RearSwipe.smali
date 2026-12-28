.class final Lcom/veil/rear/RearSwipe;
.super Ljava/lang/Object;
.source "RearSwipe.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/RearSwipe$Card;
    }
.end annotation


# static fields
.field private static final ABS:I = 0x3

.field static final BACK:I = 0x1e

.field static final DISTANCE:I = 0x104

.field private static final DROPPED:I = 0x3

.field static final FAST:F = 0.9f

.field static final FLICK:I = 0x6e

.field static final HOLD_MS:J = 0x1f4L

.field private static final ID:I = 0x39

.field static final LAST_MS:J = 0x3cL

.field private static final OFF:I = 0x0

.field private static final OUT:I = 0x3

.field static final QUIET_MS:J = 0xfa0L

.field private static final SIDEWAYS:I = 0x2

.field static final SLOP:I = 0x18

.field private static final SLOT:I = 0x2f

.field private static final SYN:I = 0x0

.field private static final WAITING:I = 0x1

.field private static final X:I = 0x35

.field private static final Y:I = 0x36


# instance fields
.field private alone:Z

.field private final card:Lcom/veil/rear/RearSwipe$Card;

.field private down:I

.field private farthest:F

.field private fresh:Z

.field private markAt:J

.field private markX:F

.field private mine:I

.field private final perX:F

.field private final perY:F

.field private quietUntil:J

.field private since:J

.field private slot:I

.field private speed:F

.field private startX:F

.field private startY:F

.field private state:I

.field private why:Ljava/lang/String;

.field private final width:I

.field private final xs:[F

.field private final ys:[F


# direct methods
.method constructor <init>(IIIILcom/veil/rear/RearSwipe$Card;)V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    const/16 v0, 0x20

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/veil/rear/RearSwipe;->xs:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/veil/rear/RearSwipe;->ys:[F

    .line 42
    int-to-float v0, p3

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr p1, v1

    div-float/2addr v0, p1

    iput v0, p0, Lcom/veil/rear/RearSwipe;->perX:F

    .line 43
    int-to-float p1, p4

    int-to-float p2, p2

    add-float/2addr p2, v1

    div-float/2addr p1, p2

    iput p1, p0, Lcom/veil/rear/RearSwipe;->perY:F

    .line 44
    iput p3, p0, Lcom/veil/rear/RearSwipe;->width:I

    .line 45
    iput-object p5, p0, Lcom/veil/rear/RearSwipe;->card:Lcom/veil/rear/RearSwipe$Card;

    .line 46
    return-void
.end method

.method private stop(Z)V
    .locals 4

    .line 103
    iget v0, p0, Lcom/veil/rear/RearSwipe;->state:I

    .line 104
    const/4 v1, 0x0

    iput v1, p0, Lcom/veil/rear/RearSwipe;->state:I

    .line 105
    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    if-eqz p1, :cond_0

    goto :goto_0

    .line 106
    :cond_0
    if-eqz v0, :cond_3

    iget-object p1, p0, Lcom/veil/rear/RearSwipe;->card:Lcom/veil/rear/RearSwipe$Card;

    invoke-interface {p1, v1}, Lcom/veil/rear/RearSwipe$Card;->near(Z)V

    goto :goto_1

    .line 105
    :cond_1
    :goto_0
    iget-object v3, p0, Lcom/veil/rear/RearSwipe;->card:Lcom/veil/rear/RearSwipe$Card;

    if-ne v0, v2, :cond_2

    const/4 v1, 0x1

    :cond_2
    invoke-interface {v3, p1, v1}, Lcom/veil/rear/RearSwipe$Card;->end(ZZ)V

    .line 107
    :cond_3
    :goto_1
    return-void
.end method

.method private up(J)V
    .locals 8

    .line 109
    iget v0, p0, Lcom/veil/rear/RearSwipe;->startX:F

    iget-object v1, p0, Lcom/veil/rear/RearSwipe;->xs:[F

    iget v2, p0, Lcom/veil/rear/RearSwipe;->mine:I

    aget v1, v1, v2

    sub-float/2addr v0, v1

    .line 110
    iget-boolean v1, p0, Lcom/veil/rear/RearSwipe;->alone:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-wide v4, p0, Lcom/veil/rear/RearSwipe;->since:J

    sub-long v4, p1, v4

    const-wide/16 v6, 0x1f4

    cmp-long v1, v4, v6

    if-lez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v4, 0x41c00000    # 24.0f

    cmpg-float v1, v1, v4

    if-gez v1, :cond_0

    iget v1, p0, Lcom/veil/rear/RearSwipe;->startY:F

    iget-object v5, p0, Lcom/veil/rear/RearSwipe;->ys:[F

    iget v6, p0, Lcom/veil/rear/RearSwipe;->mine:I

    aget v5, v5, v6

    sub-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v4

    if-gez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    .line 111
    :goto_0
    if-eqz v1, :cond_1

    const-wide/16 v4, 0xfa0

    add-long/2addr v4, p1

    iput-wide v4, p0, Lcom/veil/rear/RearSwipe;->quietUntil:J

    .line 113
    :cond_1
    iget-wide v4, p0, Lcom/veil/rear/RearSwipe;->markAt:J

    sub-long v4, p1, v4

    const-wide/16 v6, 0xf

    cmp-long v1, v4, v6

    if-ltz v1, :cond_2

    iget v1, p0, Lcom/veil/rear/RearSwipe;->markX:F

    iget-object v4, p0, Lcom/veil/rear/RearSwipe;->xs:[F

    iget v5, p0, Lcom/veil/rear/RearSwipe;->mine:I

    aget v4, v4, v5

    sub-float/2addr v1, v4

    iget-wide v4, p0, Lcom/veil/rear/RearSwipe;->markAt:J

    sub-long v4, p1, v4

    long-to-float v4, v4

    div-float/2addr v1, v4

    iput v1, p0, Lcom/veil/rear/RearSwipe;->speed:F

    .line 115
    :cond_2
    const/high16 v1, 0x43820000    # 260.0f

    cmpl-float v1, v0, v1

    const/high16 v4, 0x42dc0000    # 110.0f

    if-gez v1, :cond_3

    cmpl-float v1, v0, v4

    if-ltz v1, :cond_4

    iget v1, p0, Lcom/veil/rear/RearSwipe;->speed:F

    const v5, 0x3f666666    # 0.9f

    cmpl-float v1, v1, v5

    if-ltz v1, :cond_4

    :cond_3
    iget-object v1, p0, Lcom/veil/rear/RearSwipe;->xs:[F

    iget v5, p0, Lcom/veil/rear/RearSwipe;->mine:I

    aget v1, v1, v5

    iget v5, p0, Lcom/veil/rear/RearSwipe;->farthest:F

    sub-float/2addr v1, v5

    const/high16 v5, 0x41f00000    # 30.0f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_4

    goto :goto_1

    :cond_4
    move v2, v3

    .line 116
    :goto_1
    iget v1, p0, Lcom/veil/rear/RearSwipe;->state:I

    if-nez v1, :cond_5

    cmpl-float v0, v0, v4

    if-ltz v0, :cond_7

    iget-object v0, p0, Lcom/veil/rear/RearSwipe;->why:Ljava/lang/String;

    if-eqz v0, :cond_7

    goto :goto_2

    :cond_5
    iget v0, p0, Lcom/veil/rear/RearSwipe;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_7

    if-nez v2, :cond_7

    .line 117
    :goto_2
    iget-object v0, p0, Lcom/veil/rear/RearSwipe;->card:Lcom/veil/rear/RearSwipe$Card;

    iget-object v1, p0, Lcom/veil/rear/RearSwipe;->why:Ljava/lang/String;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/veil/rear/RearSwipe;->why:Ljava/lang/String;

    goto :goto_3

    :cond_6
    const-string v1, "too short"

    :goto_3
    iget v3, p0, Lcom/veil/rear/RearSwipe;->startX:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget-object v4, p0, Lcom/veil/rear/RearSwipe;->xs:[F

    iget v5, p0, Lcom/veil/rear/RearSwipe;->mine:I

    aget v4, v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget-wide v5, p0, Lcom/veil/rear/RearSwipe;->since:J

    sub-long/2addr p1, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ", "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " to "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " in "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " ms"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/veil/rear/RearSwipe$Card;->not(Ljava/lang/String;)V

    .line 118
    :cond_7
    invoke-direct {p0, v2}, Lcom/veil/rear/RearSwipe;->stop(Z)V

    .line 119
    return-void
.end method


# virtual methods
.method event(IIIJ)V
    .locals 9

    .line 49
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-ne p1, v2, :cond_9

    .line 50
    const/16 p1, 0x2f

    if-ne p2, p1, :cond_0

    and-int/lit8 p1, p3, 0x1f

    iput p1, p0, Lcom/veil/rear/RearSwipe;->slot:I

    goto/16 :goto_2

    .line 51
    :cond_0
    const/16 p1, 0x39

    if-ne p2, p1, :cond_3

    if-gez p3, :cond_3

    .line 52
    iget p1, p0, Lcom/veil/rear/RearSwipe;->down:I

    iget p2, p0, Lcom/veil/rear/RearSwipe;->slot:I

    shl-int p2, v0, p2

    and-int/2addr p1, p2

    if-eqz p1, :cond_1

    move v1, v0

    .line 53
    :cond_1
    iget p1, p0, Lcom/veil/rear/RearSwipe;->down:I

    iget p2, p0, Lcom/veil/rear/RearSwipe;->slot:I

    shl-int p2, v0, p2

    not-int p2, p2

    and-int/2addr p1, p2

    iput p1, p0, Lcom/veil/rear/RearSwipe;->down:I

    .line 54
    if-eqz v1, :cond_2

    iget p1, p0, Lcom/veil/rear/RearSwipe;->down:I

    if-nez p1, :cond_2

    invoke-direct {p0, p4, p5}, Lcom/veil/rear/RearSwipe;->up(J)V

    .line 55
    :cond_2
    goto :goto_2

    :cond_3
    if-ne p2, p1, :cond_6

    .line 56
    iget p1, p0, Lcom/veil/rear/RearSwipe;->down:I

    iget p2, p0, Lcom/veil/rear/RearSwipe;->slot:I

    shl-int p2, v0, p2

    not-int p2, p2

    and-int/2addr p1, p2

    if-nez p1, :cond_4

    move p1, v0

    goto :goto_0

    :cond_4
    move p1, v1

    .line 57
    :goto_0
    iget p2, p0, Lcom/veil/rear/RearSwipe;->down:I

    iget p3, p0, Lcom/veil/rear/RearSwipe;->slot:I

    shl-int p3, v0, p3

    or-int/2addr p2, p3

    iput p2, p0, Lcom/veil/rear/RearSwipe;->down:I

    .line 58
    if-eqz p1, :cond_5

    iput-boolean v0, p0, Lcom/veil/rear/RearSwipe;->alone:Z

    iput-boolean v0, p0, Lcom/veil/rear/RearSwipe;->fresh:Z

    iget p1, p0, Lcom/veil/rear/RearSwipe;->slot:I

    iput p1, p0, Lcom/veil/rear/RearSwipe;->mine:I

    iput-wide p4, p0, Lcom/veil/rear/RearSwipe;->since:J

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/veil/rear/RearSwipe;->why:Ljava/lang/String;

    goto :goto_1

    .line 59
    :cond_5
    iput-boolean v1, p0, Lcom/veil/rear/RearSwipe;->alone:Z

    invoke-direct {p0, v1}, Lcom/veil/rear/RearSwipe;->stop(Z)V

    const-string p1, "two fingers"

    iput-object p1, p0, Lcom/veil/rear/RearSwipe;->why:Ljava/lang/String;

    .line 60
    :goto_1
    goto :goto_2

    .line 61
    :cond_6
    const/16 p1, 0x35

    if-ne p2, p1, :cond_7

    iget-object p1, p0, Lcom/veil/rear/RearSwipe;->xs:[F

    iget p2, p0, Lcom/veil/rear/RearSwipe;->slot:I

    int-to-float p3, p3

    iget p4, p0, Lcom/veil/rear/RearSwipe;->perX:F

    mul-float/2addr p3, p4

    aput p3, p1, p2

    goto :goto_2

    .line 62
    :cond_7
    const/16 p1, 0x36

    if-ne p2, p1, :cond_8

    iget-object p1, p0, Lcom/veil/rear/RearSwipe;->ys:[F

    iget p2, p0, Lcom/veil/rear/RearSwipe;->slot:I

    int-to-float p3, p3

    iget p4, p0, Lcom/veil/rear/RearSwipe;->perY:F

    mul-float/2addr p3, p4

    aput p3, p1, p2

    .line 63
    :cond_8
    :goto_2
    return-void

    .line 66
    :cond_9
    if-nez p1, :cond_a

    if-ne p2, v2, :cond_a

    iput v1, p0, Lcom/veil/rear/RearSwipe;->down:I

    invoke-direct {p0, v1}, Lcom/veil/rear/RearSwipe;->stop(Z)V

    return-void

    .line 67
    :cond_a
    if-nez p1, :cond_1c

    if-nez p2, :cond_1c

    iget p1, p0, Lcom/veil/rear/RearSwipe;->down:I

    if-nez p1, :cond_b

    goto/16 :goto_6

    .line 68
    :cond_b
    iget-object p1, p0, Lcom/veil/rear/RearSwipe;->xs:[F

    iget p2, p0, Lcom/veil/rear/RearSwipe;->mine:I

    aget p1, p1, p2

    iget-object p2, p0, Lcom/veil/rear/RearSwipe;->ys:[F

    iget p3, p0, Lcom/veil/rear/RearSwipe;->mine:I

    aget p2, p2, p3

    .line 69
    iget-boolean p3, p0, Lcom/veil/rear/RearSwipe;->fresh:Z

    const/4 v3, 0x0

    if-eqz p3, :cond_f

    .line 70
    iput-boolean v1, p0, Lcom/veil/rear/RearSwipe;->fresh:Z

    .line 71
    iput p1, p0, Lcom/veil/rear/RearSwipe;->markX:F

    iput p1, p0, Lcom/veil/rear/RearSwipe;->farthest:F

    iput p1, p0, Lcom/veil/rear/RearSwipe;->startX:F

    .line 72
    iput p2, p0, Lcom/veil/rear/RearSwipe;->startY:F

    .line 73
    iput-wide p4, p0, Lcom/veil/rear/RearSwipe;->markAt:J

    .line 74
    iput v3, p0, Lcom/veil/rear/RearSwipe;->speed:F

    .line 75
    iget p1, p0, Lcom/veil/rear/RearSwipe;->startX:F

    iget p2, p0, Lcom/veil/rear/RearSwipe;->width:I

    int-to-float p2, p2

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p2, p3

    cmpg-float p1, p1, p2

    if-gez p1, :cond_c

    const-string p1, "from the left half"

    iput-object p1, p0, Lcom/veil/rear/RearSwipe;->why:Ljava/lang/String;

    goto :goto_3

    .line 76
    :cond_c
    iget-wide p1, p0, Lcom/veil/rear/RearSwipe;->quietUntil:J

    cmp-long p1, p4, p1

    if-gez p1, :cond_d

    const-string p1, "after a long press"

    iput-object p1, p0, Lcom/veil/rear/RearSwipe;->why:Ljava/lang/String;

    .line 77
    :cond_d
    :goto_3
    iget-object p1, p0, Lcom/veil/rear/RearSwipe;->why:Ljava/lang/String;

    if-eqz p1, :cond_e

    return-void

    .line 78
    :cond_e
    iput v0, p0, Lcom/veil/rear/RearSwipe;->state:I

    .line 79
    iget-object p1, p0, Lcom/veil/rear/RearSwipe;->card:Lcom/veil/rear/RearSwipe$Card;

    invoke-interface {p1, v0}, Lcom/veil/rear/RearSwipe$Card;->near(Z)V

    .line 80
    return-void

    .line 82
    :cond_f
    iget-wide v4, p0, Lcom/veil/rear/RearSwipe;->markAt:J

    sub-long v4, p4, v4

    const-wide/16 v6, 0x3c

    cmp-long p3, v4, v6

    if-ltz p3, :cond_10

    iget p3, p0, Lcom/veil/rear/RearSwipe;->markX:F

    sub-float/2addr p3, p1

    iget-wide v4, p0, Lcom/veil/rear/RearSwipe;->markAt:J

    sub-long v4, p4, v4

    long-to-float v4, v4

    div-float/2addr p3, v4

    iput p3, p0, Lcom/veil/rear/RearSwipe;->speed:F

    iput p1, p0, Lcom/veil/rear/RearSwipe;->markX:F

    iput-wide p4, p0, Lcom/veil/rear/RearSwipe;->markAt:J

    .line 83
    :cond_10
    iget p3, p0, Lcom/veil/rear/RearSwipe;->state:I

    if-nez p3, :cond_11

    return-void

    .line 84
    :cond_11
    iget p3, p0, Lcom/veil/rear/RearSwipe;->startX:F

    sub-float/2addr p3, p1

    iget v4, p0, Lcom/veil/rear/RearSwipe;->startY:F

    sub-float/2addr p2, v4

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    .line 85
    iget v4, p0, Lcom/veil/rear/RearSwipe;->state:I

    const/4 v5, 0x2

    const/high16 v6, 0x41c00000    # 24.0f

    if-ne v4, v0, :cond_18

    .line 86
    iget-wide v7, p0, Lcom/veil/rear/RearSwipe;->since:J

    sub-long/2addr p4, v7

    const-wide/16 v7, 0x1f4

    cmp-long p4, p4, v7

    if-lez p4, :cond_12

    invoke-direct {p0, v1}, Lcom/veil/rear/RearSwipe;->stop(Z)V

    const-string p1, "rested first"

    iput-object p1, p0, Lcom/veil/rear/RearSwipe;->why:Ljava/lang/String;

    return-void

    .line 87
    :cond_12
    cmpl-float p4, p2, v6

    const/high16 p5, 0x3fc00000    # 1.5f

    if-lez p4, :cond_13

    mul-float p4, p3, p5

    cmpl-float p4, p2, p4

    if-gtz p4, :cond_14

    :cond_13
    const/high16 p4, -0x3e400000    # -24.0f

    cmpg-float p4, p3, p4

    if-gez p4, :cond_15

    :cond_14
    invoke-direct {p0, v1}, Lcom/veil/rear/RearSwipe;->stop(Z)V

    const-string p1, "not sideways"

    iput-object p1, p0, Lcom/veil/rear/RearSwipe;->why:Ljava/lang/String;

    return-void

    .line 88
    :cond_15
    cmpg-float p4, p3, v6

    if-ltz p4, :cond_17

    mul-float/2addr p5, p3

    cmpl-float p2, p2, p5

    if-lez p2, :cond_16

    goto :goto_4

    .line 89
    :cond_16
    iput v5, p0, Lcom/veil/rear/RearSwipe;->state:I

    goto :goto_5

    .line 88
    :cond_17
    :goto_4
    return-void

    .line 91
    :cond_18
    :goto_5
    iget p2, p0, Lcom/veil/rear/RearSwipe;->state:I

    if-ne p2, v5, :cond_1b

    .line 92
    iget-object p2, p0, Lcom/veil/rear/RearSwipe;->card:Lcom/veil/rear/RearSwipe$Card;

    invoke-interface {p2}, Lcom/veil/rear/RearSwipe$Card;->may()Ljava/lang/Boolean;

    move-result-object p2

    .line 93
    if-nez p2, :cond_19

    return-void

    .line 94
    :cond_19
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_1a

    invoke-direct {p0, v1}, Lcom/veil/rear/RearSwipe;->stop(Z)V

    const-string p1, "not on that page"

    iput-object p1, p0, Lcom/veil/rear/RearSwipe;->why:Ljava/lang/String;

    return-void

    .line 95
    :cond_1a
    iput v2, p0, Lcom/veil/rear/RearSwipe;->state:I

    .line 97
    :cond_1b
    iget p2, p0, Lcom/veil/rear/RearSwipe;->farthest:F

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/veil/rear/RearSwipe;->farthest:F

    .line 99
    iget-object p1, p0, Lcom/veil/rear/RearSwipe;->card:Lcom/veil/rear/RearSwipe$Card;

    sub-float/2addr p3, v6

    iget p2, p0, Lcom/veil/rear/RearSwipe;->startX:F

    sub-float/2addr p2, v6

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p4, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    div-float/2addr p3, p2

    invoke-static {p4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-interface {p1, p2}, Lcom/veil/rear/RearSwipe$Card;->out(F)V

    .line 100
    return-void

    .line 67
    :cond_1c
    :goto_6
    return-void
.end method
