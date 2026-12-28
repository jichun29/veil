.class Lcom/veil/rear/VeilUpdate$1$1$1;
.super Ljava/lang/Object;
.source "VeilUpdate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/VeilUpdate$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/veil/rear/VeilUpdate$1$1;


# direct methods
.method constructor <init>(Lcom/veil/rear/VeilUpdate$1$1;)V
    .registers 2

    .line 89
    iput-object p1, p0, Lcom/veil/rear/VeilUpdate$1$1$1;->this$1:Lcom/veil/rear/VeilUpdate$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 90
    iget-object v0, p0, Lcom/veil/rear/VeilUpdate$1$1$1;->this$1:Lcom/veil/rear/VeilUpdate$1$1;

    iget-object v0, v0, Lcom/veil/rear/VeilUpdate$1$1;->this$0:Lcom/veil/rear/VeilUpdate$1;

    iget-object v0, v0, Lcom/veil/rear/VeilUpdate$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/veil/rear/VeilUpdate$1$1$1;->this$1:Lcom/veil/rear/VeilUpdate$1$1;

    iget-object v1, v1, Lcom/veil/rear/VeilUpdate$1$1;->val$downloadUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/veil/rear/VeilUpdate;->-$$Nest$smopenDownload(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
