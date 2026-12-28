.class final Lcom/veil/rear/VeilUI;
.super Ljava/lang/Object;
.source "VeilUI.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bg(Landroid/content/Context;IFI)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 32
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 33
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 34
    invoke-static {p0, p2}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 35
    if-eqz p3, :cond_20

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 36
    :cond_20
    return-object v0
.end method

.method static copy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 52
    :try_start_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 53
    if-eqz v0, :cond_13

    const-string v1, "Veil"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 54
    :cond_13
    invoke-static {p0, p2}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_17

    .line 57
    goto :goto_1d

    .line 55
    :catch_17
    move-exception p1

    .line 56
    const-string p1, "\u590d\u5236\u5931\u8d25\uff0c\u8bf7\u957f\u6309\u6587\u5b57\u624b\u52a8\u590d\u5236"

    invoke-static {p0, p1}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 58
    :goto_1d
    return-void
.end method

.method static dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/app/Dialog;
    .registers 26

    .line 99
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    const/4 v6, 0x0

    if-eqz v0, :cond_191

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v7

    if-eqz v7, :cond_19

    move-object/from16 v16, v6

    goto/16 :goto_193

    .line 100
    :cond_19
    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v7

    if-eqz v7, :cond_20

    return-object v6

    .line 102
    :cond_20
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 103
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 104
    const/high16 v9, 0x41a00000    # 20.0f

    invoke-static {v0, v9}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v9}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v9}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x41800000    # 16.0f

    invoke-static {v0, v13}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v7, v10, v11, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 105
    const/high16 v10, 0x41b00000    # 22.0f

    const v11, 0x33ffffff

    const v12, -0xe3e2de

    invoke-static {v0, v12, v10, v11}, Lcom/veil/rear/VeilUI;->bg(Landroid/content/Context;IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 107
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 108
    move-object/from16 v11, p1

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    const/high16 v11, 0x41900000    # 18.0f

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 110
    const/4 v11, -0x1

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 111
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 112
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 114
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 115
    move-object/from16 v12, p2

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    const/high16 v12, 0x41600000    # 14.0f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 117
    const/high16 v12, 0x40400000    # 3.0f

    invoke-static {v0, v12}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v12

    int-to-float v12, v12

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual {v10, v12, v13}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 118
    const v12, -0x30000001

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 119
    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 120
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v12, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 122
    const/high16 v15, 0x41400000    # 12.0f

    invoke-static {v0, v15}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 123
    invoke-virtual {v7, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v10, Landroid/app/Dialog;

    invoke-direct {v10, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-virtual {v10, v8}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 127
    invoke-virtual {v10, v7}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 128
    invoke-virtual {v10}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v12

    const/4 v15, 0x0

    if-eqz v12, :cond_ca

    .line 129
    invoke-virtual {v10}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v12

    move-object/from16 v16, v6

    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v15}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v12, v6}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 130
    invoke-virtual {v10}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v6

    const v12, 0x3f0ccccd    # 0.55f

    invoke-virtual {v6, v12}, Landroid/view/Window;->setDimAmount(F)V

    goto :goto_cc

    .line 128
    :cond_ca
    move-object/from16 v16, v6

    .line 133
    :goto_cc
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 134
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 136
    invoke-static {v0, v9}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 137
    invoke-virtual {v7, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    const/high16 v7, 0x41200000    # 10.0f

    const/high16 v9, 0x42300000    # 44.0f

    if-eqz v3, :cond_133

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_133

    .line 140
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 141
    invoke-static {v0, v1, v8, v2, v10}, Lcom/veil/rear/VeilUI;->makeBtn(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;Landroid/app/Dialog;)Landroid/widget/TextView;

    move-result-object v1

    .line 142
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v9}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v2, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    move-object/from16 v1, p6

    invoke-static {v0, v3, v15, v1, v10}, Lcom/veil/rear/VeilUI;->makeBtn(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;Landroid/app/Dialog;)Landroid/widget/TextView;

    move-result-object v1

    .line 144
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v9}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v11, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 145
    invoke-static {v0, v7}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 146
    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    if-eqz v4, :cond_132

    .line 148
    invoke-static {v0, v4, v15, v5, v10}, Lcom/veil/rear/VeilUI;->makeBtn(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;Landroid/app/Dialog;)Landroid/widget/TextView;

    move-result-object v1

    .line 149
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42280000    # 42.0f

    invoke-static {v0, v3}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v11, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 150
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v0, v3}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 151
    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    :cond_132
    goto :goto_163

    .line 154
    :cond_133
    invoke-virtual {v6, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 155
    if-eqz v4, :cond_148

    .line 156
    invoke-static {v0, v4, v15, v5, v10}, Lcom/veil/rear/VeilUI;->makeBtn(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;Landroid/app/Dialog;)Landroid/widget/TextView;

    move-result-object v3

    .line 157
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v9}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v5, v15, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 158
    invoke-virtual {v6, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    :cond_148
    invoke-static {v0, v1, v8, v2, v10}, Lcom/veil/rear/VeilUI;->makeBtn(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;Landroid/app/Dialog;)Landroid/widget/TextView;

    move-result-object v1

    .line 161
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v9}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v3

    if-eqz v4, :cond_157

    const v13, 0x3fb33333    # 1.4f

    :cond_157
    invoke-direct {v2, v15, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 162
    invoke-static {v0, v7}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 163
    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    :goto_163
    :try_start_163
    invoke-virtual {v10}, Landroid/app/Dialog;->show()V

    .line 168
    invoke-virtual {v10}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_18d

    .line 169
    const/high16 v1, 0x43be0000    # 380.0f

    invoke-static {v0, v1}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const v2, 0x3f6147ae    # 0.88f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 170
    invoke-virtual {v10}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0, v14}, Landroid/view/Window;->setLayout(II)V
    :try_end_18d
    .catch Ljava/lang/Exception; {:try_start_163 .. :try_end_18d} :catch_18f

    .line 174
    :cond_18d
    nop

    .line 175
    return-object v10

    .line 172
    :catch_18f
    move-exception v0

    .line 173
    return-object v16

    .line 99
    :cond_191
    move-object/from16 v16, v6

    :goto_193
    return-object v16
