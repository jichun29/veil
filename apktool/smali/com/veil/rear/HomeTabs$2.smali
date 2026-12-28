.class Lcom/veil/rear/HomeTabs$2;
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


# direct methods
.method constructor <init>()V
    .registers 1

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 267
    invoke-static {}, Lcom/veil/rear/HomeTabs;->-$$Nest$sfgethost()Lcom/veil/rear/Panel;

    move-result-object p1

    if-eqz p1, :cond_f

    invoke-static {}, Lcom/veil/rear/HomeTabs;->-$$Nest$sfgethost()Lcom/veil/rear/Panel;

    move-result-object p1

    const-string v0, "setup"

    invoke-virtual {p1, v0}, Lcom/veil/rear/Panel;->showPage(Ljava/lang/String;)V

    .line 268
    :cond_f
    return-void
.end method
