.class final Lcom/veil/rear/UiDump$Prompt;
.super Ljava/lang/Object;
.source "UiDump.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/UiDump;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Prompt"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/UiDump$Prompt$Secret;
    }
.end annotation


# instance fields
.field final box:Landroid/graphics/Rect;

.field buttons:I

.field confirm:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation
.end field

.field fields:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation
.end field

.field fillable:Z

.field keypad:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation
.end field

.field label:Ljava/lang/String;

.field secret:Z

.field final texts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final ticked:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field unnamed:Z

.field yes:Landroid/view/accessibility/AccessibilityNodeInfo;


# direct methods
.method static bridge synthetic -$$Nest$smwords(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/veil/rear/UiDump$Prompt;->words(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .locals 1

    .line 352
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 353
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->ticked:Ljava/util/List;

    .line 354
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    .line 355
    const-string v0, ""

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->label:Ljava/lang/String;

    .line 362
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->fields:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->confirm:Ljava/util/List;

    .line 363
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->keypad:Ljava/util/Map;

    return-void
.end method

.method private static buttons(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;I)V"
        }
    .end annotation

    .line 478
    if-eqz p0, :cond_3

    const/16 v0, 0x28

    if-gt p2, v0, :cond_3

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 479
    :cond_0
    invoke-static {p0}, Lcom/veil/rear/UiDump$Prompt;->words(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/PressPrompt;->button(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 480
    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    add-int/lit8 v2, p2, 0x1

    invoke-static {v1, p1, v2}, Lcom/veil/rear/UiDump$Prompt;->buttons(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 481
    :cond_2
    return-void

    .line 478
    :cond_3
    :goto_1
    return-void
.end method

.method static in(Landroid/view/accessibility/AccessibilityNodeInfo;ZI)Lcom/veil/rear/UiDump$Prompt;
    .locals 7

    .line 374
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 375
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 376
    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p2

    :goto_0
    int-to-float p2, p2

    const v1, 0x3f333333    # 0.7f

    mul-float/2addr p2, v1

    .line 377
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 378
    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lcom/veil/rear/UiDump$Prompt;->buttons(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;I)V

    .line 379
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 381
    nop

    .line 382
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    move-object v4, v3

    :goto_2
    if-eqz v2, :cond_3

    .line 383
    invoke-virtual {v2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 384
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v5, v5, p2

    if-lez v5, :cond_2

    goto :goto_3

    .line 385
    :cond_2
    nop

    .line 382
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    move-object v6, v4

    move-object v4, v2

    move-object v2, v6

    goto :goto_2

    .line 387
    :cond_3
    :goto_3
    if-nez v4, :cond_4

    goto :goto_4

    :cond_4
    invoke-static {v4}, Lcom/veil/rear/UiDump$Prompt;->read(Landroid/view/accessibility/AccessibilityNodeInfo;)Lcom/veil/rear/UiDump$Prompt;

    move-result-object v3

    .line 388
    :goto_4
    if-eqz v3, :cond_5

    iget-object v2, v3, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    :cond_5
    if-eqz p1, :cond_6

    invoke-static {p0}, Lcom/veil/rear/UiDump$Prompt;->read(Landroid/view/accessibility/AccessibilityNodeInfo;)Lcom/veil/rear/UiDump$Prompt;

    move-result-object v3

    .line 390
    :cond_6
    if-eqz v3, :cond_1

    iget-object v2, v3, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, v3, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/16 v4, 0xa

    if-gt v2, v4, :cond_1

    iget v2, v3, Lcom/veil/rear/UiDump$Prompt;->buttons:I

    const/4 v4, 0x3

    if-le v2, v4, :cond_7

    goto :goto_1

    .line 391
    :cond_7
    return-object v3

    .line 393
    :cond_8
    return-object v3
.end method

.method static password(Landroid/view/accessibility/AccessibilityNodeInfo;ZILjava/util/function/Supplier;)Lcom/veil/rear/UiDump$Prompt;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "ZI",
            "Ljava/util/function/Supplier<",
            "Landroid/graphics/Rect;",
            ">;)",
            "Lcom/veil/rear/UiDump$Prompt;"
        }
    .end annotation

    .line 397
    new-instance v0, Lcom/veil/rear/UiDump$Prompt$Secret;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/veil/rear/UiDump$Prompt$Secret;-><init>(Lcom/veil/rear/UiDump$Prompt$Secret-IA;)V

    .line 398
    const/4 v2, 0x0

    invoke-static {v0, p0, v2}, Lcom/veil/rear/UiDump$Prompt$Secret;->-$$Nest$mwalk(Lcom/veil/rear/UiDump$Prompt$Secret;Landroid/view/accessibility/AccessibilityNodeInfo;I)V

    .line 399
    iget v3, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->digits:I

    invoke-static {v3}, Ljava/lang/Integer;->bitCount(I)I

    move-result v3

    const/16 v4, 0x9

    const/4 v5, 0x1

    if-lt v3, v4, :cond_0

    move v2, v5

    .line 400
    :cond_0
    iget-object v3, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->texts:Ljava/util/List;

    iget-object v4, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->field:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v4

    xor-int/2addr v4, v5

    iget-boolean v6, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->hidden:Z

    invoke-static {v3, v4, v6, v2, p1}, Lcom/veil/rear/PressPrompt;->password(Ljava/util/List;ZZZZ)Z

    move-result p1

    if-nez p1, :cond_1

    return-object v1

    .line 401
    :cond_1
    new-instance p1, Lcom/veil/rear/UiDump$Prompt;

    invoke-direct {p1}, Lcom/veil/rear/UiDump$Prompt;-><init>()V

    .line 402
    iput-boolean v5, p1, Lcom/veil/rear/UiDump$Prompt;->secret:Z

    .line 403
    iget-object v1, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->texts:Ljava/util/List;

    invoke-static {v1}, Lcom/veil/rear/PressPrompt;->fillable(Ljava/util/List;)Z

    move-result v1

    iput-boolean v1, p1, Lcom/veil/rear/UiDump$Prompt;->fillable:Z

    .line 404
    iget-object v1, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->fields:Ljava/util/List;

    iput-object v1, p1, Lcom/veil/rear/UiDump$Prompt;->fields:Ljava/util/List;

    .line 405
    iget-object v1, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->confirm:Ljava/util/List;

    iput-object v1, p1, Lcom/veil/rear/UiDump$Prompt;->confirm:Ljava/util/List;

    .line 406
    if-eqz v2, :cond_2

    iget-object v1, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->keypad:Ljava/util/Map;

    iput-object v1, p1, Lcom/veil/rear/UiDump$Prompt;->keypad:Ljava/util/Map;

    .line 408
    :cond_2
    iget-object v1, p1, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    iget-object v3, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->field:Landroid/graphics/Rect;

    invoke-virtual {v1, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 409
    if-eqz v2, :cond_3

    iget-object v1, p1, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    iget-object v2, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->keys:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 410
    :cond_3
    iget-object v1, p1, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Rect;

    invoke-virtual {v1, p3}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 411
    iget-object p3, p1, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    invoke-virtual {p3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_4

    iget-object p3, p1, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    iget-object v1, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->words:Landroid/graphics/Rect;

    invoke-virtual {p3, v1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 412
    :cond_4
    new-instance p3, Landroid/graphics/Rect;

    iget-object v1, p1, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    invoke-direct {p3, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 413
    iget-object v1, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->words:Landroid/graphics/Rect;

    invoke-virtual {p3, v1}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 414
    iget-object v1, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->buttons:Landroid/graphics/Rect;

    invoke-virtual {p3, v1}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 415
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 416
    invoke-virtual {p0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 417
    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p0

    int-to-float p0, p0

    if-lez p2, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result p2

    :goto_0
    int-to-float p2, p2

    const v1, 0x3f333333    # 0.7f

    mul-float/2addr p2, v1

    cmpg-float p0, p0, p2

    if-gtz p0, :cond_6

    iget-object p0, p1, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    invoke-virtual {p0, p3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 419
    :cond_6
    iget-object p0, v0, Lcom/veil/rear/UiDump$Prompt$Secret;->texts:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Lcom/veil/rear/PressPrompt;->secret(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_7

    const-string p3, "(?s).*\\d{2}.*"

    invoke-virtual {p2, p3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_7

    iget-object p0, p1, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 420
    :cond_8
    iget-object p0, p1, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    iget-object p0, p1, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    const-string p2, "\u9700\u8981\u8f93\u5165\u5bc6\u7801"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 421
    :cond_9
    return-object p1
.end method

.method private static read(Landroid/view/accessibility/AccessibilityNodeInfo;)Lcom/veil/rear/UiDump$Prompt;
    .locals 2

    .line 483
    new-instance v0, Lcom/veil/rear/UiDump$Prompt;

    invoke-direct {v0}, Lcom/veil/rear/UiDump$Prompt;-><init>()V

    .line 484
    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/veil/rear/UiDump$Prompt;->walk(Landroid/view/accessibility/AccessibilityNodeInfo;I)V

    .line 485
    return-object v0
.end method

.method static shape(Landroid/view/accessibility/AccessibilityNodeInfo;I)Lcom/veil/rear/UiDump$Prompt;
    .locals 6

    .line 455
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 456
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 457
    const/4 v1, 0x0

    if-lez p1, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v0, v1, v1, v2, p1}, Landroid/graphics/Rect;->set(IIII)V

    .line 458
    :cond_0
    invoke-static {p0}, Lcom/veil/rear/UiDump$Prompt;->read(Landroid/view/accessibility/AccessibilityNodeInfo;)Lcom/veil/rear/UiDump$Prompt;

    move-result-object p1

    .line 459
    const/4 v2, 0x1

    iput-boolean v2, p1, Lcom/veil/rear/UiDump$Prompt;->unnamed:Z

    .line 460
    iget-object v3, p1, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    const v4, 0x3f333333    # 0.7f

    if-lez v3, :cond_1

    iget-object v3, p1, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v4

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_1

    goto :goto_0

    :cond_1
    move v2, v1

    .line 461
    :goto_0
    const/4 v3, 0x0

    if-eqz v2, :cond_5

    iget-object v2, p1, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    iget-object v2, p1, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/16 v5, 0xc

    if-le v2, v5, :cond_2

    goto :goto_1

    .line 463
    :cond_2
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 464
    invoke-static {p0, v0, v2, v1}, Lcom/veil/rear/UiDump$Prompt;->tappable(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;Landroid/graphics/Rect;I)V

    .line 465
    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    return-object v3

    .line 466
    :cond_3
    iget-object p0, p1, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    invoke-virtual {v2, p0}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 467
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v4

    cmpg-float p0, p0, v0

    if-gtz p0, :cond_4

    iget-object p0, p1, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    invoke-virtual {p0, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 468
    :cond_4
    return-object p1

    .line 461
    :cond_5
    :goto_1
    return-object v3
.end method

.method private static tappable(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;Landroid/graphics/Rect;I)V
    .locals 4

    .line 471
    if-eqz p0, :cond_3

    const/16 v0, 0x28

    if-gt p3, v0, :cond_3

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 472
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 473
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 474
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v2, v3

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    invoke-virtual {p2, v0}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 475
    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    add-int/lit8 v2, p3, 0x1

    invoke-static {v1, p1, p2, v2}, Lcom/veil/rear/UiDump$Prompt;->tappable(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;Landroid/graphics/Rect;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 476
    :cond_2
    return-void

    .line 471
    :cond_3
    :goto_1
    return-void
.end method

.method private walk(Landroid/view/accessibility/AccessibilityNodeInfo;I)V
    .locals 5

    .line 488
    if-eqz p1, :cond_7

    const/16 v0, 0x28

    if-gt p2, v0, :cond_7

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 489
    :cond_0
    invoke-static {p1}, Lcom/veil/rear/UiDump$Prompt;->words(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v0

    .line 490
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 491
    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 492
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isCheckable()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 493
    invoke-static {p1, v3}, Lcom/veil/rear/UiDump;->-$$Nest$smfirstText(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;

    move-result-object v2

    .line 494
    if-nez v2, :cond_1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/veil/rear/UiDump;->-$$Nest$smfirstText(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;

    move-result-object v2

    .line 495
    :cond_1
    iget-object v4, p0, Lcom/veil/rear/UiDump$Prompt;->ticked:Ljava/util/List;

    if-nez v2, :cond_2

    const-string v2, "?"

    :cond_2
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 497
    :cond_3
    invoke-static {v0}, Lcom/veil/rear/PressPrompt;->button(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 498
    iget v2, p0, Lcom/veil/rear/UiDump$Prompt;->buttons:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/veil/rear/UiDump$Prompt;->buttons:I

    .line 499
    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    invoke-virtual {v2, v1}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 500
    iget-object v1, p0, Lcom/veil/rear/UiDump$Prompt;->yes:Landroid/view/accessibility/AccessibilityNodeInfo;

    if-nez v1, :cond_5

    invoke-static {v0}, Lcom/veil/rear/PressPrompt;->yes(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    iput-object p1, p0, Lcom/veil/rear/UiDump$Prompt;->yes:Landroid/view/accessibility/AccessibilityNodeInfo;

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->label:Ljava/lang/String;

    goto :goto_0

    .line 501
    :cond_4
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 502
    :cond_5
    :goto_0
    nop

    :goto_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v0

    if-ge v3, v0, :cond_6

    invoke-virtual {p1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    add-int/lit8 v1, p2, 0x1

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/UiDump$Prompt;->walk(Landroid/view/accessibility/AccessibilityNodeInfo;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 503
    :cond_6
    return-void

    .line 488
    :cond_7
    :goto_2
    return-void
.end method

.method private static words(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 2

    .line 506
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isPassword()Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 507
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    .line 508
    :goto_0
    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_1
    return-object v1

    .line 506
    :cond_3
    :goto_2
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getHintText()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getHintText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_3
    return-object v1
.end method


# virtual methods
.method form()Ljava/lang/String;
    .locals 6

    .line 366
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/veil/rear/UiDump$Prompt;->keypad:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt;->confirm:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "keys="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " confirm="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 367
    iget-object v1, p0, Lcom/veil/rear/UiDump$Prompt;->fields:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityNodeInfo;

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isPassword()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, " hidden"

    goto :goto_1

    :cond_0
    const-string v2, ""

    :goto_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 368
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method key()Ljava/lang/String;
    .locals 5

    .line 371
    iget-boolean v0, p0, Lcom/veil/rear/UiDump$Prompt;->secret:Z

    const-string v1, "|"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "password|"

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_0
    iget-boolean v0, p0, Lcom/veil/rear/UiDump$Prompt;->unnamed:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "window|"

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/veil/rear/UiDump$Prompt;->label:Ljava/lang/String;

    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-static {v1, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/veil/rear/UiDump$Prompt;->ticked:Ljava/util/List;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_1

    :goto_2
    return-object v0
.end method
