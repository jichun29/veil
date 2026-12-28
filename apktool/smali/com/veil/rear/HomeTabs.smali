.class public Lcom/veil/rear/HomeTabs;
.super Ljava/lang/Object;
.source "HomeTabs.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/HomeTabs$IconView;
    }
.end annotation


# static fields
.field private static final HEADER_TAG:I = -0x1

.field private static final HOME:I = 0x0

.field private static final LOOK:I = 0x1

.field private static final MORE:I = 0x3

.field private static final SET:I = 0x2

.field private static final SUBS:[Ljava/lang/String;

.field private static final TAG_KEY:I = 0x5a6e0001

.field private static final TITLES:[Ljava/lang/String;

.field private static bar:Landroid/widget/LinearLayout;

.field private static fade:Landroid/view/View;

.field private static filtering:Z

.field private static firstApply:Z

.field private static headerBox:Landroid/widget/LinearLayout;

.field private static host:Lcom/veil/rear/Panel;

.field private static icons:[Lcom/veil/rear/HomeTabs$IconView;

.field private static items:[Landroid/view/View;

.field private static labels:[Landroid/widget/TextView;

.field private static subTv:Landroid/widget/TextView;

.field private static tab:I

.field private static titleTv:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$sfgethost()Lcom/veil/rear/Panel;
    .registers 1

    sget-object v0, Lcom/veil/rear/HomeTabs;->host:Lcom/veil/rear/Panel;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgettab()I
    .registers 1

    sget v0, Lcom/veil/rear/HomeTabs;->tab:I

    return v0
.end method

.method static bridge synthetic -$$Nest$smselect(IZ)V
    .registers 2

    invoke-static {p0, p1}, Lcom/veil/rear/HomeTabs;->select(IZ)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 32
    const-string v0, "\u8bbe\u7f6e"

    const-string v1, "\u6211\u7684"

    const-string v2, "\u8f66\u51b5"

    const-string v3, "\u5916\u89c2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/HomeTabs;->TITLES:[Ljava/lang/String;

    .line 33
    const-string v0, "\u6295\u5c4f\u4e60\u60ef\u3001\u7535\u6e90\u4e0e\u64cd\u4f5c\u5bc6\u7801"

    const-string v1, "\u5b98\u65b9\u5361\u7247\u3001\u65e5\u5fd7\u4e0e\u5173\u4e8e"

    const-string v2, "\u8f66\u8f86\u72b6\u6001\u4e0e\u6295\u5c4f\u63a7\u5236"

    const-string v3, "\u80cc\u666f\u3001\u8f66\u56fe\u4e0e\u663e\u793a\u7ec6\u8282"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/HomeTabs;->SUBS:[Ljava/lang/String;

    .line 50
    const/4 v0, 0x0

    sput v0, Lcom/veil/rear/HomeTabs;->tab:I

    .line 51
    sput-boolean v0, Lcom/veil/rear/HomeTabs;->filtering:Z

    .line 52
    const/4 v0, 0x1

    sput-boolean v0, Lcom/veil/rear/HomeTabs;->firstApply:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addGuideRow(Lcom/veil/rear/Panel;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    .line 381
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 382
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 383
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 385
    const/16 v5, 0xc

    invoke-static {p0, v5}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 387
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 388
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 390
    const p2, -0x73000001

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 391
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 392
    const/4 p2, 0x2

    invoke-static {p0, p2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v6

    invoke-virtual {v5, v1, v6, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 393
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x1e

    invoke-static {p0, v7}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v7

    invoke-direct {v6, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 396
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 397
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 400
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 401
    const/high16 p3, 0x41580000    # 13.5f

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 402
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 403
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 404
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 405
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 406
    const/high16 p4, 0x41400000    # 12.0f

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 407
    const p4, -0x59000001

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 408
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p4, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 410
    invoke-static {p0, p2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result p0

    iput p0, p4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 411
    invoke-virtual {v5, p3, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 412
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    return-void
.end method

.method private static allText(Landroid/view/View;)Ljava/lang/String;
    .registers 3

    .line 565
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 566
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/veil/rear/HomeTabs;->collectText(Landroid/view/View;Ljava/lang/StringBuilder;I)V

    .line 567
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static animateIn(Lcom/veil/rear/Panel;Landroid/view/View;I)V
    .registers 5

    .line 507
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 508
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 509
    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationY(F)V

    .line 510
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 511
    const-wide/16 v0, 0xd2

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x6

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-long p1, p1

    const-wide/16 v0, 0x10

    mul-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 512
    return-void
.end method

.method private static applyFilter(ZZ)V
    .registers 12

    .line 426
    sget-boolean v0, Lcom/veil/rear/HomeTabs;->filtering:Z

    if-nez v0, :cond_191

    sget-object v0, Lcom/veil/rear/HomeTabs;->host:Lcom/veil/rear/Panel;

    if-eqz v0, :cond_191

    sget-object v0, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_e

    goto/16 :goto_191

    .line 427
    :cond_e
    const/4 v0, 0x1

    sput-boolean v0, Lcom/veil/rear/HomeTabs;->filtering:Z

    .line 429
    const/4 v1, 0x0

    :try_start_12
    sget-object v2, Lcom/veil/rear/HomeTabs;->host:Lcom/veil/rear/Panel;

    .line 430
    sget-object v3, Lcom/veil/rear/HomeTabs;->titleTv:Landroid/widget/TextView;

    if-eqz v3, :cond_23

    sget-object v3, Lcom/veil/rear/HomeTabs;->titleTv:Landroid/widget/TextView;

    sget-object v4, Lcom/veil/rear/HomeTabs;->TITLES:[Ljava/lang/String;

    sget v5, Lcom/veil/rear/HomeTabs;->tab:I

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 431
    :cond_23
    sget-object v3, Lcom/veil/rear/HomeTabs;->subTv:Landroid/widget/TextView;

    if-eqz v3, :cond_32

    sget-object v3, Lcom/veil/rear/HomeTabs;->subTv:Landroid/widget/TextView;

    sget-object v4, Lcom/veil/rear/HomeTabs;->SUBS:[Ljava/lang/String;

    sget v5, Lcom/veil/rear/HomeTabs;->tab:I

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 433
    :cond_32
    iget-object v3, v2, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    .line 434
    move v4, v1

    :goto_35
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    const/16 v6, 0x8

    if-ge v4, v5, :cond_93

    .line 435
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 436
    sget-object v7, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    if-ne v5, v7, :cond_49

    .line 437
    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    .line 438
    goto :goto_90

    .line 440
    :cond_49
    const-string v7, "lookBox"

    invoke-static {v2, v7, v5}, Lcom/veil/rear/HomeTabs;->isSameField(Lcom/veil/rear/Panel;Ljava/lang/String;Landroid/view/View;)Z

    move-result v7

    if-nez v7, :cond_8c

    const-string v7, "backgroundBox"

    invoke-static {v2, v7, v5}, Lcom/veil/rear/HomeTabs;->isSameField(Lcom/veil/rear/Panel;Ljava/lang/String;Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_5a

    goto :goto_8c

    .line 444
    :cond_5a
    invoke-static {v2, v5, v1}, Lcom/veil/rear/HomeTabs;->tabOf(Lcom/veil/rear/Panel;Landroid/view/View;I)I

    move-result v7

    .line 445
    sget v8, Lcom/veil/rear/HomeTabs;->tab:I

    if-ne v7, v8, :cond_66

    if-ltz v7, :cond_66

    move v7, v0

    goto :goto_67

    :cond_66
    move v7, v1

    .line 446
    :goto_67
    const-string v8, "veil_extra_guide"

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7a

    invoke-static {v2}, Lcom/veil/rear/HomeTabs;->isRunning(Lcom/veil/rear/Panel;)Z

    move-result v8

    if-eqz v8, :cond_7a

    move v7, v1

    .line 447
    :cond_7a
    if-eqz v7, :cond_7d

    move v6, v1

    :cond_7d
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    .line 448
    if-eqz v7, :cond_90

    if-eqz p1, :cond_90

    sget-boolean v6, Lcom/veil/rear/HomeTabs;->firstApply:Z

    if-nez v6, :cond_90

    invoke-static {v2, v5, v4}, Lcom/veil/rear/HomeTabs;->animateIn(Lcom/veil/rear/Panel;Landroid/view/View;I)V

    goto :goto_90

    .line 441
    :cond_8c
    :goto_8c
    invoke-static {v2, v5}, Lcom/veil/rear/HomeTabs;->filterGroup(Lcom/veil/rear/Panel;Landroid/view/View;)V

    .line 442
    nop

    .line 434
    :cond_90
    :goto_90
    add-int/lit8 v4, v4, 0x1

    goto :goto_35

    .line 452
    :cond_93
    move p1, v1

    :goto_94
    const/4 v3, 0x4

    if-ge p1, v3, :cond_100

    .line 453
    sget v3, Lcom/veil/rear/HomeTabs;->tab:I

    if-ne p1, v3, :cond_9d

    move v3, v0

    goto :goto_9e

    :cond_9d
    move v3, v1

    .line 454
    :goto_9e
    nop

    .line 455
    const/4 v4, 0x0

    if-eqz v3, :cond_c6

    .line 456
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 457
    const/16 v7, 0x14

    invoke-static {v2, v7}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 458
    const v7, 0x1cffffff

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 459
    invoke-static {v2, v0}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v7

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const v8, 0x10ffffff

    invoke-virtual {v5, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_c7

    .line 455
    :cond_c6
    move-object v5, v4

    .line 461
    :goto_c7
    new-instance v7, Landroid/graphics/drawable/RippleDrawable;

    .line 462
    const v8, 0x2effffff

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-direct {v7, v8, v5, v4}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 463
    sget-object v4, Lcom/veil/rear/HomeTabs;->items:[Landroid/view/View;

    aget-object v4, v4, p1

    invoke-virtual {v4, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 464
    sget-object v4, Lcom/veil/rear/HomeTabs;->labels:[Landroid/widget/TextView;

    aget-object v4, v4, p1

    if-eqz v3, :cond_e2

    const/4 v5, -0x1

    goto :goto_e5

    :cond_e2
    const v5, -0x59000001

    :goto_e5
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 465
    sget-object v4, Lcom/veil/rear/HomeTabs;->labels:[Landroid/widget/TextView;

    aget-object v4, v4, p1

    if-eqz v3, :cond_f1

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_f3

    :cond_f1
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_f3
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 466
    sget-object v4, Lcom/veil/rear/HomeTabs;->icons:[Lcom/veil/rear/HomeTabs$IconView;

    aget-object v4, v4, p1

    invoke-virtual {v4, v3}, Lcom/veil/rear/HomeTabs$IconView;->setOn(Z)V

    .line 452
    add-int/lit8 p1, p1, 0x1

    goto :goto_94

    .line 469
    :cond_100
    iget-object p1, v2, Lcom/veil/rear/Panel;->homeScroll:Landroid/widget/ScrollView;

    .line 470
    invoke-static {v2}, Lcom/veil/rear/HomeTabs;->navInset(Lcom/veil/rear/Panel;)I

    move-result v0

    .line 471
    if-eqz p1, :cond_12f

    .line 472
    const/16 v3, 0x68

    invoke-static {v2, v3}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v3

    add-int/2addr v3, v0

    .line 473
    invoke-virtual {p1}, Landroid/widget/ScrollView;->getPaddingBottom()I

    move-result v4

    if-eq v4, v3, :cond_127

    .line 474
    invoke-virtual {p1}, Landroid/widget/ScrollView;->getPaddingLeft()I

    move-result v4

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getPaddingTop()I

    move-result v5

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getPaddingRight()I

    move-result v7

    invoke-virtual {p1, v4, v5, v7, v3}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 475
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 477
    :cond_127
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 478
    if-eqz p0, :cond_12f

    invoke-virtual {p1, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 480
    :cond_12f
    sget-object p0, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;
    :try_end_131
    .catchall {:try_start_12 .. :try_end_131} :catchall_18c

    const-string p1, "home"

    if-eqz p0, :cond_163

    .line 481
    :try_start_135
    sget-object p0, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    iget-object v3, v2, Lcom/veil/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_141

    move v3, v1

    goto :goto_142

    :cond_141
    move v3, v6

    :goto_142
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 482
    sget-object p0, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 483
    instance-of v3, p0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v3, :cond_163

    .line 484
    check-cast p0, Landroid/widget/FrameLayout$LayoutParams;

    .line 485
    const/16 v3, 0xe

    invoke-static {v2, v3}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v3

    add-int/2addr v3, v0

    .line 486
    iget v4, p0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-eq v4, v3, :cond_163

    .line 487
    iput v3, p0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 488
    sget-object v3, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v3, p0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 492
    :cond_163
    sget-object p0, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    if-eqz p0, :cond_18d

    .line 493
    sget-object p0, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    iget-object v3, v2, Lcom/veil/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_172

    move v6, v1

    :cond_172
    invoke-virtual {p0, v6}, Landroid/view/View;->setVisibility(I)V

    .line 494
    sget-object p0, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 495
    if-eqz p0, :cond_18d

    .line 496
    const/16 p1, 0x84

    invoke-static {v2, p1}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 497
    sget-object p1, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_18b
    .catchall {:try_start_135 .. :try_end_18b} :catchall_18c

    goto :goto_18d

    .line 500
    :catchall_18c
    move-exception p0

    .line 502
    :cond_18d
    :goto_18d
    sput-boolean v1, Lcom/veil/rear/HomeTabs;->filtering:Z

    .line 503
    nop

    .line 504
    return-void

    .line 426
    :cond_191
    :goto_191
    return-void
.end method

.method private static buildBar(Lcom/veil/rear/Panel;)V
    .registers 15

    .line 118
    nop

    .line 119
    iget-object v0, p0, Lcom/veil/rear/Panel;->homeScroll:Landroid/widget/ScrollView;

    invoke-static {v0}, Lcom/veil/rear/HomeTabs;->rootOf(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v0

    .line 120
    const-string v1, "veil_bottom_bar"

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 121
    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, -0x1

    const/4 v6, 0x1

    const/4 v7, -0x2

    const/4 v8, 0x0

    if-eqz v2, :cond_1b

    .line 122
    check-cast v2, Landroid/widget/LinearLayout;

    sput-object v2, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    goto/16 :goto_167

    .line 125
    :cond_1b
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    .line 126
    sget-object v2, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    const-string v9, "veil_nav_fade"

    invoke-virtual {v2, v9}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 127
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v10, -0x34000000    # -3.3554432E7f

    const/high16 v11, -0x1000000

    filled-new-array {v8, v10, v11}, [I

    move-result-object v10

    invoke-direct {v2, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 130
    sget-object v9, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    invoke-virtual {v9, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 131
    sget-object v2, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    invoke-virtual {v2, v8}, Landroid/view/View;->setClickable(Z)V

    .line 132
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 133
    const/16 v9, 0x80

    invoke-static {p0, v9}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v9

    const/16 v10, 0x50

    invoke-direct {v2, v5, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 134
    sget-object v9, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    invoke-virtual {v0, v9, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    .line 137
    sget-object v2, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 138
    sget-object v2, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 139
    sget-object v1, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 140
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 141
    const/16 v2, 0x1c

    invoke-static {p0, v2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 142
    const v2, -0xde7e6e2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 143
    invoke-static {p0, v6}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const v9, 0x26ffffff

    invoke-virtual {v1, v2, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 144
    sget-object v2, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 145
    sget-object v1, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    const/4 v2, 0x6

    invoke-static {p0, v2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v9

    const/4 v11, 0x5

    invoke-static {p0, v11}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v12

    invoke-static {p0, v2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v2

    invoke-static {p0, v11}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v11

    invoke-virtual {v1, v9, v12, v2, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 146
    sget-object v1, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    const/16 v2, 0xe

    invoke-static {p0, v2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 148
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 149
    const/16 v2, 0x3c

    invoke-static {p0, v2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v2

    invoke-direct {v1, v5, v2, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 150
    const/16 v2, 0x14

    invoke-static {p0, v2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v9

    iput v9, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 151
    invoke-static {p0, v2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v9

    iput v9, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 152
    const/16 v9, 0x12

    invoke-static {p0, v9}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v9

    iput v9, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 153
    sget-object v9, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    const/4 v0, 0x4

    new-array v1, v0, [Landroid/widget/TextView;

    sput-object v1, Lcom/veil/rear/HomeTabs;->labels:[Landroid/widget/TextView;

    .line 156
    new-array v1, v0, [Lcom/veil/rear/HomeTabs$IconView;

    sput-object v1, Lcom/veil/rear/HomeTabs;->icons:[Lcom/veil/rear/HomeTabs$IconView;

    .line 157
    new-array v1, v0, [Landroid/view/View;

    sput-object v1, Lcom/veil/rear/HomeTabs;->items:[Landroid/view/View;

    .line 158
    move v1, v8

    :goto_eb
    if-ge v1, v0, :cond_167

    .line 159
    nop

    .line 160
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 161
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 162
    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 163
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 164
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x30

    invoke-static {p0, v11}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v11

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v8, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 165
    invoke-static {p0, v4}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 166
    invoke-static {p0, v4}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 167
    sget-object v11, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    sget-object v10, Lcom/veil/rear/HomeTabs;->items:[Landroid/view/View;

    aput-object v9, v10, v1

    .line 170
    new-instance v10, Lcom/veil/rear/HomeTabs$IconView;

    invoke-direct {v10, p0, v1}, Lcom/veil/rear/HomeTabs$IconView;-><init>(Landroid/content/Context;I)V

    .line 171
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v12

    invoke-static {p0, v2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    sget-object v11, Lcom/veil/rear/HomeTabs;->icons:[Lcom/veil/rear/HomeTabs$IconView;

    aput-object v10, v11, v1

    .line 174
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 175
    sget-object v11, Lcom/veil/rear/HomeTabs;->TITLES:[Ljava/lang/String;

    aget-object v11, v11, v1

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 176
    const/high16 v11, 0x41380000    # 11.5f

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 177
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 179
    invoke-static {p0, v3}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 180
    invoke-virtual {v9, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    sget-object v11, Lcom/veil/rear/HomeTabs;->labels:[Landroid/widget/TextView;

    aput-object v10, v11, v1

    .line 183
    new-instance v10, Lcom/veil/rear/HomeTabs$1;

    invoke-direct {v10, v1}, Lcom/veil/rear/HomeTabs$1;-><init>(I)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    add-int/lit8 v1, v1, 0x1

    goto :goto_eb

    .line 190
    :cond_167
    :goto_167
    sget-object v0, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_194

    sget-object v0, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_174

    goto :goto_194

    .line 226
    :cond_174
    sget-object v0, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    if-eq v0, v1, :cond_244

    .line 227
    sget-object v0, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 228
    iget-object p0, p0, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    sget-object v0, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    goto/16 :goto_245

    .line 191
    :cond_194
    :goto_194
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    .line 192
    sget-object v0, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 193
    sget-object v0, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    const v1, 0x5a6e0001

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    .line 195
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 196
    const-string v1, "VEIL \u00b7 \u5149\u5e55"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 197
    const/high16 v1, 0x41280000    # 10.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 198
    const v1, 0x3e3851ec    # 0.18f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 199
    const v1, -0x59000001

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 200
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 201
    sget-object v1, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/veil/rear/HomeTabs;->titleTv:Landroid/widget/TextView;

    .line 204
    sget-object v0, Lcom/veil/rear/HomeTabs;->titleTv:Landroid/widget/TextView;

    const/high16 v1, 0x41c80000    # 25.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 205
    sget-object v0, Lcom/veil/rear/HomeTabs;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 206
    sget-object v0, Lcom/veil/rear/HomeTabs;->titleTv:Landroid/widget/TextView;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 207
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 209
    invoke-static {p0, v3}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 210
    sget-object v1, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    sget-object v2, Lcom/veil/rear/HomeTabs;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/veil/rear/HomeTabs;->subTv:Landroid/widget/TextView;

    .line 213
    sget-object v0, Lcom/veil/rear/HomeTabs;->subTv:Landroid/widget/TextView;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 214
    sget-object v0, Lcom/veil/rear/HomeTabs;->subTv:Landroid/widget/TextView;

    const v1, -0x52000001

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 215
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 217
    invoke-static {p0, v4}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 218
    sget-object v1, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    sget-object v2, Lcom/veil/rear/HomeTabs;->subTv:Landroid/widget/TextView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 222
    invoke-static {p0, v4}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 223
    const/16 v1, 0xc

    invoke-static {p0, v1}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 224
    sget-object v1, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    iget-object p0, p0, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    sget-object v1, Lcom/veil/rear/HomeTabs;->headerBox:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 226
    :cond_244
    nop

    .line 230
    :goto_245
    return-void
.end method

.method private static collectText(Landroid/view/View;Ljava/lang/StringBuilder;I)V
    .registers 6

    .line 571
    if-eqz p0, :cond_3d

    const/16 v0, 0x8

    if-le p2, v0, :cond_7

    goto :goto_3d

    .line 572
    :cond_7
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_23

    .line 573
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 574
    if-eqz v0, :cond_23

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_23

    const/16 v1, 0x20

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 576
    :cond_23
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3c

    .line 577
    check-cast p0, Landroid/view/ViewGroup;

    .line 578
    const/4 v0, 0x0

    :goto_2a
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3c

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2}, Lcom/veil/rear/HomeTabs;->collectText(Landroid/view/View;Ljava/lang/StringBuilder;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    .line 580
    :cond_3c
    return-void

    .line 571
    :cond_3d
    :goto_3d
    return-void
.end method

.method private static dp(Lcom/veil/rear/Panel;I)I
    .registers 2

    .line 583
    invoke-virtual {p0}, Lcom/veil/rear/Panel;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 584
    int-to-float p1, p1

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static ensureExtras(Lcom/veil/rear/Panel;)V
    .registers 17

    .line 234
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    const-string v2, "veil_extra_setup"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    const/high16 v3, 0x41a00000    # 20.0f

    const-string v4, "\u203a"

    const/high16 v5, 0x41700000    # 15.0f

    const/4 v6, 0x4

    const v7, -0x66000001

    const/high16 v8, 0x41480000    # 12.5f

    const/high16 v9, 0x3f800000    # 1.0f

    const/16 v10, 0x10

    const/4 v11, -0x1

    const v12, 0x5a6e0001

    const/4 v13, 0x1

    const/4 v14, -0x2

    const/4 v15, 0x0

    if-nez v0, :cond_9a

    .line 235
    iget-object v0, v1, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Lcom/veil/rear/Panel;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 236
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 237
    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v12, v2}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    .line 238
    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 239
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 241
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 242
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 243
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v15, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 246
    const-string v9, "\u6388\u6743\u4e0e\u5f15\u5bfc"

    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 248
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 249
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 251
    const-string v13, "\u67e5\u770b Shizuku \u6388\u6743\u6b65\u9aa4\u4e0e\u6743\u9650\u8bf4\u660e"

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 252
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 253
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 254
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 256
    invoke-static {v1, v6}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v7

    iput v7, v13, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 257
    invoke-virtual {v2, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 260
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 262
    const v9, 0x66ffffff

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 263
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 265
    new-instance v7, Lcom/veil/rear/HomeTabs$2;

    invoke-direct {v7}, Lcom/veil/rear/HomeTabs$2;-><init>()V

    .line 270
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 274
    :cond_9a
    iget-object v0, v1, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    const-string v2, "veil_extra_group"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    const/4 v7, 0x3

    if-nez v0, :cond_12a

    .line 275
    iget-object v0, v1, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Lcom/veil/rear/Panel;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 276
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 277
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v12, v2}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    .line 278
    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 279
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 281
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 282
    const/4 v9, 0x1

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 283
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v9, v15, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 286
    const-string v13, "QQ \u4ea4\u6d41\u7fa4"

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 288
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 289
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 290
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 293
    const-string v9, "veil_group_sub"

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 294
    invoke-static {v1}, Lcom/veil/rear/VeilSupport;->groupSubtitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 295
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 296
    const v9, -0x4c000001

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 297
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 299
    invoke-static {v1, v6}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v13

    iput v13, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 300
    invoke-virtual {v2, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 303
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 304
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 305
    const v3, -0x66000001

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 306
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 308
    new-instance v2, Lcom/veil/rear/HomeTabs$3;

    invoke-direct {v2, v1}, Lcom/veil/rear/HomeTabs$3;-><init>(Lcom/veil/rear/Panel;)V

    .line 311
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 314
    :cond_12a
    iget-object v0, v1, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    const-string v2, "veil_extra_about"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_227

    .line 315
    iget-object v0, v1, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Lcom/veil/rear/Panel;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 316
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 317
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v12, v0}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    .line 318
    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 319
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 321
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 322
    const/4 v9, 0x1

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 323
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v0, v15, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 326
    const-string v4, "Veil \u00b7 \u5149\u5e55"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 327
    const/high16 v4, 0x41780000    # 15.5f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 328
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 329
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 330
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 331
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 332
    nop

    .line 333
    :try_start_17d
    invoke-virtual {v1}, Lcom/veil/rear/Panel;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v1}, Lcom/veil/rear/Panel;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v15}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_18b
    .catch Ljava/lang/Exception; {:try_start_17d .. :try_end_18b} :catch_18c

    goto :goto_18f

    :catch_18c
    move-exception v0

    const-string v0, ""

    .line 334
    :goto_18f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u7248\u672c "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "  \u00b7  \u5185\u7f6e 32 \u54c1\u724c\u5168\u90e8\u542f\u7528"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 336
    const v5, -0x66000001

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 337
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 339
    invoke-static {v1, v6}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 340
    invoke-virtual {v2, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 343
    const-string v2, "\u68c0\u67e5\u66f4\u65b0"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    const/high16 v2, 0x41380000    # 11.5f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 345
    const v2, -0x19000001

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 346
    const/16 v2, 0xc

    invoke-static {v1, v2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v4

    const/4 v5, 0x6

    invoke-static {v1, v5}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v6

    invoke-static {v1, v2}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v2

    invoke-static {v1, v5}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v5

    invoke-virtual {v0, v4, v6, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 347
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 348
    const/16 v4, 0xe

    invoke-static {v1, v4}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 349
    const v4, 0x1fffffff

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 350
    const/4 v9, 0x1

    invoke-static {v1, v9}, Lcom/veil/rear/HomeTabs;->dp(Lcom/veil/rear/Panel;I)I

    move-result v4

    invoke-static {v9, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const v5, 0x33ffffff

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 351
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 352
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    new-instance v2, Lcom/veil/rear/HomeTabs$4;

    invoke-direct {v2, v1}, Lcom/veil/rear/HomeTabs$4;-><init>(Lcom/veil/rear/Panel;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 356
    new-instance v2, Lcom/veil/rear/HomeTabs$5;

    invoke-direct {v2, v1}, Lcom/veil/rear/HomeTabs$5;-><init>(Lcom/veil/rear/Panel;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 361
    :cond_227
    iget-object v0, v1, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    const-string v2, "veil_extra_guide"

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_27d

    .line 362
    iget-object v0, v1, Lcom/veil/rear/Panel;->homeBody:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Lcom/veil/rear/Panel;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 363
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 364
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v12, v2}, Landroid/widget/LinearLayout;->setTag(ILjava/lang/Object;)V

    .line 365
    const/4 v9, 0x1

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 367
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 368
    const-string v3, "\u5feb\u901f\u4e0a\u624b"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 369
    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 370
    const v3, -0x33000001    # -1.3421772E8f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 371
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 372
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 374
    const-string v2, "\u6388\u6743 Shizuku"

    const-string v3, "\u6309\u5f15\u5bfc\u5f00\u542f\u6743\u9650\uff0cVeil \u624d\u80fd\u628a\u753b\u9762\u6295\u5230\u80cc\u5c4f"

    const-string v4, "01"

    invoke-static {v1, v0, v4, v2, v3}, Lcom/veil/rear/HomeTabs;->addGuideRow(Lcom/veil/rear/Panel;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    const-string v2, "\u7ed1\u5b9a\u8f66\u63a7\u5c0f\u7ec4\u4ef6"

    const-string v3, "\u5728\u684c\u9762\u6dfb\u52a0\u5b98\u65b9\u5c0f\u7ec4\u4ef6\uff0c\u7528\u6765\u8bfb\u53d6\u8f66\u51b5"

    const-string v4, "02"

    invoke-static {v1, v0, v4, v2, v3}, Lcom/veil/rear/HomeTabs;->addGuideRow(Lcom/veil/rear/Panel;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    const-string v2, "\u5f00\u59cb\u6295\u5c4f"

    const-string v3, "\u5728\u8f66\u673a\u80cc\u5c4f\u6253\u5f00 Veil\uff0c\u9009\u62e9\u300c\u8f66\u51b5\u300d\u5373\u53ef"

    const-string v4, "03"

    invoke-static {v1, v0, v4, v2, v3}, Lcom/veil/rear/HomeTabs;->addGuideRow(Lcom/veil/rear/Panel;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    :cond_27d
    return-void
.end method

.method private static fieldView(Lcom/veil/rear/Panel;Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 619
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Lcom/veil/rear/Panel;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 620
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 621
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 622
    instance-of p1, p0, Landroid/view/View;

    if-eqz p1, :cond_16

    check-cast p0, Landroid/view/View;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    move-object v0, p0

    :cond_16
    return-object v0

    .line 623
    :catchall_17
    move-exception p0

    .line 624
    return-object v0
.end method

.method private static filterGroup(Lcom/veil/rear/Panel;Landroid/view/View;)V
    .registers 11

    .line 515
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    .line 516
    nop

    .line 517
    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_7
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    const/16 v5, 0x8

    if-ge v2, v4, :cond_2b

    .line 518
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 519
    const/4 v6, 0x1

    invoke-static {p0, v4, v6}, Lcom/veil/rear/HomeTabs;->tabOf(Lcom/veil/rear/Panel;Landroid/view/View;I)I

    move-result v7

    .line 520
    sget v8, Lcom/veil/rear/HomeTabs;->tab:I

    if-ne v7, v8, :cond_1e

    move v7, v6

    goto :goto_1f

    :cond_1e
    move v7, v1

    .line 521
    :goto_1f
    if-eqz v7, :cond_22

    move v5, v1

    :cond_22
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 522
    if-eqz v7, :cond_28

    move v3, v6

    .line 517
    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 524
    :cond_2b
    if-eqz v3, :cond_2e

    goto :goto_2f

    :cond_2e
    move v1, v5

    :goto_2f
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 525
    return-void
.end method

.method private static varargs hasAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 6

    .line 560
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_12

    aget-object v3, p1, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 561
    :cond_12
    return v1
.end method

.method private static hasDots(Landroid/view/View;I)Z
    .registers 7

    .line 550
    const/4 v0, 0x0

    if-eqz p0, :cond_37

    const/4 v1, 0x3

    if-le p1, v1, :cond_7

    goto :goto_37

    .line 551
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.veil.rear.Dots"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_19

    return v2

    .line 552
    :cond_19
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_36

    .line 553
    check-cast p0, Landroid/view/ViewGroup;

    .line 554
    move v1, v0

    :goto_20
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_36

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    add-int/lit8 v4, p1, 0x1

    invoke-static {v3, v4}, Lcom/veil/rear/HomeTabs;->hasDots(Landroid/view/View;I)Z

    move-result v3

    if-eqz v3, :cond_33

    return v2

    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 556
    :cond_36
    return v0

    .line 550
    :cond_37
    :goto_37
    return v0
.end method

.method public static install(Lcom/veil/rear/Panel;)V
    .registers 2

    .line 59
    :try_start_0
    sput-object p0, Lcom/veil/rear/HomeTabs;->host:Lcom/veil/rear/Panel;

    .line 60
    const/4 v0, 0x1

    sput-boolean v0, Lcom/veil/rear/HomeTabs;->firstApply:Z

    .line 61
    invoke-static {p0}, Lcom/veil/rear/HomeTabs;->buildBar(Lcom/veil/rear/Panel;)V

    .line 62
    invoke-static {p0}, Lcom/veil/rear/HomeTabs;->ensureExtras(Lcom/veil/rear/Panel;)V

    .line 63
    const/4 p0, 0x0

    invoke-static {v0, p0}, Lcom/veil/rear/HomeTabs;->applyFilter(ZZ)V

    .line 64
    sput-boolean p0, Lcom/veil/rear/HomeTabs;->firstApply:Z
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 67
    goto :goto_13

    .line 65
    :catchall_12
    move-exception p0

    .line 68
    :goto_13
    return-void
.end method

.method private static isRunning(Lcom/veil/rear/Panel;)Z
    .registers 3

    .line 598
    :try_start_0
    const-class v0, Lcom/veil/rear/Panel;

    const-string v1, "running"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 599
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 600
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    return p0

    .line 601
    :catchall_11
    move-exception p0

    .line 602
    const/4 p0, 0x0

    return p0
.end method

.method private static isSameField(Lcom/veil/rear/Panel;Ljava/lang/String;Landroid/view/View;)Z
    .registers 4

    .line 629
    const/4 v0, 0x0

    if-nez p2, :cond_4

    return v0

    .line 630
    :cond_4
    invoke-static {p0, p1}, Lcom/veil/rear/HomeTabs;->fieldView(Lcom/veil/rear/Panel;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-ne p0, p2, :cond_b

    const/4 v0, 0x1

    :cond_b
    return v0
.end method

.method private static navInset(Lcom/veil/rear/Panel;)I
    .registers 1

    .line 589
    :try_start_0
    invoke-virtual {p0}, Lcom/veil/rear/Panel;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 590
    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    .line 591
    if-eqz p0, :cond_14

    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result p0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return p0

    .line 592
    :catchall_13
    move-exception p0

    :cond_14
    nop

    .line 593
    const/4 p0, 0x0

    return p0
.end method

.method public static onBack(Lcom/veil/rear/Panel;)Z
    .registers 5

    .line 98
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 99
    :cond_4
    :try_start_4
    const-string v1, "setup"

    iget-object v2, p0, Lcom/veil/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_2d

    const-string v2, "home"

    const/4 v3, 0x1

    if-eqz v1, :cond_1c

    .line 100
    :try_start_11
    invoke-static {p0}, Lcom/veil/rear/HomeTabs;->setupDone(Lcom/veil/rear/Panel;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 101
    invoke-virtual {p0, v2}, Lcom/veil/rear/Panel;->showPage(Ljava/lang/String;)V

    .line 102
    return v3

    .line 104
    :cond_1b
    return v0

    .line 106
    :cond_1c
    iget-object p0, p0, Lcom/veil/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    return v0

    .line 107
    :cond_25
    sget p0, Lcom/veil/rear/HomeTabs;->tab:I

    if-eqz p0, :cond_2e

    .line 108
    invoke-static {v0, v3}, Lcom/veil/rear/HomeTabs;->select(IZ)V
    :try_end_2c
    .catchall {:try_start_11 .. :try_end_2c} :catchall_2d

    .line 109
    return v3

    .line 111
    :catchall_2d
    move-exception p0

    :cond_2e
    nop

    .line 112
    return v0
.end method

.method public static onShowPage(Lcom/veil/rear/Panel;)V
    .registers 5

    .line 73
    :try_start_0
    sput-object p0, Lcom/veil/rear/HomeTabs;->host:Lcom/veil/rear/Panel;

    .line 74
    sget-object v0, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_7

    return-void

    .line 75
    :cond_7
    const-string v0, "home"

    iget-object p0, p0, Lcom/veil/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 76
    sget-object v0, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p0, :cond_18

    move v3, v2

    goto :goto_19

    :cond_18
    move v3, v1

    :goto_19
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 77
    sget-object v0, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    if-eqz v0, :cond_28

    sget-object v0, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    if-eqz p0, :cond_25

    move v1, v2

    :cond_25
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 78
    :cond_28
    if-eqz p0, :cond_2f

    invoke-static {v2, v2}, Lcom/veil/rear/HomeTabs;->applyFilter(ZZ)V
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    goto :goto_2f

    .line 79
    :catchall_2e
    move-exception p0

    :cond_2f
    :goto_2f
    nop

    .line 80
    return-void
.end method

.method public static refresh(Lcom/veil/rear/Panel;)V
    .registers 2

    .line 85
    :try_start_0
    sget-object v0, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_26

    if-nez p0, :cond_7

    goto :goto_26

    .line 86
    :cond_7
    sput-object p0, Lcom/veil/rear/HomeTabs;->host:Lcom/veil/rear/Panel;

    .line 87
    const-string v0, "home"

    iget-object p0, p0, Lcom/veil/rear/Panel;->pageName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    .line 88
    sget-object p0, Lcom/veil/rear/HomeTabs;->bar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 89
    sget-object p0, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    if-eqz p0, :cond_22

    sget-object p0, Lcom/veil/rear/HomeTabs;->fade:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 90
    :cond_22
    invoke-static {v0, v0}, Lcom/veil/rear/HomeTabs;->applyFilter(ZZ)V
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_27

    goto :goto_28

    .line 85
    :cond_26
    :goto_26
    return-void

    .line 92
    :catchall_27
    move-exception p0

    :cond_28
    :goto_28
    nop

    .line 93
    return-void
.end method

.method private static rootOf(Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 3

    .line 634
    move-object v0, p0

    .line 635
    :goto_1
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_16

    .line 636
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 637
    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_14

    return-object v0

    .line 638
    :cond_14
    nop

    .line 639
    goto :goto_1

    .line 640
    :cond_16
    check-cast p0, Landroid/view/ViewGroup;

    return-object p0
.end method

.method private static select(IZ)V
    .registers 3

    .line 418
    sput p0, Lcom/veil/rear/HomeTabs;->tab:I

    .line 419
    sget-object p0, Lcom/veil/rear/HomeTabs;->host:Lcom/veil/rear/Panel;

    if-eqz p0, :cond_1b

    .line 420
    sget-object p0, Lcom/veil/rear/HomeTabs;->host:Lcom/veil/rear/Panel;

    iget-object p0, p0, Lcom/veil/rear/Panel;->pageName:Ljava/lang/String;

    const-string v0, "home"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_17

    sget-object p0, Lcom/veil/rear/HomeTabs;->host:Lcom/veil/rear/Panel;

    invoke-virtual {p0, v0}, Lcom/veil/rear/Panel;->showPage(Ljava/lang/String;)V

    .line 421
    :cond_17
    const/4 p0, 0x1

    invoke-static {p0, p1}, Lcom/veil/rear/HomeTabs;->applyFilter(ZZ)V

    .line 423
    :cond_1b
    return-void
.end method

.method private static setupDone(Lcom/veil/rear/Panel;)Z
    .registers 4

    .line 607
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Lcom/veil/rear/Panel;

    const-string v2, "prefs"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 608
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 609
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 610
    instance-of v1, p0, Landroid/content/SharedPreferences;

    if-eqz v1, :cond_1f

    .line 611
    check-cast p0, Landroid/content/SharedPreferences;

    const-string v1, "setupDone"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1e

    return p0

    .line 613
    :catchall_1e
    move-exception p0

    :cond_1f
    nop

    .line 614
    return v0
.end method

.method private static tabOf(Lcom/veil/rear/Panel;Landroid/view/View;I)I
    .registers 20

    .line 528
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/veil/rear/HomeTabs;->hasDots(Landroid/view/View;I)Z

    move-result v3

    if-eqz v3, :cond_e

    const/16 v0, -0x63

    return v0

    .line 529
    :cond_e
    const v3, 0x5a6e0001

    invoke-virtual {v1, v3}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    .line 530
    instance-of v4, v3, Ljava/lang/Integer;

    if-eqz v4, :cond_25

    .line 531
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 532
    if-ltz v3, :cond_25

    const/4 v4, 0x4

    if-ge v3, v4, :cond_25

    return v3

    .line 534
    :cond_25
    const-string v3, "staticBox"

    invoke-static {v0, v3, v1}, Lcom/veil/rear/HomeTabs;->isSameField(Lcom/veil/rear/Panel;Ljava/lang/String;Landroid/view/View;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_da

    const-string v3, "backgroundCard"

    invoke-static {v0, v3, v1}, Lcom/veil/rear/HomeTabs;->isSameField(Lcom/veil/rear/Panel;Ljava/lang/String;Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_38

    goto/16 :goto_da

    .line 535
    :cond_38
    const-string v3, "castBox"

    invoke-static {v0, v3, v1}, Lcom/veil/rear/HomeTabs;->isSameField(Lcom/veil/rear/Panel;Ljava/lang/String;Landroid/view/View;)Z

    move-result v3

    const/4 v5, 0x2

    if-nez v3, :cond_d9

    const-string v3, "pinBox"

    invoke-static {v0, v3, v1}, Lcom/veil/rear/HomeTabs;->isSameField(Lcom/veil/rear/Panel;Ljava/lang/String;Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_4b

    goto/16 :goto_d9

    .line 536
    :cond_4b
    const-string v3, "diagText"

    invoke-static {v0, v3, v1}, Lcom/veil/rear/HomeTabs;->isSameField(Lcom/veil/rear/Panel;Ljava/lang/String;Landroid/view/View;)Z

    move-result v0

    const/4 v3, 0x3

    if-eqz v0, :cond_55

    return v3

    .line 537
    :cond_55
    invoke-static {v1}, Lcom/veil/rear/HomeTabs;->allText(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    .line 538
    const-string v1, "\u5207\u6362\u5e94\u7528"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_62

    return v2

    .line 539
    :cond_62
    const-string v15, "\u514d\u5bc6"

    const-string v16, "\u6295\u5c4f\u4e60\u60ef"

    const-string v6, "\u9632\u8bef\u89e6"

    const-string v7, "\u95f2\u7f6e"

    const-string v8, "\u9650\u5236\u4e3a"

    const-string v9, "\u4f4e\u7535\u91cf"

    const-string v10, "\u540e\u53f0\u4fdd\u6d3b"

    const-string v11, "\u6700\u8fd1\u4efb\u52a1"

    const-string v12, "\u81ea\u52a8\u6295\u5c4f"

    const-string v13, "\u6dfb\u52a0\u5230\u684c\u9762"

    const-string v14, "\u64cd\u4f5c\u5bc6\u7801"

    filled-new-array/range {v6 .. v16}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/veil/rear/HomeTabs;->hasAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_93

    .line 541
    const-string v1, "\u56fe\u6807\u5927\u5c0f"

    const-string v6, "\u8f66\u5934\u7ffb\u8f6c"

    const-string v7, "\u8f66\u56fe\u5927\u5c0f"

    filled-new-array {v7, v1, v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/veil/rear/HomeTabs;->hasAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_93

    return v5

    .line 543
    :cond_93
    const-string v11, "\u6fc0\u6d3b\u7801"

    const-string v12, "\u6fc0\u6d3b"

    const-string v6, "\u4f7f\u7528\u60c5\u51b5"

    const-string v7, "\u4e0a\u62a5\u65e5\u5fd7"

    const-string v8, "\u7ef4\u62a4\u8005"

    const-string v9, "\u5b98\u65b9\u5361\u7247"

    const-string v10, "\u5b8c\u6574\u7248"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/veil/rear/HomeTabs;->hasAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ac

    return v3

    .line 544
    :cond_ac
    const-string v1, "\u5f00\u59cb\u6295\u5c4f"

    const-string v3, "\u505c\u6b62\u6295\u5c4f"

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/veil/rear/HomeTabs;->hasAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_bb

    return v2

    .line 545
    :cond_bb
    const-string v12, "\u6d45\u8272"

    const-string v13, "\u6df1\u8272"

    const-string v5, "\u80cc\u666f"

    const-string v6, "\u8f66\u56fe"

    const-string v7, "\u7ffb\u8f6c"

    const-string v8, "\u56fe\u6807\u5927\u5c0f"

    const-string v9, "\u6781\u591c"

    const-string v10, "\u73ab\u7470\u7d2b"

    const-string v11, "\u5145\u7535\u6548\u679c"

    filled-new-array/range {v5 .. v13}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/veil/rear/HomeTabs;->hasAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d8

    return v4

    .line 546
    :cond_d8
    return p2

    .line 535
    :cond_d9
    :goto_d9
    return v5

    .line 534
    :cond_da
    :goto_da
    return v4
.end method
