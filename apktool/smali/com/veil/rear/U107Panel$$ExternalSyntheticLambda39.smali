.class public final synthetic Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda39;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ImageView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda39;->f$0:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/veil/rear/U107Panel$$ExternalSyntheticLambda39;->f$0:Landroid/widget/ImageView;

    check-cast p1, Lcom/veil/rear/CarModel$Shot;

    invoke-static {v0, p1}, Lcom/veil/rear/Panel;->lambdaU107$showModel$172(Landroid/widget/ImageView;Lcom/veil/rear/CarModel$Shot;)V

    return-void
.end method
