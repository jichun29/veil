.class public final synthetic Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda169;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Landroid/graphics/Bitmap;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/app/Dialog;

.field public final synthetic f$4:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda169;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda169;->f$1:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda169;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda169;->f$3:Landroid/app/Dialog;

    iput-object p5, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda169;->f$4:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda169;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda169;->f$1:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda169;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda169;->f$3:Landroid/app/Dialog;

    iget-object v4, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda169;->f$4:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/veil/rear/Panel;->lambdaU107$showMakerCar$184$com-veil-rear-Panel(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;)V

    return-void
.end method
