.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BooleanSupplier;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Landroid/view/MotionEvent;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda18;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda18;->f$1:Landroid/view/View;

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda18;->f$2:Landroid/view/MotionEvent;

    return-void
.end method


# virtual methods
.method public final getAsBoolean()Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda18;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda18;->f$1:Landroid/view/View;

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda18;->f$2:Landroid/view/MotionEvent;

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/Panel;->lambda$touch$182$com-veil-rear-Panel(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method
