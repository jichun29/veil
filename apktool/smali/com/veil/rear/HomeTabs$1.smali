.class Lcom/veil/rear/HomeTabs$1;
.super Ljava/lang/Object;
.source "HomeTabs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/HomeTabs;->buildBar(Lcom/veil/rear/Panel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$idx:I


# direct methods
.method constructor <init>(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 183
    iput p1, p0, Lcom/veil/rear/HomeTabs$1;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 185
    iget p1, p0, Lcom/veil/rear/HomeTabs$1;->val$idx:I

    invoke-static {}, Lcom/veil/rear/HomeTabs;->-$$Nest$sfgettab()I

    move-result v0

    if-eq p1, v0, :cond_e

    iget p1, p0, Lcom/veil/rear/HomeTabs$1;->val$idx:I

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/veil/rear/HomeTabs;->-$$Nest$smselect(IZ)V

    .line 186
    :cond_e
    return-void
.end method
