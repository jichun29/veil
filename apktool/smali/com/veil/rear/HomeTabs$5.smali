.class Lcom/veil/rear/HomeTabs$5;
.super Ljava/lang/Object;
.source "HomeTabs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/HomeTabs;->ensureExtras(Lcom/veil/rear/Panel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:Lcom/veil/rear/Panel;


# direct methods
.method constructor <init>(Lcom/veil/rear/Panel;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 356
    iput-object p1, p0, Lcom/veil/rear/HomeTabs$5;->val$p:Lcom/veil/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 357
    iget-object p1, p0, Lcom/veil/rear/HomeTabs$5;->val$p:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/VeilUpdate;->checkManual(Landroid/app/Activity;)V

    return-void
.end method
