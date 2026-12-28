.class Lcom/veil/rear/HomeTabs$3;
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

    .line 308
    iput-object p1, p0, Lcom/veil/rear/HomeTabs$3;->val$p:Lcom/veil/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 309
    iget-object p1, p0, Lcom/veil/rear/HomeTabs$3;->val$p:Lcom/veil/rear/Panel;

    invoke-static {p1}, Lcom/veil/rear/VeilSupport;->showGroupDialog(Landroid/app/Activity;)V

    return-void
.end method
