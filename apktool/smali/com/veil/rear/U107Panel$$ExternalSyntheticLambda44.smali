.class public final synthetic Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/veil/rear/CarModel;


# direct methods
.method public synthetic constructor <init>(Lcom/veil/rear/CarModel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda44;->f$0:Lcom/veil/rear/CarModel;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda44;->f$0:Lcom/veil/rear/CarModel;

    invoke-static {v0, p1}, Lcom/veil/rear/Panel;->lambdaU107$showModel$176(Lcom/veil/rear/CarModel;Landroid/content/DialogInterface;)V

    return-void
.end method
