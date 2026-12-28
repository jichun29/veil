.class final Lcom/veil/rear/RearClock;
.super Landroid/widget/TextClock;
.source "RearClock.java"


# instance fields
.field private final background:Landroid/graphics/drawable/GradientDrawable;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/veil/rear/Panel;)V
    .locals 3

    .line 19
    invoke-direct {p0, p1}, Landroid/widget/TextClock;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/RearClock;->background:Landroid/graphics/drawable/GradientDrawable;

    .line 20
    invoke-static {p1}, Lcom/veil/rear/Panel;->rearFit(Landroid/content/Context;)Lcom/veil/rear/RearFit;

    move-result-object p1

    invoke-virtual {p1}, Lcom/veil/rear/RearFit;->rem()F

    move-result p1

    .line 21
    const-string v0, "h:mm"

    invoke-virtual {p0, v0}, Lcom/veil/rear/RearClock;->setFormat12Hour(Ljava/lang/CharSequence;)V

    .line 22
    const-string v0, "H:mm"

    invoke-virtual {p0, v0}, Lcom/veil/rear/RearClock;->setFormat24Hour(Ljava/lang/CharSequence;)V

    .line 23
    const v0, 0x3f99999a    # 1.2f

    mul-float/2addr v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/veil/rear/RearClock;->setTextSize(IF)V

    .line 24
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/veil/rear/RearClock;->setSingleLine(Z)V

    .line 25
    const/16 v2, 0x11

    invoke-virtual {p0, v2}, Lcom/veil/rear/RearClock;->setGravity(I)V

    .line 26
    const-string v2, "sans-serif-medium"

    invoke-static {v2, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/veil/rear/RearClock;->setTypeface(Landroid/graphics/Typeface;)V

    .line 27
    invoke-virtual {p0, v1, v1, v1, v1}, Lcom/veil/rear/RearClock;->setPadding(IIII)V

    .line 29
    const v1, -0x6b000001

    invoke-virtual {p0, v1}, Lcom/veil/rear/RearClock;->setTextColor(I)V

    .line 30
    iget-object v1, p0, Lcom/veil/rear/RearClock;->background:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 31
    iget-object p1, p0, Lcom/veil/rear/RearClock;->background:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, p1}, Lcom/veil/rear/RearClock;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 32
    invoke-virtual {p0, v0}, Lcom/veil/rear/RearClock;->over(Z)V

    .line 33
    new-instance p1, Lcom/veil/rear/RearClock$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2}, Lcom/veil/rear/RearClock$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/Panel;)V

    invoke-virtual {p0, p1}, Lcom/veil/rear/RearClock;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 34
    return-void
.end method

.method static synthetic lambda$new$0(Lcom/veil/rear/Panel;Landroid/view/View;)V
    .locals 0

    .line 33
    invoke-virtual {p0}, Lcom/veil/rear/Panel;->clockHome()V

    return-void
.end method

.method static place(Landroid/content/Context;)Landroid/widget/FrameLayout$LayoutParams;
    .locals 5

    .line 37
    invoke-static {p0}, Lcom/veil/rear/Panel;->rearFit(Landroid/content/Context;)Lcom/veil/rear/RearFit;

    move-result-object p0

    invoke-virtual {p0}, Lcom/veil/rear/RearFit;->rem()F

    move-result p0

    .line 38
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x40933333    # 4.6f

    mul-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v3

    const v4, 0x800035

    invoke-direct {v0, v1, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 39
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 40
    const v1, 0x40066666    # 2.1f

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 41
    return-object v0
.end method


# virtual methods
.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 2

    .line 48
    invoke-super {p0, p1}, Landroid/widget/TextClock;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 49
    invoke-virtual {p0}, Lcom/veil/rear/RearClock;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff0c\u8fd4\u56de\u80cc\u5c4f\u4e3b\u9875"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 50
    return-void
.end method

.method over(Z)V
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/veil/rear/RearClock;->background:Landroid/graphics/drawable/GradientDrawable;

    if-eqz p1, :cond_0

    const p1, -0x40b8b4ae

    goto :goto_0

    :cond_0
    const p1, 0x29ffffff

    :goto_0
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-void
.end method