.end method

.method static dp(Landroid/content/Context;F)I
    .registers 2

    .line 28
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static makeBtn(Landroid/app/Activity;Ljava/lang/String;ZLjava/lang/Runnable;Landroid/app/Dialog;)Landroid/widget/TextView;
    .registers 7

    .line 72
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 73
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    const/high16 p1, 0x41680000    # 14.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 75
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 76
    if-eqz p2, :cond_17

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_19

    :cond_17
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_19
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 77
    const/high16 p1, 0x41400000    # 12.0f

    if-eqz p2, :cond_30

    .line 78
    const p2, -0xe9e7e3

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 79
    const/4 p2, -0x1

    const/4 v1, 0x0

    invoke-static {p0, p2, p1, v1}, Lcom/veil/rear/VeilUI;->bg(Landroid/content/Context;IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_43

    .line 81
    :cond_30
    const p2, -0x19000001

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 82
    const p2, 0x14ffffff

    const v1, 0x2effffff

    invoke-static {p0, p2, p1, v1}, Lcom/veil/rear/VeilUI;->bg(Landroid/content/Context;IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 84
    :goto_43
    new-instance p1, Lcom/veil/rear/VeilUI$2;

    invoke-direct {p1, p4, p3, p0}, Lcom/veil/rear/VeilUI$2;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;Landroid/app/Activity;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    return-object v0
.end method

.method static openUrl(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 62
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 63
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 64
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_13} :catch_14

    .line 68
    goto :goto_30

    .line 65
    :catch_14
    move-exception v0

    .line 66
    const-string v0, "\u6ca1\u6709\u53ef\u6253\u5f00\u94fe\u63a5\u7684\u5e94\u7528\uff0c\u94fe\u63a5\u5df2\u590d\u5236"

    invoke-static {p0, v0}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u94fe\u63a5\u5df2\u590d\u5236\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/veil/rear/VeilUI;->copy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    :goto_30
    return-void
.end method

.method static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 40
    if-nez p0, :cond_3

    return-void

    .line 41
    :cond_3
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_b

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 42
    :goto_c
    new-instance v1, Lcom/veil/rear/VeilUI$1;

    invoke-direct {v1, p0, p1}, Lcom/veil/rear/VeilUI$1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 47
    if-eqz v0, :cond_17

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1a

    :cond_17
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 48
    :goto_1a
    return-void
.end method
