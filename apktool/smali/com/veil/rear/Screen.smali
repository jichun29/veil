.class public Lcom/veil/rear/Screen;
.super Landroid/app/Activity;
.source "Screen.java"


# instance fields
.field private wasOnRear:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private waitForRear(I)V
    .locals 4

    .line 39
    invoke-virtual {p0}, Lcom/veil/rear/Screen;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/veil/rear/Screen;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    if-nez v0, :cond_0

    goto :goto_1

    .line 41
    :cond_0
    sget-object v0, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    iget-boolean v0, v0, Lcom/veil/rear/Panel;->running:Z

    if-nez v0, :cond_1

    sget-object v0, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    iget-boolean v0, v0, Lcom/veil/rear/Panel;->staging:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/veil/rear/Screen;->finishAndRemoveTask()V

    return-void

    .line 42
    :cond_1
    invoke-virtual {p0}, Lcom/veil/rear/Screen;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    .line 43
    if-lez p1, :cond_2

    invoke-virtual {p0}, Lcom/veil/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/veil/rear/Screen$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/veil/rear/Screen$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/Screen;I)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 44
    :cond_2
    invoke-virtual {p0}, Lcom/veil/rear/Screen;->finish()V

    .line 45
    :goto_0
    return-void

    .line 47
    :cond_3
    iput-boolean v1, p0, Lcom/veil/rear/Screen;->wasOnRear:Z

    .line 48
    invoke-virtual {p0, v1}, Lcom/veil/rear/Screen;->setShowWhenLocked(Z)V

    .line 49
    const-string p1, "VeilScreen"

    const-string v0, "on the rear display"

    invoke-static {p1, v0}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    sget-object p1, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    invoke-virtual {p1, p0}, Lcom/veil/rear/Panel;->attach(Lcom/veil/rear/Screen;)V

    .line 51
    invoke-virtual {p0}, Lcom/veil/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 52
    return-void

    .line 39
    :cond_4
    :goto_1
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 2

    .line 16
    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 20
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 21
    if-nez v0, :cond_0

    return-void

    .line 22
    :cond_0
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 23
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 24
    invoke-static {p1}, Lcom/veil/rear/Panel;->rearFit(Landroid/content/Context;)Lcom/veil/rear/RearFit;

    move-result-object p1

    invoke-virtual {p1}, Lcom/veil/rear/RearFit;->dpi()I

    move-result p1

    .line 25
    iget v0, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    if-ne v0, p1, :cond_1

    return-void

    .line 26
    :cond_1
    new-instance v0, Landroid/content/res/Configuration;

    invoke-direct {v0}, Landroid/content/res/Configuration;-><init>()V

    .line 27
    iput p1, v0, Landroid/content/res/Configuration;->densityDpi:I

    .line 28
    invoke-virtual {p0, v0}, Lcom/veil/rear/Screen;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V

    .line 29
    return-void
.end method

.method synthetic lambda$onCreate$0$com-veil-rear-Screen()V
    .locals 1

    .line 36
    const/16 v0, 0x64

    invoke-direct {p0, v0}, Lcom/veil/rear/Screen;->waitForRear(I)V

    return-void
.end method

.method synthetic lambda$waitForRear$1$com-veil-rear-Screen(I)V
    .locals 0

    .line 43
    add-int/lit8 p1, p1, -0x1

    invoke-direct {p0, p1}, Lcom/veil/rear/Screen;->waitForRear(I)V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 65
    sget-object v0, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->castBack()V

    .line 66
    :cond_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 56
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 57
    sget-object p1, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    .line 58
    iget-boolean v0, p0, Lcom/veil/rear/Screen;->wasOnRear:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/veil/rear/Screen;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    iget-boolean p1, p1, Lcom/veil/rear/Panel;->staging:Z

    if-nez p1, :cond_1

    :cond_0
    const-string p1, "VeilScreen"

    const-string v0, "sent back to the main display, closing"

    invoke-static {p1, v0}, Lcom/veil/rear/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/veil/rear/Screen;->setShowWhenLocked(Z)V

    invoke-virtual {p0}, Lcom/veil/rear/Screen;->finishAndRemoveTask()V

    .line 59
    :cond_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 31
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 32
    invoke-virtual {p0}, Lcom/veil/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 33
    invoke-virtual {p0}, Lcom/veil/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 34
    invoke-virtual {p0}, Lcom/veil/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 v0, 0x3

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 35
    sget-object p1, Lcom/veil/rear/Panel;->active:Lcom/veil/rear/Panel;

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/veil/rear/Screen;->finish()V

    return-void

    .line 36
    :cond_0
    invoke-virtual {p0}, Lcom/veil/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/veil/rear/Screen$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/veil/rear/Screen$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/Screen;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 37
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 69
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 70
    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/veil/rear/Screen;->wasOnRear:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/veil/rear/Screen;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 71
    :cond_0
    return-void
.end method
