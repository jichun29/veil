.class public Lcom/veil/rear/VeilSupport;
.super Ljava/lang/Object;
.source "VeilSupport.java"


# direct methods
.method static bridge synthetic -$$Nest$smopenQQ(Landroid/app/Activity;)V
    .registers 1

    invoke-static {p0}, Lcom/veil/rear/VeilSupport;->openQQ(Landroid/app/Activity;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsavePoster(Landroid/app/Activity;)V
    .registers 1

    invoke-static {p0}, Lcom/veil/rear/VeilSupport;->savePoster(Landroid/app/Activity;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/app/Dialog;Ljava/lang/Runnable;Ljava/lang/String;ZLjava/lang/Runnable;)V
    .registers 14

    .line 119
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 120
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 121
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 122
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 123
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    invoke-static {p0, p2, p3, p4, p5}, Lcom/veil/rear/VeilSupport;->makeBtn(Landroid/app/Activity;Ljava/lang/String;ZLandroid/app/Dialog;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {p0, v1}, Lcom/veil/rear/VeilSupport;->lpBtn(Landroid/app/Activity;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    invoke-static {p0, p6, p7, p4, p8}, Lcom/veil/rear/VeilSupport;->makeBtn(Landroid/app/Activity;Ljava/lang/String;ZLandroid/app/Dialog;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {p0, v3}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, p2}, Lcom/veil/rear/VeilSupport;->lpBtn(Landroid/app/Activity;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    return-void
.end method

.method public static groupSubtitle(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 29
    invoke-static {p0}, Lcom/veil/rear/VeilConfig;->qqGroup(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 30
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    const-string p0, "QQ \u4ea4\u6d41\u7fa4\uff1a\u7fa4\u53f7\u5373\u5c06\u516c\u5e03\uff0c\u70b9\u51fb\u67e5\u770b\u8be6\u60c5"

    return-object p0

    .line 31
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "QQ \u4ea4\u6d41\u7fa4\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\uff08\u70b9\u51fb\u67e5\u770b\u4e8c\u7ef4\u7801\u4e0e\u53cd\u9988\u65b9\u5f0f\uff09"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static lpBtn(Landroid/app/Activity;I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 5

    .line 130
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42300000    # 44.0f

    invoke-static {p0, v1}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result p0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {v0, v2, p0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 131
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 132
    return-object v0
.end method

.method private static makeBtn(Landroid/app/Activity;Ljava/lang/String;ZLandroid/app/Dialog;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .registers 7

    .line 136
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 137
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 139
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 140
    if-eqz p2, :cond_17

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_19

    :cond_17
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_19
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 141
    const/high16 p1, 0x41400000    # 12.0f

    if-eqz p2, :cond_30

    .line 142
    const p2, -0xe9e7e3

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 143
    const/4 p2, -0x1

    const/4 v1, 0x0

    invoke-static {p0, p2, p1, v1}, Lcom/veil/rear/VeilUI;->bg(Landroid/content/Context;IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_43

    .line 145
    :cond_30
    const p2, -0x19000001

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 146
    const p2, 0x14ffffff

    const v1, 0x2effffff

    invoke-static {p0, p2, p1, v1}, Lcom/veil/rear/VeilUI;->bg(Landroid/content/Context;IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 148
    :goto_43
    new-instance p0, Lcom/veil/rear/VeilSupport$5;

    invoke-direct {p0, p3, p4}, Lcom/veil/rear/VeilSupport$5;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    return-object v0
.end method

.method private static openQQ(Landroid/app/Activity;)V
    .registers 3

    .line 180
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 181
    const-string v1, "com.tencent.mobileqq"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 182
    if-eqz v0, :cond_11

    .line 183
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    .line 184
    return-void

    .line 186
    :catch_10
    move-exception v0

    :cond_11
    nop

    .line 187
    const-string v0, "\u672a\u68c0\u6d4b\u5230 QQ \u5e94\u7528\uff0c\u8bf7\u5148\u5b89\u88c5\u624b\u673a QQ"

    invoke-static {p0, v0}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 188
    return-void
.end method

.method private static savePoster(Landroid/app/Activity;)V
    .registers 6

    .line 159
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 160
    const-string v1, "_display_name"

    const-string v2, "Veil-QQ\u7fa4\u4e8c\u7ef4\u7801.jpg"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    const-string v1, "mime_type"

    const-string v2, "image/jpeg"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    const-string v1, "relative_path"

    sget-object v2, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/Veil"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    .line 164
    if-eqz v0, :cond_67

    .line 165
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0

    .line 166
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "qq_group_qr.jpg"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 167
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 169
    :goto_4f
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_5b

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_4f

    .line 170
    :cond_5b
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 171
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 172
    const-string v0, "\u7fa4\u4e8c\u7ef4\u7801\u5df2\u4fdd\u5b58\u5230\u76f8\u518c\uff08Pictures/Veil\uff09\uff0c\u53ef\u5728 QQ \u626b\u4e00\u626b-\u76f8\u518c\u8bc6\u522b"

    invoke-static {p0, v0}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 175
    goto :goto_75

    .line 164
    :cond_67
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "insert failed"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6f} :catch_6f

    .line 173
    :catch_6f
    move-exception v0

    .line 174
    const-string v0, "\u4fdd\u5b58\u5931\u8d25\uff0c\u53ef\u76f4\u63a5\u622a\u56fe\u4e0a\u65b9\u4e8c\u7ef4\u7801"

    invoke-static {p0, v0}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 176
    :goto_75
    return-void
.end method

.method public static showGroupDialog(Landroid/app/Activity;)V
    .registers 15

    .line 35
    invoke-static {p0}, Lcom/veil/rear/VeilConfig;->qqGroup(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 36
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 37
    const/4 v2, 0x1

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 38
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {p0, v5}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v0}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {p0, v6}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v3, v4, v5, v0, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 39
    const/high16 v0, 0x41b00000    # 22.0f

    const v4, 0x33ffffff

    const v5, -0xe3e2de

    invoke-static {p0, v5, v0, v4}, Lcom/veil/rear/VeilUI;->bg(Landroid/content/Context;IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 41
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 42
    const-string v4, "Veil \u5149\u5e55 QQ \u4ea4\u6d41\u7fa4"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 44
    const/4 v4, -0x1

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 45
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 46
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 48
    new-instance v6, Landroid/app/Dialog;

    invoke-direct {v6, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 49
    invoke-virtual {v6, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 50
    invoke-virtual {v6, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 51
    invoke-virtual {v6}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_78

    .line 52
    invoke-virtual {v6}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    const/4 v7, 0x0

    invoke-direct {v5, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v5}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 53
    invoke-virtual {v6}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v5, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v5}, Landroid/view/Window;->setDimAmount(F)V

    .line 56
    :cond_78
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/high16 v5, 0x41400000    # 12.0f

    const v7, -0x30000001

    const/high16 v8, 0x41600000    # 14.0f

    const/4 v11, -0x2

    if-nez v0, :cond_b6

    .line 57
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 58
    const-string v1, "\u7fa4\u53f7\u6682\u672a\u540c\u6b65\u5230\u672c\u673a\u3002\u70b9\u300c\u5237\u65b0\u7fa4\u53f7\u300d\u8054\u7f51\u83b7\u53d6\uff0c\u6216\u7a0d\u540e\u91cd\u8fdb APP \u81ea\u52a8\u540c\u6b65\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 60
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 61
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 62
    invoke-static {p0, v5}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 63
    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance v7, Lcom/veil/rear/VeilSupport$1;

    invoke-direct {v7, p0}, Lcom/veil/rear/VeilSupport$1;-><init>(Landroid/app/Activity;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v4, "\u5237\u65b0\u7fa4\u53f7"

    const/4 v5, 0x1

    const-string v8, "\u5173\u95ed"

    move-object v2, p0

    invoke-static/range {v2 .. v10}, Lcom/veil/rear/VeilSupport;->addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/app/Dialog;Ljava/lang/Runnable;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 70
    goto/16 :goto_18a

    .line 71
    :cond_b6
    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 73
    :try_start_bb
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v10, "qq_group_qr.jpg"

    invoke-virtual {v0, v10}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 74
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 75
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 76
    if-eqz v10, :cond_d3

    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_d1
    .catch Ljava/lang/Exception; {:try_start_bb .. :try_end_d1} :catch_d2

    goto :goto_d3

    .line 77
    :catch_d2
    move-exception v0

    :cond_d3
    :goto_d3
    nop

    .line 78
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 79
    const v10, -0x111110

    const/high16 v12, 0x22000000

    invoke-static {p0, v10, v8, v12}, Lcom/veil/rear/VeilUI;->bg(Landroid/content/Context;IFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 80
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {p0, v8}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v8}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {p0, v8}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {p0, v8}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v0, v10, v12, v13, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 81
    sget-object v8, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 82
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x43200000    # 160.0f

    invoke-static {p0, v10}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v12, 0x438b0000    # 278.0f

    invoke-static {p0, v12}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-direct {v8, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 85
    invoke-static {p0, v5}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 86
    iput v2, v8, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 87
    invoke-virtual {v3, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 90
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "QQ \u7fa4\u53f7\uff1a"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "\uff08\u53ef\u622a\u56fe\u4fdd\u5b58\u4e0a\u65b9\u4e8c\u7ef4\u7801\uff09\n\u8fdb\u7fa4\u540e\u628a\u300c\u6211\u7684 \u2192 \u4e0a\u62a5\u65e5\u5fd7\u300d\u751f\u6210\u7684\u65e5\u5fd7\u6587\u4ef6\n\u53d1\u7ed9\u7ba1\u7406\u5458\uff0c\u65b9\u4fbf\u5feb\u901f\u5b9a\u4f4d\u95ee\u9898\u3002"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 92
    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {p0, v2}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 93
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 95
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 96
    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    new-instance v7, Lcom/veil/rear/VeilSupport$2;

    invoke-direct {v7, p0, v1}, Lcom/veil/rear/VeilSupport$2;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    new-instance v10, Lcom/veil/rear/VeilSupport$3;

    invoke-direct {v10, p0}, Lcom/veil/rear/VeilSupport$3;-><init>(Landroid/app/Activity;)V

    const-string v4, "\u590d\u5236\u7fa4\u53f7"

    const/4 v5, 0x1

    const-string v8, "\u4fdd\u5b58\u7fa4\u4e8c\u7ef4\u7801"

    const/4 v9, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v10}, Lcom/veil/rear/VeilSupport;->addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/app/Dialog;Ljava/lang/Runnable;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 103
    new-instance v7, Lcom/veil/rear/VeilSupport$4;

    invoke-direct {v7, v2}, Lcom/veil/rear/VeilSupport$4;-><init>(Landroid/app/Activity;)V

    const/4 v10, 0x0

    const-string v4, "\u6253\u5f00 QQ"

    const/4 v5, 0x0

    const-string v8, "\u5173\u95ed"

    invoke-static/range {v2 .. v10}, Lcom/veil/rear/VeilSupport;->addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/app/Dialog;Ljava/lang/Runnable;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 109
    :goto_18a
    :try_start_18a
    invoke-virtual {v6}, Landroid/app/Dialog;->show()V

    .line 110
    invoke-virtual {v6}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_1b6

    .line 111
    const/high16 p0, 0x43be0000    # 380.0f

    invoke-static {v2, p0}, Lcom/veil/rear/VeilUI;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const v1, 0x3f6147ae    # 0.88f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 112
    invoke-virtual {v6}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p0, v11}, Landroid/view/Window;->setLayout(II)V
    :try_end_1b4
    .catch Ljava/lang/Exception; {:try_start_18a .. :try_end_1b4} :catch_1b5

    goto :goto_1b6

    .line 114
    :catch_1b5
    move-exception v0

    :cond_1b6
    :goto_1b6
    nop

    .line 115
    return-void
.end method
