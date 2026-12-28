.class Lcom/veil/rear/VeilUpdate$1$1;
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

.field final synthetic val$downloadUrl:Ljava/lang/String;

.field final synthetic val$localCode:J

.field final synthetic val$localName:Ljava/lang/String;

.field final synthetic val$relNotes:Ljava/lang/String;

.field final synthetic val$remoteCode:J

.field final synthetic val$remoteName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/veil/rear/VeilUpdate$1;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 78
    iput-object p1, p0, Lcom/veil/rear/VeilUpdate$1$1;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iput-wide p2, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$remoteCode:J

    iput-wide p4, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$localCode:J

    iput-object p6, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$relNotes:Ljava/lang/String;

    iput-object p7, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$remoteName:Ljava/lang/String;

    iput-object p8, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$localName:Ljava/lang/String;

    iput-object p9, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$downloadUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 80
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/veil/rear/VeilUpdate;->-$$Nest$sfputfetching(Z)V

    .line 81
    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$1;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iget-object v0, v0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/veil/rear/VeilUpdate;->-$$Nest$smrefreshGroupCard(Landroid/app/Activity;)V

    .line 82
    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$1;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iget-object v0, v0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_bf

    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$1;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iget-object v0, v0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_21

    goto/16 :goto_bf

    .line 83
    :cond_21
    iget-wide v0, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$remoteCode:J

    iget-wide v2, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$localCode:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_94

    .line 84
    invoke-static {}, Lcom/veil/rear/VeilUpdate;->-$$Nest$sfgetshowingDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_3a

    invoke-static {}, Lcom/veil/rear/VeilUpdate;->-$$Nest$sfgetshowingDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3a

    return-void

    .line 85
    :cond_3a
    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$relNotes:Ljava/lang/String;

    iget-object v1, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$remoteName:Ljava/lang/String;

    iget-object v2, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$localName:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\n\u65b0\u7248\u672c\uff1av"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff08\u5f53\u524d v"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09\n\u70b9\u51fb\u300c\u7acb\u5373\u66f4\u65b0\u300d\u524d\u5f80\u5938\u514b\u7f51\u76d8\u4e0b\u8f7d\u5b89\u88c5\u5305\uff0c\u4e0b\u8f7d\u540e\u8986\u76d6\u5b89\u88c5\u5373\u53ef\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 87
    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$1;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iget-object v1, v0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$remoteName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u53d1\u73b0\u65b0\u7248\u672c v"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/veil/rear/VeilUpdate$1$1$1;

    invoke-direct {v5, p0}, Lcom/veil/rear/VeilUpdate$1$1$1;-><init>(Lcom/veil/rear/VeilUpdate$1$1;)V

    const-string v8, "\u4ee5\u540e\u518d\u8bf4"

    const/4 v9, 0x0

    const-string v4, "\u7acb\u5373\u66f4\u65b0"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v9}, Lcom/veil/rear/VeilUI;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/app/Dialog;

    move-result-object v0

    invoke-static {v0}, Lcom/veil/rear/VeilUpdate;->-$$Nest$sfputshowingDialog(Landroid/app/Dialog;)V

    goto :goto_bd

    .line 94
    :cond_94
    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$1;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iget-boolean v0, v0, Lcom/veil/rear/VeilUpdate$1;->val$manual:Z

    if-eqz v0, :cond_bd

    .line 95
    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$1;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iget-object v0, v0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/veil/rear/VeilUpdate$1$1;->val$localName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5f53\u524d\u5df2\u662f\u6700\u65b0\u7248\u672c\uff08v"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_be

    .line 94
    :cond_bd
    :goto_bd
    nop

    .line 97
    :goto_be
    return-void

    .line 82
    :cond_bf
    :goto_bf
    return-void
.end method
