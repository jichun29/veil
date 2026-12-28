.class final Lcom/veil/rear/StaticView;
.super Landroid/widget/FrameLayout;
.source "StaticView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/StaticView$Ctl;
    }
.end annotation


# static fields
.field private static final ANSWER_MS:J = 0xfa0L

.field private static final APPROVAL_MS:J = 0x2710L

.field private static final BACKGROUND_HOLD_MS:J = 0x258L

.field private static final BOX:[F

.field private static final CONFIRM_TIMEOUT_MS:J = 0x1f40L

.field private static final FACTS:I = 0x6

.field private static final FACTS_A_LINE:I = 0x3

.field private static final HOLD_MS:J = 0x28aL

.field private static final ICON_UP:F = 2.515f


# instance fields
.field private allControls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/veil/rear/CarWidgetButtons$Button;",
            ">;"
        }
    .end annotation
.end field

.field private answeredAt:J

.field private answeredTitle:Ljava/lang/String;

.field private approvedAt:J

.field private approvedPkg:Ljava/lang/String;

.field private armedControl:Lcom/veil/rear/StaticView$Ctl;

.field private final backdrop:Landroid/widget/ImageView;

.field private backgroundDownX:F

.field private backgroundDownY:F

.field private final backgroundPicker:Lcom/veil/rear/BackgroundPicker;

.field private backgroundPress:Z

.field private backgroundSelecting:Z

.field private backlit:Landroid/graphics/Bitmap;

.field private bottomTouchOnDock:Z

.field private bottomTouchOnPin:Z

.field private charge:Lcom/veil/rear/CarWidgetCharge;

.field private chargeApp:Ljava/lang/String;

.field private chargeLevel:F

.field private chargeReadings:Lorg/json/JSONArray;

.field private final charging:Landroid/widget/TextView;

.field private final clock:Landroid/widget/TextView;

.field private final confirmation:Landroid/widget/FrameLayout;

.field private final confirmationActions:Landroid/widget/LinearLayout;

.field private final confirmationCancel:Landroid/widget/TextView;

.field private final confirmationCard:Landroid/widget/LinearLayout;

.field private final confirmationOk:Landroid/widget/TextView;

.field private final confirmationText:Landroid/widget/TextView;

.field private cutoutBottom:I

.field private cutoutLeft:I

.field private cutoutRight:I

.field private cutoutTop:I

.field private final dock:Landroid/widget/LinearLayout;

.field private dockPage:I

.field private final energy:Landroid/widget/ImageView;

.field private final enterBackgroundMode:Ljava/lang/Runnable;

.field private final expireControl:Ljava/lang/Runnable;

.field private final facts:Landroid/widget/LinearLayout;

.field private final fit:Lcom/veil/rear/RearFit;

.field private gauge:F

.field private gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

.field private gestureLayerStarting:Z

.field private green:Z

.field private final hero:Landroid/widget/LinearLayout;

.field private final hideReceipt:Ljava/lang/Runnable;

.field private final hint:Landroid/widget/TextView;

.field private lastNote:Ljava/lang/String;

.field private officialBacklit:Landroid/graphics/Bitmap;

.field private officialPicture:Landroid/graphics/Bitmap;

.field private officialProfile:Landroid/graphics/Bitmap;

.field private final panel:Lcom/veil/rear/Panel;

.field private picked:Z

.field private final picture:Landroid/widget/ImageView;

.field private final popup:Landroid/widget/LinearLayout;

.field private final popupButtons:Landroid/widget/LinearLayout;

.field private final popupText:Landroid/widget/TextView;

.field private problem:Ljava/lang/String;

.field private profile:Landroid/graphics/Bitmap;

.field private final range:Landroid/widget/TextView;

.field private final receipt:Landroid/widget/TextView;

.field private final rem:F

.field private safeBottom:I

.field private safeLeft:I

.field private safeRight:I

.field private safeTop:I

.field private shown:Lcom/veil/rear/SideBackground;

.field private shownFacts:Ljava/lang/String;

.field private shownPrompt:Ljava/lang/String;

.field private final unit:Landroid/widget/TextView;

