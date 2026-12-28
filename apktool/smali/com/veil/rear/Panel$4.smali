.class Lcom/veil/rear/Panel$4;
.super Ljava/lang/Object;
.source "Panel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/Panel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/Panel;


# direct methods
.method constructor <init>(Lcom/veil/rear/Panel;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 939
    iput-object p1, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Lcom/veil/rear/Panel;)V
    .locals 0

    .line 945
    invoke-static {p0}, Lcom/veil/rear/Panel;->-$$Nest$mstartRearGuard(Lcom/veil/rear/Panel;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 941
    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v0, v0, Lcom/veil/rear/Panel;->shown:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    invoke-virtual {v0}, Lcom/veil/rear/Panel;->updateHome()V

    .line 942
    :cond_0
    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgethomePolls(Lcom/veil/rear/Panel;)I

    move-result v0

    rem-int/lit8 v0, v0, 0x5

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$mwatchLicense(Lcom/veil/rear/Panel;)V

    .line 944
    :cond_1
    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgethomePolls(Lcom/veil/rear/Panel;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/veil/rear/Panel;->-$$Nest$fputhomePolls(Lcom/veil/rear/Panel;I)V

    rem-int/lit8 v1, v1, 0x32

    if-nez v1, :cond_2

    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v0, v0, Lcom/veil/rear/Panel;->running:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    iget-boolean v0, v0, Lcom/veil/rear/Panel;->staging:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$mrearUp(Lcom/veil/rear/Panel;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgetrearHomeRequested(Lcom/veil/rear/Panel;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/veil/rear/Shizuku;->granted()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/veil/rear/Shizuku;->keepAliveRunning()Z

    move-result v0

    if-nez v0, :cond_2

    .line 945
    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->worker:Ljava/util/concurrent/ExecutorService;

    iget-object v1, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    new-instance v2, Lcom/veil/rear/Panel$4$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/veil/rear/Panel$4$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/Panel;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 946
    :cond_2
    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$fgethomePolls(Lcom/veil/rear/Panel;)I

    move-result v0

    rem-int/lit8 v0, v0, 0x64

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    invoke-static {v0}, Lcom/veil/rear/Panel;->-$$Nest$mwatchCast(Lcom/veil/rear/Panel;)V

    .line 947
    :cond_3
    iget-object v0, p0, Lcom/veil/rear/Panel$4;->this$0:Lcom/veil/rear/Panel;

    iget-object v0, v0, Lcom/veil/rear/Panel;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x258

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 948
    return-void
.end method
