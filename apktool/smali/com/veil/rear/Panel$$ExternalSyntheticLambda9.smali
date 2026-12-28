.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Landroid/widget/LinearLayout;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda9;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda9;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda9;->f$2:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda9;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda9;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda9;->f$2:Landroid/app/Dialog;

    invoke-virtual {v0, v1, v2}, Lcom/veil/rear/Panel;->lambda$fillApps$100$com-veil-rear-Panel(Landroid/widget/LinearLayout;Landroid/app/Dialog;)V

    return-void
.end method
