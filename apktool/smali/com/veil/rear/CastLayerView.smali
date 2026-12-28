.class final Lcom/veil/rear/CastLayerView;
.super Lcom/veil/rear/CastPicture;
.source "CastLayerView.java"


# instance fields
.field private final layer:Lcom/veil/rear/RearLayer;

.field private scrolled:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/veil/rear/RearLayer;Lcom/veil/rear/CastGl$Listener;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/veil/rear/CastPicture;-><init>(Landroid/content/Context;)V

    .line 19
    iput-object p2, p0, Lcom/veil/rear/CastLayerView;->layer:Lcom/veil/rear/RearLayer;

    .line 20
    new-instance p1, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda3;-><init>(Lcom/veil/rear/CastLayerView;)V

    invoke-virtual {p2, p1}, Lcom/veil/rear/RearLayer;->scrolled(Ljava/util/function/Consumer;)V

    .line 21
    new-instance p1, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda4;

    invoke-direct {p1, p3, p2}, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda4;-><init>(Lcom/veil/rear/CastGl$Listener;Lcom/veil/rear/RearLayer;)V

    invoke-virtual {p0, p1}, Lcom/veil/rear/CastLayerView;->post(Ljava/lang/Runnable;)Z

    .line 22
    return-void
.end method

.method private behind(Z)V
    .locals 2

    .line 50
    invoke-virtual {p0}, Lcom/veil/rear/CastLayerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/veil/rear/CastLayerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/high16 v1, -0x1000000

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 51
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/CastLayerView;->layer:Lcom/veil/rear/RearLayer;

    new-instance v1, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1}, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda5;-><init>(Z)V

    const/16 p1, 0xb

    invoke-virtual {v0, p1, v1}, Lcom/veil/rear/RearLayer;->send(ILjava/util/function/Consumer;)V

    .line 52
    return-void
.end method