.field private final updated:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$-vkNZ-zzdL4R_BHpOaQRtR3cmdM(Lcom/veil/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->startGestureLayer()V

    return-void
.end method

.method public static synthetic $r8$lambda$2xf3qGXmTTdeJO68soNQ7dqI7kQ(Lcom/veil/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->layoutChrome()V

    return-void
.end method

.method public static synthetic $r8$lambda$A5pJ3YrD-U12do245eizZ-87Fic(Lcom/veil/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->confirmArmedControl()V

    return-void
.end method

.method public static synthetic $r8$lambda$HW6lwZ8lGlqFxLB7XQkgk7vV_dw(Lcom/veil/rear/StaticView;Landroid/view/MotionEvent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->dispatchBottomTouch(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LfsHQi6Ez5cjH3Q9rF0yVaTp06w(Lcom/veil/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    return-void
.end method

.method public static synthetic $r8$lambda$n_DVPS3x-Kj3WoP_jJSRwEKFeD8(Lcom/veil/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->hideReceiptNow()V

    return-void
.end method

.method public static synthetic $r8$lambda$v26oDf2k8dzQAmxIBSD9-F-c9t0(Lcom/veil/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->enterBackgroundMode()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetallControls(Lcom/veil/rear/StaticView;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/StaticView;->allControls:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetarmedControl(Lcom/veil/rear/StaticView;)Lcom/veil/rear/StaticView$Ctl;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdockPage(Lcom/veil/rear/StaticView;)I
    .locals 0

    iget p0, p0, Lcom/veil/rear/StaticView;->dockPage:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpanel(Lcom/veil/rear/StaticView;)Lcom/veil/rear/Panel;
    .locals 0

    iget-object p0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrem(Lcom/veil/rear/StaticView;)F
    .locals 0

    iget p0, p0, Lcom/veil/rear/StaticView;->rem:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fputdockPage(Lcom/veil/rear/StaticView;I)V
    .locals 0

    iput p1, p0, Lcom/veil/rear/StaticView;->dockPage:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mbuildDock(Lcom/veil/rear/StaticView;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->buildDock(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcancelControlConfirmation(Lcom/veil/rear/StaticView;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdrawDockPage(Lcom/veil/rear/StaticView;III)Landroid/graphics/Bitmap;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/veil/rear/StaticView;->drawDockPage(III)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$miconHalf(Lcom/veil/rear/StaticView;)F
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->iconHalf()F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mpageCount(Lcom/veil/rear/StaticView;)I
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->pageCount()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mpress(Lcom/veil/rear/StaticView;Lcom/veil/rear/StaticView$Ctl;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->press(Lcom/veil/rear/StaticView$Ctl;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowControlConfirmation(Lcom/veil/rear/StaticView;Lcom/veil/rear/StaticView$Ctl;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->showControlConfirmation(Lcom/veil/rear/StaticView$Ctl;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 679
    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/veil/rear/StaticView;->BOX:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3ecccccd    # 0.4f
        0x3ecccccd    # 0.4f
        0x3f5eb852    # 0.87f
        0x3f333333    # 0.7f
    .end array-data
.end method

.method constructor <init>(Landroid/app/Activity;Lcom/veil/rear/Panel;)V
    .locals 19

    .line 70
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 63
    new-instance v3, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda7;-><init>(Lcom/veil/rear/StaticView;)V

    iput-object v3, v0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    .line 65
    const-string v3, ""

    iput-object v3, v0, Lcom/veil/rear/StaticView;->shownFacts:Ljava/lang/String;

    .line 561
    new-instance v4, Lcom/veil/rear/CarWidgetCharge;

    invoke-direct {v4}, Lcom/veil/rear/CarWidgetCharge;-><init>()V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->charge:Lcom/veil/rear/CarWidgetCharge;

    .line 562
    iput-object v3, v0, Lcom/veil/rear/StaticView;->chargeApp:Ljava/lang/String;

    .line 568
    iput-object v3, v0, Lcom/veil/rear/StaticView;->lastNote:Ljava/lang/String;

    .line 571
    const/high16 v4, -0x40800000    # -1.0f

    iput v4, v0, Lcom/veil/rear/StaticView;->chargeLevel:F

    iput v4, v0, Lcom/veil/rear/StaticView;->gauge:F

    .line 817
    const-string v4, "\u6b63\u5728\u8bfb\u53d6\u5c0f\u7ec4\u4ef6\u2026"

    iput-object v4, v0, Lcom/veil/rear/StaticView;->problem:Ljava/lang/String;

    .line 838
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->allControls:Ljava/util/List;

    .line 915
    new-instance v4, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda11;

    invoke-direct {v4, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda11;-><init>(Lcom/veil/rear/StaticView;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->hideReceipt:Ljava/lang/Runnable;

    .line 925
    new-instance v4, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda12;

    invoke-direct {v4, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda12;-><init>(Lcom/veil/rear/StaticView;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->expireControl:Ljava/lang/Runnable;

    .line 71
    iput-object v2, v0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    .line 72
    invoke-static/range {p1 .. p1}, Lcom/veil/rear/Panel;->rearFit(Landroid/content/Context;)Lcom/veil/rear/RearFit;

    move-result-object v4

    iput-object v4, v0, Lcom/veil/rear/StaticView;->fit:Lcom/veil/rear/RearFit;

    .line 73
    iget-object v4, v0, Lcom/veil/rear/StaticView;->fit:Lcom/veil/rear/RearFit;

    invoke-virtual {v4}, Lcom/veil/rear/RearFit;->rem()F

    move-result v4

    iput v4, v0, Lcom/veil/rear/StaticView;->rem:F

    .line 74
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lcom/veil/rear/StaticView;->setClickable(Z)V

    .line 75
    const/high16 v5, -0x1000000

    invoke-virtual {v0, v5}, Lcom/veil/rear/StaticView;->setBackgroundColor(I)V

    .line 76
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    .line 77
    iget-object v6, v0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 78
    iget-object v6, v0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v7}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    .line 80
    iget-object v6, v0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 81
    iget-object v6, v0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    new-instance v7, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda13;

    invoke-direct {v7, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda13;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 84
    iget-object v6, v0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v7}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 87
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v10, -0x74000000

    const/4 v11, 0x0

    filled-new-array {v10, v11}, [I

    move-result-object v10

    invoke-direct {v7, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 88
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-direct {v7, v8, v11, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v6, v7}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 90
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v12, -0x48000000

    filled-new-array {v11, v12}, [I

    move-result-object v12

    invoke-direct {v9, v10, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v7, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 91
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v10, 0x50

    invoke-direct {v9, v8, v11, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v7, v9}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    new-instance v9, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda14;

    invoke-direct {v9, v0, v6, v7}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda14;-><init>(Lcom/veil/rear/StaticView;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v0, v9}, Lcom/veil/rear/StaticView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 101
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    .line 102
    iget-object v6, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 103
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 104
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 105
    const-string v7, "--"

    const v9, 0x4039999a    # 2.9f

    invoke-direct {v0, v1, v7, v9}, Lcom/veil/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    .line 106
    iget-object v7, v0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/16 v12, 0x1f4

    invoke-static {v9, v12, v11}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 107
    iget-object v7, v0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 108
    iget-object v7, v0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    const v9, -0x435c28f6    # -0.02f

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 109
    const-string v7, "km"

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v7, v9}, Lcom/veil/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/veil/rear/StaticView;->unit:Landroid/widget/TextView;

    .line 110
    iget-object v7, v0, Lcom/veil/rear/StaticView;->unit:Landroid/widget/TextView;

    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    const v14, 0x3e99999a    # 0.3f

    mul-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    iget v15, v0, Lcom/veil/rear/StaticView;->rem:F

    const/high16 v16, 0x3e800000    # 0.25f

    mul-float v15, v15, v16

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-virtual {v7, v13, v11, v11, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 111
    iget-object v7, v0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 112
    iget-object v7, v0, Lcom/veil/rear/StaticView;->unit:Landroid/widget/TextView;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    iget-object v7, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v13, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    .line 115
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 116
    const v13, 0x40ffffff    # 7.9999995f

    invoke-virtual {v6, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 117
    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    const v17, 0x3dcccccd    # 0.1f

    mul-float v13, v13, v17

    invoke-virtual {v6, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 118
    const v13, -0xda3695

    invoke-virtual {v7, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 119
    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float v13, v13, v17

    invoke-virtual {v7, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 120
    iget-object v13, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    invoke-virtual {v13, v6}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 121
    iget-object v6, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 122
    iget-object v6, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    new-instance v13, Landroid/graphics/drawable/ClipDrawable;

    const v9, 0x800003

    invoke-direct {v13, v7, v9, v4}, Landroid/graphics/drawable/ClipDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V

    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 123
    iget-object v6, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 124
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const v9, 0x40cccccd    # 6.4f

    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v13, v9

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v9

    const v13, 0x3e4ccccd    # 0.2f

    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v5, v13

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v6, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 125
    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float v5, v5, v16

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 126
    iget-object v5, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    invoke-virtual {v5, v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    .line 128
    iget-object v5, v0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 129
    iget-object v5, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    const v5, 0x3f59999a    # 0.85f

    invoke-direct {v0, v1, v3, v5}, Lcom/veil/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    .line 131
    iget-object v5, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    const v6, -0xb41f76    # -2.7099916E38f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    iget-object v5, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v6, v12, v11}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 133
    iget-object v5, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    iget v6, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v6, v14

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v11, v6, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 134
    iget-object v5, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 135
    iget-object v5, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    const v5, 0x3f1eb852    # 0.62f

    invoke-direct {v0, v1, v3, v5}, Lcom/veil/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    .line 137
    iget-object v5, v0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    iget v6, v0, Lcom/veil/rear/StaticView;->rem:F

    const v9, 0x3eb33333    # 0.35f

    mul-float/2addr v6, v9

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget v12, v0, Lcom/veil/rear/StaticView;->rem:F

    const v13, 0x3f19999a    # 0.6f

    mul-float/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v5, v11, v6, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 138
    iget-object v5, v0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    iget v6, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float v6, v6, v16

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 139
    iget-object v5, v0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    new-instance v6, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda15;

    invoke-direct {v6, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda15;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    iget-object v5, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    iget-object v5, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v12, 0x800033

    invoke-direct {v6, v15, v15, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v5, v6}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    new-instance v5, Lcom/veil/rear/RearClock;

    invoke-direct {v5, v1, v2}, Lcom/veil/rear/RearClock;-><init>(Landroid/content/Context;Lcom/veil/rear/Panel;)V

    iput-object v5, v0, Lcom/veil/rear/StaticView;->clock:Landroid/widget/TextView;

    .line 144
    iget-object v5, v0, Lcom/veil/rear/StaticView;->clock:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v12, 0x800035

    invoke-direct {v6, v15, v15, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v5, v6}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    const v5, 0x3f933333    # 1.15f

    invoke-direct {v0, v1, v3, v5}, Lcom/veil/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    .line 147
    iget-object v6, v0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 148
    iget-object v6, v0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    iget v12, v0, Lcom/veil/rear/StaticView;->rem:F

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    const/high16 v14, 0x3f000000    # 0.5f

    mul-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v4, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v4, v14

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v6, v12, v13, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 149
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 150
    const/high16 v5, -0x34000000    # -3.3554432E7f

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 151
    const v5, 0x3fb33333    # 1.4f

    iget v6, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v6, v5

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 152
    iget-object v5, v0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 153
    iget-object v4, v0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 154
    iget-object v4, v0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x11

    invoke-direct {v5, v15, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v5}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    new-instance v4, Lcom/veil/rear/StaticView$1;

    invoke-direct {v4, v0, v1}, Lcom/veil/rear/StaticView$1;-><init>(Lcom/veil/rear/StaticView;Landroid/content/Context;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    .line 242
    iget-object v4, v0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const v12, 0x409ccccd    # 4.9f

    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v13, v12

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-direct {v5, v8, v12, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v5}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    const v4, 0x3f99999a    # 1.2f

    invoke-direct {v0, v1, v3, v4}, Lcom/veil/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    .line 245
    iget-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 246
    iget-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    const v5, -0x33000001    # -1.3421772E8f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 247
    iget-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 248
    iget-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v10, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v10, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v4, v11, v5, v11, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 249
    iget-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v5, v14

    const/4 v9, 0x0

    const/high16 v10, -0x1000000

    invoke-virtual {v4, v5, v9, v9, v10}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 250
    iget-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v15, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v5}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    .line 254
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 255
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v10, v0, Lcom/veil/rear/StaticView;->rem:F

    const v12, 0x3f4ccccd    # 0.8f

    mul-float/2addr v10, v12

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    iget v14, v0, Lcom/veil/rear/StaticView;->rem:F

    const v18, 0x3f19999a    # 0.6f

    mul-float v14, v14, v18

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-virtual {v4, v5, v10, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 256
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 257
    const v5, -0xfd9d9da

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 258
    iget v10, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v10, v12

    invoke-virtual {v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 259
    iget-object v10, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 260
    const/high16 v4, 0x3f400000    # 0.75f

    invoke-direct {v0, v1, v3, v4}, Lcom/veil/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    .line 261
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    iget v10, v0, Lcom/veil/rear/StaticView;->rem:F

    const v13, 0x3f947ae1    # 1.16f

    mul-float/2addr v10, v13

    const/high16 v13, 0x42000000    # 32.0f

    invoke-static {v13, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual {v4, v11, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 262
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 263
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    const/4 v10, 0x4

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 264
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 265
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    .line 266
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    const v10, 0x800005

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 267
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 269
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    new-instance v10, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda16;

    invoke-direct {v10}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda16;-><init>()V

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x42280000    # 42.0f

    iget v14, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v14, v13

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-direct {v10, v13, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v10}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    .line 274
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/high16 v10, -0x67000000

    invoke-virtual {v4, v10}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 275
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/4 v10, 0x1

    invoke-virtual {v4, v10}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 276
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    new-instance v10, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda17;

    invoke-direct {v10, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda17;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {v4, v10}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 277
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    .line 278
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const/4 v10, 0x1

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 279
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const v10, 0x3f866666    # 1.05f

    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v13, v10

    .line 280
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v10

    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    const/high16 v14, 0x3f800000    # 1.0f

    mul-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const v14, 0x3f866666    # 1.05f

    iget v7, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v7, v14

    .line 281
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget v14, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v14, v12

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 279
    invoke-virtual {v4, v10, v13, v7, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 282
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 283
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 284
    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    const/high16 v7, 0x3f800000    # 1.0f

    mul-float/2addr v5, v7

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 285
    iget-object v5, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 286
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 287
    const v4, 0x3f666666    # 0.9f

    invoke-direct {v0, v1, v3, v4}, Lcom/veil/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    .line 288
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 289
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 290
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 291
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    iget v4, v0, Lcom/veil/rear/StaticView;->rem:F

    const v5, 0x3f947ae1    # 1.16f

    mul-float/2addr v4, v5

    const/high16 v5, 0x42000000    # 32.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v11, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 292
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 293
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const v4, 0x3f933333    # 1.15f

    invoke-virtual {v3, v9, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 294
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const v4, 0x3f333333    # 0.7f

    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v11, v11, v11, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 295
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 296
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/veil/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    .line 297
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 298
    const v3, 0x40666666    # 3.6f

    iget v4, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/16 v4, 0x58

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 299
    new-instance v4, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda12;

    invoke-direct {v4, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda12;-><init>(Lcom/veil/rear/StaticView;)V

    const-string v5, "\u53d6\u6d88"

    const v7, -0xc4c4c1

    invoke-direct {v0, v5, v7, v8, v4}, Lcom/veil/rear/StaticView;->confirmationButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCancel:Landroid/widget/TextView;

    .line 301
    invoke-static/range {p1 .. p1}, Lcom/veil/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-static/range {p1 .. p1}, Lcom/veil/rear/AppTheme;->onAccent(Landroid/content/Context;)I

    move-result v5

    new-instance v7, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda18;

    invoke-direct {v7, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda18;-><init>(Lcom/veil/rear/StaticView;)V

    const-string v9, "\u786e\u8ba4"

    invoke-direct {v0, v9, v4, v5, v7}, Lcom/veil/rear/StaticView;->confirmationButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/veil/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    .line 303
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v11, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 304
    const v5, 0x3ee66666    # 0.45f

    iget v7, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 305
    iget-object v5, v0, Lcom/veil/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/veil/rear/StaticView;->confirmationCancel:Landroid/widget/TextView;

    invoke-virtual {v5, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 306
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/veil/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v11, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 309
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v7, 0x42200000    # 40.0f

    iget v9, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v9, v7

    .line 310
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-direct {v5, v7, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 309
    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 312
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    new-instance v3, Lcom/veil/rear/BackgroundPicker;

    invoke-direct {v3, v1}, Lcom/veil/rear/BackgroundPicker;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    .line 315
    iget-object v1, v0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    new-instance v3, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda8;

    invoke-direct {v3, v2}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda8;-><init>(Lcom/veil/rear/Panel;)V

    invoke-virtual {v1, v3}, Lcom/veil/rear/BackgroundPicker;->setListener(Lcom/veil/rear/BackgroundPicker$Listener;)V

    .line 318
    iget-object v1, v0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 320
    new-instance v1, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda9;

    invoke-direct {v1, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda9;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {v0, v1}, Lcom/veil/rear/StaticView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 335
    invoke-direct/range {p0 .. p0}, Lcom/veil/rear/StaticView;->layoutChrome()V

    .line 336
    new-instance v1, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda10;

    invoke-direct {v1, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda10;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {v0, v1}, Lcom/veil/rear/StaticView;->post(Ljava/lang/Runnable;)Z

    .line 337
    invoke-virtual/range {p0 .. p0}, Lcom/veil/rear/StaticView;->reload()V

    .line 338
    return-void
.end method

.method private answerForUser(Ljava/lang/String;)Z
    .locals 10

    .line 802
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 803
    iget-object v2, p0, Lcom/veil/rear/StaticView;->answeredTitle:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    iget-wide v4, p0, Lcom/veil/rear/StaticView;->answeredAt:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0xfa0

    cmp-long v2, v4, v6

    if-gez v2, :cond_0

    return v3

    .line 804
    :cond_0
    iget-object v2, p0, Lcom/veil/rear/StaticView;->approvedPkg:Ljava/lang/String;

    .line 805
    const/4 v4, 0x0

    if-nez v2, :cond_1

    return v4

    .line 806
    :cond_1
    iget-object v5, p0, Lcom/veil/rear/StaticView;->shownPrompt:Ljava/lang/String;

    if-nez v5, :cond_2

    iget-wide v5, p0, Lcom/veil/rear/StaticView;->approvedAt:J

    sub-long v5, v0, v5

    const-wide/16 v7, 0x2710

    cmp-long v5, v5, v7

    if-gez v5, :cond_2

    iget-object v5, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v5}, Lcom/veil/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v3

    goto :goto_0

    :cond_2
    move v2, v4

    .line 807
    :goto_0
    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v2, p1, v3}, Lcom/veil/rear/Panel;->answerWidget(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    move v2, v3

    goto :goto_1

    :cond_3
    move v2, v4

    .line 808
    :goto_1
    const/4 v5, 0x0

    iput-object v5, p0, Lcom/veil/rear/StaticView;->approvedPkg:Ljava/lang/String;

    .line 809
    iget-wide v5, p0, Lcom/veil/rear/StaticView;->approvedAt:J

    sub-long v5, v0, v5

    iget-object v7, p0, Lcom/veil/rear/StaticView;->shownPrompt:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\" after "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms, shown="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", answered="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "VeilConfirm"

    invoke-static {v6, v5}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 810
    if-nez v2, :cond_4

    return v4

    .line 811
    :cond_4
    iput-object p1, p0, Lcom/veil/rear/StaticView;->answeredTitle:Ljava/lang/String;

    .line 812
    iput-wide v0, p0, Lcom/veil/rear/StaticView;->answeredAt:J

    .line 813
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 814
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p1, "\u5df2\u786e\u8ba4"

    goto :goto_2

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u786e\u8ba4\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2
    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 815
    return v3
.end method

.method private applyColors()V
    .locals 7

    .line 703
    nop

    .line 704
    nop

    .line 705
    nop

    .line 706
    iget-object v0, p0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 707
    iget-object v0, p0, Lcom/veil/rear/StaticView;->unit:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 708
    const/4 v0, 0x0

    move v2, v0

    :goto_0
    iget-object v3, p0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 709
    iget-object v3, p0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 710
    move v4, v0

    :goto_1
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 711
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 712
    const v6, -0x4c000001

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 713
    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setCompoundDrawableTintList(Landroid/content/res/ColorStateList;)V

    .line 710
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 708
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 716
    :cond_1
    iget-object v2, p0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    const v3, -0x66000001

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 717
    iget-object v2, p0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    iget-boolean v4, p0, Lcom/veil/rear/StaticView;->green:Z

    if-eqz v4, :cond_2

    const v4, -0xd000001

    goto :goto_2

    :cond_2
    const v4, -0xb41f76    # -2.7099916E38f

    :goto_2
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 718
    iget-object v2, p0, Lcom/veil/rear/StaticView;->clock:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 719
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "ic_refresh"

    invoke-virtual {p0, v2}, Lcom/veil/rear/StaticView;->icon(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 720
    if-eqz v1, :cond_3

    .line 721
    const/high16 v2, 0x3f400000    # 0.75f

    iget v4, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 722
    invoke-virtual {v1, v0, v0, v2, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 723
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 725
    :cond_3
    iget-object v2, p0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 726
    nop

    :goto_3
    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_4

    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 727
    :cond_4
    return-void
.end method

.method private approve(Z)V
    .locals 2

    .line 797
    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/veil/rear/StaticView;->approvedPkg:Ljava/lang/String;

    .line 798
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/veil/rear/StaticView;->approvedAt:J

    .line 799
    return-void
.end method

.method private static blank(Ljava/lang/String;)Z
    .locals 1

    .line 764
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "([-\u2014\u2013]+\\s*(km|\u516c\u91cc|L|%|\u2103|\u00b0C)?)?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private buildDock(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/veil/rear/CarWidgetButtons$Button;",
            ">;)V"
        }
    .end annotation

    .line 842
    iput-object p1, p0, Lcom/veil/rear/StaticView;->allControls:Ljava/util/List;

    .line 843
    iget v0, p0, Lcom/veil/rear/StaticView;->dockPage:I

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->pageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/veil/rear/StaticView;->dockPage:I

    .line 844
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/veil/rear/StaticView;->dockPage:I

    const/4 v2, 0x4

    mul-int/2addr v1, v2

    sub-int/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 845
    const/4 v1, 0x0

    move v3, v1

    :goto_0
    if-ge v3, v0, :cond_2

    .line 846
    iget-object v4, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_0

    iget-object v4, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/veil/rear/StaticView$Ctl;

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 847
    :goto_1
    if-nez v4, :cond_1

    .line 848
    new-instance v4, Lcom/veil/rear/StaticView$Ctl;

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, p0, v5}, Lcom/veil/rear/StaticView$Ctl;-><init>(Lcom/veil/rear/StaticView;Landroid/content/Context;)V

    .line 849
    iget-object v5, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 851
    :cond_1
    iget v5, p0, Lcom/veil/rear/StaticView;->dockPage:I

    mul-int/2addr v5, v2

    add-int/2addr v5, v3

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/veil/rear/CarWidgetButtons$Button;

    invoke-virtual {v4, v5}, Lcom/veil/rear/StaticView$Ctl;->set(Lcom/veil/rear/CarWidgetButtons$Button;)V

    .line 845
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 853
    :cond_2
    :goto_2
    iget-object p1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-le p1, v0, :cond_4

    .line 854
    iget-object p1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/veil/rear/StaticView$Ctl;

    .line 855
    iget-object v1, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    if-ne v1, p1, :cond_3

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    .line 856
    :cond_3
    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 857
    goto :goto_2

    .line 858
    :cond_4
    iget-object p1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->invalidate()V

    .line 859
    return-void
.end method

.method private cancelControlConfirmation()V
    .locals 2

    .line 928
    iget-object v0, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    invoke-virtual {v0}, Lcom/veil/rear/StaticView$Ctl;->invalidate()V

    .line 929
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    .line 930
    iget-object v0, p0, Lcom/veil/rear/StaticView;->expireControl:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 931
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 932
    return-void
.end method

.method private confirmArmedControl()V
    .locals 1

    .line 955
    iget-object v0, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    .line 956
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    .line 957
    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/veil/rear/StaticView;->press(Lcom/veil/rear/StaticView$Ctl;)V

    .line 958
    :cond_0
    return-void
.end method

.method private confirmationButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 2

    .line 465
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const v1, 0x3f666666    # 0.9f

    invoke-direct {p0, v0, p1, v1}, Lcom/veil/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object p1

    .line 466
    iget v0, p0, Lcom/veil/rear/StaticView;->rem:F

    const v1, 0x3f947ae1    # 1.16f

    mul-float/2addr v0, v1

    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 467
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 468
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v0, 0x1

    invoke-virtual {p1, p3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 469
    const/16 p3, 0x11

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 470
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 471
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 472
    invoke-virtual {p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 473
    const p2, 0x3f19999a    # 0.6f

    iget v0, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v0, p2

    invoke-virtual {p3, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 474
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 475
    new-instance p2, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda1;

    invoke-direct {p2, p4}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 476
    return-object p1
.end method

.method private dispatchBottomTouch(Landroid/view/MotionEvent;)V
    .locals 5

    .line 367
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 368
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    iget-object v3, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v3, v3, Lcom/veil/rear/Panel;->pinPad:Lcom/veil/rear/PinPad;

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v3, v3, Lcom/veil/rear/Panel;->pinPad:Lcom/veil/rear/PinPad;

    invoke-virtual {v3}, Lcom/veil/rear/PinPad;->asking()Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    iput-boolean v3, p0, Lcom/veil/rear/StaticView;->bottomTouchOnPin:Z

    .line 369
    :cond_1
    iget-boolean v3, p0, Lcom/veil/rear/StaticView;->bottomTouchOnPin:Z

    if-eqz v3, :cond_2

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->pinPad:Lcom/veil/rear/PinPad;

    invoke-virtual {v0, p1}, Lcom/veil/rear/PinPad;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    return-void

    .line 371
    :cond_2
    iget-boolean v3, p0, Lcom/veil/rear/StaticView;->bottomTouchOnDock:Z

    if-nez v3, :cond_4

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->isShown()Z

    move-result v3

    if-nez v3, :cond_4

    .line 372
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->video:Lcom/veil/rear/CastGpuView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->staticView:Lcom/veil/rear/StaticView;

    if-ne v0, p0, :cond_3

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v1, v1, Lcom/veil/rear/Panel;->video:Lcom/veil/rear/CastGpuView;

    invoke-virtual {v0, v1, p1}, Lcom/veil/rear/Panel;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 373
    :cond_3
    return-void

    .line 375
    :cond_4
    if-nez v0, :cond_6

    .line 376
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->isShown()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    .line 377
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    .line 378
    invoke-virtual {v3}, Lcom/veil/rear/BackgroundPicker;->isOpen()Z

    move-result v3

    if-nez v3, :cond_5

    .line 379
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getRight()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_5

    .line 380
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getTop()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_5

    move v3, v1

    goto :goto_1

    :cond_5
    move v3, v2

    :goto_1
    iput-boolean v3, p0, Lcom/veil/rear/StaticView;->bottomTouchOnDock:Z

    .line 382
    :cond_6
    iget-boolean v3, p0, Lcom/veil/rear/StaticView;->bottomTouchOnDock:Z

    if-nez v3, :cond_7

    return-void

    .line 383
    :cond_7
    iget-object v3, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getTop()I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    invoke-virtual {p1, v3, v4}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 384
    iget-object v3, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 385
    const/4 p1, 0x3

    if-eq v0, p1, :cond_8

    if-ne v0, v1, :cond_9

    :cond_8
    iput-boolean v2, p0, Lcom/veil/rear/StaticView;->bottomTouchOnDock:Z

    .line 386
    :cond_9
    return-void
.end method

.method private drawDockPage(III)Landroid/graphics/Bitmap;
    .locals 17

    .line 863
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    if-lez v1, :cond_3

    if-gtz v2, :cond_0

    goto :goto_2

    .line 864
    :cond_0
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 865
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 866
    iget-object v4, v0, Lcom/veil/rear/StaticView;->allControls:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x4

    mul-int/lit8 v11, p1, 0x4

    sub-int/2addr v4, v11

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 867
    const/4 v13, 0x0

    move v4, v13

    :goto_0
    if-ge v4, v12, :cond_2

    .line 868
    mul-int v5, v1, v4

    div-int/2addr v5, v12

    add-int/lit8 v14, v4, 0x1

    mul-int v6, v1, v14

    div-int/2addr v6, v12

    .line 869
    new-instance v15, Lcom/veil/rear/StaticView$Ctl;

    invoke-virtual/range {p0 .. p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v15, v0, v7}, Lcom/veil/rear/StaticView$Ctl;-><init>(Lcom/veil/rear/StaticView;Landroid/content/Context;)V

    .line 870
    iget-object v7, v0, Lcom/veil/rear/StaticView;->allControls:Ljava/util/List;

    add-int/2addr v4, v11

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/veil/rear/CarWidgetButtons$Button;

    invoke-virtual {v15, v4}, Lcom/veil/rear/StaticView$Ctl;->set(Lcom/veil/rear/CarWidgetButtons$Button;)V

    .line 871
    sub-int v4, v6, v5

    invoke-virtual {v15, v13, v13, v4, v2}, Lcom/veil/rear/StaticView$Ctl;->layout(IIII)V

    .line 872
    int-to-float v9, v5

    int-to-float v7, v6

    int-to-float v8, v2

    iget-boolean v4, v15, Lcom/veil/rear/StaticView$Ctl;->available:Z

    if-eqz v4, :cond_1

    const/16 v4, 0xff

    goto :goto_1

    :cond_1
    const/16 v4, 0x59

    :goto_1
    move/from16 v16, v4

    const/4 v6, 0x0

    move-object v4, v10

    move v5, v9

    move v13, v9

    move/from16 v9, v16

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    move-result v4

    .line 873
    const/4 v5, 0x0

    invoke-virtual {v10, v13, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 874
    invoke-virtual {v15, v10}, Lcom/veil/rear/StaticView$Ctl;->draw(Landroid/graphics/Canvas;)V

    .line 875
    invoke-virtual {v10, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 867
    move v4, v14

    const/4 v13, 0x0

    goto :goto_0

    .line 877
    :cond_2
    return-object v3

    .line 863
    :cond_3
    :goto_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private enterBackgroundMode()V
    .locals 3

    .line 401
    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    if-nez v0, :cond_0

    return-void

    .line 402
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    .line 403
    iget-object v0, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "open current="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LynkPicker"

    invoke-static {v1, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->performHapticFeedback(I)Z

    .line 405
    iget-object v0, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    invoke-virtual {v0, v1}, Lcom/veil/rear/BackgroundPicker;->open(Lcom/veil/rear/SideBackground;)V

    .line 406
    return-void
.end method

.method private hideReceiptNow()V
    .locals 2

    .line 917
    iget-object v0, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private iconHalf()F
    .locals 3

    .line 493
    sget-boolean v0, Lcom/veil/rear/License;->unlocked:Z

    const/16 v1, 0x64

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "iconScale"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 494
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/StaticView;->fit:Lcom/veil/rear/RearFit;

    invoke-virtual {v0}, Lcom/veil/rear/RearFit;->icon()F

    move-result v0

    const v2, 0x4049999a    # 3.15f

    mul-float/2addr v0, v2

    iget v2, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    int-to-float v1, v1

    mul-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private inBackgroundGestureZone(FF)Z
    .locals 7

    .line 389
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    .line 390
    invoke-virtual {v0}, Lcom/veil/rear/BackgroundPicker;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 391
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLeft()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getRight()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    .line 392
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTop()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, p2, v0

    if-gez v0, :cond_1

    return v1

    .line 393
    :cond_1
    iget v0, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 394
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v2

    iget v4, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    sub-int/2addr v2, v4

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    .line 395
    iget v3, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3e2e147b    # 0.17f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 396
    iget v4, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    int-to-float v4, v4

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f3d70a4    # 0.74f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 397
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v5

    if-lez v5, :cond_2

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_2

    cmpg-float p1, p1, v2

    if-gtz p1, :cond_2

    cmpl-float p1, p2, v3

    if-ltz p1, :cond_2

    cmpg-float p1, p2, v4

    if-gtz p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    .line 390
    :cond_3
    :goto_0
    return v1
.end method

.method static synthetic lambda$confirmationButton$10(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 475
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$new$1(Landroid/view/View;ILandroid/view/View;)V
    .locals 4

    .line 96
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    int-to-float p1, p1

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0x30

    const/4 v3, -0x1

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v0, 0x50

    invoke-direct {p0, v3, p1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    return-void
.end method

.method static synthetic lambda$new$4(Landroid/view/View;)V
    .locals 0

    .line 269
    return-void
.end method

.method static synthetic lambda$new$6(Lcom/veil/rear/Panel;Lcom/veil/rear/SideBackground;)V
    .locals 0

    .line 316
    invoke-virtual {p0, p1}, Lcom/veil/rear/Panel;->selectBackground(Lcom/veil/rear/SideBackground;)V

    .line 317
    return-void
.end method

.method static synthetic lambda$popupButton$12(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 903
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$startGestureLayer$9()V
    .locals 0

    .line 354
    return-void
.end method

.method private layoutBackCard(Landroid/view/View;F)V
    .locals 6

    .line 536
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getHeight()I

    move-result v0

    if-lez v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v0, :cond_0

    goto :goto_0

    .line 537
    :cond_0
    const v0, 0x3ed70a3d    # 0.42f

    iget v1, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v1, 0xa

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 538
    iget v1, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    add-int/2addr v1, v0

    iget v2, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    add-int/2addr v2, v0

    .line 539
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v0

    sub-int/2addr v0, v1

    sub-int/2addr v0, v2

    const/4 v3, 0x1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 540
    int-to-float v4, v0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    mul-float/2addr v4, p2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 541
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 542
    iput p2, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 543
    const/4 v4, -0x2

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 544
    const/16 v4, 0x13

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 545
    sub-int/2addr v0, p2

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v1, v0

    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 546
    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 547
    iget p2, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    iput p2, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 548
    iget p2, p0, Lcom/veil/rear/StaticView;->cutoutBottom:I

    iput p2, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 549
    invoke-virtual {p1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 550
    return-void

    .line 536
    :cond_1
    :goto_0
    return-void
.end method

.method private layoutChrome()V
    .locals 8

    .line 501
    iget v0, p0, Lcom/veil/rear/StaticView;->safeLeft:I

    iget v1, p0, Lcom/veil/rear/StaticView;->rem:F

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/veil/rear/StaticView;->safeTop:I

    iget v3, p0, Lcom/veil/rear/StaticView;->rem:F

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v1, v3

    .line 502
    iget v3, p0, Lcom/veil/rear/StaticView;->safeRight:I

    iget v5, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v3, v2

    .line 503
    iget-object v2, p0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 504
    iget v5, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/2addr v4, v0

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 505
    const v4, 0x3e99999a    # 0.3f

    iget v5, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/2addr v1, v4

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 506
    iget-object v1, p0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 510
    iget-object v1, p0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 511
    const/4 v2, -0x1

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 512
    const/16 v2, 0x10

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 513
    iget v2, p0, Lcom/veil/rear/StaticView;->safeLeft:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 514
    iget v2, p0, Lcom/veil/rear/StaticView;->safeRight:I

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 515
    iget-object v2, p0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 516
    const/4 v1, 0x2

    new-array v2, v1, [Landroid/view/View;

    iget-object v4, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    const/4 v5, 0x0

    aput-object v4, v2, v5

    const/4 v4, 0x1

    iget-object v6, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    aput-object v6, v2, v4

    :goto_0
    if-ge v5, v1, :cond_0

    aget-object v4, v2, v5

    .line 517
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 518
    iget v7, p0, Lcom/veil/rear/StaticView;->safeLeft:I

    div-int/2addr v7, v1

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 519
    iget v7, p0, Lcom/veil/rear/StaticView;->safeRight:I

    div-int/2addr v7, v1

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 520
    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 516
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 522
    :cond_0
    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 524
    const v2, 0x408b3333    # 4.35f

    iget v4, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v4, v2

    const v2, 0x4020f5c3    # 2.515f

    iget v5, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v5, v2

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->iconHalf()F

    move-result v2

    add-float/2addr v5, v2

    const/high16 v2, 0x40800000    # 4.0f

    add-float/2addr v5, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 525
    iget-object v2, p0, Lcom/veil/rear/StaticView;->fit:Lcom/veil/rear/RearFit;

    invoke-virtual {v2}, Lcom/veil/rear/RearFit;->dockSide()F

    move-result v2

    const v4, 0x3e4ccccd    # 0.2f

    add-float/2addr v2, v4

    iget v4, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v0, v2

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 527
    iget-object v0, p0, Lcom/veil/rear/StaticView;->fit:Lcom/veil/rear/RearFit;

    invoke-virtual {v0}, Lcom/veil/rear/RearFit;->dockSide()F

    move-result v0

    const v2, 0x3f99999a    # 1.2f

    add-float/2addr v0, v2

    iget v2, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v3, v0

    const/16 v0, 0x42

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 528
    iget v0, p0, Lcom/veil/rear/StaticView;->safeBottom:I

    iget-object v2, p0, Lcom/veil/rear/StaticView;->fit:Lcom/veil/rear/RearFit;

    invoke-virtual {v2}, Lcom/veil/rear/RearFit;->dockUp()F

    move-result v2

    const v3, 0x3f733333    # 0.95f

    add-float/2addr v2, v3

    iget v3, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v0, v2

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 529
    iget-object v0, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const v1, 0x3f6b851f    # 0.92f

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/StaticView;->layoutBackCard(Landroid/view/View;F)V

    .line 531
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const v1, 0x3f75c28f    # 0.96f

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/StaticView;->layoutBackCard(Landroid/view/View;F)V

    .line 532
    return-void
.end method

.method private mirrored()Z
    .locals 3

    .line 1115
    sget-boolean v0, Lcom/veil/rear/License;->unlocked:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "sideMirror"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private pageCount()I
    .locals 2

    .line 840
    iget-object v0, p0, Lcom/veil/rear/StaticView;->allControls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x4

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private popupButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .locals 5

    .line 895
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-direct {p0, v0, p1, v1}, Lcom/veil/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object p1

    .line 896
    iget v0, p0, Lcom/veil/rear/StaticView;->rem:F

    const v1, 0x3f947ae1    # 1.16f

    mul-float/2addr v0, v1

    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 897
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 898
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 899
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 900
    const v0, 0x40333333    # 2.8f

    iget v1, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v1, 0x4c

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 901
    iget v0, p0, Lcom/veil/rear/StaticView;->rem:F

    const v1, 0x3f333333    # 0.7f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v2, p0, Lcom/veil/rear/StaticView;->rem:F

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v4, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v4, v1

    .line 902
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v4, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 901
    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 903
    new-instance v0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 904
    return-object p1
.end method

.method private prepareOfficial()V
    .locals 3

    .line 642
    iget-object v0, p0, Lcom/veil/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/veil/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->mirrored()Z

    move-result v2

    invoke-static {v0, v2}, Lcom/veil/rear/StaticView;->profileOf(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/veil/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    .line 643
    iget-object v0, p0, Lcom/veil/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/veil/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    iget-boolean v1, p0, Lcom/veil/rear/StaticView;->green:Z

    invoke-static {v0, v1}, Lcom/veil/rear/Backlight;->shade(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    :goto_1
    iput-object v1, p0, Lcom/veil/rear/StaticView;->officialBacklit:Landroid/graphics/Bitmap;

    .line 644
    return-void
.end method

.method private press(Lcom/veil/rear/StaticView$Ctl;)V
    .locals 6

    .line 961
    invoke-virtual {p1}, Lcom/veil/rear/StaticView$Ctl;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/veil/rear/StaticView$Ctl;->isShown()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lcom/veil/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lcom/veil/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_2

    iget-boolean v0, p1, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 962
    :cond_0
    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Lcom/veil/rear/StaticView$Ctl;->performHapticFeedback(I)Z

    .line 963
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/veil/rear/StaticView$Ctl;->pending(Z)V

    .line 964
    iput-boolean v0, p1, Lcom/veil/rear/StaticView$Ctl;->opening:Z

    .line 965
    new-array v0, v0, [Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 966
    iget-object v1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v1}, Lcom/veil/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v1

    .line 967
    iget-object v2, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v3, p1, Lcom/veil/rear/StaticView$Ctl;->key:Ljava/lang/String;

    iget-object v4, p1, Lcom/veil/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    new-instance v5, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v0, p1, v1}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda2;-><init>(Lcom/veil/rear/StaticView;[ZLcom/veil/rear/StaticView$Ctl;Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4, v5}, Lcom/veil/rear/Panel;->pressWidget(Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/util/function/BiConsumer;)V

    .line 984
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->widgetNeedsApp()Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0, v0, v1}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda3;-><init>(Lcom/veil/rear/StaticView;[ZLjava/lang/String;)V

    const-wide/16 v0, 0x1f4

    invoke-virtual {p0, p1, v0, v1}, Lcom/veil/rear/StaticView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 985
    :cond_1
    return-void

    .line 961
    :cond_2
    :goto_0
    return-void
.end method

.method private static profileOf(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
    .locals 7

    .line 655
    invoke-static {p0}, Lcom/veil/rear/StaticView;->trim(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 656
    if-nez p1, :cond_0

    return-object v0

    .line 657
    :cond_0
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 658
    const/high16 p0, -0x40800000    # -1.0f

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v5, p0, p1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 659
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private refresh()V
    .locals 1

    .line 921
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->refreshWidget()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u6b63\u5728\u5237\u65b0\u8f66\u51b5"

    goto :goto_0

    :cond_0
    const-string v0, "\u5c0f\u7ec4\u4ef6\u73b0\u5728\u4e0d\u80fd\u5237\u65b0"

    :goto_0
    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 922
    return-void
.end method

.method private setReading(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 768
    invoke-static {p2}, Lcom/veil/rear/StaticView;->blank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 769
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 770
    return-void
.end method

.method private showCharge(Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 10

    .line 578
    iget-object v0, p0, Lcom/veil/rear/StaticView;->chargeApp:Ljava/lang/String;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v1}, Lcom/veil/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 580
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/veil/rear/StaticView;->chargeApp:Ljava/lang/String;

    .line 581
    new-instance v0, Lcom/veil/rear/CarWidgetCharge;

    invoke-direct {v0}, Lcom/veil/rear/CarWidgetCharge;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/StaticView;->charge:Lcom/veil/rear/CarWidgetCharge;

    .line 583
    :cond_0
    iput-object p1, p0, Lcom/veil/rear/StaticView;->lastNote:Ljava/lang/String;

    .line 584
    iput-object p2, p0, Lcom/veil/rear/StaticView;->chargeReadings:Lorg/json/JSONArray;

    .line 585
    iget-object v0, p0, Lcom/veil/rear/StaticView;->charge:Lcom/veil/rear/CarWidgetCharge;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/veil/rear/CarWidgetCharge;->observe(Ljava/lang/String;J)V

    .line 586
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-boolean p1, p1, Lcom/veil/rear/Panel;->chargePreview:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/veil/rear/StaticView;->charge:Lcom/veil/rear/CarWidgetCharge;

    invoke-virtual {p1}, Lcom/veil/rear/CarWidgetCharge;->charging()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move p1, v1

    goto :goto_1

    :cond_2
    :goto_0
    move p1, v0

    .line 587
    :goto_1
    iget-object v2, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-boolean v2, v2, Lcom/veil/rear/Panel;->chargePreview:Z

    if-eqz v2, :cond_3

    const-string v2, "\u5145\u7535\u4e2d \u00b7 \u9884\u89c8"

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lcom/veil/rear/StaticView;->charge:Lcom/veil/rear/CarWidgetCharge;

    invoke-virtual {v2}, Lcom/veil/rear/CarWidgetCharge;->note()Ljava/lang/String;

    move-result-object v2

    .line 588
    :goto_2
    nop

    .line 589
    const-string v3, ""

    move v4, v1

    move-object v5, v3

    :goto_3
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_5

    .line 590
    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 591
    if-eqz v6, :cond_4

    const-string v7, "icon"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "battery"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const-string v7, "text"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "[0-9]+([.][0-9]+)?\\s*[%\uff05]"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 592
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "[^0-9.]"

    invoke-virtual {v5, v6, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 589
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 594
    :cond_5
    if-eqz p1, :cond_6

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_6

    move p2, v0

    goto :goto_4

    :cond_6
    move p2, v1

    .line 595
    :goto_4
    if-eqz p2, :cond_7

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    goto :goto_5

    :cond_7
    const/high16 p2, -0x40800000    # -1.0f

    :goto_5
    iput p2, p0, Lcom/veil/rear/StaticView;->chargeLevel:F

    .line 596
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showEnergy()V

    .line 597
    iget-object p2, p0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 598
    iget-object p2, p0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8

    const/16 v2, 0x8

    goto :goto_6

    :cond_8
    move v2, v1

    :goto_6
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 599
    if-nez p1, :cond_9

    iput-boolean v1, p0, Lcom/veil/rear/StaticView;->picked:Z

    .line 600
    :cond_9
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/veil/rear/Trial;->open(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-boolean p1, p0, Lcom/veil/rear/StaticView;->picked:Z

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-boolean p1, p1, Lcom/veil/rear/Panel;->chargePreview:Z

    if-nez p1, :cond_a

    iget-object p1, p0, Lcom/veil/rear/StaticView;->charge:Lcom/veil/rear/CarWidgetCharge;

    invoke-virtual {p1}, Lcom/veil/rear/CarWidgetCharge;->charging()Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object p1, p1, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string p2, "chargeGreen"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_b

    :cond_a
    goto :goto_7

    :cond_b
    move v0, v1

    .line 601
    :goto_7
    iget-boolean p1, p0, Lcom/veil/rear/StaticView;->green:Z

    if-ne v0, p1, :cond_c

    return-void

    .line 602
    :cond_c
    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->green:Z

    .line 603
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->reload()V

    .line 604
    return-void
.end method

.method private showControlConfirmation(Lcom/veil/rear/StaticView$Ctl;)V
    .locals 4

    .line 935
    invoke-virtual {p1}, Lcom/veil/rear/StaticView$Ctl;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lcom/veil/rear/StaticView$Ctl;->available:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Lcom/veil/rear/StaticView$Ctl;->busy:Z

    if-nez v0, :cond_2

    iget-boolean v0, p1, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 936
    :cond_0
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    .line 937
    iput-object p1, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    .line 938
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/veil/rear/StaticView$Ctl;->label:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u786e\u8ba4\u6267\u884c\u8fd9\u4e2a\u64cd\u4f5c\uff1f"

    goto :goto_0

    :cond_1
    iget-object v1, p1, Lcom/veil/rear/StaticView$Ctl;->label:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u786e\u8ba4\u6267\u884c\u300c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 939
    const/high16 v0, 0x40400000    # 3.0f

    iget v1, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 940
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p1, Lcom/veil/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 941
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v0, v0}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    .line 942
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/veil/rear/StaticView$Ctl;->tint(I)Landroid/graphics/ColorFilter;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/BitmapDrawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 943
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 944
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const v1, 0x3f75c28f    # 0.96f

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/StaticView;->layoutBackCard(Landroid/view/View;F)V

    .line 945
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/veil/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 946
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/veil/rear/AppTheme;->onAccent(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 947
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 948
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 949
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->wakeForWidget()V

    .line 950
    iget-object v0, p0, Lcom/veil/rear/StaticView;->expireControl:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f40

    invoke-virtual {p0, v0, v1, v2}, Lcom/veil/rear/StaticView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 951
    invoke-virtual {p1}, Lcom/veil/rear/StaticView$Ctl;->invalidate()V

    .line 952
    return-void

    .line 935
    :cond_2
    :goto_1
    return-void
.end method

.method private showEnergy()V
    .locals 4

    .line 573
    iget v0, p0, Lcom/veil/rear/StaticView;->gauge:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/veil/rear/StaticView;->gauge:F

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/veil/rear/StaticView;->chargeLevel:F

    .line 574
    :goto_0
    cmpl-float v1, v0, v1

    if-ltz v1, :cond_1

    iget-object v2, p0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageLevel(I)V

    .line 575
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    if-ltz v1, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 576
    return-void
.end method

.method private showFacts(Lorg/json/JSONArray;)V
    .locals 12

    .line 733
    const-string v0, ""

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    .line 734
    :goto_0
    iget-object v2, p0, Lcom/veil/rear/StaticView;->shownFacts:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    .line 735
    :cond_1
    iput-object v1, p0, Lcom/veil/rear/StaticView;->shownFacts:Ljava/lang/String;

    .line 736
    iget-object v1, p0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 737
    nop

    .line 738
    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    move v3, v2

    :goto_1
    if-eqz p1, :cond_8

    const/4 v5, 0x6

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v3, v5, :cond_8

    .line 739
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 740
    if-nez v5, :cond_2

    goto/16 :goto_4

    .line 741
    :cond_2
    const/16 v6, 0x10

    const/4 v7, -0x2

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v8

    const/4 v9, 0x3

    if-ne v8, v9, :cond_4

    .line 742
    :cond_3
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v4, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 743
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 744
    const v8, 0x3e99999a    # 0.3f

    iget v9, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v9, v8

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v4, v2, v8, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 745
    iget-object v8, p0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 747
    :cond_4
    const-string v8, "icon"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    move v8, v2

    goto :goto_2

    :cond_5
    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ic_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/veil/rear/StaticView;->icon(Ljava/lang/String;)I

    move-result v8

    .line 749
    :goto_2
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v9

    check-cast v9, Landroid/app/Activity;

    if-nez v8, :cond_6

    const-string v10, "name"

    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_3

    :cond_6
    move-object v10, v0

    :goto_3
    const-string v11, "text"

    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v10, 0x3f400000    # 0.75f

    invoke-direct {p0, v9, v5, v10}, Lcom/veil/rear/StaticView;->text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v5

    .line 750
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 751
    if-eqz v8, :cond_7

    .line 752
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6, v8}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 753
    iget v8, p0, Lcom/veil/rear/StaticView;->rem:F

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iget v9, p0, Lcom/veil/rear/StaticView;->rem:F

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v6, v2, v2, v8, v9}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 754
    invoke-virtual {v5, v6, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 755
    const v6, 0x3e19999a    # 0.15f

    iget v8, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 757
    :cond_7
    const v6, 0x3f0ccccd    # 0.55f

    iget v8, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v2, v2, v6, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 758
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 738
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    .line 760
    :cond_8
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->applyColors()V

    .line 761
    return-void
.end method

.method private showHint()V
    .locals 3

    .line 830
    iget-object v0, p0, Lcom/veil/rear/StaticView;->problem:Ljava/lang/String;

    .line 831
    if-nez v0, :cond_1

    iget-object v1, p0, Lcom/veil/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/veil/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    .line 832
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->widgetHasPicture()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u6b63\u5728\u8bfb\u53d6\u539f\u5382\u8f66\u56fe\u2026"

    goto :goto_0

    :cond_0
    const-string v0, "\u8fd8\u6ca1\u6709\u9002\u914d\u8fd9\u4e2a\u5e94\u7528\u7684\u8f66\u56fe\n\u53ef\u4ee5\u5728\u624b\u673a\u4e0a\u7684 Veil \u91cc\u5bfc\u5165"

    .line 833
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 834
    iget-object v1, p0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 835
    iget-object v1, p0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    if-nez v0, :cond_2

    const/16 v2, 0x8

    :cond_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 836
    return-void
.end method

.method private showProfile()V
    .locals 4

    .line 646
    iget-object v0, p0, Lcom/veil/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/veil/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    :goto_0
    iget-object v1, p0, Lcom/veil/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/veil/rear/StaticView;->backlit:Landroid/graphics/Bitmap;

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/veil/rear/StaticView;->officialBacklit:Landroid/graphics/Bitmap;

    .line 647
    :goto_1
    iget-object v2, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    sget-object v3, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    if-ne v2, v3, :cond_2

    if-eqz v1, :cond_2

    move-object v2, v1

    goto :goto_2

    :cond_2
    move-object v2, v0

    .line 648
    :goto_2
    iget-object v3, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 649
    iget-object v3, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    goto :goto_3

    :cond_3
    const/16 v2, 0x8

    :goto_3
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 650
    iget-object v2, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {v2, v0, v1}, Lcom/veil/rear/BackgroundPicker;->setCar(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    .line 651
    return-void
.end method

.method private showPrompt(Ljava/lang/String;)V
    .locals 8

    .line 881
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    .line 882
    iput-object p1, p0, Lcom/veil/rear/StaticView;->shownPrompt:Ljava/lang/String;

    .line 883
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v1}, Lcom/veil/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u8981\u6c42\u786e\u8ba4"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 884
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 885
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 886
    const/4 v0, 0x2

    new-array v2, v0, [Z

    fill-array-data v2, :array_0

    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_2

    aget-boolean v4, v2, v3

    .line 887
    iget-object v5, p0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_1

    const-string v6, "\u786e\u8ba4"

    goto :goto_2

    :cond_1
    const-string v6, "\u53d6\u6d88"

    :goto_2
    new-instance v7, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda5;

    invoke-direct {v7, p0, p1, v4}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda5;-><init>(Lcom/veil/rear/StaticView;Ljava/lang/String;Z)V

    invoke-direct {p0, v6, v7}, Lcom/veil/rear/StaticView;->popupButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 886
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 891
    :cond_2
    iget-object p1, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 892
    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x1t
    .end array-data
.end method

.method private showReadings(Lorg/json/JSONObject;)V
    .locals 4

    .line 820
    iget-object v0, p0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    const-string v1, "range"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/StaticView;->setReading(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 821
    iget-object v0, p0, Lcom/veil/rear/StaticView;->unit:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 822
    iget-object v0, p0, Lcom/veil/rear/StaticView;->unit:Landroid/widget/TextView;

    const-string v1, "unit"

    const-string v2, "km"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 823
    const-string v0, "gauge"

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/veil/rear/StaticView;->gauge:F

    .line 824
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showEnergy()V

    .line 825
    const-string v0, "readings"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/veil/rear/StaticView;->showFacts(Lorg/json/JSONArray;)V

    .line 826
    iget-object v0, p0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    const-string v1, "updated"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 827
    return-void
.end method

.method private startGestureLayer()V
    .locals 10

    .line 346
    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->gestureLayerStarting:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 347
    :cond_0
    invoke-static {}, Lcom/veil/rear/Shizuku;->granted()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 348
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->gestureLayerStarting:Z

    .line 350
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 351
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 352
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v4

    iget v5, v1, Landroid/graphics/Point;->x:I

    iget v6, v1, Landroid/graphics/Point;->y:I

    new-instance v7, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda19;

    invoke-direct {v7, p0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda19;-><init>(Lcom/veil/rear/StaticView;)V

    new-instance v8, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda20;

    invoke-direct {v8}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda20;-><init>()V

    new-instance v9, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda21;

    invoke-direct {v9, p0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda21;-><init>(Lcom/veil/rear/StaticView;)V

    move-object v3, p0

    invoke-static/range {v3 .. v9}, Lcom/veil/rear/GestureEdgeLayer;->start(Landroid/view/View;IIILjava/lang/Runnable;Ljava/lang/Runnable;Ljava/util/function/Consumer;)Lcom/veil/rear/GestureEdgeLayer;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 355
    :catchall_0
    move-exception v1

    .line 356
    :try_start_1
    const-string v2, "LynkGesture"

    const-string v3, "start failed"

    invoke-static {v2, v3, v1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 358
    :goto_0
    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->gestureLayerStarting:Z

    .line 359
    nop

    .line 360
    return-void

    .line 358
    :catchall_1
    move-exception v1

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->gestureLayerStarting:Z

    .line 359
    throw v1

    .line 346
    :cond_2
    :goto_1
    return-void
.end method

.method private text(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;
    .locals 1

    .line 480
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 481
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 482
    iget p1, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr p3, p1

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 483
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 484
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 485
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 486
    return-object v0
.end method

.method static trim(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 17

    .line 663
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 664
    new-array v10, v8, [I

    .line 665
    const/4 v0, -0x1

    move v12, v0

    move v13, v12

    move v15, v8

    move v7, v9

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v9, :cond_6

    .line 666
    const/4 v4, 0x0

    const/16 v16, 0x1

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object v1, v10

    move v3, v8

    move v5, v14

    move v6, v8

    move v11, v7

    move/from16 v7, v16

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 667
    move v7, v11

    const/4 v0, 0x0

    :goto_1
    if-ge v0, v8, :cond_5

    .line 668
    aget v1, v10, v0

    ushr-int/lit8 v1, v1, 0x18

    const/16 v2, 0xc

    if-ge v1, v2, :cond_0

    goto :goto_2

    .line 669
    :cond_0
    if-ge v0, v15, :cond_1

    move v15, v0

    .line 670
    :cond_1
    if-le v0, v12, :cond_2

    move v12, v0

    .line 671
    :cond_2
    if-ge v14, v7, :cond_3

    move v7, v14

    .line 672
    :cond_3
    if-le v14, v13, :cond_4

    move v13, v14

    .line 667
    :cond_4
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 665
    :cond_5
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    .line 675
    :cond_6
    move v11, v7

    if-gez v12, :cond_7

    move-object/from16 v0, p0

    goto :goto_3

    :cond_7
    sub-int/2addr v12, v15

    add-int/lit8 v12, v12, 0x1

    sub-int/2addr v13, v11

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    invoke-static {v0, v15, v11, v12, v13}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_3
    return-object v0
.end method


# virtual methods
.method backgroundPicked()V
    .locals 2

    .line 565
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-boolean v0, v0, Lcom/veil/rear/Panel;->chargePreview:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->charge:Lcom/veil/rear/CarWidgetCharge;

    invoke-virtual {v0}, Lcom/veil/rear/CarWidgetCharge;->charging()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->picked:Z

    iput-boolean v1, p0, Lcom/veil/rear/StaticView;->green:Z

    return-void
.end method

.method chargeSwitched()V
    .locals 2

    .line 567
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->picked:Z

    iget-object v0, p0, Lcom/veil/rear/StaticView;->lastNote:Ljava/lang/String;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->chargeReadings:Lorg/json/JSONArray;

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/StaticView;->showCharge(Ljava/lang/String;Lorg/json/JSONArray;)V

    return-void
.end method

.method coverPage(Z)V
    .locals 1

    .line 362
    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    invoke-virtual {v0, p1}, Lcom/veil/rear/GestureEdgeLayer;->cover(Z)V

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 409
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 410
    if-nez v0, :cond_0

    .line 411
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 412
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getVisibility()I

    move-result v3

    iget-object v4, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    .line 413
    invoke-virtual {v4}, Lcom/veil/rear/BackgroundPicker;->isOpen()Z

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dispatch down x="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " y="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " shown="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " picker="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 411
    const-string v2, "LynkPicker"

    invoke-static {v2, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    :cond_0
    iget-object v1, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {v1}, Lcom/veil/rear/BackgroundPicker;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 416
    :cond_1
    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/veil/rear/StaticView;->inBackgroundGestureZone(FF)Z

    move-result v1

    if-nez v1, :cond_2

    .line 417
    iget-object v0, p0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 418
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    .line 419
    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    .line 420
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 422
    :cond_2
    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    if-eqz v0, :cond_3

    goto :goto_0

    .line 424
    :cond_3
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 423
    :cond_4
    :goto_0
    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method icon(Ljava/lang/String;)I
    .locals 3

    .line 773
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method iconsSized()V
    .locals 2

    .line 497
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->layoutChrome()V

    .line 498
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 499
    :cond_0
    return-void
.end method

.method synthetic lambda$new$0$com-veil-rear-StaticView(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 82
    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_0

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_1

    :cond_0
    new-instance p2, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda6;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 83
    :cond_1
    return-void
.end method

.method synthetic lambda$new$2$com-veil-rear-StaticView(Landroid/view/View;Landroid/view/View;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 93
    sub-int/2addr p7, p5

    .line 94
    sub-int/2addr p11, p9

    if-ne p7, p11, :cond_0

    return-void

    .line 95
    :cond_0
    new-instance p3, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda23;

    invoke-direct {p3, p1, p7, p2}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda23;-><init>(Landroid/view/View;ILandroid/view/View;)V

    invoke-virtual {p0, p3}, Lcom/veil/rear/StaticView;->post(Ljava/lang/Runnable;)Z

    .line 99
    return-void
.end method

.method synthetic lambda$new$3$com-veil-rear-StaticView(Landroid/view/View;)V
    .locals 0

    .line 139
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->refresh()V

    return-void
.end method

.method synthetic lambda$new$5$com-veil-rear-StaticView(Landroid/view/View;)V
    .locals 0

    .line 276
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    return-void
.end method

.method synthetic lambda$new$7$com-veil-rear-StaticView(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 321
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p1

    .line 322
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput v1, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    .line 323
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    iput v1, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    .line 324
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v1

    goto :goto_2

    :cond_2
    move v1, v0

    :goto_2
    iput v1, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    .line 325
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result p1

    goto :goto_3

    :cond_3
    move p1, v0

    :goto_3
    iput p1, p0, Lcom/veil/rear/StaticView;->cutoutBottom:I

    .line 327
    iget p1, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    if-lez p1, :cond_4

    iget p1, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    add-int/lit8 p1, p1, -0x23

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_4
    iput v0, p0, Lcom/veil/rear/StaticView;->safeLeft:I

    .line 328
    iget p1, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    iput p1, p0, Lcom/veil/rear/StaticView;->safeTop:I

    .line 329
    iget p1, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    iput p1, p0, Lcom/veil/rear/StaticView;->safeRight:I

    .line 330
    iget p1, p0, Lcom/veil/rear/StaticView;->cutoutBottom:I

    iput p1, p0, Lcom/veil/rear/StaticView;->safeBottom:I

    .line 331
    iget-object p1, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    iget v0, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    iget v1, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    iget v2, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    iget v3, p0, Lcom/veil/rear/StaticView;->cutoutBottom:I

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/veil/rear/BackgroundPicker;->setSafeInsets(IIII)V

    .line 332
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->layoutChrome()V

    .line 333
    return-object p2
.end method

.method synthetic lambda$press$13$com-veil-rear-StaticView(Lcom/veil/rear/StaticView$Ctl;JLjava/lang/String;)V
    .locals 2

    .line 978
    iget-boolean v0, p1, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    if-eqz v0, :cond_1

    iget-wide v0, p1, Lcom/veil/rear/StaticView$Ctl;->pendingSince:J

    cmp-long p2, v0, p2

    if-nez p2, :cond_1

    invoke-virtual {p1}, Lcom/veil/rear/StaticView$Ctl;->isAttachedToWindow()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 979
    :cond_0
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/veil/rear/StaticView$Ctl;->pending(Z)V

    .line 980
    iget-object p1, p1, Lcom/veil/rear/StaticView$Ctl;->key:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": the card did not change"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "VeilPress"

    invoke-static {p2, p1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 981
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u6ca1\u6709\u56de\u5e94"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 982
    return-void

    .line 978
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$press$14$com-veil-rear-StaticView([ZLcom/veil/rear/StaticView$Ctl;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 7

    .line 968
    const/4 v0, 0x0

    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    .line 969
    iget-object p1, p2, Lcom/veil/rear/StaticView$Ctl;->key:Ljava/lang/String;

    if-nez p4, :cond_0

    const-string v2, "pressed"

    goto :goto_0

    :cond_0
    move-object v2, p4

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " of "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, ": "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ", card clear "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "VeilPress"

    invoke-static {v2, p1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 970
    iput-boolean v0, p2, Lcom/veil/rear/StaticView$Ctl;->opening:Z

    .line 971
    if-nez p4, :cond_1

    invoke-virtual {p5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->approve(Z)V

    .line 972
    :cond_1
    if-nez p4, :cond_2

    move p1, v1

    goto :goto_1

    :cond_2
    move p1, v0

    :goto_1
    invoke-virtual {p2, p1}, Lcom/veil/rear/StaticView$Ctl;->pending(Z)V

    .line 973
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->widgetWaitMs()I

    move-result p1

    const/16 p5, 0x1f40

    if-le p1, p5, :cond_3

    move v0, v1

    .line 974
    :cond_3
    if-eqz p4, :cond_4

    move-object p1, p4

    goto :goto_3

    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    if-eqz v0, :cond_5

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p5, "\u6b63\u5728\u6267\u884c\uff0c\u7a0d\u7b49\u4e00\u4e0b"

    goto :goto_2

    :cond_5
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "\u5df2\u63d0\u4ea4\u7ed9"

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p5, "\u5c0f\u7ec4\u4ef6"

    :goto_2
    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3
    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 975
    if-nez p4, :cond_7

    if-nez v0, :cond_6

    goto :goto_4

    .line 976
    :cond_6
    iget-wide v4, p2, Lcom/veil/rear/StaticView$Ctl;->pendingSince:J

    .line 977
    new-instance p1, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;

    move-object v1, p1

    move-object v2, p0

    move-object v3, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;-><init>(Lcom/veil/rear/StaticView;Lcom/veil/rear/StaticView$Ctl;JLjava/lang/String;)V

    iget-object p2, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    .line 982
    invoke-virtual {p2}, Lcom/veil/rear/Panel;->widgetWaitMs()I

    move-result p2

    add-int/lit16 p2, p2, -0x1f4

    int-to-long p2, p2

    .line 977
    invoke-virtual {p0, p1, p2, p3}, Lcom/veil/rear/StaticView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 983
    return-void

    .line 975
    :cond_7
    :goto_4
    return-void
.end method

.method synthetic lambda$press$15$com-veil-rear-StaticView([ZLjava/lang/String;)V
    .locals 1

    .line 984
    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u6b63\u5728\u540e\u53f0\u6253\u5f00"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff0c\u7a0d\u7b49\u4e00\u4e0b"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showPrompt$11$com-veil-rear-StaticView(Ljava/lang/String;Z)V
    .locals 2

    .line 888
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 889
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0, p1, p2}, Lcom/veil/rear/Panel;->answerWidget(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "\u5c0f\u7ec4\u4ef6\u7684\u786e\u8ba4\u5df2\u7ecf\u5931\u6548"

    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 890
    :cond_0
    return-void
.end method

.method synthetic lambda$startGestureLayer$8$com-veil-rear-StaticView()V
    .locals 1

    .line 354
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->gestureBack()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 341
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 342
    new-instance v0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda4;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->post(Ljava/lang/Runnable;)Z

    .line 343
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 988
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    .line 989
    iget-object v0, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {v0}, Lcom/veil/rear/BackgroundPicker;->dismiss()V

    .line 990
    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    invoke-virtual {v0}, Lcom/veil/rear/GestureEdgeLayer;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    .line 991
    :cond_0
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 992
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 553
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 554
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->layoutChrome()V

    .line 555
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 428
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 429
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 430
    iget-object v0, p0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 431
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/veil/rear/StaticView;->inBackgroundGestureZone(FF)Z

    move-result v0

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    .line 432
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 433
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget-boolean v4, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "down x="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " y="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " zone="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 432
    const-string v3, "LynkPicker"

    invoke-static {v3, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    iput-boolean v1, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    .line 435
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/veil/rear/StaticView;->backgroundDownX:F

    .line 436
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/StaticView;->backgroundDownY:F

    .line 437
    iget-boolean p1, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    const-wide/16 v0, 0x258

    invoke-virtual {p0, p1, v0, v1}, Lcom/veil/rear/StaticView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 438
    :cond_0
    return v2

    .line 440
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/veil/rear/StaticView;->backgroundDownX:F

    sub-float/2addr v3, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v4, p0, Lcom/veil/rear/StaticView;->backgroundDownY:F

    sub-float/2addr p1, v4

    .line 441
    const/4 v4, 0x2

    if-ne v0, v4, :cond_4

    .line 442
    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    if-eqz v0, :cond_2

    .line 443
    iget-object p1, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {p1, v3}, Lcom/veil/rear/BackgroundPicker;->dragBy(F)V

    goto :goto_0

    .line 444
    :cond_2
    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    if-eqz v0, :cond_3

    float-to-double v3, v3

    float-to-double v5, p1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    iget p1, p0, Lcom/veil/rear/StaticView;->rem:F

    const v0, 0x3f333333    # 0.7f

    mul-float/2addr p1, v0

    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    float-to-double v5, p1

    cmpl-double p1, v3, v5

    if-lez p1, :cond_3

    .line 445
    iget-object p1, p0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 446
    iput-boolean v1, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    .line 448
    :cond_3
    :goto_0
    return v2

    .line 450
    :cond_4
    const/4 p1, 0x3

    if-eq v0, v2, :cond_6

    if-ne v0, p1, :cond_5

    goto :goto_1

    .line 461
    :cond_5
    return v2

    .line 451
    :cond_6
    :goto_1
    iget-object v4, p0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, v4}, Lcom/veil/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 452
    if-ne v0, v2, :cond_7

    iget-boolean v4, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    if-eqz v4, :cond_7

    .line 453
    iget-object p1, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {p1, v3}, Lcom/veil/rear/BackgroundPicker;->releaseExternal(F)V

    goto :goto_2

    .line 454
    :cond_7
    if-ne v0, p1, :cond_8

    iget-boolean p1, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    if-eqz p1, :cond_8

    .line 455
    iget-object p1, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {p1}, Lcom/veil/rear/BackgroundPicker;->dismiss()V

    .line 457
    :cond_8
    :goto_2
    iput-boolean v1, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    .line 458
    iput-boolean v1, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    .line 459
    return v2
.end method

.method placePicture()V
    .locals 10

    .line 682
    iget-object v0, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getHeight()I

    move-result v1

    .line 683
    iget-object v2, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 684
    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    if-nez v2, :cond_0

    goto/16 :goto_1

    .line 685
    :cond_0
    sget-boolean v3, Lcom/veil/rear/License;->unlocked:Z

    const/16 v4, 0x64

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v3, v3, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "sideScale"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    goto :goto_0

    :cond_1
    move v3, v4

    .line 686
    :goto_0
    iget-object v5, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    sget-object v6, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    const/4 v7, 0x0

    const/4 v8, 0x2

    if-ne v5, v6, :cond_2

    .line 688
    int-to-float v4, v0

    sget-object v5, Lcom/veil/rear/StaticView;->BOX:[F

    aget v5, v5, v8

    sget-object v6, Lcom/veil/rear/StaticView;->BOX:[F

    aget v6, v6, v7

    sub-float/2addr v5, v6

    mul-float/2addr v5, v4

    int-to-float v3, v3

    mul-float/2addr v5, v3

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v5, v3

    .line 689
    int-to-float v3, v1

    const v6, 0x3eb5c28f    # 0.355f

    mul-float/2addr v6, v3

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v5

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v7, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 690
    const v6, 0x3f228f5c    # 0.635f

    mul-float/2addr v4, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v5, v6

    sub-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 691
    const v6, 0x3f37ced9    # 0.718f

    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 692
    iget-object v6, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    sub-int v2, v3, v2

    sub-int/2addr v0, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    sub-int/2addr v0, v5

    sub-int/2addr v1, v3

    invoke-virtual {v6, v4, v2, v0, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 693
    return-void

    .line 695
    :cond_2
    sub-int/2addr v3, v4

    int-to-float v2, v3

    const/high16 v3, 0x43480000    # 200.0f

    div-float/2addr v2, v3

    .line 696
    sget-object v3, Lcom/veil/rear/StaticView;->BOX:[F

    aget v3, v3, v8

    sget-object v4, Lcom/veil/rear/StaticView;->BOX:[F

    aget v4, v4, v7

    sub-float/2addr v3, v4

    mul-float/2addr v3, v2

    sget-object v4, Lcom/veil/rear/StaticView;->BOX:[F

    const/4 v5, 0x3

    aget v4, v4, v5

    sget-object v6, Lcom/veil/rear/StaticView;->BOX:[F

    const/4 v9, 0x1

    aget v6, v6, v9

    sub-float/2addr v4, v6

    mul-float/2addr v4, v2

    .line 697
    iget-object v2, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    int-to-float v0, v0

    sget-object v6, Lcom/veil/rear/StaticView;->BOX:[F

    aget v6, v6, v7

    sub-float/2addr v6, v3

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    int-to-float v1, v1

    sget-object v7, Lcom/veil/rear/StaticView;->BOX:[F

    aget v7, v7, v9

    sub-float/2addr v7, v4

    mul-float/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    sget-object v9, Lcom/veil/rear/StaticView;->BOX:[F

    aget v8, v9, v8

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v8, v9, v8

    sub-float/2addr v8, v3

    mul-float/2addr v0, v8

    .line 698
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sget-object v3, Lcom/veil/rear/StaticView;->BOX:[F

    aget v3, v3, v5

    sub-float/2addr v9, v3

    sub-float/2addr v9, v4

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 697
    invoke-virtual {v2, v6, v7, v0, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 699
    return-void

    .line 684
    :cond_3
    :goto_1
    return-void
.end method

.method reload()V
    .locals 6

    .line 608
    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->green:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/SideBackground;->selected(Landroid/content/Context;)Lcom/veil/rear/SideBackground;

    move-result-object v0

    .line 609
    :goto_0
    iget-boolean v1, p0, Lcom/veil/rear/StaticView;->green:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    invoke-static {v2, v1}, Lcom/veil/rear/Backlight;->scene(ZZ)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/SideBackground;->load(Landroid/content/Context;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 610
    :goto_1
    if-nez v1, :cond_2

    sget-object v3, Lcom/veil/rear/SideBackground;->DEFAULT:Lcom/veil/rear/SideBackground;

    if-eq v0, v3, :cond_2

    .line 611
    sget-object v0, Lcom/veil/rear/SideBackground;->DEFAULT:Lcom/veil/rear/SideBackground;

    .line 612
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/SideBackground;->load(Landroid/content/Context;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 614
    :cond_2
    iput-object v0, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    .line 615
    iget-object v2, p0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    sget-object v3, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    if-ne v0, v3, :cond_3

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    goto :goto_2

    :cond_3
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 616
    iget-object v2, p0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 617
    iget-object v1, p0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    sget-object v2, Lcom/veil/rear/SideBackground;->CUSTOM:Lcom/veil/rear/SideBackground;

    const/4 v3, 0x0

    if-ne v0, v2, :cond_4

    .line 618
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v4, 0x30000000

    const/high16 v5, -0x67000000

    filled-new-array {v5, v4, v5}, [I

    move-result-object v4

    invoke-direct {v0, v2, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    goto :goto_3

    :cond_4
    move-object v0, v3

    .line 617
    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 620
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->ownCar()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->carFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_4

    :cond_5
    move-object v0, v3

    .line 621
    :goto_4
    if-nez v0, :cond_6

    move-object v0, v3

    goto :goto_5

    :cond_6
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->mirrored()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/veil/rear/StaticView;->profileOf(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_5
    iput-object v0, p0, Lcom/veil/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    .line 622
    iget-object v0, p0, Lcom/veil/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    if-nez v0, :cond_7

    goto :goto_6

    :cond_7
    iget-object v0, p0, Lcom/veil/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    iget-boolean v1, p0, Lcom/veil/rear/StaticView;->green:Z

    invoke-static {v0, v1}, Lcom/veil/rear/Backlight;->shade(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_6
    iput-object v3, p0, Lcom/veil/rear/StaticView;->backlit:Landroid/graphics/Bitmap;

    .line 623
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->prepareOfficial()V

    .line 624
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showProfile()V

    .line 625
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->placePicture()V

    .line 626
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->applyColors()V

    .line 627
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->layoutChrome()V

    .line 628
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showHint()V

    .line 629
    return-void
.end method

.method setOfficialPicture(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 632
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 633
    :cond_0
    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 634
    :cond_1
    iput-object p1, p0, Lcom/veil/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    .line 635
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->prepareOfficial()V

    .line 636
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showProfile()V

    .line 637
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->placePicture()V

    .line 638
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showHint()V

    .line 639
    return-void
.end method

.method toast(Ljava/lang/String;)V
    .locals 3

    .line 908
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "toast: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VeilRear"

    invoke-static {v1, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 909
    iget-object v0, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 910
    iget-object p1, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 911
    iget-object p1, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/veil/rear/StaticView;->hideReceipt:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 912
    iget-object p1, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/veil/rear/StaticView;->hideReceipt:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 913
    return-void
.end method

.method update(Lorg/json/JSONObject;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Lcom/veil/rear/CarWidgetButtons$Button;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 780
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->showReadings(Lorg/json/JSONObject;)V

    const-string v1, "charge"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "readings"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lcom/veil/rear/StaticView;->showCharge(Ljava/lang/String;Lorg/json/JSONArray;)V

    goto :goto_0

    .line 782
    :cond_0
    if-eqz p4, :cond_1

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->showReadings(Lorg/json/JSONObject;)V

    .line 783
    :cond_1
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-boolean p1, p1, Lcom/veil/rear/Panel;->chargePreview:Z

    if-eqz p1, :cond_2

    const-string p1, ""

    invoke-direct {p0, p1, v0}, Lcom/veil/rear/StaticView;->showCharge(Ljava/lang/String;Lorg/json/JSONArray;)V

    .line 785
    :cond_2
    :goto_0
    iput-object p4, p0, Lcom/veil/rear/StaticView;->problem:Ljava/lang/String;

    .line 786
    invoke-direct {p0, p2}, Lcom/veil/rear/StaticView;->buildDock(Ljava/util/List;)V

    .line 787
    if-nez p3, :cond_3

    iget-object p1, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iput-object v0, p0, Lcom/veil/rear/StaticView;->shownPrompt:Ljava/lang/String;

    goto :goto_1

    .line 788
    :cond_3
    invoke-direct {p0, p3}, Lcom/veil/rear/StaticView;->answerForUser(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/veil/rear/StaticView;->shownPrompt:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0, p3}, Lcom/veil/rear/StaticView;->showPrompt(Ljava/lang/String;)V

    .line 789
    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showHint()V

    .line 790
    return-void
.end method
