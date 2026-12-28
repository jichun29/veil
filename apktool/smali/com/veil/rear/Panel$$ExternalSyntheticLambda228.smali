.class public final synthetic Lcom/veil/rear/Panel$$ExternalSyntheticLambda228;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/Panel;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/Panel;Landroid/widget/EditText;Ljava/lang/String;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda228;->f$0:Lcom/veil/rear/Panel;

    iput-object p2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda228;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda228;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda228;->f$3:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda228;->f$0:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda228;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda228;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/veil/rear/Panel$$ExternalSyntheticLambda228;->f$3:Landroid/app/Dialog;

    invoke-virtual {v0, v1, v2, v3}, Lcom/veil/rear/Panel;->lambda$editAppCode$59$com-veil-rear-Panel(Landroid/widget/EditText;Ljava/lang/String;Landroid/app/Dialog;)V

    return-void
.end method
