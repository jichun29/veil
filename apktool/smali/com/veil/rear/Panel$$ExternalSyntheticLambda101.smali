.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda101;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Lcom/veil/rear/CarWidgetControlView;

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Lcom/veil/rear/CarWidgetControlView;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda101;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda101;->f$1:Lcom/veil/rear/CarWidgetControlView;

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda101;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda101;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda101;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda101;->f$1:Lcom/veil/rear/CarWidgetControlView;

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda101;->f$2:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda101;->f$3:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/veil/rear/Panel;->lambda$openCarWidgetControls$152$com-veil-rear-Panel(Lcom/veil/rear/CarWidgetControlView;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V

    return-void
.end method
