.class abstract Lcom/veil/rear/CastPicture;
.super Landroid/widget/FrameLayout;
.source "CastPicture.java"


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method abstract copy(Landroid/graphics/Bitmap;Ljava/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation
.end method

.method abstract frames()J
.end method

.method abstract geometry([F[F)V
.end method

.method abstract held(Z)V
.end method

.method abstract holdForPageChange()V
.end method

.method abstract lookForFrame()V
.end method

.method abstract rememberTop(F)V
.end method

.method abstract topFrom(Lcom/veil/rear/CastPicture;)V
.end method

.method abstract watchScroll(Ljava/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation
.end method
