.class final Lcom/veil/rear/UiDump;
.super Ljava/lang/Object;
.source "UiDump.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/veil/rear/UiDump$Prompt;
    }
.end annotation


# static fields
.field private static final CAR_PAGE_IDS:[Ljava/lang/String;

.field private static final CAR_TABS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static code:Ljava/lang/String;

.field static debugImage:Z

.field static debugOnly:Z

.field private static filled:Z

.field private static hadCode:Z

.field private static volatile wasEmpty:Z


# direct methods
.method static bridge synthetic -$$Nest$smfirstText(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/veil/rear/UiDump;->firstText(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 7

    .line 47
    const-string v0, "tv_mix_car_can_go_num"

    const-string v1, "tv_car_index_model_name"

    const-string v2, "rv_car_control"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/UiDump;->CAR_PAGE_IDS:[Ljava/lang/String;

    .line 519
    const-string v5, "\u6211\u7684\u8f66"

    const-string v6, "\u5ea7\u9a7e"

    const-string v1, "\u7231\u8f66"

    const-string v2, "\u8f66\u63a7"

    const-string v3, "\u63a7\u8f66"

    const-string v4, "\u8f66\u8f86"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/veil/rear/UiDump;->CAR_TABS:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static carPage(ILjava/lang/String;)V
    .locals 2

    .line 51
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 52
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda5;-><init>(ILjava/lang/String;)V

    const-string p0, "ui-once"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 77
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 78
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 79
    return-void
.end method

.method private static carTab(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 10

    .line 523
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 524
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 525
    nop

    .line 526
    sget-object v2, Lcom/veil/rear/UiDump;->CAR_TABS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    .line 527
    const-string v3, "\u8f66"

    invoke-virtual {p0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 528
    sget-object v5, Lcom/veil/rear/UiDump;->CAR_TABS:Ljava/util/List;

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    .line 529
    if-gez v5, :cond_1

    sget-object v5, Lcom/veil/rear/UiDump;->CAR_TABS:Ljava/util/List;

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    .line 530
    :cond_1
    if-ltz v5, :cond_0

    if-ge v5, v2, :cond_0

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    .line 531
    :cond_2
    invoke-virtual {v4, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 532
    invoke-virtual {v1}, Landroid/graphics/Rect;->centerY()I

    move-result v6

    int-to-float v6, v6

    iget v7, v0, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v8

    int-to-float v8, v8

    const v9, 0x3f59999a    # 0.85f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    cmpl-float v6, v6, v7

    if-lez v6, :cond_3

    move-object v3, v4

    move v2, v5

    .line 533
    :cond_3
    goto :goto_0

    .line 534
    :cond_4
    return-object v3
.end method

.method private static clickableAncestor(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 2

    .line 620
    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    const/4 v1, 0x6

    if-ge v0, v1, :cond_1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    goto :goto_0

    .line 621
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static connect(Landroid/os/Looper;)Landroid/app/UiAutomation;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 721
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/veil/rear/UiDump;->connect(Landroid/os/Looper;I)Landroid/app/UiAutomation;

    move-result-object p0

    return-object p0
.end method

.method private static connect(Landroid/os/Looper;I)Landroid/app/UiAutomation;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 724
    const-string v0, "android.app.UiAutomationConnection"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 725
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 726
    const-string v2, "android.app.IUiAutomationConnection"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 727
    nop

    .line 728
    const-class v3, Landroid/app/UiAutomation;

    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v1

    move-object v7, v5

    :goto_0
    const/4 v8, 0x1

    if-ge v6, v4, :cond_1

    aget-object v9, v3, v6

    .line 729
    invoke-virtual {v9}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v10

    .line 730
    array-length v11, v10

    const/4 v12, 0x2

    if-ne v11, v12, :cond_0

    aget-object v11, v10, v1

    const-class v12, Landroid/os/Looper;

    if-ne v11, v12, :cond_0

    aget-object v10, v10, v8

    if-ne v10, v2, :cond_0

    .line 731
    invoke-virtual {v9, v8}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 732
    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/UiAutomation;

    .line 728
    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 735
    :cond_1
    if-nez v7, :cond_2

    .line 737
    const-string p0, "android.app.ActivityThread"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v3, "systemMain"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {p0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 738
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getSystemContext"

    new-array v6, v1, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 739
    const-class v3, Landroid/app/UiAutomation;

    const-class v4, Landroid/content/Context;

    filled-new-array {v4, v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    .line 740
    invoke-virtual {v2, v8}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 741
    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v7, p0

    check-cast v7, Landroid/app/UiAutomation;

    .line 743
    :cond_2
    nop

    .line 744
    const-class p0, Landroid/app/UiAutomation;

    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v0, p0

    move v2, v1

    :goto_1
    const-string v3, "connect"

    if-ge v2, v0, :cond_4

    aget-object v4, p0, v2

    .line 745
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    array-length v3, v3

    if-ne v3, v8, :cond_3

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    aget-object v3, v3, v1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v3, v6, :cond_3

    move-object v5, v4

    .line 744
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 746
    :cond_4
    if-eqz v5, :cond_5

    invoke-virtual {v5, v8}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v5, v7, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 747
    :cond_5
    const-class p0, Landroid/app/UiAutomation;

    new-array p1, v1, [Ljava/lang/Class;

    invoke-virtual {p0, v3, p1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array p1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v7, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 748
    :goto_2
    return-object v7
.end method

.method private static dump(ILjava/lang/String;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 625
    const-string v0, "disconnect"

    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "ui-automation"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 626
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 627
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v2}, Lcom/veil/rear/UiDump;->connect(Landroid/os/Looper;)Landroid/app/UiAutomation;

    move-result-object v2

    .line 629
    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {v2}, Landroid/app/UiAutomation;->getServiceInfo()Landroid/accessibilityservice/AccessibilityServiceInfo;

    move-result-object v4

    .line 630
    iget v5, v4, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    or-int/lit8 v5, v5, 0x52

    iput v5, v4, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    .line 633
    invoke-virtual {v2, v4}, Landroid/app/UiAutomation;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V

    .line 635
    nop

    .line 636
    nop

    .line 637
    const/4 v4, 0x0

    move v6, v3

    move-object v5, v4

    :goto_0
    const/16 v7, 0x14

    if-ge v6, v7, :cond_1

    if-eqz v4, :cond_0

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 638
    :cond_0
    const-wide/16 v4, 0xc8

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 639
    invoke-virtual {v2}, Landroid/app/UiAutomation;->getWindowsOnAllDisplays()Landroid/util/SparseArray;

    move-result-object v5

    .line 640
    invoke-virtual {v5, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 637
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 642
    :cond_1
    if-eqz v4, :cond_9

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    goto/16 :goto_6

    .line 648
    :cond_2
    sget-boolean v5, Lcom/veil/rear/UiDump;->debugOnly:Z

    if-eqz v5, :cond_3

    .line 649
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget-boolean v5, Lcom/veil/rear/UiDump;->debugImage:Z

    invoke-static {v2, p0, v5, p1}, Lcom/veil/rear/DebugSnapshot;->tree(Landroid/app/UiAutomation;IZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OK:"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 667
    :try_start_1
    const-class p0, Landroid/app/UiAutomation;

    new-array p1, v3, [Ljava/lang/Class;

    invoke-virtual {p0, v0, p1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    invoke-virtual {p0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 668
    :goto_1
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 650
    return-void

    .line 652
    :cond_3
    :try_start_2
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 653
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 654
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 655
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v8

    if-eqz v8, :cond_4

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    :cond_4
    const-string v8, "?"

    .line 656
    :goto_3
    if-eqz p1, :cond_5

    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    goto :goto_2

    .line 657
    :cond_5
    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9}, Landroid/graphics/Rect;-><init>()V

    .line 658
    invoke-virtual {v6, v9}, Landroid/view/accessibility/AccessibilityWindowInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 659
    sget-object v10, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityWindowInfo;->getLayer()I

    move-result v11

    invoke-virtual {v9}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v9

    .line 660
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityWindowInfo;->getTitle()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "WINDOW "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v12, " layer="

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " bounds="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " title="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 659
    invoke-virtual {v10, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 661
    if-eqz v7, :cond_6

    const/4 v6, 0x1

    invoke-static {v7, v6, v5}, Lcom/veil/rear/UiDump;->walk(Landroid/view/accessibility/AccessibilityNodeInfo;ILjava/util/List;)V

    .line 662
    :cond_6
    goto/16 :goto_2

    .line 663
    :cond_7
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CLICKABLE "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 664
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v5, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_4

    .line 665
    :cond_8
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OK:ui:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 667
    :try_start_3
    const-class p0, Landroid/app/UiAutomation;

    new-array p1, v3, [Ljava/lang/Class;

    invoke-virtual {p0, v0, p1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    invoke-virtual {p0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p0

    .line 668
    :goto_5
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 669
    nop

    .line 670
    return-void

    .line 643
    :cond_9
    :goto_6
    :try_start_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 644
    move v4, v3

    :goto_7
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-ge v4, v6, :cond_b

    if-nez v4, :cond_a

    const-string v6, ""

    goto :goto_8

    :cond_a
    const-string v6, ","

    :goto_8
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 645
    :cond_b
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "FAIL:no_windows_on_display:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, " displays="

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 667
    :try_start_5
    const-class p0, Landroid/app/UiAutomation;

    new-array p1, v3, [Ljava/lang/Class;

    invoke-virtual {p0, v0, p1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    invoke-virtual {p0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_9

    :catchall_2
    move-exception p0

    .line 668
    :goto_9
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 646
    return-void

    .line 667
    :catchall_3
    move-exception p0

    :try_start_6
    const-class p1, Landroid/app/UiAutomation;

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v3, [Ljava/lang/Object;

    invoke-virtual {p1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_a

    :catchall_4
    move-exception p1

    .line 668
    :goto_a
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 669
    throw p0
.end method

.method private static fill(Landroid/app/UiAutomation;ILjava/lang/String;Lcom/veil/rear/UiDump$Prompt;Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 193
    nop

    .line 194
    iget-object v0, p3, Lcom/veil/rear/UiDump$Prompt;->keypad:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v1, 0x9

    const-wide/16 v2, 0x12c

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lt v0, v1, :cond_1

    .line 195
    nop

    .line 196
    invoke-virtual {p4}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    array-length v1, v0

    move v7, v4

    move v6, v5

    :goto_0
    if-ge v6, v1, :cond_5

    aget-char v8, v0, v6

    .line 197
    iget-object v9, p3, Lcom/veil/rear/UiDump$Prompt;->keypad:Ljava/util/Map;

    add-int/lit8 v8, v8, -0x30

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 198
    if-eqz v8, :cond_0

    invoke-static {p1, v8}, Lcom/veil/rear/UiDump;->tap(ILandroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v8

    if-eqz v8, :cond_0

    move v8, v4

    goto :goto_1

    :cond_0
    move v8, v5

    :goto_1
    and-int/2addr v7, v8

    .line 199
    const-wide/16 v8, 0x78

    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V

    .line 196
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 201
    :cond_1
    iget-object v0, p3, Lcom/veil/rear/UiDump$Prompt;->fields:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v4, :cond_4

    .line 202
    iget-object v0, p3, Lcom/veil/rear/UiDump$Prompt;->fields:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 203
    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    .line 204
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 205
    const-string v6, "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

    invoke-virtual {v1, v6, p4}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 206
    const/high16 v6, 0x200000

    invoke-virtual {v0, v6, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    move-result v7

    .line 207
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 209
    if-eqz v7, :cond_3

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->refresh()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isShowingHintText()Z

    move-result v1

    if-nez v1, :cond_3

    .line 210
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v0, v1, :cond_2

    move v7, v4

    goto :goto_2

    :cond_2
    move v7, v5

    goto :goto_2

    .line 211
    :cond_3
    if-eqz v7, :cond_5

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->refresh()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isShowingHintText()Z

    move-result v0

    if-eqz v0, :cond_5

    move v7, v5

    goto :goto_2

    .line 201
    :cond_4
    move v7, v5

    .line 213
    :cond_5
    :goto_2
    const/4 v0, 0x0

    if-nez v7, :cond_a

    .line 214
    iget-object v1, p3, Lcom/veil/rear/UiDump$Prompt;->fields:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, p3, Lcom/veil/rear/UiDump$Prompt;->fields:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->refresh()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 215
    iget-object v1, p3, Lcom/veil/rear/UiDump$Prompt;->fields:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isShowingHintText()Z

    move-result v1

    if-eqz v1, :cond_6

    move-object v1, v0

    goto :goto_3

    :cond_6
    iget-object v1, p3, Lcom/veil/rear/UiDump$Prompt;->fields:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 216
    :goto_3
    if-eqz v1, :cond_7

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_7

    const-string p0, "UNFILLED:half"

    return-object p0

    .line 217
    :cond_7
    iget-object p3, p3, Lcom/veil/rear/UiDump$Prompt;->fields:Ljava/util/List;

    invoke-interface {p3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {p1, p3}, Lcom/veil/rear/UiDump;->tap(ILandroid/view/accessibility/AccessibilityNodeInfo;)Z

    .line 218
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 220
    :cond_8
    invoke-virtual {p4}, Ljava/lang/String;->toCharArray()[C

    move-result-object p3

    array-length p4, p3

    move v1, v5

    :goto_4
    if-ge v1, p4, :cond_a

    aget-char v2, p3, v1

    .line 221
    add-int/lit8 v2, v2, -0x30

    add-int/lit8 v2, v2, 0x7

    invoke-static {p0, p1, v2}, Lcom/veil/rear/UiDump;->key(Landroid/app/UiAutomation;II)Z

    move-result v2

    if-nez v2, :cond_9

    const-string p0, "UNFILLED:keys"

    return-object p0

    .line 222
    :cond_9
    const-wide/16 v2, 0x3c

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 220
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 225
    :cond_a
    nop

    .line 226
    move p3, v5

    move p4, p3

    :goto_5
    const/16 v1, 0x14

    if-ge p3, v1, :cond_12

    .line 227
    const-wide/16 v1, 0x190

    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 228
    nop

    .line 229
    invoke-static {p0, p1, p2}, Lcom/veil/rear/UiDump;->roots(Landroid/app/UiAutomation;ILjava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v2, v0

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 230
    if-nez v3, :cond_b

    goto :goto_6

    .line 231
    :cond_b
    new-instance v6, Lcom/veil/rear/UiDump$Prompt$Secret;

    invoke-direct {v6, v0}, Lcom/veil/rear/UiDump$Prompt$Secret;-><init>(Lcom/veil/rear/UiDump$Prompt$Secret-IA;)V

    .line 232
    invoke-static {v6, v3, v5}, Lcom/veil/rear/UiDump$Prompt$Secret;->-$$Nest$mwalk(Lcom/veil/rear/UiDump$Prompt$Secret;Landroid/view/accessibility/AccessibilityNodeInfo;I)V

    .line 233
    iget-object v6, v6, Lcom/veil/rear/UiDump$Prompt$Secret;->texts:Ljava/util/List;

    invoke-static {v6}, Lcom/veil/rear/PressPrompt;->wrong(Ljava/util/List;)Z

    move-result v6

    if-eqz v6, :cond_c

    const-string p0, "WRONG"

    return-object p0

    .line 234
    :cond_c
    if-nez v2, :cond_d

    new-instance v2, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v3, v4, v5, v2}, Lcom/veil/rear/UiDump$Prompt;->password(Landroid/view/accessibility/AccessibilityNodeInfo;ZILjava/util/function/Supplier;)Lcom/veil/rear/UiDump$Prompt;

    move-result-object v2

    .line 235
    :cond_d
    goto :goto_6

    .line 236
    :cond_e
    if-nez v2, :cond_f

    if-le p3, v4, :cond_11

    const-string p0, "FILLED"

    return-object p0

    .line 238
    :cond_f
    const/4 v1, 0x2

    if-lt p3, v1, :cond_11

    if-nez p4, :cond_11

    iget-object v1, v2, Lcom/veil/rear/UiDump$Prompt;->confirm:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 239
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-static {p1, v2}, Lcom/veil/rear/UiDump;->tap(ILandroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result p4

    .line 226
    :cond_11
    add-int/lit8 p3, p3, 0x1

    goto :goto_5

    .line 241
    :cond_12
    const-string p0, "UNFILLED:still there"

    return-object p0
.end method

.method private static firstText(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;
    .locals 4

    .line 709
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0xa

    const/16 v0, 0x20

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 710
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 711
    :cond_1
    const/4 v0, 0x4

    const/4 v1, 0x0

    if-le p1, v0, :cond_2

    return-object v1

    .line 712
    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_5

    .line 713
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 714
    if-nez v2, :cond_3

    move-object v2, v1

    goto :goto_1

    :cond_3
    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Lcom/veil/rear/UiDump;->firstText(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;

    move-result-object v2

    .line 715
    :goto_1
    if-eqz v2, :cond_4

    return-object v2

    .line 712
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 717
    :cond_5
    return-object v1
.end method

.method private static height(I)I
    .locals 5

    .line 345
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.hardware.display.DisplayManagerGlobal"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 346
    const-string v2, "getDisplayInfo"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "getInstance"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 347
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "logicalHeight"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 348
    :catchall_0
    move-exception p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "height: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/veil/rear/UiDump;->say(Ljava/lang/String;)V

    return v0
.end method

.method private static key(Landroid/app/UiAutomation;II)Z
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 251
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    .line 252
    const/4 v15, 0x0

    const/4 v12, 0x1

    filled-new-array {v15, v12}, [I

    move-result-object v16

    move v11, v15

    :goto_0
    const/4 v0, 0x2

    if-ge v11, v0, :cond_1

    aget v5, v16, v11

    .line 253
    new-instance v10, Landroid/view/KeyEvent;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const/16 v17, 0x0

    const/16 v18, 0x101

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/16 v19, 0x0

    move-object v0, v10

    move-wide v1, v13

    move/from16 v6, p2

    move-object v15, v10

    move/from16 v10, v19

    move/from16 v19, v11

    move/from16 v11, v17

    move-wide/from16 v20, v13

    move v13, v12

    move/from16 v12, v18

    invoke-direct/range {v0 .. v12}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 255
    const-class v0, Landroid/view/InputEvent;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setDisplayId"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v15, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    move-object/from16 v0, p0

    invoke-virtual {v0, v15, v13}, Landroid/app/UiAutomation;->injectInputEvent(Landroid/view/InputEvent;Z)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    return v1

    .line 252
    :cond_0
    const/4 v1, 0x0

    add-int/lit8 v11, v19, 0x1

    move v15, v1

    move v12, v13

    move-wide/from16 v13, v20

    goto :goto_0

    .line 258
    :cond_1
    move v13, v12

    return v13
.end method

.method private static keyboard(Landroid/app/UiAutomation;I)Landroid/graphics/Rect;
    .locals 4

    .line 336
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 337
    invoke-virtual {p0}, Landroid/app/UiAutomation;->getWindowsOnAllDisplays()Landroid/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 338
    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 339
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityWindowInfo;->getType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityWindowInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    goto :goto_0

    .line 340
    :cond_1
    return-object v0
.end method

.method private static label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 2

    .line 702
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/veil/rear/UiDump;->firstText(Landroid/view/accessibility/AccessibilityNodeInfo;I)Ljava/lang/String;

    move-result-object v0

    .line 703
    if-eqz v0, :cond_0

    return-object v0

    .line 704
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object p0

    .line 705
    if-eqz p0, :cond_1

    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-string p0, "?"

    :goto_0
    return-object p0
.end method

.method static synthetic lambda$carPage$1(ILjava/lang/String;)V
    .locals 7

    .line 53
    const-string v0, "disconnect"

    .line 55
    :try_start_0
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "ui-automation"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 56
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 57
    nop

    .line 58
    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v2

    :goto_0
    if-nez v3, :cond_1

    .line 59
    :try_start_1
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-static {v5}, Lcom/veil/rear/UiDump;->connect(Landroid/os/Looper;)Landroid/app/UiAutomation;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    goto :goto_1

    .line 60
    :catch_0
    move-exception v5

    const/4 v6, 0x6

    if-ge v4, v6, :cond_0

    const-wide/16 v5, 0x2bc

    :try_start_2
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    :goto_1
    nop

    .line 58
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 60
    :cond_0
    throw v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 63
    :cond_1
    :try_start_3
    invoke-virtual {v3}, Landroid/app/UiAutomation;->getServiceInfo()Landroid/accessibilityservice/AccessibilityServiceInfo;

    move-result-object v1

    .line 64
    iget v4, v1, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    or-int/lit8 v4, v4, 0x52

    iput v4, v1, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    .line 67
    invoke-virtual {v3, v1}, Landroid/app/UiAutomation;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V

    .line 68
    const-wide/16 v4, 0x3a98

    invoke-static {v3, p0, p1, v4, v5}, Lcom/veil/rear/UiDump;->openCarPage(Landroid/app/UiAutomation;ILjava/lang/String;J)Z

    move-result p0

    .line 69
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    if-eqz p0, :cond_2

    const-string p0, "OK:carpage"

    goto :goto_2

    :cond_2
    const-string p0, "FAIL:carpage"

    :goto_2
    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 70
    nop

    .line 72
    :try_start_4
    const-class p0, Landroid/app/UiAutomation;

    new-array p1, v2, [Ljava/lang/Class;

    invoke-virtual {p0, v0, p1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array p1, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p0

    .line 73
    nop

    .line 74
    :goto_3
    goto :goto_5

    .line 72
    :catchall_1
    move-exception p0

    :try_start_5
    const-class p1, Landroid/app/UiAutomation;

    new-array v1, v2, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p1, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception p1

    .line 73
    :goto_4
    :try_start_6
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 74
    :catchall_3
    move-exception p0

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FAIL:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 75
    :goto_5
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->flush()V

    .line 76
    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    .line 77
    return-void
.end method

.method static synthetic lambda$prompts$2(ILjava/lang/String;ZJLjava/lang/String;FLjava/lang/String;)V
    .locals 14

    .line 91
    const-string v1, "disconnect"

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Landroid/os/HandlerThread;

    const-string v0, "ui-automation"

    invoke-direct {v3, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 92
    invoke-virtual {v3}, Landroid/os/HandlerThread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 93
    nop

    .line 94
    const/4 v0, 0x0

    move-object v13, v0

    move v4, v2

    :goto_0
    if-nez v13, :cond_1

    .line 95
    :try_start_1
    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    const/4 v5, 0x1

    invoke-static {v0, v5}, Lcom/veil/rear/UiDump;->connect(Landroid/os/Looper;I)Landroid/app/UiAutomation;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 96
    move-object v13, v0

    goto :goto_1

    :catch_0
    move-exception v0

    const/4 v5, 0x6

    if-ge v4, v5, :cond_0

    const-wide/16 v5, 0x2bc

    :try_start_2
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    .line 94
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 96
    :cond_0
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 99
    :cond_1
    :try_start_3
    invoke-virtual {v13}, Landroid/app/UiAutomation;->getServiceInfo()Landroid/accessibilityservice/AccessibilityServiceInfo;

    move-result-object v0

    .line 100
    iget v3, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    or-int/lit8 v3, v3, 0x52

    iput v3, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    .line 103
    invoke-virtual {v13, v0}, Landroid/app/UiAutomation;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V

    .line 104
    move-object v4, v13

    move v5, p0

    move-object v6, p1

    move/from16 v7, p2

    move-wide/from16 v8, p3

    move-object/from16 v10, p5

    move/from16 v11, p6

    move-object/from16 v12, p7

    invoke-static/range {v4 .. v12}, Lcom/veil/rear/UiDump;->watchPrompts(Landroid/app/UiAutomation;ILjava/lang/String;ZJLjava/lang/String;FLjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 106
    :try_start_4
    const-class v0, Landroid/app/UiAutomation;

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v13, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 107
    nop

    .line 108
    :goto_2
    goto :goto_4

    .line 106
    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_5
    const-class v0, Landroid/app/UiAutomation;

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v13, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    .line 107
    :goto_3
    :try_start_6
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 108
    :catchall_3
    move-exception v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FAIL:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/UiDump;->say(Ljava/lang/String;)V

    .line 109
    :goto_4
    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    .line 110
    return-void
.end method

.method static synthetic lambda$roots$4(Landroid/view/accessibility/AccessibilityWindowInfo;Landroid/view/accessibility/AccessibilityWindowInfo;)I
    .locals 0

    .line 584
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityWindowInfo;->getLayer()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityWindowInfo;->getLayer()I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$run$0(ILjava/lang/String;)V
    .locals 2

    .line 38
    nop

    .line 39
    :try_start_0
    invoke-static {p0, p1}, Lcom/veil/rear/UiDump;->dump(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget-boolean v0, Lcom/veil/rear/UiDump;->debugOnly:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/veil/rear/DebugSnapshot;->reason(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FAIL:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 40
    :goto_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p1}, Ljava/io/PrintStream;->flush()V

    .line 41
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    .line 42
    return-void
.end method

.method static synthetic lambda$watchPrompts$3(Landroid/app/UiAutomation;I)Landroid/graphics/Rect;
    .locals 0

    .line 124
    invoke-static {p0, p1}, Lcom/veil/rear/UiDump;->keyboard(Landroid/app/UiAutomation;I)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method private static newer(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 263
    const-string v0, "/"

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 264
    new-array v0, v1, [I

    .line 265
    const/4 v2, 0x0

    aget-object v3, p1, v2

    const-string v4, "\\|"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const/4 v5, 0x1

    aget-object p1, p1, v5

    invoke-virtual {p1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, v3, p1, v0, v2}, Lcom/veil/rear/UiDump;->newer(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;Ljava/util/List;[II)V

    .line 266
    aget p0, v0, v2

    if-ge p0, v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    aget p0, v0, v5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "NEW:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static newer(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;Ljava/util/List;[II)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[II)V"
        }
    .end annotation

    .line 269
    if-eqz p0, :cond_7

    const/16 v0, 0x28

    if-gt p4, v0, :cond_7

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 270
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    .line 272
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v1

    .line 273
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_5

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 274
    :cond_1
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\n"

    const/4 v4, 0x2

    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 275
    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 276
    if-nez v1, :cond_2

    invoke-interface {p2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    aget v0, p3, v2

    add-int/2addr v0, v3

    aput v0, p3, v2

    .line 277
    :cond_3
    if-eqz v1, :cond_5

    .line 278
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 279
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 280
    aget v1, p3, v3

    if-eqz v1, :cond_4

    iget v1, v0, Landroid/graphics/Rect;->top:I

    aget v4, p3, v3

    if-ge v1, v4, :cond_5

    :cond_4
    iget v0, v0, Landroid/graphics/Rect;->top:I

    aput v0, p3, v3

    .line 283
    :cond_5
    nop

    :goto_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_6

    invoke-virtual {p0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    add-int/lit8 v1, p4, 0x1

    invoke-static {v0, p1, p2, p3, v1}, Lcom/veil/rear/UiDump;->newer(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/util/List;Ljava/util/List;[II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 284
    :cond_6
    return-void

    .line 269
    :cond_7
    :goto_1
    return-void
.end method

.method private static next(Landroid/view/accessibility/AccessibilityNodeInfo;III)I
    .locals 5

    .line 314
    if-eqz p0, :cond_7

    const/16 v0, 0x28

    if-gt p3, v0, :cond_7

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 315
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 316
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 317
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    if-lt v1, p1, :cond_6

    iget v1, v0, Landroid/graphics/Rect;->top:I

    if-lt v1, p2, :cond_1

    goto :goto_2

    .line 318
    :cond_1
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_2

    move v1, v3

    goto :goto_0

    :cond_2
    move v1, v2

    .line 319
    :goto_0
    if-nez v1, :cond_3

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    const/16 v4, 0xc8

    if-ge v1, v4, :cond_4

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    if-le v1, p1, :cond_4

    iget p2, v0, Landroid/graphics/Rect;->top:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 320
    :cond_4
    nop

    :goto_1
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_5

    invoke-virtual {p0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    add-int/lit8 v1, p3, 0x1

    invoke-static {v0, p1, p2, v1}, Lcom/veil/rear/UiDump;->next(Landroid/view/accessibility/AccessibilityNodeInfo;III)I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 321
    :cond_5
    return p2

    .line 317
    :cond_6
    :goto_2
    return p2

    .line 314
    :cond_7
    :goto_3
    return p2
.end method

.method private static openCarPage(Landroid/app/UiAutomation;ILjava/lang/String;J)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 543
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p3

    .line 544
    const/4 p3, 0x0

    move p4, p3

    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_a

    .line 545
    nop

    .line 546
    invoke-static {p0, p1, p2}, Lcom/veil/rear/UiDump;->roots(Landroid/app/UiAutomation;ILjava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 547
    if-nez v4, :cond_0

    goto :goto_1

    .line 548
    :cond_0
    sget-object v6, Lcom/veil/rear/UiDump;->CAR_PAGE_IDS:[Ljava/lang/String;

    array-length v7, v6

    move v8, p3

    :goto_2
    if-ge v8, v7, :cond_2

    aget-object v9, v6, v8

    invoke-static {v4, p2, v9}, Lcom/veil/rear/UiDump;->visible(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    return v5

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 549
    :cond_2
    if-nez v3, :cond_3

    invoke-static {v4}, Lcom/veil/rear/UiDump;->carTab(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    .line 550
    :cond_3
    goto :goto_1

    .line 552
    :cond_4
    if-eqz v3, :cond_6

    invoke-static {v3}, Lcom/veil/rear/UiDump;->selected(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v2

    if-nez v2, :cond_5

    const/4 v2, 0x2

    if-lt p4, v2, :cond_6

    :cond_5
    return v5

    .line 553
    :cond_6
    if-eqz v3, :cond_7

    add-int/lit8 p4, p4, 0x1

    .line 554
    :cond_7
    invoke-static {v3}, Lcom/veil/rear/UiDump;->clickableAncestor(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 555
    if-eqz v2, :cond_8

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    goto :goto_3

    .line 556
    :cond_8
    if-eqz v3, :cond_9

    .line 557
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 558
    invoke-virtual {v3, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 559
    new-instance v3, Ljava/lang/ProcessBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 560
    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    const-string v4, "input"

    const-string v5, "-d"

    const-string v7, "tap"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I

    .line 562
    :cond_9
    :goto_3
    const-wide/16 v2, 0x320

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 563
    goto/16 :goto_0

    .line 564
    :cond_a
    return p3
.end method

.method static prompts(ILjava/lang/String;ZJLjava/lang/String;FLjava/lang/String;)V
    .locals 11

    .line 88
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 89
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v10, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;

    move-object v1, v10

    move v2, p0

    move-object v3, p1

    move v4, p2

    move-wide v5, p3

    move-object/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    invoke-direct/range {v1 .. v9}, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda3;-><init>(ILjava/lang/String;ZJLjava/lang/String;FLjava/lang/String;)V

    const-string v1, "ui-prompt"

    invoke-direct {v0, v10, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 110
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 111
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 112
    return-void
.end method

.method private static roots(Landroid/app/UiAutomation;ILjava/lang/String;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/UiAutomation;",
            "I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation

    .line 571
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 572
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 573
    nop

    .line 576
    const/4 v2, 0x0

    move-object v4, v1

    move v3, v2

    :goto_0
    sget-boolean v5, Lcom/veil/rear/UiDump;->wasEmpty:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_0

    move v5, v6

    goto :goto_1

    :cond_0
    const/16 v5, 0xf

    :goto_1
    if-ge v3, v5, :cond_3

    if-eqz v4, :cond_1

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 577
    :cond_1
    if-lez v3, :cond_2

    const-wide/16 v7, 0xc8

    :try_start_0
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    goto :goto_3

    .line 578
    :cond_2
    :goto_2
    invoke-virtual {p0}, Landroid/app/UiAutomation;->getWindowsOnAllDisplays()Landroid/util/SparseArray;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 576
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 580
    :cond_3
    :goto_3
    if-eqz v4, :cond_5

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_4

    :cond_4
    move p0, v2

    goto :goto_5

    :cond_5
    :goto_4
    move p0, v6

    :goto_5
    sput-boolean p0, Lcom/veil/rear/UiDump;->wasEmpty:Z

    .line 581
    if-nez v4, :cond_6

    return-object v0

    .line 583
    :cond_6
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 584
    new-instance p1, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 585
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 586
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 587
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityWindowInfo;->getType()I

    move-result v4

    if-eq v4, v6, :cond_8

    goto :goto_6

    .line 588
    :cond_8
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    .line 589
    if-eqz v3, :cond_7

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    goto :goto_6

    .line 590
    :cond_9
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 591
    goto :goto_6

    .line 592
    :cond_a
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_b

    return-object v0

    .line 593
    :cond_b
    const-string p0, "com.lynkco.customer"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    .line 595
    nop

    .line 596
    nop

    .line 597
    move p0, v2

    :goto_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge p0, v3, :cond_d

    .line 598
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityNodeInfo;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":id/rv_car_control"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    .line 599
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 600
    nop

    .line 601
    goto :goto_8

    .line 597
    :cond_c
    add-int/lit8 p0, p0, 0x1

    goto :goto_7

    :cond_d
    const/4 p0, -0x1

    .line 604
    :goto_8
    if-nez v1, :cond_e

    .line 605
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 607
    :cond_e
    invoke-interface {v0, v2, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 609
    nop

    :goto_a
    if-ge v2, p0, :cond_f

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 611
    :cond_f
    goto :goto_c

    .line 613
    :cond_10
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, v6

    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-interface {v0, v2, p0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 614
    nop

    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, v6

    if-ge v2, p0, :cond_11

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 616
    :cond_11
    :goto_c
    return-object v0
.end method

.method private static row(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/String;F)Ljava/lang/String;
    .locals 9

    .line 286
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 287
    nop

    .line 288
    const-string v1, "/"

    const/4 v2, 0x2

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p2

    .line 289
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 290
    const/4 v3, 0x0

    aget-object v4, p2, v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":id/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v3

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 291
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v8

    if-nez v8, :cond_0

    goto :goto_0

    .line 292
    :cond_0
    invoke-virtual {v7, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 293
    if-eqz v5, :cond_1

    iget v7, v0, Landroid/graphics/Rect;->top:I

    if-ge v7, v5, :cond_2

    :cond_1
    iget v5, v0, Landroid/graphics/Rect;->top:I

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 294
    :cond_2
    iget v7, v0, Landroid/graphics/Rect;->top:I

    if-ne v7, v5, :cond_3

    iget v7, v0, Landroid/graphics/Rect;->left:I

    iget v8, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 295
    :cond_3
    goto :goto_0

    .line 296
    :cond_4
    if-nez v5, :cond_5

    move p3, v3

    goto :goto_1

    :cond_5
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {p0, p3, v5, v3}, Lcom/veil/rear/UiDump;->next(Landroid/view/accessibility/AccessibilityNodeInfo;III)I

    move-result p3

    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ROW:"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 297
    array-length v4, p2

    if-lt v4, v2, :cond_b

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v4, v2, :cond_6

    goto/16 :goto_3

    .line 298
    :cond_6
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 300
    const/4 v4, 0x1

    aget-object p2, p2, v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 301
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result p2

    if-nez p2, :cond_7

    goto :goto_2

    .line 302
    :cond_7
    invoke-static {p1}, Lcom/veil/rear/UiDump;->clickableAncestor(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    .line 303
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    .line 304
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 305
    if-eqz p0, :cond_8

    invoke-virtual {p0, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 306
    :cond_8
    invoke-virtual {p2, v0}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p1

    mul-int/2addr p1, v2

    if-ge p0, p1, :cond_9

    invoke-virtual {v0, p2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 307
    :cond_9
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    sub-int/2addr p0, p1

    int-to-float p0, p0

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p0, p1

    .line 308
    iget p2, v0, Landroid/graphics/Rect;->left:I

    iget v2, v0, Landroid/graphics/Rect;->top:I

    iget v4, v0, Landroid/graphics/Rect;->right:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, p1

    div-float p1, p0, p1

    sub-float/2addr v1, p1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 310
    :cond_a
    return-object p3

    .line 297
    :cond_b
    :goto_3
    return-object p3
.end method

.method static run(ILjava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    .line 37
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda0;-><init>(ILjava/lang/String;)V

    const-string p0, "ui-dump"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 42
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 43
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 44
    return-void
.end method

.method private static say(Ljava/lang/String;)V
    .locals 1

    .line 113
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->flush()V

    return-void
.end method

.method private static selected(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 3

    .line 537
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-eqz p0, :cond_2

    const/4 v2, 0x3

    if-ge v1, v2, :cond_2

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isSelected()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, 0x1

    return p0

    .line 538
    :cond_2
    return v0
.end method

.method private static sheet(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 2

    .line 332
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "touch_outside"

    invoke-static {p0, v0, v1}, Lcom/veil/rear/UiDump;->visible(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static small(Landroid/view/accessibility/AccessibilityNodeInfo;I)Z
    .locals 1

    .line 326
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 327
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 328
    if-lez p1, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p0

    int-to-float p0, p0

    int-to-float p1, p1

    const v0, 0x3f666666    # 0.9f

    mul-float/2addr p1, v0

    cmpg-float p0, p0, p1

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static tap(ILandroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 244
    invoke-static {p1}, Lcom/veil/rear/UiDump;->clickableAncestor(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 245
    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 246
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 247
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 248
    new-instance p1, Ljava/lang/ProcessBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    const-string v2, "input"

    const-string v3, "-d"

    const-string v5, "tap"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static visible(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 513
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":id/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 514
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 515
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static walk(Landroid/view/accessibility/AccessibilityNodeInfo;ILjava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 673
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 674
    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 675
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, "?"

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 676
    :goto_0
    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 677
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 678
    const/4 v3, 0x0

    move v4, v3

    :goto_1
    const-string v5, "  "

    if-ge v4, p1, :cond_1

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 679
    :cond_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 680
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v4, 0x0

    const/16 v6, 0xa

    const/16 v7, 0x20

    if-nez v1, :cond_2

    move-object v1, v4

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 681
    :goto_2
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v8

    if-nez v8, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    .line 682
    :goto_3
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v6

    .line 683
    const/16 v8, 0x22

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_4

    const-string v9, " text=\""

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 684
    :cond_4
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, " desc=\""

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 685
    :cond_5
    if-eqz v6, :cond_6

    const-string v1, " id="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v4, 0x2f

    invoke-virtual {v6, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v6, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 686
    :cond_6
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 687
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, " CLICK"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 688
    :cond_7
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isCheckable()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, " CHECKED"

    goto :goto_4

    :cond_8
    const-string v1, " UNCHECKED"

    :goto_4
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 689
    :cond_9
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, " DISABLED"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 690
    :cond_a
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, " HIDDEN"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 691
    :cond_b
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 692
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 693
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    invoke-static {p0}, Lcom/veil/rear/UiDump;->label(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, ","

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 694
    :cond_c
    nop

    :goto_5
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v0

    if-ge v3, v0, :cond_e

    .line 695
    invoke-virtual {p0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 696
    if-eqz v0, :cond_d

    add-int/lit8 v1, p1, 0x1

    invoke-static {v0, v1, p2}, Lcom/veil/rear/UiDump;->walk(Landroid/view/accessibility/AccessibilityNodeInfo;ILjava/util/List;)V

    .line 694
    :cond_d
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 698
    :cond_e
    return-void
.end method

.method private static watchPrompts(Landroid/app/UiAutomation;ILjava/lang/String;ZJLjava/lang/String;FLjava/lang/String;)V
    .locals 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 116
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    add-long v6, v4, p4

    const-wide/32 v8, 0x15f90

    add-long/2addr v8, v4

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .line 117
    nop

    .line 118
    invoke-static/range {p1 .. p1}, Lcom/veil/rear/UiDump;->height(I)I

    move-result v10

    const-string v11, ""

    move-object v13, v11

    move-object v14, v13

    move-object v15, v14

    move-object/from16 v16, v15

    const/16 v17, 0x0

    .line 119
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v18

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v20

    if-eqz v20, :cond_0

    move-wide/from16 v20, v6

    goto :goto_1

    :cond_0
    move-wide/from16 v20, v8

    :goto_1
    cmp-long v18, v18, v20

    const-string v19, "GONE"

    if-gez v18, :cond_29

    .line 120
    nop

    .line 121
    invoke-static/range {p0 .. p2}, Lcom/veil/rear/UiDump;->roots(Landroid/app/UiAutomation;ILjava/lang/String;)Ljava/util/List;

    move-result-object v12

    .line 122
    const/16 v18, 0x0

    const/16 v20, 0x1

    move-wide/from16 v21, v6

    move-object/from16 v7, v18

    move/from16 v6, v20

    :goto_2
    move-wide/from16 v23, v8

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v8

    if-gt v6, v8, :cond_4

    if-nez v7, :cond_4

    .line 123
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v8

    rem-int v8, v6, v8

    invoke-interface {v12, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 124
    if-eqz v8, :cond_3

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v7

    if-lt v6, v7, :cond_2

    invoke-static {v8, v10}, Lcom/veil/rear/UiDump;->small(Landroid/view/accessibility/AccessibilityNodeInfo;I)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-static {v8}, Lcom/veil/rear/UiDump;->sheet(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_3

    :cond_1
    const/4 v7, 0x0

    goto :goto_4

    :cond_2
    :goto_3
    move/from16 v7, v20

    :goto_4
    new-instance v9, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda4;

    invoke-direct {v9, v0, v1}, Lcom/veil/rear/UiDump$$ExternalSyntheticLambda4;-><init>(Landroid/app/UiAutomation;I)V

    invoke-static {v8, v7, v10, v9}, Lcom/veil/rear/UiDump$Prompt;->password(Landroid/view/accessibility/AccessibilityNodeInfo;ZILjava/util/function/Supplier;)Lcom/veil/rear/UiDump$Prompt;

    move-result-object v7

    .line 122
    :cond_3
    add-int/lit8 v6, v6, 0x1

    move-wide/from16 v8, v23

    goto :goto_2

    .line 126
    :cond_4
    move/from16 v6, v20

    :goto_5
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v8

    if-gt v6, v8, :cond_8

    if-nez v7, :cond_8

    .line 127
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v8

    rem-int v8, v6, v8

    invoke-interface {v12, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 128
    if-eqz v8, :cond_7

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v7

    if-lt v6, v7, :cond_6

    invoke-static {v8, v10}, Lcom/veil/rear/UiDump;->small(Landroid/view/accessibility/AccessibilityNodeInfo;I)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_6

    :cond_5
    const/4 v7, 0x0

    goto :goto_7

    :cond_6
    :goto_6
    move/from16 v7, v20

    :goto_7
    invoke-static {v8, v7, v10}, Lcom/veil/rear/UiDump$Prompt;->in(Landroid/view/accessibility/AccessibilityNodeInfo;ZI)Lcom/veil/rear/UiDump$Prompt;

    move-result-object v7

    .line 126
    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 131
    :cond_8
    const/4 v6, 0x0

    :goto_8
    if-nez p3, :cond_b

    if-nez v7, :cond_b

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_b

    .line 132
    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_a

    if-gtz v6, :cond_9

    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v8, v10}, Lcom/veil/rear/UiDump;->small(Landroid/view/accessibility/AccessibilityNodeInfo;I)Z

    move-result v8

    if-nez v8, :cond_9

    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v8}, Lcom/veil/rear/UiDump;->sheet(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v8

    if-eqz v8, :cond_a

    :cond_9
    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v7, v10}, Lcom/veil/rear/UiDump$Prompt;->shape(Landroid/view/accessibility/AccessibilityNodeInfo;I)Lcom/veil/rear/UiDump$Prompt;

    move-result-object v7

    .line 131
    :cond_a
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 133
    :cond_b
    if-eqz v3, :cond_10

    if-nez v7, :cond_10

    const/4 v6, 0x0

    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_10

    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v8, v10}, Lcom/veil/rear/UiDump;->small(Landroid/view/accessibility/AccessibilityNodeInfo;I)Z

    move-result v8

    if-nez v8, :cond_10

    .line 134
    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/accessibility/AccessibilityNodeInfo;

    move/from16 v9, p7

    invoke-static {v8, v2, v3, v9}, Lcom/veil/rear/UiDump;->row(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v8

    .line 135
    const-string v6, "ROW:0,"

    invoke-virtual {v8, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-virtual/range {p8 .. p8}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_c

    .line 136
    const/4 v6, 0x0

    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/accessibility/AccessibilityNodeInfo;

    move-object/from16 v6, p8

    invoke-static {v12, v6}, Lcom/veil/rear/UiDump;->newer(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 137
    if-eqz v12, :cond_d

    move-object v8, v12

    goto :goto_9

    .line 135
    :cond_c
    move-object/from16 v6, p8

    .line 139
    :cond_d
    :goto_9
    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_e

    move-object/from16 v12, v16

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_f

    invoke-static {v8}, Lcom/veil/rear/UiDump;->say(Ljava/lang/String;)V

    move-object/from16 v16, v8

    goto :goto_a

    :cond_e
    move-object/from16 v12, v16

    .line 140
    :cond_f
    move-object/from16 v16, v12

    :goto_a
    move-object v15, v8

    goto :goto_b

    .line 133
    :cond_10
    move/from16 v9, p7

    move-object/from16 v6, p8

    move-object/from16 v12, v16

    .line 142
    move-object/from16 v16, v12

    :goto_b
    if-nez v7, :cond_11

    move-object v8, v11

    goto :goto_c

    :cond_11
    invoke-virtual {v7}, Lcom/veil/rear/UiDump$Prompt;->key()Ljava/lang/String;

    move-result-object v8

    .line 144
    :goto_c
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_14

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_14

    if-eqz v7, :cond_12

    iget-boolean v12, v7, Lcom/veil/rear/UiDump$Prompt;->secret:Z

    if-nez v12, :cond_13

    :cond_12
    invoke-static/range {v19 .. v19}, Lcom/veil/rear/UiDump;->say(Ljava/lang/String;)V

    :cond_13
    move-object v13, v11

    .line 146
    :cond_14
    const-string v12, "PASSWORD:"

    const-wide/16 v25, 0x258

    if-eqz v7, :cond_17

    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_17

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v19

    if-eqz v19, :cond_17

    iget-boolean v3, v7, Lcom/veil/rear/UiDump$Prompt;->secret:Z

    if-eqz v3, :cond_17

    if-eqz p3, :cond_17

    sget-object v3, Lcom/veil/rear/UiDump;->code:Ljava/lang/String;

    if-eqz v3, :cond_17

    iget-boolean v3, v7, Lcom/veil/rear/UiDump$Prompt;->fillable:Z

    if-eqz v3, :cond_17

    .line 147
    sget-object v3, Lcom/veil/rear/UiDump;->code:Ljava/lang/String;

    .line 148
    sput-boolean v20, Lcom/veil/rear/UiDump;->hadCode:Z

    .line 149
    sput-object v18, Lcom/veil/rear/UiDump;->code:Ljava/lang/String;

    .line 150
    invoke-virtual {v7}, Lcom/veil/rear/UiDump$Prompt;->form()Ljava/lang/String;

    move-result-object v8

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "FORM:"

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/veil/rear/UiDump;->say(Ljava/lang/String;)V

    .line 151
    invoke-static {v0, v1, v2, v7, v3}, Lcom/veil/rear/UiDump;->fill(Landroid/app/UiAutomation;ILjava/lang/String;Lcom/veil/rear/UiDump$Prompt;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 152
    invoke-static {v3}, Lcom/veil/rear/UiDump;->say(Ljava/lang/String;)V

    .line 153
    const-string v6, "FILLED"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_16

    const-string v0, "WRONG"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, v7, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/UiDump;->say(Ljava/lang/String;)V

    :cond_15
    return-void

    .line 154
    :cond_16
    sput-boolean v20, Lcom/veil/rear/UiDump;->filled:Z

    .line 155
    nop

    .line 156
    move-object v14, v11

    goto/16 :goto_14

    :cond_17
    if-eqz v7, :cond_26

    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_26

    .line 157
    iget-boolean v3, v7, Lcom/veil/rear/UiDump$Prompt;->secret:Z

    if-eqz v3, :cond_18

    sget-object v3, Lcom/veil/rear/PressPrompt$Answer;->TELL:Lcom/veil/rear/PressPrompt$Answer;

    goto :goto_d

    :cond_18
    iget-object v3, v7, Lcom/veil/rear/UiDump$Prompt;->label:Ljava/lang/String;

    iget-object v6, v7, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    iget-object v14, v7, Lcom/veil/rear/UiDump$Prompt;->ticked:Ljava/util/List;

    invoke-static {v3, v6, v14}, Lcom/veil/rear/PressPrompt;->decide(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Lcom/veil/rear/PressPrompt$Answer;

    move-result-object v3

    .line 158
    :goto_d
    sget-object v6, Lcom/veil/rear/PressPrompt$Answer;->PRESS:Lcom/veil/rear/PressPrompt$Answer;

    if-ne v3, v6, :cond_1d

    if-nez p3, :cond_1a

    iget-object v6, v7, Lcom/veil/rear/UiDump$Prompt;->label:Ljava/lang/String;

    invoke-static {v6}, Lcom/veil/rear/PressPrompt;->read(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_19

    goto :goto_e

    :cond_19
    move/from16 v14, v17

    goto/16 :goto_10

    :cond_1a
    :goto_e
    const/4 v6, 0x3

    move/from16 v14, v17

    if-ge v14, v6, :cond_1e

    .line 159
    add-int/lit8 v17, v14, 0x1

    .line 160
    iget-object v3, v7, Lcom/veil/rear/UiDump$Prompt;->yes:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v3}, Lcom/veil/rear/UiDump;->clickableAncestor(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    .line 161
    if-eqz v3, :cond_1b

    const/16 v6, 0x10

    invoke-virtual {v3, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v3

    if-eqz v3, :cond_1b

    goto :goto_f

    :cond_1b
    const/16 v20, 0x0

    .line 162
    :goto_f
    if-nez v20, :cond_1c

    .line 163
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 164
    iget-object v6, v7, Lcom/veil/rear/UiDump$Prompt;->yes:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v6, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 165
    new-instance v6, Ljava/lang/ProcessBuilder;

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v29

    .line 166
    invoke-virtual {v3}, Landroid/graphics/Rect;->centerX()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v31

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v32

    const-string v27, "input"

    const-string v28, "-d"

    const-string v30, "tap"

    filled-new-array/range {v27 .. v32}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Process;->waitFor()I

    .line 168
    :cond_1c
    iget-object v3, v7, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-static {v3}, Lcom/veil/rear/PressPrompt;->title(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PRESSED:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/veil/rear/UiDump;->say(Ljava/lang/String;)V

    .line 169
    nop

    .line 170
    invoke-static/range {v25 .. v26}, Ljava/lang/Thread;->sleep(J)V

    .line 171
    move-object v14, v11

    goto/16 :goto_14

    .line 158
    :cond_1d
    move/from16 v14, v17

    .line 171
    :cond_1e
    :goto_10
    if-eqz p3, :cond_23

    .line 173
    sget-boolean v6, Lcom/veil/rear/UiDump;->filled:Z

    if-eqz v6, :cond_1f

    iget-boolean v6, v7, Lcom/veil/rear/UiDump$Prompt;->secret:Z

    if-nez v6, :cond_1f

    iget-object v6, v7, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-static {v6}, Lcom/veil/rear/PressPrompt;->offer(Ljava/util/List;)Z

    move-result v6

    if-eqz v6, :cond_1f

    return-void

    .line 174
    :cond_1f
    sget-object v6, Lcom/veil/rear/PressPrompt$Answer;->NONE:Lcom/veil/rear/PressPrompt$Answer;

    if-eq v3, v6, :cond_22

    iget-boolean v0, v7, Lcom/veil/rear/UiDump$Prompt;->secret:Z

    if-eqz v0, :cond_21

    iget-boolean v0, v7, Lcom/veil/rear/UiDump$Prompt;->fillable:Z

    if-eqz v0, :cond_20

    sget-boolean v0, Lcom/veil/rear/UiDump;->filled:Z

    if-nez v0, :cond_20

    sget-boolean v0, Lcom/veil/rear/UiDump;->hadCode:Z

    if-nez v0, :cond_20

    const-string v12, "NOCODE:"

    :cond_20
    iget-object v0, v7, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    goto :goto_11

    :cond_21
    iget-object v0, v7, Lcom/veil/rear/UiDump$Prompt;->texts:Ljava/util/List;

    invoke-static {v0}, Lcom/veil/rear/PressPrompt;->title(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TELL:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    :goto_11
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/UiDump;->say(Ljava/lang/String;)V

    return-void

    :cond_22
    const/4 v3, 0x0

    goto :goto_13

    .line 176
    :cond_23
    const/4 v3, 0x0

    .line 177
    iget-object v6, v7, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->top:I

    iget-object v12, v7, Lcom/veil/rear/UiDump$Prompt;->box:Landroid/graphics/Rect;

    iget v12, v12, Landroid/graphics/Rect;->bottom:I

    iget-boolean v13, v7, Lcom/veil/rear/UiDump$Prompt;->secret:Z

    if-eqz v13, :cond_24

    const-string v7, ",password"

    goto :goto_12

    :cond_24
    iget-boolean v7, v7, Lcom/veil/rear/UiDump$Prompt;->unnamed:Z

    if-eqz v7, :cond_25

    const-string v7, ",window"

    goto :goto_12

    :cond_25
    const-string v7, ",buttons"

    :goto_12
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SHOW:"

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ","

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/veil/rear/UiDump;->say(Ljava/lang/String;)V

    move-object v13, v8

    move/from16 v17, v14

    move-object v14, v13

    goto :goto_14

    .line 156
    :cond_26
    move/from16 v14, v17

    .line 180
    :goto_13
    move/from16 v17, v14

    move-object v14, v8

    :goto_14
    nop

    .line 182
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    .line 183
    const-wide/16 v18, 0x2710

    cmp-long v3, v6, v18

    if-gez v3, :cond_27

    const-wide/16 v25, 0x15e

    goto :goto_15

    :cond_27
    const-wide/32 v18, 0xea60

    cmp-long v3, v6, v18

    if-gez v3, :cond_28

    goto :goto_15

    :cond_28
    const-wide/16 v25, 0x7d0

    :goto_15
    invoke-static/range {v25 .. v26}, Ljava/lang/Thread;->sleep(J)V

    .line 184
    move-object/from16 v3, p6

    move-wide/from16 v6, v21

    move-wide/from16 v8, v23

    goto/16 :goto_0

    .line 185
    :cond_29
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-static/range {v19 .. v19}, Lcom/veil/rear/UiDump;->say(Ljava/lang/String;)V

    .line 186
    :cond_2a
    return-void
.end method
