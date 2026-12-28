.class final Lcom/veil/rear/UiDump$Prompt$Secret;
.super Ljava/lang/Object;
.source "UiDump.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/UiDump$Prompt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Secret"
.end annotation


# instance fields
.field final buttons:Landroid/graphics/Rect;

.field final confirm:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation
.end field

.field digits:I

.field final field:Landroid/graphics/Rect;

.field final fields:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation
.end field

.field hidden:Z

.field final keypad:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation
.end field

.field final keys:Landroid/graphics/Rect;

.field final texts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final words:Landroid/graphics/Rect;


# direct methods
.method static bridge synthetic -$$Nest$mwalk(Lcom/veil/rear/UiDump$Prompt$Secret;Landroid/view/accessibility/AccessibilityNodeInfo;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/veil/rear/UiDump$Prompt$Secret;->walk(Landroid/view/accessibility/AccessibilityNodeInfo;I)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 423
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 424
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->texts:Ljava/util/List;

    .line 425
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->words:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->field:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->keys:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->buttons:Landroid/graphics/Rect;

    .line 426
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->fields:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->confirm:Ljava/util/List;

    .line 427
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->keypad:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/veil/rear/UiDump$Prompt$Secret-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/veil/rear/UiDump$Prompt$Secret;-><init>()V

    return-void
.end method

.method private walk(Landroid/view/accessibility/AccessibilityNodeInfo;I)V
    .locals 7

    .line 431
    if-eqz p1, :cond_9

    const/16 v0, 0x28

    if-gt p2, v0, :cond_9

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 432
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 433
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 434
    invoke-static {p1}, Lcom/veil/rear/UiDump$Prompt;->-$$Nest$smwords(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    .line 435
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isPassword()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_2

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 439
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v4, :cond_3

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v5, 0x30

    if-lt v2, v5, :cond_3

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v6, 0x39

    if-gt v2, v6, :cond_3

    .line 440
    iget v2, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->digits:I

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    sub-int/2addr v6, v5

    shl-int v6, v4, v6

    or-int/2addr v2, v6

    iput v2, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->digits:I

    .line 441
    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->keys:Landroid/graphics/Rect;

    invoke-virtual {v2, v0}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 442
    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->keypad:Ljava/util/Map;

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    sub-int/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 436
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->field:Landroid/graphics/Rect;

    invoke-virtual {v2, v0}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 437
    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->fields:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 438
    iget-boolean v2, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->hidden:Z

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isPassword()Z

    move-result v5

    or-int/2addr v2, v5

    iput-boolean v2, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->hidden:Z

    .line 444
    :cond_3
    :goto_1
    invoke-static {v1}, Lcom/veil/rear/PressPrompt;->yes(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "\u5b8c\u6210"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "\u63d0\u4ea4"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->confirm:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 445
    :cond_5
    invoke-static {v1}, Lcom/veil/rear/PressPrompt;->button(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v1, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->buttons:Landroid/graphics/Rect;

    invoke-virtual {v1, v0}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    goto :goto_2

    .line 446
    :cond_6
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v4, :cond_7

    .line 447
    iget-object v2, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->texts:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 448
    invoke-static {v1}, Lcom/veil/rear/PressPrompt;->secret(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x3c

    if-gt v1, v2, :cond_7

    iget-object v1, p0, Lcom/veil/rear/UiDump$Prompt$Secret;->words:Landroid/graphics/Rect;

    invoke-virtual {v1, v0}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 450
    :cond_7
    :goto_2
    nop

    :goto_3
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v0

    if-ge v3, v0, :cond_8

    invoke-virtual {p1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    add-int/lit8 v1, p2, 0x1

    invoke-direct {p0, v0, v1}, Lcom/veil/rear/UiDump$Prompt$Secret;->walk(Landroid/view/accessibility/AccessibilityNodeInfo;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 451
    :cond_8
    return-void

    .line 431
    :cond_9
    :goto_4
    return-void
.end method
