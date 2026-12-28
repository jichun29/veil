.class final Lcom/veil/rear/ShellMatte;
.super Ljava/lang/Object;
.source "ShellMatte.java"


# instance fields
.field final bottom:I

.field final frame:[I

.field final left:I

.field final right:I

.field final top:I


# direct methods
.method private constructor <init>([IIIII)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/veil/rear/ShellMatte;->frame:[I

    iput p2, p0, Lcom/veil/rear/ShellMatte;->left:I

    iput p3, p0, Lcom/veil/rear/ShellMatte;->top:I

    iput p4, p0, Lcom/veil/rear/ShellMatte;->right:I

    iput p5, p0, Lcom/veil/rear/ShellMatte;->bottom:I

    .line 14
    return-void
.end method

.method private static ends([II)[I
    .locals 4

    .line 51
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    .line 52
    :goto_0
    if-ge v2, v0, :cond_0

    aget v3, p0, v2

    if-gt v3, p1, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 53
    :cond_0
    :goto_1
    if-le v0, v2, :cond_1

    add-int/lit8 v3, v0, -0x1

    aget v3, p0, v3

    if-gt v3, p1, :cond_1

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 54
    :cond_1
    if-ne v2, v0, :cond_2

    const/4 p0, 0x0

    goto :goto_2

    :cond_2
    const/4 p0, 0x2

    new-array p0, p0, [I

    aput v2, p0, v1

    const/4 p1, 0x1

    aput v0, p0, p1

    :goto_2
    return-object p0
.end method

.method static of([I[IIIII)Lcom/veil/rear/ShellMatte;
    .locals 16

    .line 18
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    array-length v6, v0

    mul-int v7, v2, v3

    if-ne v6, v7, :cond_f

    array-length v6, v1

    array-length v7, v0

    if-eq v6, v7, :cond_0

    const/4 v0, 0x0

    goto/16 :goto_6

    .line 19
    :cond_0
    new-array v6, v2, [I

    new-array v7, v3, [I

    array-length v9, v0

    new-array v9, v9, [I

    .line 20
    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    if-ge v11, v3, :cond_5

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v2, :cond_4

    .line 21
    aget v15, v0, v12

    aget v8, v1, v12

    .line 22
    shr-int/lit8 v10, v15, 0x10

    const/16 v13, 0xff

    and-int/2addr v10, v13

    shr-int/lit8 v0, v8, 0x10

    and-int/2addr v0, v13

    sub-int/2addr v10, v0

    shr-int/lit8 v1, v15, 0x8

    and-int/2addr v1, v13

    shr-int/lit8 v4, v8, 0x8

    and-int/2addr v4, v13

    sub-int/2addr v1, v4

    and-int/2addr v15, v13

    and-int/2addr v8, v13

    sub-int/2addr v15, v8

    invoke-static {v1, v15}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v10, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 24
    const/16 v10, 0x8

    if-ge v1, v10, :cond_1

    const/4 v13, 0x0

    goto :goto_2

    :cond_1
    const/16 v15, 0xf7

    if-le v1, v15, :cond_2

    goto :goto_2

    :cond_2
    move v13, v1

    .line 25
    :goto_2
    const/16 v1, 0x7f

    if-le v13, v1, :cond_3

    aget v1, v6, v14

    const/4 v15, 0x1

    add-int/2addr v1, v15

    aput v1, v6, v14

    aget v1, v7, v11

    add-int/2addr v1, v15

    aput v1, v7, v11

    .line 26
    :cond_3
    rsub-int v1, v13, 0xff

    .line 27
    shl-int/lit8 v13, v1, 0x18

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr v0, v13

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    shl-int/2addr v4, v10

    or-int/2addr v0, v4

    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v1

    or-int/2addr v0, v1

    aput v0, v9, v12

    .line 20
    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p4

    goto :goto_1

    :cond_4
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p4

    goto :goto_0

    .line 30
    :cond_5
    div-int/lit8 v0, v3, 0x28

    invoke-static {v6, v0}, Lcom/veil/rear/ShellMatte;->ends([II)[I

    move-result-object v0

    div-int/lit8 v1, v2, 0xa

    invoke-static {v7, v1}, Lcom/veil/rear/ShellMatte;->ends([II)[I

    move-result-object v1

    .line 31
    if-eqz v0, :cond_e

    if-nez v1, :cond_6

    const/4 v0, 0x0

    goto/16 :goto_5

    .line 32
    :cond_6
    const/4 v4, 0x1

    aget v6, v0, v4

    const/4 v8, 0x0

    aget v10, v0, v8

    sub-int/2addr v6, v10

    aget v10, v1, v4

    aget v4, v1, v8

    sub-int/2addr v10, v4

    .line 33
    add-int/lit8 v4, v2, -0x2

    if-ge v6, v4, :cond_d

    add-int/lit8 v4, v3, -0x2

    if-lt v10, v4, :cond_7

    goto/16 :goto_4

    .line 34
    :cond_7
    int-to-float v4, v6

    int-to-float v8, v10

    div-float/2addr v4, v8

    int-to-float v8, v5

    mul-float/2addr v4, v8

    move/from16 v8, p4

    int-to-float v11, v8

    div-float/2addr v4, v11

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v11, 0x3ca3d70a    # 0.02f

    cmpl-float v4, v4, v11

    if-lez v4, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 35
    :cond_8
    nop

    .line 36
    const/4 v4, 0x0

    aget v11, v1, v4

    const/4 v4, 0x0

    :goto_3
    const/4 v12, 0x1

    aget v13, v1, v12

    if-ge v11, v13, :cond_9

    aget v12, v7, v11

    add-int/2addr v4, v12

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 38
    :cond_9
    int-to-long v11, v4

    int-to-long v13, v6

    int-to-long v3, v10

    mul-long/2addr v13, v3

    const-wide/16 v3, 0x2

    div-long/2addr v13, v3

    cmp-long v3, v11, v13

    if-gez v3, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 40
    :cond_a
    sub-int/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v3

    mul-int/lit8 v3, v3, 0x64

    if-gt v3, v8, :cond_c

    sub-int/2addr v10, v5

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v3

    mul-int/lit8 v3, v3, 0x64

    if-gt v3, v5, :cond_c

    .line 41
    const/4 v3, 0x0

    aget v4, v0, v3

    const/4 v6, 0x1

    aget v7, v0, v6

    add-int/2addr v4, v7

    sub-int/2addr v4, v8

    shr-int/2addr v4, v6

    aput v4, v0, v3

    .line 42
    aget v4, v1, v3

    aget v7, v1, v6

    add-int/2addr v4, v7

    sub-int/2addr v4, v5

    shr-int/2addr v4, v6

    aput v4, v1, v3

    .line 43
    aget v4, v0, v3

    add-int/2addr v4, v8

    aput v4, v0, v6

    .line 44
    aget v4, v1, v3

    add-int/2addr v4, v5

    aput v4, v1, v6

    .line 45
    aget v4, v0, v3

    if-ltz v4, :cond_b

    aget v4, v1, v3

    if-ltz v4, :cond_b

    aget v3, v0, v6

    if-gt v3, v2, :cond_b

    aget v2, v1, v6

    move/from16 v3, p3

    if-le v2, v3, :cond_c

    :cond_b
    const/4 v0, 0x0

    return-object v0

    .line 47
    :cond_c
    new-instance v2, Lcom/veil/rear/ShellMatte;

    const/4 v3, 0x0

    aget v4, v0, v3

    aget v3, v1, v3

    const/4 v5, 0x1

    aget v0, v0, v5

    aget v1, v1, v5

    move-object/from16 p0, v2

    move-object/from16 p1, v9

    move/from16 p2, v4

    move/from16 p3, v3

    move/from16 p4, v0

    move/from16 p5, v1

    invoke-direct/range {p0 .. p5}, Lcom/veil/rear/ShellMatte;-><init>([IIIII)V

    return-object v2

    .line 33
    :cond_d
    :goto_4
    const/4 v0, 0x0

    return-object v0

    .line 31
    :cond_e
    const/4 v0, 0x0

    :goto_5
    return-object v0

    .line 18
    :cond_f
    const/4 v0, 0x0

    :goto_6
    return-object v0
.end method
