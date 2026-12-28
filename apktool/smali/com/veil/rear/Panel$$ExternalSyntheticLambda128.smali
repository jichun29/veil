.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Landroid/graphics/Bitmap;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Landroid/widget/LinearLayout;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/util/List;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$1:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$3:Ljava/util/List;

    iput-object p5, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$4:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$1:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$3:Ljava/util/List;

    iget-object v4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$4:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda128;->f$5:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lcom/veil/rear/Panel;->lambda$fillUnlock$50$com-veil-rear-Panel(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/util/List;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    return-void
.end method
