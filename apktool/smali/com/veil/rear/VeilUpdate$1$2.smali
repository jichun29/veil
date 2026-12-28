.class Lcom/veil/rear/VeilUpdate$1$2;
.super Ljava/lang/Object;
.source "VeilUpdate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/VeilUpdate$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/VeilUpdate$1;


# direct methods
.method constructor <init>(Lcom/veil/rear/VeilUpdate$1;)V
    .registers 2

    .line 100
    iput-object p1, p0, Lcom/veil/rear/VeilUpdate$1$2;->this$0:Lcom/veil/rear/VeilUpdate$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 102
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/veil/rear/VeilUpdate;->-$$Nest$sfputfetching(Z)V

    .line 103
    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$2;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iget-boolean v0, v0, Lcom/veil/rear/VeilUpdate$1;->val$manual:Z

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$2;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iget-object v0, v0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$2;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iget-object v0, v0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_27

    .line 104
    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$2;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iget-object v0, v0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    const-string v1, "\u68c0\u67e5\u66f4\u65b0\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    invoke-static {v0, v1}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 106
    :cond_27
    return-void
.end method
