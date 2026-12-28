.class Lcom/veil/rear/RearLayerBackend$1;
.super Ljava/lang/Object;
.source "RearLayerBackend.java"

# interfaces
.implements Lcom/veil/rear/RearSwipe$Card;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/veil/rear/RearLayerBackend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/RearLayerBackend;


# direct methods
.method constructor <init>(Lcom/veil/rear/RearLayerBackend;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 302
    iput-object p1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$near$0(Lcom/veil/rear/RearLayerBackend;)Ljava/lang/Boolean;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 304
    invoke-static {p0}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$mmakersPage(Lcom/veil/rear/RearLayerBackend;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public end(ZZ)V
    .locals 3

    .line 325
    nop

    .line 326
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    if-nez p2, :cond_0

    :try_start_0
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {p1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetmakers(Lcom/veil/rear/RearLayerBackend;)Ljava/util/concurrent/Future;

    move-result-object p1

    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x190

    invoke-interface {p1, v1, v2, p2}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    move p1, v0

    .line 327
    :cond_0
    :goto_0
    iget-object p2, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    const/4 v1, 0x0

    invoke-static {p2, v1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fputmakers(Lcom/veil/rear/RearLayerBackend;Ljava/util/concurrent/Future;)V

    .line 328
    const-string p2, "VeilLayer"

    if-eqz p1, :cond_1

    const-string v1, "swiped"

    goto :goto_1

    :cond_1
    const-string v1, "swiped, not opened"

    :goto_1
    invoke-static {p2, v1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    iget-object p2, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    monitor-enter p2

    .line 330
    :try_start_1
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetshown(Lcom/veil/rear/RearLayerBackend;)Z

    move-result v1

    if-eqz v1, :cond_2

    monitor-exit p2

    return-void

    .line 331
    :cond_2
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v1, v0}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fputdragged(Lcom/veil/rear/RearLayerBackend;Z)V

    .line 332
    if-nez p1, :cond_3

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fputasideTo(Lcom/veil/rear/RearLayerBackend;F)V

    .line 333
    :cond_3
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 334
    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {p1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetmain(Lcom/veil/rear/RearLayerBackend;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/veil/rear/RearLayerBackend$1$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/veil/rear/RearLayerBackend$1$$ExternalSyntheticLambda1;-><init>(Lcom/veil/rear/RearLayerBackend$1;)V

    const-wide/16 v0, 0x258

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 335
    :cond_4
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    const/4 p2, 0x1

    invoke-static {p1, p2, p2}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$mshow(Lcom/veil/rear/RearLayerBackend;ZZ)V

    .line 336
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    const/4 v0, 0x2

    invoke-static {p1, v0, p2}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$mtell(Lcom/veil/rear/RearLayerBackend;IZ)V

    .line 337
    return-void

    .line 333
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method synthetic lambda$end$1$com-veil-rear-RearLayerBackend$1()V
    .locals 3

    .line 334
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v0}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetshown(Lcom/veil/rear/RearLayerBackend;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$mtell(Lcom/veil/rear/RearLayerBackend;IZ)V

    :cond_0
    return-void
.end method

.method public may()Ljava/lang/Boolean;
    .locals 3

    .line 309
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v0}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetmakers(Lcom/veil/rear/RearLayerBackend;)Ljava/util/concurrent/Future;

    move-result-object v0

    .line 310
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v0, :cond_2

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v2}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetswiping(Lcom/veil/rear/RearLayerBackend;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v2}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetshown(Lcom/veil/rear/RearLayerBackend;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 311
    :cond_0
    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 312
    :cond_1
    :try_start_0
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    return-object v1

    .line 310
    :cond_2
    :goto_0
    return-object v1
.end method

.method public near(Z)V
    .locals 4

    .line 304
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    if-eqz p1, :cond_0

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetswiping(Lcom/veil/rear/RearLayerBackend;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetshown(Lcom/veil/rear/RearLayerBackend;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetlooks(Lcom/veil/rear/RearLayerBackend;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iget-object v2, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    new-instance v3, Lcom/veil/rear/RearLayerBackend$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/veil/rear/RearLayerBackend$1$$ExternalSyntheticLambda0;-><init>(Lcom/veil/rear/RearLayerBackend;)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fputmakers(Lcom/veil/rear/RearLayerBackend;Ljava/util/concurrent/Future;)V

    .line 306
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    if-eqz p1, :cond_1

    invoke-static {v0}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetmakers(Lcom/veil/rear/RearLayerBackend;)Ljava/util/concurrent/Future;

    move-result-object v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_1
    invoke-static {v0}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetshown(Lcom/veil/rear/RearLayerBackend;)Z

    move-result v0

    if-nez v0, :cond_2

    :goto_1
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    const/4 v1, 0x3

    invoke-static {v0, v1, p1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$mtell(Lcom/veil/rear/RearLayerBackend;IZ)V

    .line 307
    :cond_2
    return-void
.end method

.method public not(Ljava/lang/String;)V
    .locals 2

    .line 314
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v0}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetswiping(Lcom/veil/rear/RearLayerBackend;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v0}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetshown(Lcom/veil/rear/RearLayerBackend;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "no swipe: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "VeilLayer"

    invoke-static {v0, p1}, Lcom/veil/rear/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public out(F)V
    .locals 3

    .line 316
    iget-object v0, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    monitor-enter v0

    .line 317
    :try_start_0
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetshown(Lcom/veil/rear/RearLayerBackend;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetroot(Lcom/veil/rear/RearLayerBackend;)Landroid/view/SurfaceControl;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 318
    :cond_0
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fgetsliding(Lcom/veil/rear/RearLayerBackend;)Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {v1, v2}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fputaside(Lcom/veil/rear/RearLayerBackend;F)V

    .line 319
    :cond_1
    iget-object v1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    sub-float/2addr v2, p1

    invoke-static {v1, v2}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fputasideTo(Lcom/veil/rear/RearLayerBackend;F)V

    .line 320
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$fputdragged(Lcom/veil/rear/RearLayerBackend;Z)V

    .line 321
    iget-object p1, p0, Lcom/veil/rear/RearLayerBackend$1;->this$0:Lcom/veil/rear/RearLayerBackend;

    invoke-static {p1}, Lcom/veil/rear/RearLayerBackend;->-$$Nest$mslides(Lcom/veil/rear/RearLayerBackend;)V

    .line 322
    monitor-exit v0

    .line 323
    return-void

    .line 317
    :cond_2
    :goto_0
    monitor-exit v0

    return-void

    .line 322
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
