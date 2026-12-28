.class Lcom/veil/rear/CastGpuView$2;
.super Lcom/veil/rear/CastGl;
.source "CastGpuView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/veil/rear/CastGpuView;-><init>(Landroid/content/Context;IILcom/veil/rear/CastGl$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/veil/rear/CastGpuView;


# direct methods
.method constructor <init>(Lcom/veil/rear/CastGpuView;IILcom/veil/rear/CastGl$Listener;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 23
    iput-object p1, p0, Lcom/veil/rear/CastGpuView$2;->this$0:Lcom/veil/rear/CastGpuView;

    invoke-direct {p0, p2, p3, p4}, Lcom/veil/rear/CastGl;-><init>(IILcom/veil/rear/CastGl$Listener;)V

    return-void
.end method


# virtual methods
.method postDelayed(Ljava/lang/Runnable;J)V
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/veil/rear/CastGpuView$2;->this$0:Lcom/veil/rear/CastGpuView;

    invoke-static {v0}, Lcom/veil/rear/CastGpuView;->-$$Nest$fgetmain(Lcom/veil/rear/CastGpuView;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method queueEvent(Ljava/lang/Runnable;)V
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/veil/rear/CastGpuView$2;->this$0:Lcom/veil/rear/CastGpuView;

    invoke-static {v0}, Lcom/veil/rear/CastGpuView;->-$$Nest$fgetview(Lcom/veil/rear/CastGpuView;)Landroid/opengl/GLSurfaceView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method removeCallbacks(Ljava/lang/Runnable;)V
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/veil/rear/CastGpuView$2;->this$0:Lcom/veil/rear/CastGpuView;

    invoke-static {v0}, Lcom/veil/rear/CastGpuView;->-$$Nest$fgetmain(Lcom/veil/rear/CastGpuView;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method requestRender()V
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/veil/rear/CastGpuView$2;->this$0:Lcom/veil/rear/CastGpuView;

    invoke-static {v0}, Lcom/veil/rear/CastGpuView;->-$$Nest$fgetview(Lcom/veil/rear/CastGpuView;)Landroid/opengl/GLSurfaceView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    return-void
.end method
