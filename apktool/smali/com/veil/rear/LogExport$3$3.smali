.class Lcom/veil/rear/LogExport$3$3;
.super Ljava/lang/Object;
.source "LogExport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/LogExport$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/LogExport$3;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/veil/rear/LogExport$3;Ljava/lang/Exception;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/veil/rear/LogExport$3$3;->this$0:Lcom/veil/rear/LogExport$3;

    iput-object p2, p0, Lcom/veil/rear/LogExport$3$3;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 111
    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/LogExport$3$3;->this$0:Lcom/veil/rear/LogExport$3;

    iget-object v0, v0, Lcom/veil/rear/LogExport$3;->val$progress:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    goto :goto_9

    :catch_8
    move-exception v0

    .line 112
    :goto_9
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/veil/rear/LogExport;->-$$Nest$sfputworking(Z)V

    .line 113
    iget-object v0, p0, Lcom/veil/rear/LogExport$3$3;->this$0:Lcom/veil/rear/LogExport$3;

    iget-object v0, v0, Lcom/veil/rear/LogExport$3;->val$p:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/LogExport$3$3;->val$e:Ljava/lang/Exception;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u751f\u6210\u65e5\u5fd7\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/veil/rear/VeilUI;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 114
    return-void
.end method
