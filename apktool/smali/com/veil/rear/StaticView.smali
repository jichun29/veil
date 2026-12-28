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

.field private static final BEFORE:I = 0x2

.field private static final BEHIND:I = 0x1

.field private static final BOX:[F

.field private static final CONFIRM_TIMEOUT_MS:J = 0x1f40L

.field private static final DIMMED:I = 0x3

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

.field private away:Z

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

.field private final clock:Lcom/veil/rear/RearClock;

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

.field private gestureTries:I

.field private green:Z

.field private final hero:Landroid/widget/LinearLayout;

.field private final hideReceipt:Ljava/lang/Runnable;

.field private final hint:Landroid/widget/TextView;

.field private lastNote:Ljava/lang/String;

.field private model:Lcom/veil/rear/CarModel;

.field private officialBacklit:Landroid/graphics/Bitmap;

.field private officialPicture:Landroid/graphics/Bitmap;

.field private officialProfile:Landroid/graphics/Bitmap;

.field private final panel:Lcom/veil/rear/Panel;

.field private picked:Z

.field private final picture:Landroid/widget/ImageView;

.field private pitch:F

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

.field private shot:Lcom/veil/rear/CarModel$Shot;

.field private shotOf:Ljava/lang/String;

.field private shown:Lcom/veil/rear/SideBackground;

.field private shownFacts:Ljava/lang/String;

.field private shownPrompt:Ljava/lang/String;

.field private snap:I

.field private turnX:F

.field private turnY:F

.field private turning:Z

.field private final unit:Landroid/widget/TextView;

.field private final updated:Landroid/widget/TextView;

.field private yaw:F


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

.method public static synthetic $r8$lambda$My4GwT7DVtN9vRt8Sug2cPGcrsc(Lcom/veil/rear/StaticView;Lcom/veil/rear/CarModel$Shot;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->modelDrawn(Lcom/veil/rear/CarModel$Shot;)V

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

.method static bridge synthetic -$$Nest$fgetsnap(Lcom/veil/rear/StaticView;)I
    .locals 0

    iget p0, p0, Lcom/veil/rear/StaticView;->snap:I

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

    .line 790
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

.method constructor <init>(Landroid/content/Context;Lcom/veil/rear/Panel;)V
    .locals 19

    .line 77
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 64
    new-instance v3, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda11;

    invoke-direct {v3, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda11;-><init>(Lcom/veil/rear/StaticView;)V

    iput-object v3, v0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    .line 66
    const-string v3, ""

    iput-object v3, v0, Lcom/veil/rear/StaticView;->shownFacts:Ljava/lang/String;

    .line 70
    iput-object v3, v0, Lcom/veil/rear/StaticView;->shotOf:Ljava/lang/String;

    .line 658
    new-instance v4, Lcom/veil/rear/CarWidgetCharge;

    invoke-direct {v4}, Lcom/veil/rear/CarWidgetCharge;-><init>()V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->charge:Lcom/veil/rear/CarWidgetCharge;

    .line 659
    iput-object v3, v0, Lcom/veil/rear/StaticView;->chargeApp:Ljava/lang/String;

    .line 665
    iput-object v3, v0, Lcom/veil/rear/StaticView;->lastNote:Ljava/lang/String;

    .line 668
    const/high16 v4, -0x40800000    # -1.0f

    iput v4, v0, Lcom/veil/rear/StaticView;->chargeLevel:F

    iput v4, v0, Lcom/veil/rear/StaticView;->gauge:F

    .line 952
    const-string v4, "\u6b63\u5728\u8bfb\u53d6\u5c0f\u7ec4\u4ef6\u2026"

    iput-object v4, v0, Lcom/veil/rear/StaticView;->problem:Ljava/lang/String;

    .line 973
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->allControls:Ljava/util/List;

    .line 1050
    new-instance v4, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda15;

    invoke-direct {v4, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda15;-><init>(Lcom/veil/rear/StaticView;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->hideReceipt:Ljava/lang/Runnable;

    .line 1060
    new-instance v4, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda16;

    invoke-direct {v4, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda16;-><init>(Lcom/veil/rear/StaticView;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->expireControl:Ljava/lang/Runnable;

    .line 78
    iput-object v2, v0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    .line 79
    invoke-static/range {p1 .. p1}, Lcom/veil/rear/Panel;->rearFit(Landroid/content/Context;)Lcom/veil/rear/RearFit;

    move-result-object v4

    iput-object v4, v0, Lcom/veil/rear/StaticView;->fit:Lcom/veil/rear/RearFit;

    .line 80
    iget-object v4, v0, Lcom/veil/rear/StaticView;->fit:Lcom/veil/rear/RearFit;

    invoke-virtual {v4}, Lcom/veil/rear/RearFit;->rem()F

    move-result v4

    iput v4, v0, Lcom/veil/rear/StaticView;->rem:F

    .line 81
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lcom/veil/rear/StaticView;->setClickable(Z)V

    .line 82
    const/high16 v5, -0x1000000

    invoke-virtual {v0, v5}, Lcom/veil/rear/StaticView;->setBackgroundColor(I)V

    .line 83
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    .line 84
    iget-object v6, v0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 85
    iget-object v6, v0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v7}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    .line 87
    iget-object v6, v0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 88
    iget-object v6, v0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    new-instance v7, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda17;

    invoke-direct {v7, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda17;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 91
    iget-object v6, v0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v7}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 94
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v10, -0x74000000

    const/4 v11, 0x0

    filled-new-array {v10, v11}, [I

    move-result-object v10

    invoke-direct {v7, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 95
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x30

    invoke-direct {v7, v8, v11, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v6, v7}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 97
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v12, -0x48000000

    filled-new-array {v11, v12}, [I

    move-result-object v12

    invoke-direct {v9, v10, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v7, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 98
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v10, 0x50

    invoke-direct {v9, v8, v11, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v7, v9}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    new-instance v9, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda18;

    invoke-direct {v9, v0, v6, v7}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda18;-><init>(Lcom/veil/rear/StaticView;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v0, v9}, Lcom/veil/rear/StaticView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 108
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    .line 109
    iget-object v6, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 110
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 111
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 112
    const-string v7, "--"

    const v9, 0x4039999a    # 2.9f

    invoke-direct {v0, v1, v7, v9}, Lcom/veil/rear/StaticView;->text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    .line 113
    iget-object v7, v0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    sget-object v9, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/16 v12, 0x1f4

    invoke-static {v9, v12, v11}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 114
    iget-object v7, v0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 115
    iget-object v7, v0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    const v9, -0x435c28f6    # -0.02f

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 116
    const-string v7, "km"

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v7, v9}, Lcom/veil/rear/StaticView;->text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/veil/rear/StaticView;->unit:Landroid/widget/TextView;

    .line 117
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

    .line 118
    iget-object v7, v0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    iget-object v7, v0, Lcom/veil/rear/StaticView;->unit:Landroid/widget/TextView;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    iget-object v7, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v13, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    .line 122
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 123
    const v13, 0x40ffffff    # 7.9999995f

    invoke-virtual {v6, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 124
    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    const v17, 0x3dcccccd    # 0.1f

    mul-float v13, v13, v17

    invoke-virtual {v6, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 125
    const v13, -0xda3695

    invoke-virtual {v7, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 126
    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float v13, v13, v17

    invoke-virtual {v7, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 127
    iget-object v13, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    invoke-virtual {v13, v6}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 128
    iget-object v6, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 129
    iget-object v6, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    new-instance v13, Landroid/graphics/drawable/ClipDrawable;

    const v9, 0x800003

    invoke-direct {v13, v7, v9, v4}, Landroid/graphics/drawable/ClipDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V

    invoke-virtual {v6, v13}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 130
    iget-object v6, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 131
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

    .line 132
    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float v5, v5, v16

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 133
    iget-object v5, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    invoke-virtual {v5, v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    .line 135
    iget-object v5, v0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 136
    iget-object v5, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    const v5, 0x3f59999a    # 0.85f

    invoke-direct {v0, v1, v3, v5}, Lcom/veil/rear/StaticView;->text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    .line 138
    iget-object v5, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    const v6, -0xb41f76    # -2.7099916E38f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 139
    iget-object v5, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v6, v12, v11}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 140
    iget-object v5, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    iget v6, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v6, v14

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v11, v6, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 141
    iget-object v5, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 142
    iget-object v5, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    const v5, 0x3f1eb852    # 0.62f

    invoke-direct {v0, v1, v3, v5}, Lcom/veil/rear/StaticView;->text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    .line 144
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

    .line 145
    iget-object v5, v0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    iget v6, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float v6, v6, v16

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 146
    iget-object v5, v0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    new-instance v6, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda19;

    invoke-direct {v6, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda19;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    iget-object v5, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    iget-object v5, v0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v12, 0x800033

    invoke-direct {v6, v15, v15, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v5, v6}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    new-instance v5, Lcom/veil/rear/RearClock;

    invoke-direct {v5, v1, v2}, Lcom/veil/rear/RearClock;-><init>(Landroid/content/Context;Lcom/veil/rear/Panel;)V

    iput-object v5, v0, Lcom/veil/rear/StaticView;->clock:Lcom/veil/rear/RearClock;

    .line 151
    iget-object v5, v0, Lcom/veil/rear/StaticView;->clock:Lcom/veil/rear/RearClock;

    invoke-static/range {p1 .. p1}, Lcom/veil/rear/RearClock;->place(Landroid/content/Context;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    const v5, 0x3f933333    # 1.15f

    invoke-direct {v0, v1, v3, v5}, Lcom/veil/rear/StaticView;->text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    .line 154
    iget-object v6, v0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 155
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

    .line 156
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 157
    const/high16 v5, -0x34000000    # -3.3554432E7f

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 158
    const v5, 0x3fb33333    # 1.4f

    iget v6, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v6, v5

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 159
    iget-object v5, v0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 160
    iget-object v4, v0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 161
    iget-object v4, v0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x11

    invoke-direct {v5, v15, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v5}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    new-instance v4, Lcom/veil/rear/StaticView$1;

    invoke-direct {v4, v0, v1}, Lcom/veil/rear/StaticView$1;-><init>(Lcom/veil/rear/StaticView;Landroid/content/Context;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    .line 249
    iget-object v4, v0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const v12, 0x409ccccd    # 4.9f

    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v13, v12

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-direct {v5, v8, v12, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v5}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    const v4, 0x3f99999a    # 1.2f

    invoke-direct {v0, v1, v3, v4}, Lcom/veil/rear/StaticView;->text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    .line 252
    iget-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 253
    iget-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    const v5, -0x33000001    # -1.3421772E8f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 254
    iget-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 255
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

    .line 256
    iget-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v5, v14

    const/4 v9, 0x0

    const/high16 v10, -0x1000000

    invoke-virtual {v4, v5, v9, v9, v10}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 257
    iget-object v4, v0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v15, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v5}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    .line 261
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 262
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

    .line 263
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 264
    const v5, -0xfd9d9da

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 265
    iget v10, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v10, v12

    invoke-virtual {v4, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 266
    iget-object v10, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 267
    const/high16 v4, 0x3f400000    # 0.75f

    invoke-direct {v0, v1, v3, v4}, Lcom/veil/rear/StaticView;->text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    .line 268
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    iget v10, v0, Lcom/veil/rear/StaticView;->rem:F

    const v13, 0x3f947ae1    # 1.16f

    mul-float/2addr v10, v13

    const/high16 v13, 0x42000000    # 32.0f

    invoke-static {v13, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual {v4, v11, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 269
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 270
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    const/4 v10, 0x4

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 271
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 272
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    .line 273
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    const v10, 0x800005

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 274
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 275
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 276
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    new-instance v10, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda20;

    invoke-direct {v10}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda20;-><init>()V

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 277
    iget-object v4, v0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x42280000    # 42.0f

    iget v14, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v14, v13

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-direct {v10, v13, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v10}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    .line 281
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/high16 v10, -0x67000000

    invoke-virtual {v4, v10}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 282
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/4 v10, 0x1

    invoke-virtual {v4, v10}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 283
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    new-instance v10, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda21;

    invoke-direct {v10, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda21;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {v4, v10}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 284
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    .line 285
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const/4 v10, 0x1

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 286
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const v10, 0x3f866666    # 1.05f

    iget v13, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v13, v10

    .line 287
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

    .line 288
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget v14, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v14, v12

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 286
    invoke-virtual {v4, v10, v13, v7, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 289
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 290
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 291
    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    const/high16 v7, 0x3f800000    # 1.0f

    mul-float/2addr v5, v7

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 292
    iget-object v5, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 293
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 294
    const v4, 0x3f666666    # 0.9f

    invoke-direct {v0, v1, v3, v4}, Lcom/veil/rear/StaticView;->text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    .line 295
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 296
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 297
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 298
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    iget v4, v0, Lcom/veil/rear/StaticView;->rem:F

    const v5, 0x3f947ae1    # 1.16f

    mul-float/2addr v4, v5

    const/high16 v5, 0x42000000    # 32.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v11, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 299
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 300
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const v4, 0x3f933333    # 1.15f

    invoke-virtual {v3, v9, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 301
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const v4, 0x3f333333    # 0.7f

    iget v5, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v11, v11, v11, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 302
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 303
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/veil/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    .line 304
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 305
    const v3, 0x40666666    # 3.6f

    iget v4, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/16 v4, 0x58

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 306
    new-instance v4, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda16;

    invoke-direct {v4, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda16;-><init>(Lcom/veil/rear/StaticView;)V

    const-string v5, "\u53d6\u6d88"

    const v7, -0xc4c4c1

    invoke-direct {v0, v5, v7, v8, v4}, Lcom/veil/rear/StaticView;->confirmationButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCancel:Landroid/widget/TextView;

    .line 308
    invoke-static/range {p1 .. p1}, Lcom/veil/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-static/range {p1 .. p1}, Lcom/veil/rear/AppTheme;->onAccent(Landroid/content/Context;)I

    move-result v5

    new-instance v7, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;

    invoke-direct {v7, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda22;-><init>(Lcom/veil/rear/StaticView;)V

    const-string v9, "\u786e\u8ba4"

    invoke-direct {v0, v9, v4, v5, v7}, Lcom/veil/rear/StaticView;->confirmationButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/veil/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    .line 310
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v11, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 311
    const v5, 0x3ee66666    # 0.45f

    iget v7, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v7, v5

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 312
    iget-object v5, v0, Lcom/veil/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/veil/rear/StaticView;->confirmationCancel:Landroid/widget/TextView;

    invoke-virtual {v5, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 313
    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/veil/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v11, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 315
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationActions:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 316
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v7, 0x42200000    # 40.0f

    iget v9, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v9, v7

    .line 317
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-direct {v5, v7, v15, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 316
    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 319
    iget-object v3, v0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    new-instance v3, Lcom/veil/rear/BackgroundPicker;

    invoke-direct {v3, v1}, Lcom/veil/rear/BackgroundPicker;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    .line 322
    iget-object v1, v0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    new-instance v3, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda12;

    invoke-direct {v3, v2}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda12;-><init>(Lcom/veil/rear/Panel;)V

    invoke-virtual {v1, v3}, Lcom/veil/rear/BackgroundPicker;->setListener(Lcom/veil/rear/BackgroundPicker$Listener;)V

    .line 325
    iget-object v1, v0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/StaticView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 327
    new-instance v1, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda13;

    invoke-direct {v1, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda13;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {v0, v1}, Lcom/veil/rear/StaticView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 342
    invoke-direct/range {p0 .. p0}, Lcom/veil/rear/StaticView;->layoutChrome()V

    .line 343
    new-instance v1, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda14;

    invoke-direct {v1, v0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda14;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {v0, v1}, Lcom/veil/rear/StaticView;->post(Ljava/lang/Runnable;)Z

    .line 344
    invoke-virtual/range {p0 .. p0}, Lcom/veil/rear/StaticView;->reload()V

    .line 345
    return-void
.end method

.method private answerForUser(Ljava/lang/String;)Z
    .locals 10

    .line 937
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 938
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

    .line 939
    :cond_0
    iget-object v2, p0, Lcom/veil/rear/StaticView;->approvedPkg:Ljava/lang/String;

    .line 940
    const/4 v4, 0x0

    if-nez v2, :cond_1

    return v4

    .line 941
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

    .line 942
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

    .line 943
    :goto_1
    const/4 v5, 0x0

    iput-object v5, p0, Lcom/veil/rear/StaticView;->approvedPkg:Ljava/lang/String;

    .line 944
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

    .line 945
    if-nez v2, :cond_4

    return v4

    .line 946
    :cond_4
    iput-object p1, p0, Lcom/veil/rear/StaticView;->answeredTitle:Ljava/lang/String;

    .line 947
    iput-wide v0, p0, Lcom/veil/rear/StaticView;->answeredAt:J

    .line 948
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 949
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

    .line 950
    return v3
.end method

.method private applyColors()V
    .locals 6

    .line 837
    nop

    .line 838
    nop

    .line 839
    nop

    .line 840
    iget-object v0, p0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 841
    iget-object v0, p0, Lcom/veil/rear/StaticView;->unit:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 842
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 843
    iget-object v2, p0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 844
    move v3, v0

    :goto_1
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 845
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 846
    const v5, -0x4c000001

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 847
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setCompoundDrawableTintList(Landroid/content/res/ColorStateList;)V

    .line 844
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 842
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 850
    :cond_1
    iget-object v1, p0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    const v2, -0x66000001

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 851
    iget-object v1, p0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    iget-boolean v3, p0, Lcom/veil/rear/StaticView;->green:Z

    if-eqz v3, :cond_2

    const v3, -0xd000001

    goto :goto_2

    :cond_2
    const v3, -0xb41f76    # -2.7099916E38f

    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 852
    iget-object v1, p0, Lcom/veil/rear/StaticView;->clock:Lcom/veil/rear/RearClock;

    iget-object v3, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    sget-object v4, Lcom/veil/rear/SideBackground;->CUSTOM:Lcom/veil/rear/SideBackground;

    if-ne v3, v4, :cond_3

    const/4 v3, 0x1

    goto :goto_3

    :cond_3
    move v3, v0

    :goto_3
    invoke-virtual {v1, v3}, Lcom/veil/rear/RearClock;->over(Z)V

    .line 853
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "ic_refresh"

    invoke-virtual {p0, v3}, Lcom/veil/rear/StaticView;->icon(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 854
    if-eqz v1, :cond_4

    .line 855
    const/high16 v3, 0x3f400000    # 0.75f

    iget v4, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 856
    invoke-virtual {v1, v0, v0, v3, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 857
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 859
    :cond_4
    iget-object v2, p0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 860
    nop

    :goto_4
    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_5

    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 861
    :cond_5
    return-void
.end method

.method private approve(Z)V
    .locals 2

    .line 932
    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/veil/rear/StaticView;->approvedPkg:Ljava/lang/String;

    .line 933
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/veil/rear/StaticView;->approvedAt:J

    .line 934
    return-void
.end method

.method private blank(FF)Z
    .locals 4

    .line 435
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {v0}, Lcom/veil/rear/BackgroundPicker;->isOpen()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->pinPad:Lcom/veil/rear/PinPad;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->pinPad:Lcom/veil/rear/PinPad;

    .line 436
    invoke-virtual {v0}, Lcom/veil/rear/PinPad;->asking()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 437
    :cond_0
    move v0, v1

    :goto_0
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 438
    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 439
    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    if-eq v2, v3, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 440
    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, p1, v3

    if-ltz v3, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, p1, v3

    if-gez v3, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, p2, v3

    if-ltz v3, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v2, p2, v2

    if-gez v2, :cond_2

    return v1

    .line 437
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 442
    :cond_3
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 443
    iget-object v2, p0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->isShown()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-nez p1, :cond_5

    :cond_4
    const/4 v1, 0x1

    :cond_5
    return v1

    .line 436
    :cond_6
    :goto_1
    return v1
.end method

.method private static blank(Ljava/lang/String;)Z
    .locals 1

    .line 899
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

    .line 977
    iput-object p1, p0, Lcom/veil/rear/StaticView;->allControls:Ljava/util/List;

    .line 978
    iget v0, p0, Lcom/veil/rear/StaticView;->dockPage:I

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->pageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/veil/rear/StaticView;->dockPage:I

    .line 979
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/veil/rear/StaticView;->dockPage:I

    const/4 v2, 0x4

    mul-int/2addr v1, v2

    sub-int/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 980
    const/4 v1, 0x0

    move v3, v1

    :goto_0
    if-ge v3, v0, :cond_2

    .line 981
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

    .line 982
    :goto_1
    if-nez v4, :cond_1

    .line 983
    new-instance v4, Lcom/veil/rear/StaticView$Ctl;

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, p0, v5}, Lcom/veil/rear/StaticView$Ctl;-><init>(Lcom/veil/rear/StaticView;Landroid/content/Context;)V

    .line 984
    iget-object v5, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 986
    :cond_1
    iget v5, p0, Lcom/veil/rear/StaticView;->dockPage:I

    mul-int/2addr v5, v2

    add-int/2addr v5, v3

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/veil/rear/CarWidgetButtons$Button;

    invoke-virtual {v4, v5}, Lcom/veil/rear/StaticView$Ctl;->set(Lcom/veil/rear/CarWidgetButtons$Button;)V

    .line 980
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 988
    :cond_2
    :goto_2
    iget-object p1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-le p1, v0, :cond_4

    .line 989
    iget-object p1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/veil/rear/StaticView$Ctl;

    .line 990
    iget-object v1, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    if-ne v1, p1, :cond_3

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    .line 991
    :cond_3
    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 992
    goto :goto_2

    .line 993
    :cond_4
    iget-object p1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->invalidate()V

    .line 994
    return-void
.end method

.method private cancelControlConfirmation()V
    .locals 2

    .line 1063
    iget-object v0, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    invoke-virtual {v0}, Lcom/veil/rear/StaticView$Ctl;->invalidate()V

    .line 1064
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    .line 1065
    iget-object v0, p0, Lcom/veil/rear/StaticView;->expireControl:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1066
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1067
    return-void
.end method

.method private carDown()F
    .locals 3

    .line 793
    sget-boolean v0, Lcom/veil/rear/License;->unlocked:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "sideUp"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private confirmArmedControl()V
    .locals 1

    .line 1090
    iget-object v0, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    .line 1091
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    .line 1092
    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/veil/rear/StaticView;->press(Lcom/veil/rear/StaticView$Ctl;)V

    .line 1093
    :cond_0
    return-void
.end method

.method private confirmationButton(Ljava/lang/String;IILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 2

    .line 561
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x3f666666    # 0.9f

    invoke-direct {p0, v0, p1, v1}, Lcom/veil/rear/StaticView;->text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object p1

    .line 562
    iget v0, p0, Lcom/veil/rear/StaticView;->rem:F

    const v1, 0x3f947ae1    # 1.16f

    mul-float/2addr v0, v1

    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 563
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 564
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v0, 0x1

    invoke-virtual {p1, p3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 565
    const/16 p3, 0x11

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 566
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 567
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 568
    invoke-virtual {p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 569
    const p2, 0x3f19999a    # 0.6f

    iget v0, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v0, p2

    invoke-virtual {p3, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 570
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 571
    new-instance p2, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda3;

    invoke-direct {p2, p4}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 572
    return-object p1
.end method

.method private dispatchBottomTouch(Landroid/view/MotionEvent;)V
    .locals 5

    .line 391
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/veil/rear/Panel;->rearTouched:J

    .line 392
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 393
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

    .line 394
    :cond_1
    iget-boolean v3, p0, Lcom/veil/rear/StaticView;->bottomTouchOnPin:Z

    if-eqz v3, :cond_2

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->pinPad:Lcom/veil/rear/PinPad;

    invoke-virtual {v0, p1}, Lcom/veil/rear/PinPad;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    return-void

    .line 396
    :cond_2
    iget-boolean v3, p0, Lcom/veil/rear/StaticView;->bottomTouchOnDock:Z

    if-nez v3, :cond_4

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->isShown()Z

    move-result v3

    if-nez v3, :cond_4

    .line 397
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->video:Lcom/veil/rear/CastPicture;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->staticView:Lcom/veil/rear/StaticView;

    if-ne v0, p0, :cond_3

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v1, v1, Lcom/veil/rear/Panel;->video:Lcom/veil/rear/CastPicture;

    invoke-virtual {v0, v1, p1}, Lcom/veil/rear/Panel;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 398
    :cond_3
    return-void

    .line 400
    :cond_4
    if-nez v0, :cond_6

    .line 401
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->isShown()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    .line 402
    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    .line 403
    invoke-virtual {v3}, Lcom/veil/rear/BackgroundPicker;->isOpen()Z

    move-result v3

    if-nez v3, :cond_5

    .line 404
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

    .line 405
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

    .line 407
    :cond_6
    iget-boolean v3, p0, Lcom/veil/rear/StaticView;->bottomTouchOnDock:Z

    if-nez v3, :cond_7

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    new-instance v1, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda10;-><init>()V

    invoke-virtual {v0, p1, v1}, Lcom/veil/rear/Panel;->sleepTap(Landroid/view/MotionEvent;Ljava/util/function/BooleanSupplier;)V

    return-void

    .line 408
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

    .line 409
    iget-object v3, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 410
    const/4 p1, 0x3

    if-eq v0, p1, :cond_8

    if-ne v0, v1, :cond_9

    :cond_8
    iput-boolean v2, p0, Lcom/veil/rear/StaticView;->bottomTouchOnDock:Z

    .line 411
    :cond_9
    return-void
.end method

.method private drawDockPage(III)Landroid/graphics/Bitmap;
    .locals 17

    .line 998
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    if-lez v1, :cond_3

    if-gtz v2, :cond_0

    goto :goto_2

    .line 999
    :cond_0
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1000
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1001
    iget-object v4, v0, Lcom/veil/rear/StaticView;->allControls:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x4

    mul-int/lit8 v11, p1, 0x4

    sub-int/2addr v4, v11

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 1002
    const/4 v13, 0x0

    move v4, v13

    :goto_0
    if-ge v4, v12, :cond_2

    .line 1003
    mul-int v5, v1, v4

    div-int/2addr v5, v12

    add-int/lit8 v14, v4, 0x1

    mul-int v6, v1, v14

    div-int/2addr v6, v12

    .line 1004
    new-instance v15, Lcom/veil/rear/StaticView$Ctl;

    invoke-virtual/range {p0 .. p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v15, v0, v7}, Lcom/veil/rear/StaticView$Ctl;-><init>(Lcom/veil/rear/StaticView;Landroid/content/Context;)V

    .line 1005
    iget-object v7, v0, Lcom/veil/rear/StaticView;->allControls:Ljava/util/List;

    add-int/2addr v4, v11

    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/veil/rear/CarWidgetButtons$Button;

    invoke-virtual {v15, v4}, Lcom/veil/rear/StaticView$Ctl;->set(Lcom/veil/rear/CarWidgetButtons$Button;)V

    .line 1006
    sub-int v4, v6, v5

    invoke-virtual {v15, v13, v13, v4, v2}, Lcom/veil/rear/StaticView$Ctl;->layout(IIII)V

    .line 1007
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

    .line 1008
    const/4 v5, 0x0

    invoke-virtual {v10, v13, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1009
    invoke-virtual {v15, v10}, Lcom/veil/rear/StaticView$Ctl;->draw(Landroid/graphics/Canvas;)V

    .line 1010
    invoke-virtual {v10, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1002
    move v4, v14

    const/4 v13, 0x0

    goto :goto_0

    .line 1012
    :cond_2
    return-object v3

    .line 998
    :cond_3
    :goto_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private enterBackgroundMode()V
    .locals 3

    .line 426
    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    if-nez v0, :cond_0

    return-void

    .line 427
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    .line 428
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

    .line 429
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->performHapticFeedback(I)Z

    .line 430
    iget-object v0, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    invoke-virtual {v0, v1}, Lcom/veil/rear/BackgroundPicker;->open(Lcom/veil/rear/SideBackground;)V

    .line 431
    return-void
.end method

.method private hideReceiptNow()V
    .locals 2

    .line 1052
    iget-object v0, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private iconHalf()F
    .locals 3

    .line 589
    sget-boolean v0, Lcom/veil/rear/License;->unlocked:Z

    const/16 v1, 0x64

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "iconScale"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 590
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

    .line 414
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

    .line 415
    invoke-virtual {v0}, Lcom/veil/rear/BackgroundPicker;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 416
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

    .line 417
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

    .line 418
    :cond_1
    iget v0, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 419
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

    .line 420
    iget v3, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3e2e147b    # 0.17f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 421
    iget v4, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    int-to-float v4, v4

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f3d70a4    # 0.74f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 422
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

    .line 415
    :cond_3
    :goto_0
    return v1
.end method

.method static synthetic lambda$confirmationButton$13(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 571
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$dispatchBottomTouch$10()Z
    .locals 1

    .line 407
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic lambda$new$1(Landroid/view/View;ILandroid/view/View;)V
    .locals 4

    .line 103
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

    .line 104
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v0, 0x50

    invoke-direct {p0, v3, p1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    return-void
.end method

.method static synthetic lambda$new$4(Landroid/view/View;)V
    .locals 0

    .line 276
    return-void
.end method

.method static synthetic lambda$new$6(Lcom/veil/rear/Panel;Lcom/veil/rear/SideBackground;)V
    .locals 0

    .line 323
    invoke-virtual {p0, p1}, Lcom/veil/rear/Panel;->selectBackground(Lcom/veil/rear/SideBackground;)V

    .line 324
    return-void
.end method

.method static synthetic lambda$popupButton$15(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1038
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$startGestureLayer$9()V
    .locals 0

    .line 371
    return-void
.end method

.method static synthetic lambda$syncModel$12(Ljava/lang/String;)V
    .locals 1

    .line 541
    const-string v0, "VeilModel"

    invoke-static {v0, p0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private layoutBackCard(Landroid/view/View;F)V
    .locals 6

    .line 633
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

    .line 634
    :cond_0
    const v0, 0x3ed70a3d    # 0.42f

    iget v1, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v1, 0xa

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 635
    iget v1, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    add-int/2addr v1, v0

    iget v2, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    add-int/2addr v2, v0

    .line 636
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v0

    sub-int/2addr v0, v1

    sub-int/2addr v0, v2

    const/4 v3, 0x1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 637
    int-to-float v4, v0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    mul-float/2addr v4, p2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 638
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 639
    iput p2, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 640
    const/4 v4, -0x2

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 641
    const/16 v4, 0x13

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 642
    sub-int/2addr v0, p2

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v1, v0

    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 643
    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 644
    iget p2, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    iput p2, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 645
    iget p2, p0, Lcom/veil/rear/StaticView;->cutoutBottom:I

    iput p2, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 646
    invoke-virtual {p1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 647
    return-void

    .line 633
    :cond_1
    :goto_0
    return-void
.end method

.method private layoutChrome()V
    .locals 6

    .line 597
    iget v0, p0, Lcom/veil/rear/StaticView;->safeLeft:I

    const v1, 0x3f19999a    # 0.6f

    iget v2, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/veil/rear/StaticView;->safeTop:I

    iget v2, p0, Lcom/veil/rear/StaticView;->rem:F

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v1, v2

    .line 598
    iget-object v2, p0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 599
    iget v4, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v0, v3

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 600
    const v0, 0x3e99999a    # 0.3f

    iget v3, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v1, v0

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 601
    iget-object v0, p0, Lcom/veil/rear/StaticView;->hero:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 605
    iget-object v0, p0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 606
    const/4 v1, -0x1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 607
    const/16 v1, 0x10

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 608
    iget v1, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 609
    iget v1, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 610
    iget-object v1, p0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 611
    const/4 v0, 0x2

    new-array v1, v0, [Landroid/view/View;

    iget-object v2, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    iget-object v4, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    aput-object v4, v1, v2

    :goto_0
    if-ge v3, v0, :cond_0

    aget-object v2, v1, v3

    .line 612
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 613
    iget v5, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    div-int/2addr v5, v0

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 614
    iget v5, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    div-int/2addr v5, v0

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 615
    invoke-virtual {v2, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 611
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 617
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 619
    const v1, 0x408b3333    # 4.35f

    iget v2, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v2, v1

    const v1, 0x4020f5c3    # 2.515f

    iget v3, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v3, v1

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->iconHalf()F

    move-result v1

    add-float/2addr v3, v1

    const/high16 v1, 0x40800000    # 4.0f

    add-float/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 622
    iget-object v1, p0, Lcom/veil/rear/StaticView;->fit:Lcom/veil/rear/RearFit;

    invoke-virtual {v1}, Lcom/veil/rear/RearFit;->dockSide()F

    move-result v1

    const v2, 0x3fb33333    # 1.4f

    add-float/2addr v1, v2

    iget v2, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0x28

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 623
    iget v2, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    add-int/2addr v2, v1

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 624
    iget v2, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    add-int/2addr v2, v1

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 625
    iget v1, p0, Lcom/veil/rear/StaticView;->safeBottom:I

    iget-object v2, p0, Lcom/veil/rear/StaticView;->fit:Lcom/veil/rear/RearFit;

    invoke-virtual {v2}, Lcom/veil/rear/RearFit;->dockUp()F

    move-result v2

    const v3, 0x3f733333    # 0.95f

    add-float/2addr v2, v3

    iget v3, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 626
    iget-object v1, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 627
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const v1, 0x3f6b851f    # 0.92f

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/StaticView;->layoutBackCard(Landroid/view/View;F)V

    .line 628
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const v1, 0x3f75c28f    # 0.96f

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/StaticView;->layoutBackCard(Landroid/view/View;F)V

    .line 629
    return-void
.end method

.method private mirrored()Z
    .locals 3

    .line 1376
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

.method private modelDrawn(Lcom/veil/rear/CarModel$Shot;)V
    .locals 1

    .line 545
    iget-object v0, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    if-nez v0, :cond_0

    return-void

    .line 546
    :cond_0
    iput-object p1, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    .line 547
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showProfile()V

    .line 548
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->placePicture()V

    .line 549
    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->turning:Z

    if-eqz v0, :cond_1

    return-void

    .line 550
    :cond_1
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showHint()V

    .line 551
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0, p1}, Lcom/veil/rear/Panel;->keepModelShot(Lcom/veil/rear/CarModel$Shot;)V

    .line 552
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->renderPreview()V

    .line 553
    return-void
.end method

.method private nextAt()Landroid/graphics/Rect;
    .locals 5

    .line 1293
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v1

    const v2, 0x4019999a    # 2.4f

    iget v3, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getTop()I

    move-result v2

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getHeight()I

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method private pageCount()I
    .locals 2

    .line 975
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

    .line 1030
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-direct {p0, v0, p1, v1}, Lcom/veil/rear/StaticView;->text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object p1

    .line 1031
    iget v0, p0, Lcom/veil/rear/StaticView;->rem:F

    const v1, 0x3f947ae1    # 1.16f

    mul-float/2addr v0, v1

    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1032
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1033
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1034
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1035
    const v0, 0x40333333    # 2.8f

    iget v1, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v1, 0x4c

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 1036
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

    .line 1037
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v4, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 1036
    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1038
    new-instance v0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda2;

    invoke-direct {v0, p2}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1039
    return-object p1
.end method

.method private prepareOfficial()V
    .locals 3

    .line 741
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

    .line 742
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

    .line 743
    return-void
.end method

.method private press(Lcom/veil/rear/StaticView$Ctl;)V
    .locals 6

    .line 1096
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

    .line 1097
    :cond_0
    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Lcom/veil/rear/StaticView$Ctl;->performHapticFeedback(I)Z

    .line 1098
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/veil/rear/StaticView$Ctl;->pending(Z)V

    .line 1099
    iput-boolean v0, p1, Lcom/veil/rear/StaticView$Ctl;->opening:Z

    .line 1100
    new-array v0, v0, [Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 1101
    iget-object v1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v1}, Lcom/veil/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v1

    .line 1102
    iget-object v2, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v3, p1, Lcom/veil/rear/StaticView$Ctl;->key:Ljava/lang/String;

    iget-object v4, p1, Lcom/veil/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    new-instance v5, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0, v0, p1, v1}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda4;-><init>(Lcom/veil/rear/StaticView;[ZLcom/veil/rear/StaticView$Ctl;Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4, v5}, Lcom/veil/rear/Panel;->pressWidget(Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/util/function/BiConsumer;)V

    .line 1120
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->widgetNeedsApp()Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0, v0, v1}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda5;-><init>(Lcom/veil/rear/StaticView;[ZLjava/lang/String;)V

    const-wide/16 v0, 0x1f4

    invoke-virtual {p0, p1, v0, v1}, Lcom/veil/rear/StaticView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1121
    :cond_1
    return-void

    .line 1096
    :cond_2
    :goto_0
    return-void
.end method

.method private static profileOf(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
    .locals 7

    .line 761
    invoke-static {p0}, Lcom/veil/rear/StaticView;->trim(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 762
    if-nez p1, :cond_0

    return-object v0

    .line 763
    :cond_0
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 764
    const/high16 p0, -0x40800000    # -1.0f

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {v5, p0, p1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 765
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

    .line 1056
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

    .line 1057
    return-void
.end method

.method private setReading(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 903
    invoke-static {p2}, Lcom/veil/rear/StaticView;->blank(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 904
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 905
    return-void
.end method

.method private showCharge(Ljava/lang/String;Lorg/json/JSONArray;)V
    .locals 10

    .line 675
    iget-object v0, p0, Lcom/veil/rear/StaticView;->chargeApp:Ljava/lang/String;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v1}, Lcom/veil/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 677
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/veil/rear/StaticView;->chargeApp:Ljava/lang/String;

    .line 678
    new-instance v0, Lcom/veil/rear/CarWidgetCharge;

    invoke-direct {v0}, Lcom/veil/rear/CarWidgetCharge;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/StaticView;->charge:Lcom/veil/rear/CarWidgetCharge;

    .line 680
    :cond_0
    iput-object p1, p0, Lcom/veil/rear/StaticView;->lastNote:Ljava/lang/String;

    .line 681
    iput-object p2, p0, Lcom/veil/rear/StaticView;->chargeReadings:Lorg/json/JSONArray;

    .line 682
    iget-object v0, p0, Lcom/veil/rear/StaticView;->charge:Lcom/veil/rear/CarWidgetCharge;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/veil/rear/CarWidgetCharge;->observe(Ljava/lang/String;J)V

    .line 683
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

    .line 684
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

    .line 685
    :goto_2
    nop

    .line 686
    const-string v3, ""

    move v4, v1

    move-object v5, v3

    :goto_3
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_5

    .line 687
    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 688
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

    .line 689
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "[^0-9.]"

    invoke-virtual {v5, v6, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 686
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 691
    :cond_5
    if-eqz p1, :cond_6

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_6

    move p2, v0

    goto :goto_4

    :cond_6
    move p2, v1

    .line 692
    :goto_4
    if-eqz p2, :cond_7

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2

    goto :goto_5

    :cond_7
    const/high16 p2, -0x40800000    # -1.0f

    :goto_5
    iput p2, p0, Lcom/veil/rear/StaticView;->chargeLevel:F

    .line 693
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showEnergy()V

    .line 694
    iget-object p2, p0, Lcom/veil/rear/StaticView;->charging:Landroid/widget/TextView;

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 695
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

    .line 696
    if-nez p1, :cond_9

    iput-boolean v1, p0, Lcom/veil/rear/StaticView;->picked:Z

    .line 697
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

    .line 698
    :goto_7
    iget-boolean p1, p0, Lcom/veil/rear/StaticView;->green:Z

    if-ne v0, p1, :cond_c

    return-void

    .line 699
    :cond_c
    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->green:Z

    .line 700
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->reload()V

    .line 701
    return-void
.end method

.method private showControlConfirmation(Lcom/veil/rear/StaticView$Ctl;)V
    .locals 4

    .line 1070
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

    .line 1071
    :cond_0
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    .line 1072
    iput-object p1, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    .line 1073
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/veil/rear/StaticView$Ctl;->label:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v1}, Lcom/veil/rear/Panel;->castAppName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6309\u4e0b"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u7684\u8fd9\u4e2a\u6309\u94ae\uff1f"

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

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1074
    const/high16 v0, 0x40400000    # 3.0f

    iget v1, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1075
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p1, Lcom/veil/rear/StaticView$Ctl;->icon:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 1076
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v0, v0}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    .line 1077
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/veil/rear/StaticView$Ctl;->tint(I)Landroid/graphics/ColorFilter;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/BitmapDrawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 1078
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationText:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1079
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationCard:Landroid/widget/LinearLayout;

    const v1, 0x3f75c28f    # 0.96f

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/StaticView;->layoutBackCard(Landroid/view/View;F)V

    .line 1080
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/veil/rear/AppTheme;->accent(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1081
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/veil/rear/AppTheme;->onAccent(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1082
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1083
    iget-object v0, p0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 1084
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->wakeForWidget()V

    .line 1085
    iget-object v0, p0, Lcom/veil/rear/StaticView;->expireControl:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f40

    invoke-virtual {p0, v0, v1, v2}, Lcom/veil/rear/StaticView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1086
    invoke-virtual {p1}, Lcom/veil/rear/StaticView$Ctl;->invalidate()V

    .line 1087
    return-void

    .line 1070
    :cond_2
    :goto_1
    return-void
.end method

.method private showEnergy()V
    .locals 4

    .line 670
    iget v0, p0, Lcom/veil/rear/StaticView;->gauge:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/veil/rear/StaticView;->gauge:F

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/veil/rear/StaticView;->chargeLevel:F

    .line 671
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

    .line 672
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/StaticView;->energy:Landroid/widget/ImageView;

    if-ltz v1, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 673
    return-void
.end method

.method private showFacts(Lorg/json/JSONArray;)V
    .locals 16

    .line 867
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    .line 868
    :goto_0
    iget-object v4, v0, Lcom/veil/rear/StaticView;->shownFacts:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-void

    .line 869
    :cond_1
    iput-object v3, v0, Lcom/veil/rear/StaticView;->shownFacts:Ljava/lang/String;

    .line 870
    iget-object v3, v0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 871
    nop

    .line 872
    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v6, v3

    move v5, v4

    :goto_1
    if-eqz v1, :cond_9

    const/4 v7, 0x6

    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-ge v5, v7, :cond_9

    .line 873
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 874
    if-nez v7, :cond_2

    goto/16 :goto_5

    .line 875
    :cond_2
    const/16 v8, 0x10

    const/4 v9, -0x2

    if-eqz v6, :cond_3

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v10

    const/4 v11, 0x3

    if-ne v10, v11, :cond_4

    .line 876
    :cond_3
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v6, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 877
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 878
    const v10, 0x3e99999a    # 0.3f

    iget v11, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v11, v10

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v6, v4, v10, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 879
    iget-object v10, v0, Lcom/veil/rear/StaticView;->facts:Landroid/widget/LinearLayout;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 881
    :cond_4
    const-string v10, "icon"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_5

    move v11, v4

    goto :goto_2

    :cond_5
    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "ic_"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/veil/rear/StaticView;->icon(Ljava/lang/String;)I

    move-result v11

    .line 883
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v12

    if-nez v11, :cond_6

    const-string v13, "name"

    invoke-virtual {v7, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_3

    :cond_6
    move-object v13, v2

    :goto_3
    const-string v14, "text"

    invoke-virtual {v7, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/high16 v13, 0x3f400000    # 0.75f

    invoke-direct {v0, v12, v9, v13}, Lcom/veil/rear/StaticView;->text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v9

    .line 884
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 885
    if-eqz v11, :cond_8

    .line 886
    const-string v8, "battery"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    new-instance v8, Lcom/veil/rear/BatteryIcon;

    invoke-virtual {v7, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/veil/rear/BatteryIcon;->level(Ljava/lang/String;)F

    move-result v7

    invoke-direct {v8, v7}, Lcom/veil/rear/BatteryIcon;-><init>(F)V

    goto :goto_4

    .line 887
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7, v11}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v8

    .line 888
    :goto_4
    iget v7, v0, Lcom/veil/rear/StaticView;->rem:F

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget v10, v0, Lcom/veil/rear/StaticView;->rem:F

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-virtual {v8, v4, v4, v7, v10}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 889
    invoke-virtual {v9, v8, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 890
    const v7, 0x3e19999a    # 0.15f

    iget v8, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 892
    :cond_8
    const v7, 0x3f0ccccd    # 0.55f

    iget v8, v0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v9, v4, v4, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 893
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 872
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 895
    :cond_9
    invoke-direct/range {p0 .. p0}, Lcom/veil/rear/StaticView;->applyColors()V

    .line 896
    return-void
.end method

.method private showHint()V
    .locals 3

    .line 965
    iget-object v0, p0, Lcom/veil/rear/StaticView;->problem:Ljava/lang/String;

    .line 966
    if-nez v0, :cond_1

    iget-object v1, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/veil/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/veil/rear/StaticView;->officialProfile:Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v1}, Lcom/veil/rear/Panel;->noCar()Z

    move-result v1

    if-nez v1, :cond_1

    .line 967
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->widgetHasPicture()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u6b63\u5728\u8bfb\u53d6\u539f\u5382\u8f66\u56fe\u2026"

    goto :goto_0

    :cond_0
    const-string v0, "\u8fd8\u6ca1\u6709\u9002\u914d\u8fd9\u4e2a\u5e94\u7528\u7684\u8f66\u56fe\n\u53ef\u4ee5\u5728\u624b\u673a\u4e0a\u7684 Veil \u91cc\u5bfc\u5165"

    .line 968
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 969
    iget-object v1, p0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 970
    iget-object v1, p0, Lcom/veil/rear/StaticView;->hint:Landroid/widget/TextView;

    if-nez v0, :cond_2

    const/16 v2, 0x8

    :cond_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 971
    return-void
.end method

.method private showProfile()V
    .locals 5

    .line 745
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

    .line 746
    :goto_1
    iget-object v2, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v2}, Lcom/veil/rear/Panel;->noCar()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    move-object v0, v3

    move-object v1, v0

    .line 747
    :cond_2
    iget-object v2, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    if-eqz v2, :cond_4

    .line 748
    iget-object v0, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    iget-object v0, v0, Lcom/veil/rear/CarModel$Shot;->lit:Landroid/graphics/Bitmap;

    .line 749
    iget-object v2, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    iget-object v2, v2, Lcom/veil/rear/CarModel$Shot;->dark:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_3

    iget-object v1, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    iget-object v1, v1, Lcom/veil/rear/CarModel$Shot;->dark:Landroid/graphics/Bitmap;

    goto :goto_2

    .line 750
    :cond_3
    iget-boolean v2, p0, Lcom/veil/rear/StaticView;->turning:Z

    if-nez v2, :cond_4

    move-object v1, v3

    .line 752
    :cond_4
    :goto_2
    iget-object v2, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    sget-object v4, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    if-ne v2, v4, :cond_5

    if-eqz v1, :cond_5

    move-object v2, v1

    goto :goto_3

    :cond_5
    move-object v2, v0

    .line 753
    :goto_3
    iget-object v4, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 754
    iget-object v4, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    if-eqz v2, :cond_6

    const/4 v2, 0x0

    goto :goto_4

    :cond_6
    const/16 v2, 0x8

    :goto_4
    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 755
    iget-object v2, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    if-nez v2, :cond_7

    iget-object v2, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {v2, v0, v1}, Lcom/veil/rear/BackgroundPicker;->setCar(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    goto :goto_6

    .line 756
    :cond_7
    iget-boolean v2, p0, Lcom/veil/rear/StaticView;->turning:Z

    if-nez v2, :cond_9

    iget-object v2, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-static {v0}, Lcom/veil/rear/StaticView;->trim(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v1, :cond_8

    goto :goto_5

    :cond_8
    invoke-static {v1}, Lcom/veil/rear/StaticView;->trim(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_5
    invoke-virtual {v2, v0, v3}, Lcom/veil/rear/BackgroundPicker;->setCar(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    .line 757
    :cond_9
    :goto_6
    return-void
.end method

.method private showPrompt(Ljava/lang/String;)V
    .locals 8

    .line 1016
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    .line 1017
    iput-object p1, p0, Lcom/veil/rear/StaticView;->shownPrompt:Ljava/lang/String;

    .line 1018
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

    .line 1019
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popupText:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1020
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1021
    const/4 v0, 0x2

    new-array v2, v0, [Z

    fill-array-data v2, :array_0

    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_2

    aget-boolean v4, v2, v3

    .line 1022
    iget-object v5, p0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_1

    const-string v6, "\u786e\u8ba4"

    goto :goto_2

    :cond_1
    const-string v6, "\u53d6\u6d88"

    :goto_2
    new-instance v7, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda8;

    invoke-direct {v7, p0, p1, v4}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda8;-><init>(Lcom/veil/rear/StaticView;Ljava/lang/String;Z)V

    invoke-direct {p0, v6, v7}, Lcom/veil/rear/StaticView;->popupButton(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1021
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1026
    :cond_2
    iget-object p1, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1027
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

    .line 955
    iget-object v0, p0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    const-string v1, "range"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/StaticView;->setReading(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 956
    iget-object v0, p0, Lcom/veil/rear/StaticView;->unit:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->range:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 957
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

    .line 958
    const-string v0, "gauge"

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/veil/rear/StaticView;->gauge:F

    .line 959
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showEnergy()V

    .line 960
    const-string v0, "readings"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/veil/rear/StaticView;->showFacts(Lorg/json/JSONArray;)V

    .line 961
    iget-object v0, p0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    const-string v1, "updated"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 962
    return-void
.end method

.method private snap(I)Landroid/graphics/Bitmap;
    .locals 13

    .line 1272
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1273
    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1274
    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    const/high16 v2, -0x1000000

    invoke-virtual {v7, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 1275
    :cond_0
    iput p1, p0, Lcom/veil/rear/StaticView;->snap:I

    .line 1277
    const/4 v8, 0x0

    :try_start_0
    invoke-virtual {p0, v7}, Lcom/veil/rear/StaticView;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 1278
    if-ne p1, v1, :cond_1

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->pageCount()I

    move-result p1

    const/4 v1, 0x1

    if-le p1, v1, :cond_1

    .line 1279
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->nextAt()Landroid/graphics/Rect;

    move-result-object p1

    .line 1280
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 1281
    const v1, -0x4c000001

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1282
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1283
    iget v1, p0, Lcom/veil/rear/StaticView;->rem:F

    const v2, 0x3e23d70a    # 0.16f

    mul-float/2addr v1, v2

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1284
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1285
    invoke-virtual {p1}, Landroid/graphics/Rect;->exactCenterX()F

    move-result p1

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/veil/rear/StaticView;->rem:F

    const v3, 0x4020f5c3    # 2.515f

    mul-float/2addr v2, v3

    sub-float v10, v1, v2

    iget v1, p0, Lcom/veil/rear/StaticView;->rem:F

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v11, v1, v2

    .line 1286
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v11, v1

    sub-float v12, p1, v1

    sub-float v3, v10, v11

    add-float/2addr p1, v1

    move-object v1, v7

    move v2, v12

    move v4, p1

    move v5, v10

    move-object v6, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1287
    add-float v5, v10, v11

    move-object v1, v7

    move v2, p1

    move v3, v10

    move v4, v12

    move-object v6, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1289
    :cond_1
    iput v8, p0, Lcom/veil/rear/StaticView;->snap:I

    .line 1290
    return-object v0

    .line 1289
    :catchall_0
    move-exception p1

    iput v8, p0, Lcom/veil/rear/StaticView;->snap:I

    throw p1
.end method

.method static solid(Landroid/graphics/Bitmap;)[I
    .locals 17

    .line 774
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 775
    new-array v10, v8, [I

    .line 776
    const/4 v0, -0x1

    const/4 v11, 0x0

    move v12, v0

    move v13, v12

    move v15, v8

    move/from16 v16, v9

    move v14, v11

    :goto_0
    if-ge v14, v9, :cond_6

    .line 777
    const/4 v4, 0x0

    const/4 v7, 0x1

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object v1, v10

    move v3, v8

    move v5, v14

    move v6, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 778
    move v1, v11

    move/from16 v0, v16

    :goto_1
    if-ge v1, v8, :cond_5

    .line 779
    aget v2, v10, v1

    ushr-int/lit8 v2, v2, 0x18

    const/16 v3, 0xc

    if-ge v2, v3, :cond_0

    goto :goto_2

    .line 780
    :cond_0
    if-ge v1, v15, :cond_1

    move v15, v1

    .line 781
    :cond_1
    if-le v1, v12, :cond_2

    move v12, v1

    .line 782
    :cond_2
    if-ge v14, v0, :cond_3

    move v0, v14

    .line 783
    :cond_3
    if-le v14, v13, :cond_4

    move v13, v14

    .line 778
    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 776
    :cond_5
    add-int/lit8 v14, v14, 0x1

    move/from16 v16, v0

    goto :goto_0

    .line 786
    :cond_6
    if-gez v12, :cond_7

    const/4 v0, 0x0

    goto :goto_3

    :cond_7
    const/4 v0, 0x4

    new-array v0, v0, [I

    aput v15, v0, v11

    const/4 v1, 0x1

    aput v16, v0, v1

    const/4 v2, 0x2

    add-int/2addr v12, v1

    aput v12, v0, v2

    const/4 v2, 0x3

    add-int/2addr v13, v1

    aput v13, v0, v2

    :goto_3
    return-object v0
.end method

.method private spot(Lcom/veil/rear/StockCard$Page;Landroid/view/View;Ljava/lang/String;)Lcom/veil/rear/StockCard$Spot;
    .locals 4

    .line 1336
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1338
    nop

    :goto_0
    if-eq p2, p0, :cond_0

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    goto :goto_0

    .line 1339
    :cond_0
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result p2

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getHeight()I

    move-result v1

    invoke-virtual {v0, v3, v3, p2, v1}, Landroid/graphics/Rect;->intersect(IIII)Z

    move-result p2

    if-nez p2, :cond_1

    const/4 p1, 0x0

    return-object p1

    .line 1340
    :cond_1
    new-instance p2, Lcom/veil/rear/StockCard$Spot;

    invoke-direct {p2, v0, p3}, Lcom/veil/rear/StockCard$Spot;-><init>(Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 1341
    iget-object p1, p1, Lcom/veil/rear/StockCard$Page;->spots:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1342
    return-object p2
.end method

.method private startGestureLayer()V
    .locals 10

    .line 363
    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->gestureLayerStarting:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 364
    :cond_0
    invoke-static {}, Lcom/veil/rear/Shizuku;->granted()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 365
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->gestureLayerStarting:Z

    .line 367
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 368
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 369
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v4

    iget v5, v1, Landroid/graphics/Point;->x:I

    iget v6, v1, Landroid/graphics/Point;->y:I

    new-instance v7, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda23;

    invoke-direct {v7, p0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda23;-><init>(Lcom/veil/rear/StaticView;)V

    new-instance v8, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda24;

    invoke-direct {v8}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda24;-><init>()V

    new-instance v9, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda25;

    invoke-direct {v9, p0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda25;-><init>(Lcom/veil/rear/StaticView;)V

    move-object v3, p0

    invoke-static/range {v3 .. v9}, Lcom/veil/rear/GestureEdgeLayer;->start(Landroid/view/View;IIILjava/lang/Runnable;Ljava/lang/Runnable;Ljava/util/function/Consumer;)Lcom/veil/rear/GestureEdgeLayer;

    move-result-object v1

    iput-object v1, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    .line 372
    iget-boolean v1, p0, Lcom/veil/rear/StaticView;->away:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/veil/rear/GestureEdgeLayer;->cover(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 373
    :catchall_0
    move-exception v1

    .line 374
    :try_start_1
    const-string v2, "LynkGesture"

    const-string v3, "start failed"

    invoke-static {v2, v3, v1}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 376
    :cond_2
    :goto_0
    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->gestureLayerStarting:Z

    .line 377
    nop

    .line 378
    return-void

    .line 376
    :catchall_1
    move-exception v1

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->gestureLayerStarting:Z

    .line 377
    throw v1

    .line 363
    :cond_3
    :goto_1
    return-void
.end method

.method private startTurning(Landroid/view/MotionEvent;)V
    .locals 1

    .line 514
    iget-object v0, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    if-nez v0, :cond_0

    return-void

    .line 515
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->turning:Z

    .line 516
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/veil/rear/StaticView;->turnX:F

    .line 517
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/StaticView;->turnY:F

    .line 518
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->modelYaw()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/StaticView;->yaw:F

    .line 519
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->modelPitch()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/StaticView;->pitch:F

    .line 520
    return-void
.end method

.method private text(Landroid/content/Context;Ljava/lang/String;F)Landroid/widget/TextView;
    .locals 1

    .line 576
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 577
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 578
    iget p1, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr p3, p1

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 579
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 580
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 581
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 582
    return-object v0
.end method

.method static trim(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 6

    .line 769
    invoke-static {p0}, Lcom/veil/rear/StaticView;->solid(Landroid/graphics/Bitmap;)[I

    move-result-object v0

    .line 770
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v4, v0, v3

    const/4 v5, 0x2

    aget v5, v0, v5

    aget v1, v0, v1

    sub-int/2addr v5, v1

    const/4 v1, 0x3

    aget v1, v0, v1

    aget v0, v0, v3

    sub-int/2addr v1, v0

    invoke-static {p0, v2, v4, v5, v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private turnTo(Landroid/view/MotionEvent;)V
    .locals 5

    .line 522
    iget-object v0, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    if-nez v0, :cond_0

    return-void

    .line 523
    :cond_0
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v2, 0x43340000    # 180.0f

    div-float/2addr v2, v0

    .line 524
    iget v0, p0, Lcom/veil/rear/StaticView;->yaw:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/veil/rear/StaticView;->turnX:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v2

    add-float/2addr v0, v3

    iput v0, p0, Lcom/veil/rear/StaticView;->yaw:F

    .line 525
    iget v0, p0, Lcom/veil/rear/StaticView;->pitch:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/veil/rear/StaticView;->turnY:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v2

    mul-float/2addr v3, v1

    add-float/2addr v0, v3

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, -0x3f800000    # -4.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/veil/rear/StaticView;->pitch:F

    .line 526
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/veil/rear/StaticView;->turnX:F

    .line 527
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/StaticView;->turnY:F

    .line 528
    iget-object p1, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget v1, p0, Lcom/veil/rear/StaticView;->yaw:F

    iget v2, p0, Lcom/veil/rear/StaticView;->pitch:F

    iget-object v3, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    sget-object v4, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    if-ne v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    iget-boolean v4, p0, Lcom/veil/rear/StaticView;->green:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/veil/rear/Panel;->modelLook(FFZZ)Lcom/veil/rear/CarModel$Look;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/veil/rear/CarModel;->show(Lcom/veil/rear/CarModel$Look;)V

    .line 529
    return-void
.end method

.method private turns()Z
    .locals 1

    .line 1270
    iget-object v0, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->modelCar()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method away(Z)V
    .locals 1

    .line 384
    iput-boolean p1, p0, Lcom/veil/rear/StaticView;->away:Z

    .line 385
    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Lcom/veil/rear/GestureEdgeLayer;->cover(I)V

    .line 386
    :cond_1
    return-void
.end method

.method backgroundPicked()V
    .locals 2

    .line 662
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

.method carMoved()V
    .locals 5

    .line 795
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->placePicture()V

    .line 796
    iget-object v0, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    sget-object v1, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/veil/rear/StaticView;->green:Z

    iget-object v2, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v2}, Lcom/veil/rear/Panel;->noCar()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->carDown()F

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v1, v2, v3}, Lcom/veil/rear/Backlight;->scene(ZZZF)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 797
    :cond_0
    return-void
.end method

.method cardPage()Lcom/veil/rear/StockCard$Page;
    .locals 11

    .line 1297
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getHeight()I

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 1298
    :cond_0
    new-instance v0, Lcom/veil/rear/StockCard$Page;

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getHeight()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/veil/rear/StockCard$Page;-><init>(II)V

    .line 1299
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/veil/rear/StaticView;->snap(I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lcom/veil/rear/StockCard$Page;->base:Landroid/graphics/Bitmap;

    .line 1300
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lcom/veil/rear/StaticView;->snap(I)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v0, Lcom/veil/rear/StockCard$Page;->top:Landroid/graphics/Bitmap;

    .line 1301
    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lcom/veil/rear/StaticView;->snap(I)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v0, Lcom/veil/rear/StockCard$Page;->dim:Landroid/graphics/Bitmap;

    .line 1302
    iget-object v3, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 1303
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->turns()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    if-eqz v3, :cond_2

    .line 1304
    const/16 v4, 0x9

    new-array v4, v4, [F

    .line 1305
    iget-object v6, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v6}, Landroid/widget/ImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/graphics/Matrix;->getValues([F)V

    .line 1306
    iget-object v6, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v6}, Lcom/veil/rear/Panel;->modelFile()Ljava/io/File;

    move-result-object v6

    iput-object v6, v0, Lcom/veil/rear/StockCard$Page;->model:Ljava/io/File;

    .line 1307
    iget-object v6, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v7, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v7}, Lcom/veil/rear/Panel;->modelYaw()F

    move-result v7

    iget-object v8, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v8}, Lcom/veil/rear/Panel;->modelPitch()F

    move-result v8

    iget-object v9, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    sget-object v10, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    if-ne v9, v10, :cond_1

    move v9, v1

    goto :goto_0

    :cond_1
    move v9, v5

    :goto_0
    iget-boolean v10, p0, Lcom/veil/rear/StaticView;->green:Z

    invoke-virtual {v6, v7, v8, v9, v10}, Lcom/veil/rear/Panel;->modelLook(FFZZ)Lcom/veil/rear/CarModel$Look;

    move-result-object v6

    iput-object v6, v0, Lcom/veil/rear/StockCard$Page;->look:Lcom/veil/rear/CarModel$Look;

    .line 1308
    aget v6, v4, v5

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v6, v3

    const/high16 v3, 0x443e0000    # 760.0f

    div-float/2addr v6, v3

    iput v6, v0, Lcom/veil/rear/StockCard$Page;->scale:F

    .line 1309
    iget-object v3, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getLeft()I

    move-result v3

    int-to-float v3, v3

    aget v6, v4, v2

    add-float/2addr v3, v6

    iput v3, v0, Lcom/veil/rear/StockCard$Page;->x:F

    .line 1310
    iget-object v3, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getTop()I

    move-result v3

    int-to-float v3, v3

    const/4 v6, 0x5

    aget v4, v4, v6

    add-float/2addr v3, v4

    iput v3, v0, Lcom/veil/rear/StockCard$Page;->y:F

    .line 1312
    :cond_2
    iget-object v3, p0, Lcom/veil/rear/StaticView;->confirmation:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    if-eqz v3, :cond_3

    .line 1313
    iget-object v1, p0, Lcom/veil/rear/StaticView;->confirmationCancel:Landroid/widget/TextView;

    const-string v2, "cancel"

    invoke-direct {p0, v0, v1, v2}, Lcom/veil/rear/StaticView;->spot(Lcom/veil/rear/StockCard$Page;Landroid/view/View;Ljava/lang/String;)Lcom/veil/rear/StockCard$Spot;

    .line 1314
    iget-object v1, p0, Lcom/veil/rear/StaticView;->confirmationOk:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    iget-object v2, v2, Lcom/veil/rear/StaticView$Ctl;->key:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ok:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/veil/rear/StaticView;->spot(Lcom/veil/rear/StockCard$Page;Landroid/view/View;Ljava/lang/String;)Lcom/veil/rear/StockCard$Spot;

    goto/16 :goto_4

    .line 1315
    :cond_3
    iget-object v3, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    if-nez v3, :cond_4

    iget-object v3, p0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ne v3, v2, :cond_4

    .line 1316
    iget-object v2, p0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lcom/veil/rear/StaticView;->shownPrompt:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "answer0:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v2, v3}, Lcom/veil/rear/StaticView;->spot(Lcom/veil/rear/StockCard$Page;Landroid/view/View;Ljava/lang/String;)Lcom/veil/rear/StockCard$Spot;

    .line 1317
    iget-object v2, p0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/veil/rear/StaticView;->shownPrompt:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "answer1:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lcom/veil/rear/StaticView;->spot(Lcom/veil/rear/StockCard$Page;Landroid/view/View;Ljava/lang/String;)Lcom/veil/rear/StockCard$Spot;

    goto/16 :goto_4

    .line 1319
    :cond_4
    nop

    :goto_1
    iget-object v2, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v5, v2, :cond_6

    .line 1320
    iget-object v2, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/veil/rear/StaticView$Ctl;

    .line 1321
    iget-object v3, v2, Lcom/veil/rear/StaticView$Ctl;->key:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "press:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v2, v3}, Lcom/veil/rear/StaticView;->spot(Lcom/veil/rear/StockCard$Page;Landroid/view/View;Ljava/lang/String;)Lcom/veil/rear/StockCard$Spot;

    move-result-object v3

    .line 1322
    if-nez v3, :cond_5

    goto :goto_2

    .line 1323
    :cond_5
    iget-object v4, v3, Lcom/veil/rear/StockCard$Spot;->at:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->centerX()I

    move-result v4

    iget-object v6, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getTop()I

    move-result v6

    invoke-virtual {v2}, Lcom/veil/rear/StaticView$Ctl;->getBottom()I

    move-result v2

    add-int/2addr v6, v2

    const v2, 0x4020f5c3    # 2.515f

    iget v7, p0, Lcom/veil/rear/StaticView;->rem:F

    mul-float/2addr v7, v2

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v2

    sub-int/2addr v6, v2

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->iconHalf()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 1324
    new-instance v7, Landroid/graphics/Rect;

    sub-int v8, v4, v2

    sub-int v9, v6, v2

    add-int/2addr v4, v2

    add-int/2addr v6, v2

    invoke-direct {v7, v8, v9, v4, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v7, v3, Lcom/veil/rear/StockCard$Spot;->lit:Landroid/graphics/Rect;

    .line 1319
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1326
    :cond_6
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->pageCount()I

    move-result v2

    if-le v2, v1, :cond_8

    .line 1327
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->nextAt()Landroid/graphics/Rect;

    move-result-object v1

    .line 1328
    iget-object v2, v0, Lcom/veil/rear/StockCard$Page;->spots:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/veil/rear/StockCard$Spot;

    iget-object v4, v3, Lcom/veil/rear/StockCard$Spot;->at:Landroid/graphics/Rect;

    iget-object v3, v3, Lcom/veil/rear/StockCard$Spot;->at:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    iget v5, v1, Landroid/graphics/Rect;->left:I

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v4, Landroid/graphics/Rect;->right:I

    goto :goto_3

    .line 1329
    :cond_7
    iget-object v2, v0, Lcom/veil/rear/StockCard$Page;->spots:Ljava/util/List;

    new-instance v3, Lcom/veil/rear/StockCard$Spot;

    const-string v4, "next"

    invoke-direct {v3, v1, v4}, Lcom/veil/rear/StockCard$Spot;-><init>(Landroid/graphics/Rect;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1331
    :cond_8
    iget-object v1, p0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->length()I

    move-result v1

    if-lez v1, :cond_9

    iget-object v1, p0, Lcom/veil/rear/StaticView;->updated:Landroid/widget/TextView;

    const-string v2, "refresh"

    invoke-direct {p0, v0, v1, v2}, Lcom/veil/rear/StaticView;->spot(Lcom/veil/rear/StockCard$Page;Landroid/view/View;Ljava/lang/String;)Lcom/veil/rear/StockCard$Spot;

    .line 1333
    :cond_9
    :goto_4
    return-object v0

    .line 1297
    :cond_a
    :goto_5
    const/4 v0, 0x0

    return-object v0
.end method

.method cardTap(Ljava/lang/String;)V
    .locals 5

    .line 1346
    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 1347
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const-string v3, "answer1"

    sparse-switch v2, :sswitch_data_0

    :cond_1
    goto :goto_1

    :sswitch_0
    const-string v2, "refresh"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x4

    goto :goto_2

    :sswitch_1
    const-string v2, "press"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x6

    goto :goto_2

    :sswitch_2
    const-string v2, "next"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x5

    goto :goto_2

    :sswitch_3
    const-string v2, "ok"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v4

    goto :goto_2

    :sswitch_4
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x3

    goto :goto_2

    :sswitch_5
    const-string v2, "answer0"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x2

    goto :goto_2

    :sswitch_6
    const-string v2, "cancel"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v1

    goto :goto_2

    :goto_1
    const/4 v2, -0x1

    :goto_2
    packed-switch v2, :pswitch_data_0

    goto/16 :goto_5

    .line 1362
    :pswitch_0
    nop

    :goto_3
    iget-object v0, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_6

    .line 1363
    iget-object v0, p0, Lcom/veil/rear/StaticView;->dock:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/veil/rear/StaticView$Ctl;

    .line 1364
    iget-object v2, v0, Lcom/veil/rear/StaticView$Ctl;->key:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1362
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 1365
    :cond_2
    iget-boolean p1, v0, Lcom/veil/rear/StaticView$Ctl;->available:Z

    if-nez p1, :cond_4

    iget-boolean p1, v0, Lcom/veil/rear/StaticView$Ctl;->waiting:Z

    if-eqz p1, :cond_3

    const-string p1, "\u6b63\u5728\u8bfb\u53d6\u5c0f\u7ec4\u4ef6\uff0c\u7a0d\u7b49\u4e00\u4e0b"

    goto :goto_4

    :cond_3
    const-string p1, "\u5c0f\u7ec4\u4ef6\u6309\u94ae\u73b0\u5728\u4e0d\u53ef\u7528"

    :goto_4
    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    return-void

    .line 1367
    :cond_4
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object p1, p1, Lcom/veil/rear/Panel;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1}, Lcom/veil/rear/PinPad;->needed(Landroid/content/SharedPreferences;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->openCard()V

    .line 1368
    :cond_5
    invoke-static {v0}, Lcom/veil/rear/StaticView$Ctl;->-$$Nest$moperate(Lcom/veil/rear/StaticView$Ctl;)V

    .line 1369
    return-void

    .line 1371
    :cond_6
    const-string p1, "\u6309\u94ae\u53d8\u4e86\uff0c\u8bf7\u518d\u70b9\u4e00\u6b21"

    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 1372
    goto :goto_5

    .line 1358
    :pswitch_1
    iget p1, p0, Lcom/veil/rear/StaticView;->dockPage:I

    add-int/2addr p1, v4

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->pageCount()I

    move-result v0

    rem-int/2addr p1, v0

    iput p1, p0, Lcom/veil/rear/StaticView;->dockPage:I

    .line 1359
    iget-object p1, p0, Lcom/veil/rear/StaticView;->allControls:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->buildDock(Ljava/util/List;)V

    .line 1360
    goto :goto_5

    .line 1356
    :pswitch_2
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->refresh()V

    goto :goto_5

    .line 1354
    :pswitch_3
    iget-object v1, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, p0, Lcom/veil/rear/StaticView;->shownPrompt:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/veil/rear/StaticView;->popupButtons:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_5

    .line 1350
    :pswitch_4
    iget-object v0, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/veil/rear/StaticView;->armedControl:Lcom/veil/rear/StaticView$Ctl;

    iget-object v0, v0, Lcom/veil/rear/StaticView$Ctl;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->confirmArmedControl()V

    goto :goto_5

    .line 1351
    :cond_7
    const-string p1, "\u7b49\u592a\u4e45\u4e86\uff0c\u8bf7\u91cd\u65b0\u70b9\u6309\u94ae"

    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 1352
    goto :goto_5

    .line 1348
    :pswitch_5
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    .line 1375
    :cond_8
    :goto_5
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5185d186 -> :sswitch_6
        -0x328247ce -> :sswitch_5
        -0x328247cd -> :sswitch_4
        0xddc -> :sswitch_3
        0x338af3 -> :sswitch_2
        0x65fa443 -> :sswitch_1
        0x40b292db -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method chargeSwitched()V
    .locals 2

    .line 664
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->picked:Z

    iget-object v0, p0, Lcom/veil/rear/StaticView;->lastNote:Ljava/lang/String;

    iget-object v1, p0, Lcom/veil/rear/StaticView;->chargeReadings:Lorg/json/JSONArray;

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/StaticView;->showCharge(Ljava/lang/String;Lorg/json/JSONArray;)V

    return-void
.end method

.method coverPage(Z)V
    .locals 1

    .line 381
    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->away:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    invoke-virtual {v0, p1}, Lcom/veil/rear/GestureEdgeLayer;->cover(I)V

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 447
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 448
    iget-object v1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    new-instance v2, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/StaticView;Landroid/view/MotionEvent;)V

    invoke-virtual {v1, p1, v2}, Lcom/veil/rear/Panel;->sleepTap(Landroid/view/MotionEvent;Ljava/util/function/BooleanSupplier;)V

    .line 449
    if-nez v0, :cond_0

    .line 450
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 451
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getVisibility()I

    move-result v3

    iget-object v4, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    .line 452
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

    .line 450
    const-string v2, "LynkPicker"

    invoke-static {v2, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    :cond_0
    iget-object v1, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {v1}, Lcom/veil/rear/BackgroundPicker;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 455
    :cond_1
    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/veil/rear/StaticView;->inBackgroundGestureZone(FF)Z

    move-result v1

    if-nez v1, :cond_2

    .line 456
    iget-object v0, p0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 457
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    .line 458
    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    .line 459
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 461
    :cond_2
    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->turning:Z

    if-eqz v0, :cond_3

    goto :goto_0

    .line 463
    :cond_3
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 462
    :cond_4
    :goto_0
    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    .locals 5

    .line 1260
    iget v0, p0, Lcom/veil/rear/StaticView;->snap:I

    if-eqz v0, :cond_7

    .line 1262
    iget-object v0, p0, Lcom/veil/rear/StaticView;->clock:Lcom/veil/rear/RearClock;

    const/4 v1, 0x0

    if-eq p2, v0, :cond_6

    iget-object v0, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    if-ne p2, v0, :cond_0

    goto :goto_4

    .line 1263
    :cond_0
    iget v0, p0, Lcom/veil/rear/StaticView;->snap:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    if-ne p2, v0, :cond_5

    goto :goto_3

    :cond_1
    iget v0, p0, Lcom/veil/rear/StaticView;->snap:I

    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    move v0, v3

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    iget-object v4, p0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    if-eq p2, v4, :cond_4

    iget-object v4, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    if-ne p2, v4, :cond_3

    .line 1264
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->turns()Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    move v3, v1

    goto :goto_2

    :cond_4
    :goto_1
    nop

    :goto_2
    if-eq v0, v3, :cond_5

    :goto_3
    return v1

    .line 1265
    :cond_5
    iget-object v0, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    if-ne p2, v0, :cond_7

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->turns()Z

    move-result v0

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/veil/rear/StaticView;->snap:I

    if-eq v0, v2, :cond_7

    return v1

    .line 1262
    :cond_6
    :goto_4
    return v1

    .line 1267
    :cond_7
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    move-result p1

    return p1
.end method

.method gesturesUp()Z
    .locals 1

    .line 361
    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    invoke-virtual {v0}, Lcom/veil/rear/GestureEdgeLayer;->up()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method icon(Ljava/lang/String;)I
    .locals 3

    .line 908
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

    .line 593
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->layoutChrome()V

    .line 594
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

    .line 595
    :cond_0
    return-void
.end method

.method synthetic lambda$dispatchTouchEvent$11$com-veil-rear-StaticView(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 448
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/veil/rear/StaticView;->blank(FF)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$new$0$com-veil-rear-StaticView(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 89
    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_0

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_1

    :cond_0
    new-instance p2, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda9;

    invoke-direct {p2, p0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda9;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 90
    :cond_1
    return-void
.end method

.method synthetic lambda$new$2$com-veil-rear-StaticView(Landroid/view/View;Landroid/view/View;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 100
    sub-int/2addr p7, p5

    .line 101
    sub-int/2addr p11, p9

    if-ne p7, p11, :cond_0

    return-void

    .line 102
    :cond_0
    new-instance p3, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda28;

    invoke-direct {p3, p1, p7, p2}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda28;-><init>(Landroid/view/View;ILandroid/view/View;)V

    invoke-virtual {p0, p3}, Lcom/veil/rear/StaticView;->post(Ljava/lang/Runnable;)Z

    .line 106
    return-void
.end method

.method synthetic lambda$new$3$com-veil-rear-StaticView(Landroid/view/View;)V
    .locals 0

    .line 146
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->refresh()V

    return-void
.end method

.method synthetic lambda$new$5$com-veil-rear-StaticView(Landroid/view/View;)V
    .locals 0

    .line 283
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    return-void
.end method

.method synthetic lambda$new$7$com-veil-rear-StaticView(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 328
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p1

    .line 329
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput v1, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    .line 330
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    iput v1, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    .line 331
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v1

    goto :goto_2

    :cond_2
    move v1, v0

    :goto_2
    iput v1, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    .line 332
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result p1

    goto :goto_3

    :cond_3
    move p1, v0

    :goto_3
    iput p1, p0, Lcom/veil/rear/StaticView;->cutoutBottom:I

    .line 334
    iget p1, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    if-lez p1, :cond_4

    iget p1, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    add-int/lit8 p1, p1, -0x23

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_4
    iput v0, p0, Lcom/veil/rear/StaticView;->safeLeft:I

    .line 335
    iget p1, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    iput p1, p0, Lcom/veil/rear/StaticView;->safeTop:I

    .line 336
    iget p1, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    iput p1, p0, Lcom/veil/rear/StaticView;->safeRight:I

    .line 337
    iget p1, p0, Lcom/veil/rear/StaticView;->cutoutBottom:I

    iput p1, p0, Lcom/veil/rear/StaticView;->safeBottom:I

    .line 338
    iget-object p1, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    iget v0, p0, Lcom/veil/rear/StaticView;->cutoutLeft:I

    iget v1, p0, Lcom/veil/rear/StaticView;->cutoutTop:I

    iget v2, p0, Lcom/veil/rear/StaticView;->cutoutRight:I

    iget v3, p0, Lcom/veil/rear/StaticView;->cutoutBottom:I

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/veil/rear/BackgroundPicker;->setSafeInsets(IIII)V

    .line 339
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->layoutChrome()V

    .line 340
    return-object p2
.end method

.method synthetic lambda$press$16$com-veil-rear-StaticView(Lcom/veil/rear/StaticView$Ctl;JLjava/lang/String;)V
    .locals 2

    .line 1114
    iget-boolean v0, p1, Lcom/veil/rear/StaticView$Ctl;->pending:Z

    if-eqz v0, :cond_1

    iget-wide v0, p1, Lcom/veil/rear/StaticView$Ctl;->pendingSince:J

    cmp-long p2, v0, p2

    if-nez p2, :cond_1

    invoke-virtual {p1}, Lcom/veil/rear/StaticView$Ctl;->isAttachedToWindow()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 1115
    :cond_0
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/veil/rear/StaticView$Ctl;->pending(Z)V

    .line 1116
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

    .line 1117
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

    .line 1118
    return-void

    .line 1114
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$press$17$com-veil-rear-StaticView([ZLcom/veil/rear/StaticView$Ctl;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 7

    .line 1103
    const/4 v0, 0x0

    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    .line 1104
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

    .line 1105
    iput-boolean v0, p2, Lcom/veil/rear/StaticView$Ctl;->opening:Z

    .line 1106
    if-nez p4, :cond_1

    invoke-virtual {p5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->approve(Z)V

    .line 1107
    :cond_1
    if-nez p4, :cond_2

    move p1, v1

    goto :goto_1

    :cond_2
    move p1, v0

    :goto_1
    invoke-virtual {p2, p1}, Lcom/veil/rear/StaticView$Ctl;->pending(Z)V

    .line 1108
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->widgetWaitMs()I

    move-result p1

    const/16 p5, 0x1f40

    if-le p1, p5, :cond_3

    move v0, v1

    .line 1109
    :cond_3
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->castPackage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/veil/rear/PresetStore;->staticNote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1110
    if-eqz p4, :cond_4

    move-object p1, p4

    goto :goto_4

    :cond_4
    if-eqz v0, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p5, "\u6b63\u5728\u6267\u884c\uff0c\u7a0d\u7b49\u4e00\u4e0b"

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    :goto_2
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_6

    const-string p1, ""

    goto :goto_3

    :cond_6
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n"

    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u63d0\u4ea4\u7ed9"

    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string v1, "\u5c0f\u7ec4\u4ef6"

    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    goto :goto_2

    :goto_4
    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 1111
    if-nez p4, :cond_8

    if-nez v0, :cond_7

    goto :goto_5

    .line 1112
    :cond_7
    iget-wide v4, p2, Lcom/veil/rear/StaticView$Ctl;->pendingSince:J

    .line 1113
    new-instance p1, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda0;

    move-object v1, p1

    move-object v2, p0

    move-object v3, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/StaticView;Lcom/veil/rear/StaticView$Ctl;JLjava/lang/String;)V

    iget-object p2, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    .line 1118
    invoke-virtual {p2}, Lcom/veil/rear/Panel;->widgetWaitMs()I

    move-result p2

    add-int/lit16 p2, p2, -0x1f4

    int-to-long p2, p2

    .line 1113
    invoke-virtual {p0, p1, p2, p3}, Lcom/veil/rear/StaticView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1119
    return-void

    .line 1111
    :cond_8
    :goto_5
    return-void
.end method

.method synthetic lambda$press$18$com-veil-rear-StaticView([ZLjava/lang/String;)V
    .locals 1

    .line 1120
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

.method synthetic lambda$showPrompt$14$com-veil-rear-StaticView(Ljava/lang/String;Z)V
    .locals 2

    .line 1023
    iget-object v0, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1024
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0, p1, p2}, Lcom/veil/rear/Panel;->answerWidget(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "\u5c0f\u7ec4\u4ef6\u7684\u786e\u8ba4\u5df2\u7ecf\u5931\u6548"

    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->toast(Ljava/lang/String;)V

    .line 1025
    :cond_0
    return-void
.end method

.method synthetic lambda$startGestureLayer$8$com-veil-rear-StaticView()V
    .locals 1

    .line 371
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->gestureBack()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 348
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 349
    new-instance v0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda6;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->post(Ljava/lang/Runnable;)Z

    .line 350
    new-instance v0, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda7;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->post(Ljava/lang/Runnable;)Z

    .line 351
    return-void
.end method

.method public onDescendantInvalidated(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 1256
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onDescendantInvalidated(Landroid/view/View;Landroid/view/View;)V

    .line 1257
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/veil/rear/StaticView;->snap:I

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {p1}, Lcom/veil/rear/Panel;->cardDirty()V

    .line 1258
    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 1124
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->cancelControlConfirmation()V

    .line 1125
    iget-object v0, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {v0}, Lcom/veil/rear/BackgroundPicker;->dismiss()V

    .line 1126
    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    invoke-virtual {v0}, Lcom/veil/rear/GestureEdgeLayer;->close()V

    iput-object v1, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    .line 1127
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    invoke-virtual {v0}, Lcom/veil/rear/CarModel;->close()V

    iput-object v1, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    .line 1128
    :cond_1
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 1129
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 650
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 651
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->layoutChrome()V

    .line 652
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 467
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 468
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 469
    iget-object v0, p0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 470
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/veil/rear/StaticView;->inBackgroundGestureZone(FF)Z

    move-result v0

    iput-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    .line 471
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 472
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

    .line 471
    const-string v3, "LynkPicker"

    invoke-static {v3, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 473
    iput-boolean v2, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    .line 474
    iput-boolean v2, p0, Lcom/veil/rear/StaticView;->turning:Z

    .line 475
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/veil/rear/StaticView;->backgroundDownX:F

    .line 476
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/veil/rear/StaticView;->backgroundDownY:F

    .line 477
    iget-boolean p1, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    const-wide/16 v2, 0x258

    invoke-virtual {p0, p1, v2, v3}, Lcom/veil/rear/StaticView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 478
    :cond_0
    return v1

    .line 480
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/veil/rear/StaticView;->backgroundDownX:F

    sub-float/2addr v3, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget v5, p0, Lcom/veil/rear/StaticView;->backgroundDownY:F

    sub-float/2addr v4, v5

    .line 481
    const/4 v5, 0x2

    if-ne v0, v5, :cond_5

    .line 482
    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->turning:Z

    if-eqz v0, :cond_2

    .line 483
    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->turnTo(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 484
    :cond_2
    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    if-eqz v0, :cond_3

    .line 485
    iget-object p1, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {p1, v3}, Lcom/veil/rear/BackgroundPicker;->dragBy(F)V

    goto :goto_0

    .line 486
    :cond_3
    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    if-eqz v0, :cond_4

    float-to-double v5, v3

    float-to-double v3, v4

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    iget v0, p0, Lcom/veil/rear/StaticView;->rem:F

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v0, v5

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v5, v0

    cmpl-double v0, v3, v5

    if-lez v0, :cond_4

    .line 487
    iget-object v0, p0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/veil/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 488
    iput-boolean v2, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    .line 489
    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->startTurning(Landroid/view/MotionEvent;)V

    .line 491
    :cond_4
    :goto_0
    return v1

    .line 493
    :cond_5
    const/4 p1, 0x3

    if-eq v0, v1, :cond_7

    if-ne v0, p1, :cond_6

    goto :goto_1

    .line 509
    :cond_6
    return v1

    .line 494
    :cond_7
    :goto_1
    iget-object v4, p0, Lcom/veil/rear/StaticView;->enterBackgroundMode:Ljava/lang/Runnable;

    invoke-virtual {p0, v4}, Lcom/veil/rear/StaticView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 495
    if-ne v0, v1, :cond_8

    iget-boolean v4, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    if-eqz v4, :cond_8

    .line 496
    iget-object p1, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {p1, v3}, Lcom/veil/rear/BackgroundPicker;->releaseExternal(F)V

    goto :goto_2

    .line 497
    :cond_8
    if-ne v0, p1, :cond_9

    iget-boolean p1, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    if-eqz p1, :cond_9

    .line 498
    iget-object p1, p0, Lcom/veil/rear/StaticView;->backgroundPicker:Lcom/veil/rear/BackgroundPicker;

    invoke-virtual {p1}, Lcom/veil/rear/BackgroundPicker;->dismiss()V

    .line 500
    :cond_9
    :goto_2
    iput-boolean v2, p0, Lcom/veil/rear/StaticView;->backgroundPress:Z

    .line 501
    iput-boolean v2, p0, Lcom/veil/rear/StaticView;->backgroundSelecting:Z

    .line 502
    iget-boolean p1, p0, Lcom/veil/rear/StaticView;->turning:Z

    if-eqz p1, :cond_a

    .line 503
    iput-boolean v2, p0, Lcom/veil/rear/StaticView;->turning:Z

    .line 504
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget v0, p0, Lcom/veil/rear/StaticView;->yaw:F

    iget v2, p0, Lcom/veil/rear/StaticView;->pitch:F

    invoke-virtual {p1, v0, v2}, Lcom/veil/rear/Panel;->saveModelTurn(FF)V

    .line 505
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->syncModel()V

    .line 507
    :cond_a
    return v1
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 555
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onVisibilityChanged(Landroid/view/View;I)V

    .line 557
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    if-eqz p1, :cond_0

    new-instance p1, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda7;-><init>(Lcom/veil/rear/StaticView;)V

    invoke-virtual {p0, p1}, Lcom/veil/rear/StaticView;->post(Ljava/lang/Runnable;)Z

    .line 558
    :cond_0
    return-void
.end method

.method placePicture()V
    .locals 15

    .line 800
    iget-object v0, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getHeight()I

    move-result v1

    .line 801
    iget-object v2, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 802
    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 803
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

    .line 804
    :goto_0
    iget-object v5, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    iget-object v6, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    if-eqz v6, :cond_2

    sget-object v6, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    goto :goto_1

    :cond_2
    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    :goto_1
    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 805
    iget-object v5, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    const v6, 0x3f37ced9    # 0.718f

    const v7, 0x3f228f5c    # 0.635f

    const/high16 v8, 0x42c80000    # 100.0f

    const/4 v9, 0x1

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v13, 0x0

    if-eqz v5, :cond_4

    .line 807
    int-to-float v0, v0

    sget-object v4, Lcom/veil/rear/StaticView;->BOX:[F

    aget v4, v4, v11

    sget-object v5, Lcom/veil/rear/StaticView;->BOX:[F

    aget v5, v5, v13

    sub-float/2addr v4, v5

    mul-float/2addr v4, v0

    int-to-float v3, v3

    mul-float/2addr v4, v3

    div-float/2addr v4, v8

    const v3, 0x4404c000    # 531.0f

    div-float/2addr v4, v3

    .line 808
    iget-object v3, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    sget-object v5, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    if-ne v3, v5, :cond_3

    int-to-float v3, v1

    mul-float/2addr v3, v6

    iget-object v5, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    iget v5, v5, Lcom/veil/rear/CarModel$Shot;->tall:F

    mul-float/2addr v5, v4

    div-float/2addr v5, v12

    sub-float/2addr v3, v5

    goto :goto_2

    :cond_3
    int-to-float v3, v1

    sget-object v5, Lcom/veil/rear/StaticView;->BOX:[F

    aget v5, v5, v9

    sget-object v6, Lcom/veil/rear/StaticView;->BOX:[F

    aget v6, v6, v10

    add-float/2addr v5, v6

    mul-float/2addr v3, v5

    div-float/2addr v3, v12

    .line 810
    :goto_2
    int-to-float v1, v1

    const v5, 0x3f466666    # 0.775f

    mul-float/2addr v5, v1

    iget-object v6, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    iget v6, v6, Lcom/veil/rear/CarModel$Shot;->low:F

    mul-float/2addr v6, v4

    sub-float/2addr v5, v6

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->carDown()F

    move-result v5

    mul-float/2addr v1, v5

    add-float/2addr v3, v1

    .line 811
    const/high16 v1, 0x443e0000    # 760.0f

    mul-float/2addr v1, v4

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v1, v2

    .line 812
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 813
    invoke-virtual {v5, v2, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 814
    mul-float/2addr v0, v7

    div-float/2addr v1, v12

    sub-float/2addr v0, v1

    const/high16 v1, 0x43dc0000    # 440.0f

    mul-float/2addr v4, v1

    div-float/2addr v4, v12

    sub-float/2addr v3, v4

    invoke-virtual {v5, v0, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 815
    iget-object v0, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v0, v13, v13, v13, v13}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 816
    iget-object v0, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 817
    return-void

    .line 819
    :cond_4
    iget-object v5, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    sget-object v14, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    if-ne v5, v14, :cond_5

    .line 821
    int-to-float v4, v0

    sget-object v5, Lcom/veil/rear/StaticView;->BOX:[F

    aget v5, v5, v11

    sget-object v9, Lcom/veil/rear/StaticView;->BOX:[F

    aget v9, v9, v13

    sub-float/2addr v5, v9

    mul-float/2addr v5, v4

    int-to-float v3, v3

    mul-float/2addr v5, v3

    div-float/2addr v5, v8

    .line 822
    int-to-float v3, v1

    const v8, 0x3eb5c28f    # 0.355f

    mul-float/2addr v8, v3

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v5

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v9, v2

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 823
    mul-float/2addr v4, v7

    div-float v7, v5, v12

    sub-float/2addr v4, v7

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 824
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->carDown()F

    move-result v7

    add-float/2addr v7, v6

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 825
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

    .line 826
    return-void

    .line 828
    :cond_5
    sub-int/2addr v3, v4

    int-to-float v2, v3

    const/high16 v3, 0x43480000    # 200.0f

    div-float/2addr v2, v3

    .line 829
    sget-object v3, Lcom/veil/rear/StaticView;->BOX:[F

    aget v3, v3, v11

    sget-object v4, Lcom/veil/rear/StaticView;->BOX:[F

    aget v4, v4, v13

    sub-float/2addr v3, v4

    mul-float/2addr v3, v2

    sget-object v4, Lcom/veil/rear/StaticView;->BOX:[F

    aget v4, v4, v10

    sget-object v5, Lcom/veil/rear/StaticView;->BOX:[F

    aget v5, v5, v9

    sub-float/2addr v4, v5

    mul-float/2addr v4, v2

    .line 830
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->carDown()F

    move-result v2

    .line 831
    iget-object v5, p0, Lcom/veil/rear/StaticView;->picture:Landroid/widget/ImageView;

    int-to-float v0, v0

    sget-object v6, Lcom/veil/rear/StaticView;->BOX:[F

    aget v6, v6, v13

    sub-float/2addr v6, v3

    mul-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    int-to-float v1, v1

    sget-object v7, Lcom/veil/rear/StaticView;->BOX:[F

    aget v7, v7, v9

    sub-float/2addr v7, v4

    add-float/2addr v7, v2

    mul-float/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    sget-object v8, Lcom/veil/rear/StaticView;->BOX:[F

    aget v8, v8, v11

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v8, v9, v8

    sub-float/2addr v8, v3

    mul-float/2addr v0, v8

    .line 832
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sget-object v3, Lcom/veil/rear/StaticView;->BOX:[F

    aget v3, v3, v10

    sub-float/2addr v9, v3

    sub-float/2addr v9, v4

    sub-float/2addr v9, v2

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 831
    invoke-virtual {v5, v6, v7, v0, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 833
    return-void

    .line 802
    :cond_6
    :goto_3
    return-void
.end method

.method reload()V
    .locals 6

    .line 705
    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->green:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/SideBackground;->selected(Landroid/content/Context;)Lcom/veil/rear/SideBackground;

    move-result-object v0

    .line 706
    :goto_0
    iget-boolean v1, p0, Lcom/veil/rear/StaticView;->green:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_2

    sget-object v1, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    if-ne v0, v1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v3

    goto :goto_2

    :cond_2
    :goto_1
    move v1, v2

    .line 707
    :goto_2
    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/veil/rear/StaticView;->green:Z

    iget-object v4, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v4}, Lcom/veil/rear/Panel;->noCar()Z

    move-result v4

    xor-int/2addr v2, v4

    invoke-direct {p0}, Lcom/veil/rear/StaticView;->carDown()F

    move-result v4

    invoke-static {v3, v1, v2, v4}, Lcom/veil/rear/Backlight;->scene(ZZZF)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_3

    :cond_3
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Lcom/veil/rear/SideBackground;->load(Landroid/content/Context;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 708
    :goto_3
    if-nez v1, :cond_4

    sget-object v2, Lcom/veil/rear/SideBackground;->DEFAULT:Lcom/veil/rear/SideBackground;

    if-eq v0, v2, :cond_4

    .line 709
    sget-object v0, Lcom/veil/rear/SideBackground;->DEFAULT:Lcom/veil/rear/SideBackground;

    .line 710
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Lcom/veil/rear/SideBackground;->load(Landroid/content/Context;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 712
    :cond_4
    iput-object v0, p0, Lcom/veil/rear/StaticView;->shown:Lcom/veil/rear/SideBackground;

    .line 713
    iget-object v2, p0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    sget-object v3, Lcom/veil/rear/SideBackground;->BACKLIGHT:Lcom/veil/rear/SideBackground;

    if-ne v0, v3, :cond_5

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    goto :goto_4

    :cond_5
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 714
    iget-object v2, p0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 715
    iget-object v1, p0, Lcom/veil/rear/StaticView;->backdrop:Landroid/widget/ImageView;

    sget-object v2, Lcom/veil/rear/SideBackground;->CUSTOM:Lcom/veil/rear/SideBackground;

    const/4 v3, 0x0

    if-ne v0, v2, :cond_6

    .line 716
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v4, 0x30000000

    const/high16 v5, -0x67000000

    filled-new-array {v5, v4, v5}, [I

    move-result-object v4

    invoke-direct {v0, v2, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    goto :goto_5

    :cond_6
    move-object v0, v3

    .line 715
    :goto_5
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 718
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->ownCar()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->carFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_6

    :cond_7
    move-object v0, v3

    .line 719
    :goto_6
    if-nez v0, :cond_8

    move-object v0, v3

    goto :goto_7

    :cond_8
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->mirrored()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/veil/rear/StaticView;->profileOf(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_7
    iput-object v0, p0, Lcom/veil/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    .line 720
    iget-object v0, p0, Lcom/veil/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    if-nez v0, :cond_9

    goto :goto_8

    :cond_9
    iget-object v0, p0, Lcom/veil/rear/StaticView;->profile:Landroid/graphics/Bitmap;

    iget-boolean v1, p0, Lcom/veil/rear/StaticView;->green:Z

    invoke-static {v0, v1}, Lcom/veil/rear/Backlight;->shade(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_8
    iput-object v3, p0, Lcom/veil/rear/StaticView;->backlit:Landroid/graphics/Bitmap;

    .line 721
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->prepareOfficial()V

    .line 722
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->syncModel()V

    .line 723
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showProfile()V

    .line 724
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->placePicture()V

    .line 725
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->applyColors()V

    .line 726
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->layoutChrome()V

    .line 727
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showHint()V

    .line 728
    return-void
.end method

.method setOfficialPicture(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 731
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 732
    :cond_0
    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 733
    :cond_1
    iput-object p1, p0, Lcom/veil/rear/StaticView;->officialPicture:Landroid/graphics/Bitmap;

    .line 734
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->prepareOfficial()V

    .line 735
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showProfile()V

    .line 736
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->placePicture()V

    .line 737
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showHint()V

    .line 738
    return-void
.end method

.method syncModel()V
    .locals 6

    .line 533
    iget-object v0, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->modelCar()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 534
    :goto_0
    iget-object v3, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v3}, Lcom/veil/rear/Panel;->modelCar()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v3}, Lcom/veil/rear/Panel;->modelFile()Ljava/io/File;

    move-result-object v3

    invoke-static {v3}, Lcom/veil/rear/CarModel;->keyOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    const-string v3, ""

    .line 535
    :goto_1
    iget-object v4, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    if-eqz v0, :cond_2

    iget-object v4, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    iget-object v4, v4, Lcom/veil/rear/CarModel;->key:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    :cond_2
    iget-object v4, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    invoke-virtual {v4}, Lcom/veil/rear/CarModel;->close()V

    iput-object v5, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    iput-boolean v2, p0, Lcom/veil/rear/StaticView;->turning:Z

    .line 536
    :cond_3
    iget-object v2, p0, Lcom/veil/rear/StaticView;->shotOf:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 537
    iput-object v3, p0, Lcom/veil/rear/StaticView;->shotOf:Ljava/lang/String;

    .line 538
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    :cond_4
    iget-object v2, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v2}, Lcom/veil/rear/Panel;->savedModelShot()Lcom/veil/rear/CarModel$Shot;

    move-result-object v5

    :goto_2
    iput-object v5, p0, Lcom/veil/rear/StaticView;->shot:Lcom/veil/rear/CarModel$Shot;

    .line 540
    :cond_5
    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lcom/veil/rear/StaticView;->turning:Z

    if-eqz v0, :cond_6

    goto :goto_3

    .line 541
    :cond_6
    iget-object v0, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    if-nez v0, :cond_7

    new-instance v0, Lcom/veil/rear/CarModel;

    iget-object v2, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v2}, Lcom/veil/rear/Panel;->modelFile()Ljava/io/File;

    move-result-object v2

    new-instance v3, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda26;

    invoke-direct {v3, p0}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda26;-><init>(Lcom/veil/rear/StaticView;)V

    new-instance v4, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda27;

    invoke-direct {v4}, Lcom/veil/rear/StaticView$$ExternalSyntheticLambda27;-><init>()V

    invoke-direct {v0, v2, v3, v4}, Lcom/veil/rear/CarModel;-><init>(Ljava/io/File;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)V

    iput-object v0, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    .line 542
    :cond_7
    iget-object v0, p0, Lcom/veil/rear/StaticView;->model:Lcom/veil/rear/CarModel;

    iget-object v2, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-object v3, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v3}, Lcom/veil/rear/Panel;->modelYaw()F

    move-result v3

    iget-object v4, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    invoke-virtual {v4}, Lcom/veil/rear/Panel;->modelPitch()F

    move-result v4

    iget-boolean v5, p0, Lcom/veil/rear/StaticView;->green:Z

    invoke-virtual {v2, v3, v4, v1, v5}, Lcom/veil/rear/Panel;->modelLook(FFZZ)Lcom/veil/rear/CarModel$Look;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/veil/rear/CarModel;->show(Lcom/veil/rear/CarModel$Look;)V

    .line 543
    return-void

    .line 540
    :cond_8
    :goto_3
    return-void
.end method

.method toast(Ljava/lang/String;)V
    .locals 3

    .line 1043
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

    .line 1044
    iget-object v0, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1045
    iget-object p1, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1046
    iget-object p1, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/veil/rear/StaticView;->hideReceipt:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1047
    iget-object p1, p0, Lcom/veil/rear/StaticView;->receipt:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/veil/rear/StaticView;->hideReceipt:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1048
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

    .line 915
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

    .line 917
    :cond_0
    if-eqz p4, :cond_1

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    invoke-direct {p0, p1}, Lcom/veil/rear/StaticView;->showReadings(Lorg/json/JSONObject;)V

    .line 918
    :cond_1
    iget-object p1, p0, Lcom/veil/rear/StaticView;->panel:Lcom/veil/rear/Panel;

    iget-boolean p1, p1, Lcom/veil/rear/Panel;->chargePreview:Z

    if-eqz p1, :cond_2

    const-string p1, ""

    invoke-direct {p0, p1, v0}, Lcom/veil/rear/StaticView;->showCharge(Ljava/lang/String;Lorg/json/JSONArray;)V

    .line 920
    :cond_2
    :goto_0
    iput-object p4, p0, Lcom/veil/rear/StaticView;->problem:Ljava/lang/String;

    .line 921
    invoke-direct {p0, p2}, Lcom/veil/rear/StaticView;->buildDock(Ljava/util/List;)V

    .line 922
    if-nez p3, :cond_3

    iget-object p1, p0, Lcom/veil/rear/StaticView;->popup:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iput-object v0, p0, Lcom/veil/rear/StaticView;->shownPrompt:Ljava/lang/String;

    goto :goto_1

    .line 923
    :cond_3
    invoke-direct {p0, p3}, Lcom/veil/rear/StaticView;->answerForUser(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/veil/rear/StaticView;->shownPrompt:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0, p3}, Lcom/veil/rear/StaticView;->showPrompt(Ljava/lang/String;)V

    .line 924
    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->showHint()V

    .line 925
    return-void
.end method

.method watchGestures()V
    .locals 2

    .line 356
    invoke-virtual {p0}, Lcom/veil/rear/StaticView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    invoke-virtual {v0}, Lcom/veil/rear/GestureEdgeLayer;->dead()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 357
    :cond_0
    iget v0, p0, Lcom/veil/rear/StaticView;->gestureTries:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/veil/rear/StaticView;->gestureTries:I

    const/4 v1, 0x5

    if-le v0, v1, :cond_1

    iget v0, p0, Lcom/veil/rear/StaticView;->gestureTries:I

    rem-int/lit8 v0, v0, 0xa

    if-eqz v0, :cond_1

    return-void

    .line 358
    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/veil/rear/StaticView;->gestureLayer:Lcom/veil/rear/GestureEdgeLayer;

    .line 359
    invoke-direct {p0}, Lcom/veil/rear/StaticView;->startGestureLayer()V

    .line 360
    return-void

    .line 356
    :cond_2
    :goto_0
    return-void
.end method