.method static synthetic lambda$behind$9(ZLandroid/os/Parcel;)V
    .locals 0

    .line 51
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method static synthetic lambda$copy$8(Ljava/util/function/Consumer;I)V
    .locals 0

    .line 40
    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$geometry$2([F[FLandroid/os/Parcel;)V
    .locals 0

    .line 24
    invoke-virtual {p2, p0}, Landroid/os/Parcel;->writeFloatArray([F)V

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->writeFloatArray([F)V

    return-void
.end method

.method static synthetic lambda$held$4(ZLandroid/os/Parcel;)V
    .locals 0

    .line 27
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method static synthetic lambda$holdForPageChange$3(Landroid/os/Parcel;)V
    .locals 0

    .line 26
    return-void
.end method

.method static synthetic lambda$lookForFrame$7(Landroid/os/Parcel;)V
    .locals 0

    .line 36
    return-void
.end method

.method static synthetic lambda$new$1(Lcom/veil/rear/CastGl$Listener;Lcom/veil/rear/RearLayer;)V
    .locals 0

    .line 21
    iget-object p1, p1, Lcom/veil/rear/RearLayer;->input:Landroid/view/Surface;

    invoke-interface {p0, p1}, Lcom/veil/rear/CastGl$Listener;->ready(Landroid/view/Surface;)V

    return-void
.end method

.method static synthetic lambda$rememberTop$5(FLandroid/os/Parcel;)V
    .locals 0

    .line 28
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method

.method static synthetic lambda$watchScroll$6(Ljava/util/function/Consumer;Landroid/os/Parcel;)V
    .locals 0

    .line 33
    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method


# virtual methods
.method copy(Landroid/graphics/Bitmap;Ljava/util/function/Consumer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/veil/rear/CastLayerView;->layer:Lcom/veil/rear/RearLayer;

    iget-object v0, v0, Lcom/veil/rear/RearLayer;->output:Landroid/view/Surface;

    .line 39
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 40
    :cond_0
    :try_start_0
    new-instance v2, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda1;

    invoke-direct {v2, p2}, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Consumer;)V

    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-static {v0, p1, v2, v3}, Landroid/view/PixelCopy;->request(Landroid/view/Surface;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    goto :goto_0

    :catch_0
    move-exception p1

    invoke-interface {p2, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 42
    :goto_0
    return-void

    .line 39
    :cond_1
    :goto_1
    invoke-interface {p2, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method frames()J
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/veil/rear/CastLayerView;->layer:Lcom/veil/rear/RearLayer;

    invoke-virtual {v0}, Lcom/veil/rear/RearLayer;->frames()J

    move-result-wide v0

    return-wide v0
.end method

.method geometry([F[F)V
    .locals 2

    .line 24
    iget-object v0, p0, Lcom/veil/rear/CastLayerView;->layer:Lcom/veil/rear/RearLayer;

    new-instance v1, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda7;

    invoke-direct {v1, p2, p1}, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda7;-><init>([F[F)V

    const/4 p1, 0x4

    invoke-virtual {v0, p1, v1}, Lcom/veil/rear/RearLayer;->send(ILjava/util/function/Consumer;)V

    .line 25
    return-void
.end method

.method held(Z)V
    .locals 2

    .line 27
    iget-object v0, p0, Lcom/veil/rear/CastLayerView;->layer:Lcom/veil/rear/RearLayer;

    new-instance v1, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda0;-><init>(Z)V

    const/4 p1, 0x6

    invoke-virtual {v0, p1, v1}, Lcom/veil/rear/RearLayer;->send(ILjava/util/function/Consumer;)V

    return-void
.end method

.method holdForPageChange()V
    .locals 3

    .line 26
    iget-object v0, p0, Lcom/veil/rear/CastLayerView;->layer:Lcom/veil/rear/RearLayer;

    new-instance v1, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda8;-><init>()V

    const/4 v2, 0x5

    invoke-virtual {v0, v2, v1}, Lcom/veil/rear/RearLayer;->send(ILjava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$new$0$com-veil-rear-CastLayerView(Ljava/lang/Boolean;)V
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/veil/rear/CastLayerView;->scrolled:Ljava/util/function/Consumer;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method lookForFrame()V
    .locals 3

    .line 36
    iget-object v0, p0, Lcom/veil/rear/CastLayerView;->layer:Lcom/veil/rear/RearLayer;

    new-instance v1, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda2;-><init>()V

    const/16 v2, 0xa

    invoke-virtual {v0, v2, v1}, Lcom/veil/rear/RearLayer;->send(ILjava/util/function/Consumer;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 48
    invoke-super {p0}, Lcom/veil/rear/CastPicture;->onAttachedToWindow()V

    invoke-virtual {p0}, Lcom/veil/rear/CastLayerView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, v0}, Lcom/veil/rear/CastLayerView;->behind(Z)V

    return-void
.end method

.method rememberTop(F)V
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/veil/rear/CastLayerView;->layer:Lcom/veil/rear/RearLayer;

    new-instance v1, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda9;

    invoke-direct {v1, p1}, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda9;-><init>(F)V

    const/4 p1, 0x7

    invoke-virtual {v0, p1, v1}, Lcom/veil/rear/RearLayer;->send(ILjava/util/function/Consumer;)V

    return-void
.end method

.method public setVisibility(I)V
    .locals 0

    .line 45
    invoke-super {p0, p1}, Lcom/veil/rear/CastPicture;->setVisibility(I)V

    .line 46
    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/veil/rear/CastLayerView;->behind(Z)V

    .line 47
    return-void
.end method

.method topFrom(Lcom/veil/rear/CastPicture;)V
    .locals 0

    .line 30
    return-void
.end method

.method watchScroll(Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lcom/veil/rear/CastLayerView;->scrolled:Ljava/util/function/Consumer;

    .line 33
    iget-object v0, p0, Lcom/veil/rear/CastLayerView;->layer:Lcom/veil/rear/RearLayer;

    new-instance v1, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda6;

    invoke-direct {v1, p1}, Lcom/veil/rear/CastLayerView$$ExternalSyntheticLambda6;-><init>(Ljava/util/function/Consumer;)V

    const/16 p1, 0x8

    invoke-virtual {v0, p1, v1}, Lcom/veil/rear/RearLayer;->send(ILjava/util/function/Consumer;)V

    .line 34
    return-void
.end method
