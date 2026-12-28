.class Lcom/veil/rear/LogExport$3$1;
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

.field final synthetic val$content:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/veil/rear/LogExport$3;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lcom/veil/rear/LogExport$3$1;->this$0:Lcom/veil/rear/LogExport$3;

    iput-object p2, p0, Lcom/veil/rear/LogExport$3$1;->val$content:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 84
    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/LogExport$3$1;->this$0:Lcom/veil/rear/LogExport$3;

    iget-object v0, v0, Lcom/veil/rear/LogExport$3;->val$progress:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    goto :goto_9

    :catch_8
    move-exception v0

    .line 85
    :goto_9
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/veil/rear/LogExport;->-$$Nest$sfputworking(Z)V

    .line 86
    iget-object v0, p0, Lcom/veil/rear/LogExport$3$1;->val$content:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x1d4c0

    if-le v0, v1, :cond_26

    iget-object v0, p0, Lcom/veil/rear/LogExport$3$1;->val$content:Ljava/lang/String;

    iget-object v2, p0, Lcom/veil/rear/LogExport$3$1;->val$content:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_28

    :cond_26
    iget-object v0, p0, Lcom/veil/rear/LogExport$3$1;->val$content:Ljava/lang/String;

    .line 87
    :goto_28
    iget-object v1, p0, Lcom/veil/rear/LogExport$3$1;->this$0:Lcom/veil/rear/LogExport$3;

    iget-object v1, v1, Lcom/veil/rear/LogExport$3;->val$p:Lcom/veil/rear/Panel;

    const-string v2, "\u65e5\u5fd7\u6587\u672c\u5df2\u590d\u5236\uff0c\u53ef\u76f4\u63a5\u7c98\u8d34\u53d1\u7ed9\u7ba1\u7406\u5458"

    invoke-static {v1, v0, v2}, Lcom/veil/rear/VeilUI;->copy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    return-void
.end method
