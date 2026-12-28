.class Lcom/veil/rear/VeilSupport$1;
.super Ljava/lang/Object;
.source "VeilSupport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/VeilSupport;->showGroupDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 64
    iput-object p1, p0, Lcom/veil/rear/VeilSupport$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 66
    iget-object v0, p0, Lcom/veil/rear/VeilSupport$1;->val$activity:Landroid/app/Activity;

    const-string v1, "\u6b63\u5728\u8054\u7f51\u540c\u6b65\u7fa4\u53f7\u2026"

    invoke-static {v0, v1}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 67
    iget-object v0, p0, Lcom/veil/rear/VeilSupport$1;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/veil/rear/VeilUpdate;->checkManual(Landroid/app/Activity;)V

    .line 68
    return-void
.end method
