.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda63;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Landroid/widget/TextView;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda63;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda63;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda63;->f$2:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda63;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda63;->f$4:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda63;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda63;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda63;->f$2:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda63;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda63;->f$4:Landroid/app/Dialog;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/veil/rear/Panel;->lambda$showMakerCar$164$com-veil-rear-Panel(Landroid/widget/TextView;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
