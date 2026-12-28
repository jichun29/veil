.class public Lcom/veil/rear/HomeTabs$IconView;
.super Landroid/view/View;
.source "HomeTabs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/HomeTabs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IconView"
.end annotation


# instance fields
.field private kind:I

.field private on:Z

.field private final path:Landroid/graphics/Path;

.field private final pt:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4

    .line 652
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 647
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/veil/rear/HomeTabs$IconView;->on:Z

    .line 648
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    .line 649
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    .line 653
    iput p2, p0, Lcom/veil/rear/HomeTabs$IconView;->kind:I

    .line 654
    iget-object p1, p0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 655
    iget-object p1, p0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 656
    iget-object p1, p0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 657
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 19

    .line 665
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 666
    invoke-virtual {v0}, Lcom/veil/rear/HomeTabs$IconView;->getWidth()I

    move-result v2

    int-to-float v7, v2

    invoke-virtual {v0}, Lcom/veil/rear/HomeTabs$IconView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 667
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    const v4, 0x3dae147b    # 0.085f

    mul-float v8, v7, v4

    const v4, 0x3ff33333    # 1.9f

    invoke-static {v4, v8}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 668
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    iget-boolean v4, v0, Lcom/veil/rear/HomeTabs$IconView;->on:Z

    if-eqz v4, :cond_2a

    const/4 v4, -0x1

    goto :goto_2d

    :cond_2a
    const v4, -0x59000001

    :goto_2d
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 669
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 670
    const v3, 0x3e0f5c29    # 0.14f

    move v4, v2

    mul-float v2, v7, v3

    const v5, 0x3f5c28f6    # 0.86f

    move v6, v4

    mul-float v4, v7, v5

    mul-float v9, v6, v3

    mul-float v10, v6, v5

    .line 671
    iget v3, v0, Lcom/veil/rear/HomeTabs$IconView;->kind:I

    const v5, 0x3f0a3d71    # 0.54f

    const v11, 0x3e3851ec    # 0.18f

    const/high16 v12, 0x3f000000    # 0.5f

    if-nez v3, :cond_bd

    .line 673
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    const v8, 0x3f333333    # 0.7f

    mul-float/2addr v8, v6

    invoke-virtual {v3, v2, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 674
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    const v10, 0x3f051eb8    # 0.52f

    mul-float/2addr v10, v6

    invoke-virtual {v3, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 675
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    add-float v10, v2, v2

    mul-float/2addr v12, v6

    invoke-virtual {v3, v10, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 676
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    const v10, 0x3e8f5c29    # 0.28f

    mul-float/2addr v10, v7

    add-float/2addr v10, v2

    const v13, 0x3dcccccd    # 0.1f

    mul-float/2addr v13, v6

    add-float/2addr v9, v13

    invoke-virtual {v3, v10, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 677
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    mul-float/2addr v11, v7

    sub-float v10, v4, v11

    invoke-virtual {v3, v10, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 678
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    const v9, 0x3d75c28f    # 0.06f

    mul-float/2addr v9, v7

    sub-float v9, v4, v9

    invoke-virtual {v3, v9, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 679
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    mul-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 680
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v3, v4, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 681
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    iget-object v5, v0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 682
    const v3, 0x3e851eb8    # 0.26f

    mul-float/2addr v3, v7

    add-float/2addr v2, v3

    const v3, 0x3f3851ec    # 0.72f

    mul-float/2addr v3, v6

    const v5, 0x3d99999a    # 0.075f

    mul-float/2addr v5, v7

    iget-object v6, v0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 683
    const v2, 0x3e75c28f    # 0.24f

    mul-float/2addr v7, v2

    sub-float/2addr v4, v7

    iget-object v0, v0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v3, v5, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_16d

    .line 684
    :cond_bd
    iget v3, v0, Lcom/veil/rear/HomeTabs$IconView;->kind:I

    const/4 v13, 0x1

    if-ne v3, v13, :cond_10f

    .line 686
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    mul-float/2addr v7, v12

    invoke-virtual {v3, v7, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 687
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 688
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    const v8, 0x3f23d70a    # 0.64f

    mul-float/2addr v8, v6

    invoke-virtual {v3, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 689
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v3, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 690
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 691
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    iget-object v5, v0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 692
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 693
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    const v5, 0x3f0f5c29    # 0.56f

    mul-float/2addr v5, v6

    invoke-virtual {v3, v2, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 694
    iget-object v2, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v6

    invoke-virtual {v2, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 695
    iget-object v2, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 696
    iget-object v2, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    iget-object v0, v0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_16d

    .line 697
    :cond_10f
    iget v3, v0, Lcom/veil/rear/HomeTabs$IconView;->kind:I

    const/4 v14, 0x2

    if-ne v3, v14, :cond_141

    .line 699
    const/4 v3, 0x0

    move v14, v3

    :goto_116
    const/4 v3, 0x3

    if-ge v14, v3, :cond_16d

    .line 700
    add-float v3, v9, v9

    int-to-float v5, v14

    sub-float v6, v10, v9

    mul-float/2addr v5, v6

    const v6, 0x3eb851ec    # 0.36f

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    .line 701
    iget-object v6, v0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    move v5, v3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 702
    if-nez v14, :cond_130

    mul-float v5, v7, v11

    add-float/2addr v5, v2

    goto :goto_139

    :cond_130
    if-ne v14, v13, :cond_135

    mul-float v5, v7, v12

    goto :goto_139

    :cond_135
    mul-float v5, v7, v11

    sub-float v5, v4, v5

    .line 703
    :goto_139
    iget-object v6, v0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v3, v8, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 699
    add-int/lit8 v14, v14, 0x1

    goto :goto_116

    .line 707
    :cond_141
    mul-float/2addr v12, v7

    mul-float v3, v6, v11

    add-float/2addr v9, v3

    const v3, 0x3e19999a    # 0.15f

    mul-float/2addr v3, v7

    iget-object v8, v0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v9, v3, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 708
    iget-object v3, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    const v8, 0x3d23d70a    # 0.04f

    mul-float/2addr v7, v8

    add-float v11, v2, v7

    invoke-virtual {v3, v11, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 709
    move/from16 v16, v10

    iget-object v10, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    mul-float v12, v6, v5

    sub-float v13, v4, v7

    move v14, v12

    move v15, v13

    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 710
    iget-object v2, v0, Lcom/veil/rear/HomeTabs$IconView;->path:Landroid/graphics/Path;

    iget-object v0, v0, Lcom/veil/rear/HomeTabs$IconView;->pt:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 712
    :cond_16d
    :goto_16d
    return-void
.end method

.method public setOn(Z)V
    .registers 2

    .line 660
    iput-boolean p1, p0, Lcom/veil/rear/HomeTabs$IconView;->on:Z

    .line 661
    invoke-virtual {p0}, Lcom/veil/rear/HomeTabs$IconView;->invalidate()V

    .line 662
    return-void
.end method
