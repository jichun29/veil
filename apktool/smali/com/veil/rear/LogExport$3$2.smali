.class Lcom/veil/rear/LogExport$3$2;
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

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/veil/rear/LogExport$3;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 101
    iput-object p1, p0, Lcom/veil/rear/LogExport$3$2;->this$0:Lcom/veil/rear/LogExport$3;

    iput-object p2, p0, Lcom/veil/rear/LogExport$3$2;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 103
    :try_start_0
    iget-object v0, p0, Lcom/veil/rear/LogExport$3$2;->this$0:Lcom/veil/rear/LogExport$3;

    iget-object v0, v0, Lcom/veil/rear/LogExport$3;->val$progress:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    goto :goto_9

    :catch_8
    move-exception v0

    .line 104
    :goto_9
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/veil/rear/LogExport;->-$$Nest$sfputworking(Z)V

    .line 105
    iget-object v0, p0, Lcom/veil/rear/LogExport$3$2;->this$0:Lcom/veil/rear/LogExport$3;

    iget-object v0, v0, Lcom/veil/rear/LogExport$3;->val$p:Lcom/veil/rear/Panel;

    iget-object v1, p0, Lcom/veil/rear/LogExport$3$2;->val$file:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/veil/rear/LogExport;->-$$Nest$smshareFile(Landroid/app/Activity;Ljava/io/File;)V

    .line 106
    return-void
.end method
